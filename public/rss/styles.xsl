<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:atom="http://www.w3.org/2005/Atom">
	<xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes" doctype-system="about:legacy-compat"/>

	<xsl:template match="/">
		<html lang="en">
			<head>
				<meta charset="utf-8" />
				<meta name="viewport" content="width=device-width,initial-scale=1" />
				<title>
					<xsl:value-of select="/rss/channel/title"/> &#8212; RSS Feed
				</title>
				<style>
					:root {
						--black: 10 10 10;
						--gray: 115 115 115;
						--gray-dark: 38 38 38;
						--gray-light: 229 229 229;
						--gray-lighter: 245 245 245;
						--accent: 224 122 44;
						--bg: 250 250 250;
						--surface: 255 255 255;
						--border: 229 229 229;
						color-scheme: light;
					}

					@media (prefers-color-scheme: dark) {
						:root {
							--black: 245 245 245;
							--gray: 163 163 163;
							--gray-dark: 229 229 229;
							--gray-light: 38 38 38;
							--gray-lighter: 23 23 23;
							--accent: 232 138 64;
							--bg: 10 10 10;
							--surface: 20 20 20;
							--border: 38 38 38;
							color-scheme: dark;
						}
					}

					* { box-sizing: border-box; }

					html, body {
						background-color: rgb(var(--bg));
						color: rgb(var(--black));
					}

					body {
						margin: 0;
						padding: 0;
						font-family: ui-sans-serif, system-ui, -apple-system, "Segoe UI", sans-serif;
						font-size: 18px;
						line-height: 1.7;
					}

					a {
						color: rgb(var(--accent));
						text-decoration: none;
						transition: color 0.15s ease;
					}

					a:hover {
						text-decoration: underline;
						text-underline-offset: 3px;
					}

					.wrap {
						width: 720px;
						max-width: calc(100% - 2em);
						margin: 0 auto;
						padding: 3em 1em;
					}

					.notice {
						display: flex;
						align-items: center;
						gap: 0.75rem;
						padding: 1rem 1.25rem;
						margin-bottom: 2.5rem;
						background-color: rgb(var(--surface));
						border: 1px solid rgb(var(--border));
						border-left: 3px solid rgb(var(--accent));
						border-radius: 8px;
						font-size: 0.95rem;
						color: rgb(var(--gray));
					}

					.notice strong {
						color: rgb(var(--black));
						font-weight: 600;
					}

					.eyebrow {
						margin: 0 0 0.5rem 0;
						font-size: 0.8rem;
						font-weight: 600;
						letter-spacing: 0.08em;
						text-transform: uppercase;
						color: rgb(var(--accent));
					}

					h1 {
						margin: 0 0 0.75rem 0;
						font-size: 2.2rem;
						font-weight: 700;
						letter-spacing: -0.02em;
						line-height: 1.15;
					}

					.description {
						margin: 0 0 3rem 0;
						color: rgb(var(--gray));
						font-size: 1.05rem;
					}

					.section-head {
						display: flex;
						align-items: baseline;
						justify-content: space-between;
						margin-bottom: 1rem;
					}

					.section-head h2 {
						margin: 0;
						font-size: 1.1rem;
						font-weight: 700;
					}

					.count {
						font-size: 0.875rem;
						color: rgb(var(--gray));
					}

					ul {
						list-style: none;
						padding: 0;
						margin: 0;
						border-top: 1px solid rgb(var(--border));
					}

					li {
						border-bottom: 1px solid rgb(var(--border));
					}

					li a {
						display: flex;
						align-items: baseline;
						justify-content: space-between;
						gap: 1.5rem;
						padding: 1rem 0;
						color: rgb(var(--black));
					}

					li a:hover {
						text-decoration: none;
					}

					li a:hover .title {
						color: rgb(var(--accent));
					}

					.date {
						flex-shrink: 0;
						color: rgb(var(--gray));
						font-size: 0.85rem;
						font-variant-numeric: tabular-nums;
					}

					.title {
						font-weight: 500;
						text-align: right;
						transition: color 0.15s ease;
					}

					.item-description {
						margin: 0 0 0.5rem 0;
						color: rgb(var(--gray));
						font-size: 0.9rem;
					}

					.home-link {
						display: inline-flex;
						align-items: center;
						gap: 0.5rem;
						margin-top: 3rem;
						padding: 0.6rem 1.1rem;
						border: 1px solid rgb(var(--border));
						border-radius: 8px;
						color: rgb(var(--black));
						font-size: 0.95rem;
						font-weight: 500;
						transition: border-color 0.15s ease, color 0.15s ease;
					}

					.home-link:hover {
						border-color: rgb(var(--black));
						color: rgb(var(--accent));
						text-decoration: none;
					}

					@media (max-width: 640px) {
						body { font-size: 17px; }
						.wrap { padding: 1.5em 1em; }
						h1 { font-size: 1.75rem; }
						li a {
							flex-direction: column;
							gap: 0.25rem;
							align-items: flex-start;
						}
						.title { text-align: left; }
					}
				</style>
			</head>
			<body>
				<div class="wrap">
					<div class="notice">
						<svg viewBox="0 0 16 16" width="20" height="20" aria-hidden="true">
							<path fill="rgb(224, 122, 44)" d="M2.5 12.5a1.5 1.5 0 1 1 0 3 1.5 1.5 0 0 1 0-3zM0 8.5A6.5 6.5 0 0 1 6.5 15h-2A4.5 4.5 0 0 0 0 10.5v-2zM0 4.5a10.5 10.5 0 0 1 10.5 10.5h-2A8.5 8.5 0 0 0 0 6.5v-2z"/>
						</svg>
						<span>
							<strong>This is an RSS feed.</strong>
							Subscribe by copying this page's URL into your feed reader.
						</span>
					</div>

					<p class="eyebrow">RSS Feed</p>
					<h1><xsl:value-of select="/rss/channel/title"/></h1>
					<p class="description"><xsl:value-of select="/rss/channel/description"/></p>

					<div class="section-head">
						<h2>Recent posts</h2>
						<span class="count">
							<xsl:value-of select="count(/rss/channel/item)"/> entries
						</span>
					</div>

					<ul>
						<xsl:for-each select="/rss/channel/item">
							<li>
								<a>
									<xsl:attribute name="href"><xsl:value-of select="link"/></xsl:attribute>
									<span class="date">
										<xsl:value-of select="substring(pubDate, 0, 17)"/>
									</span>
									<span class="title"><xsl:value-of select="title"/></span>
								</a>
							</li>
						</xsl:for-each>
					</ul>

					<a class="home-link">
						<xsl:attribute name="href"><xsl:value-of select="/rss/channel/link"/></xsl:attribute>
						&#8592; Back to site
					</a>
				</div>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
