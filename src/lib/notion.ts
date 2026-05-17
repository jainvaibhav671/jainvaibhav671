import { Client } from "@notionhq/client";
import { NotionToMarkdown } from "notion-to-md";
import { marked } from "marked";

export type NotionPostSummary = {
	id: string;
	slug: string;
	title: string;
	pubDate: Date | null;
	author: string | null;
	tags: string[];
	wordCount: number | null;
	cover: string | null;
};

export type NotionPost = NotionPostSummary;

let _notion: Client | null = null;
let _n2m: NotionToMarkdown | null = null;
let _dataSourceId: string | null = null;

function getClient(): Client {
	if (_notion) return _notion;
	const token = import.meta.env.NOTION_TOKEN ?? process.env.NOTION_TOKEN;
	if (!token) {
		throw new Error(
			"NOTION_TOKEN is not set. Add it to .env (see .env.example).",
		);
	}
	_notion = new Client({ auth: token });
	return _notion;
}

function getN2M(): NotionToMarkdown {
	if (_n2m) return _n2m;
	_n2m = new NotionToMarkdown({ notionClient: getClient() });
	return _n2m;
}

function getDatabaseId(): string {
	const id =
		import.meta.env.NOTION_DATABASE_ID ?? process.env.NOTION_DATABASE_ID;
	if (!id) {
		throw new Error(
			"NOTION_DATABASE_ID is not set. Add it to .env (see .env.example).",
		);
	}
	return id;
}

export function slugify(title: string): string {
	return title
		.toLowerCase()
		.trim()
		.replace(/[^a-z0-9]+/g, "-")
		.replace(/^-+|-+$/g, "");
}

// Pull a usable string from any title/rich-text property.
function plainText(prop: any): string {
	if (!prop) return "";
	const rich = prop.title ?? prop.rich_text;
	if (!Array.isArray(rich)) return "";
	return rich.map((r: any) => r.plain_text ?? "").join("");
}

function pageCover(page: any): string | null {
	const c = page.cover;
	if (!c) return null;
	if (c.type === "external") return c.external?.url ?? null;
	if (c.type === "file") return c.file?.url ?? null;
	return null;
}

function pageProp(page: any, name: string) {
	return page.properties?.[name];
}

function mapPage(page: any): NotionPostSummary | null {
	const titleProp = pageProp(page, "Title") ?? pageProp(page, "Name");
	const title = plainText(titleProp);
	if (!title) return null;

	const dateProp = pageProp(page, "Publish Date");
	const dateStr = dateProp?.date?.start ?? null;
	const pubDate = dateStr ? new Date(dateStr) : null;

	const tagsProp = pageProp(page, "Tags");
	const tags: string[] =
		tagsProp?.multi_select?.map((t: any) => t.name) ?? [];

	const authorProp = pageProp(page, "Author");
	const author: string | null =
		authorProp?.people?.[0]?.name ?? null;

	const wcProp = pageProp(page, "Word Count");
	const wordCount: number | null =
		wcProp?.number ?? wcProp?.formula?.number ?? null;

	return {
		id: page.id,
		slug: slugify(title),
		title,
		pubDate,
		author,
		tags,
		wordCount,
		cover: pageCover(page),
	};
}

async function getDataSourceId(): Promise<string> {
	if (_dataSourceId) return _dataSourceId;
	const notion = getClient();
	const db: any = await notion.databases.retrieve({
		database_id: getDatabaseId(),
	});
	const first = db.data_sources?.[0];
	if (!first?.id) {
		throw new Error(
			"Notion database has no data sources. Confirm the integration is shared with the database.",
		);
	}
	_dataSourceId = first.id;
	return _dataSourceId!;
}

export async function getPublishedPosts(): Promise<NotionPostSummary[]> {
	const notion = getClient();
	const data_source_id = await getDataSourceId();

	const posts: NotionPostSummary[] = [];
	let cursor: string | undefined = undefined;

	do {
		const res: any = await notion.dataSources.query({
			data_source_id,
			filter: {
				property: "Status",
				status: { equals: "Published" },
			},
			sorts: [{ property: "Publish Date", direction: "descending" }],
			start_cursor: cursor,
			page_size: 100,
		});
		for (const page of res.results) {
			const mapped = mapPage(page);
			if (mapped) posts.push(mapped);
		}
		cursor = res.has_more ? res.next_cursor : undefined;
	} while (cursor);

	return posts;
}

export async function getPostBySlug(
	slug: string,
): Promise<NotionPost | null> {
	const all = await getPublishedPosts();
	return all.find((p) => p.slug === slug) ?? null;
}

function extractExcerpt(md: string, limit = 180): string {
	const firstPara = md
		.split(/\n\s*\n/)
		.map((s) => s.trim())
		.find((s) => s && !s.startsWith("#") && !s.startsWith("!["));
	if (!firstPara) return "";
	const plain = firstPara.replace(/[*_`>#-]/g, "").replace(/\s+/g, " ").trim();
	return plain.length > limit ? plain.slice(0, limit - 1).trimEnd() + "…" : plain;
}

export async function renderPostHtml(
	pageId: string,
): Promise<{ html: string; excerpt: string }> {
	const n2m = getN2M();
	const mdBlocks = await n2m.pageToMarkdown(pageId);
	const md = n2m.toMarkdownString(mdBlocks).parent ?? "";
	const html = (await marked.parse(md, { async: true })) as string;
	const excerpt = extractExcerpt(md);
	return { html, excerpt };
}
