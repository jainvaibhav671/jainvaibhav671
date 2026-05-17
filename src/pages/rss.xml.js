import rss from '@astrojs/rss';
import { SITE_DESCRIPTION, SITE_TITLE } from '../consts';
import { getPublishedPosts } from '../lib/notion';

export async function GET(context) {
	let posts = [];
	try {
		posts = await getPublishedPosts();
	} catch (err) {
		console.error('[rss] failed to load posts from Notion:', err);
	}
	return rss({
		title: SITE_TITLE,
		description: SITE_DESCRIPTION,
		site: context.site,
		stylesheet: '/rss/styles.xsl',
		items: posts.map((post) => ({
			title: post.title,
			pubDate: post.pubDate ?? new Date(),
			link: `/blog/${post.slug}/`,
			description: '',
		})),
	});
}
