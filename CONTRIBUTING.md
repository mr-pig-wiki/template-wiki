# Editing this content wiki

## Page bundles

Store every page in a Hugo page bundle:

```text
content/
├── _index.md
└── page-name/
    ├── index.md
    └── page-assets.ext
```

- Use lowercase kebab-case for `page-name`.
- Keep the collection landing page in `content/_index.md`.
- Keep a page's images and small downloads beside its `index.md`.
- Treat a published folder name as a stable URL.
- Put files larger than 10 MB in a GitHub Release and link to the release asset.

Create a page bundle with:

```bash
make new-page PAGE=my-page
```

## Required front matter

Every Markdown page starts with:

```yaml
---
title: Human-readable page title
---
```

## Markdown links

Use standard Markdown link syntax:

```markdown
[Text shown to the reader](destination)
```

Examples:

```markdown
[Download the local data](example-data.txt)
[Another page in this collection](../another-page/)
[The collection landing page](../)
[A page in the RF Lab wiki](/rf-lab/example/)
```

Use relative links for files and pages within this collection. Use a
root-relative public route when linking to another group wiki. Do not use a
GitHub source URL when the reader should reach the rendered wiki page.

## Before publishing

1. Run `make preview` and check the page locally.
2. Check headings, links, images, downloads, citations, and scientific meaning.
3. Run `make build`.
4. Commit and push the content repository.
5. Notify Lincoln and Jay with the repository, branch, and commit or pull
   request that should be published.

