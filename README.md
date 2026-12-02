# gillesmaurer.github.io

Source of my personal research website, built with [Quarto](https://quarto.org).

## Structure

```
index.qmd            Home (intro + 3 latest news)
research.qmd         Research axes (projects listed automatically by axis)
projects/<name>/     One folder per project
posts/<date-name>/   News and outreach items (one folder per item)
news.qmd             All items tagged "News"
outreach.qmd         All items tagged "Outreach"
publications.qmd     Publications, read from ORCID at each render
teaching.qmd, contact.qmd
_quarto.yml          Menu and site settings
styles.scss          Colours
```

## Tags (categories)

Everything is linked by tags in the `categories:` line of each file.

- Research axes: `Population dynamics & demography`, `Conservation genetics`, `Human–wildlife interactions`, `Animal health`
- Locations: `Laos`, `Cambodia`, `Myanmar`, `Congo`, `India`, `France`, `Simulation`
- Posts: `News` (shown in News and on the home page), `Outreach` (shown in Outreach), a type (`Press`, `Video`, `Book`, `Report`), and the exact title of a project (shown on that project page)

## Add a news or outreach item

1. Copy a folder in `posts/` and rename it `YYYY-MM-DD-short-name`.
2. Edit `index.qmd`: title, date, categories, description, text.
3. Add a picture in the folder and `image: photo.jpg` in the header (optional).

Example:

```yaml
---
title: "New paper on elephant genetics"
date: 2027-01-15
categories: [News, Elephant genetics]
description: "One sentence shown in the lists."
image: photo.jpg
---
```

## Preview and publish

In RStudio: open the folder as a project, then **Build → Render Website** (or `quarto preview` in the terminal).

Publish to GitHub Pages: `quarto publish gh-pages` in the terminal.

The publications page needs the R packages `httr2`, `knitr` and `rmarkdown`, and an internet connection.
