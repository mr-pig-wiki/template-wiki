# MR PIG content wiki template

Clone this repository to start a new content collection for the MR Physics and
Instrumentation Group wiki. Each collection owns its Markdown pages and page
assets. The shared host repository mounts the collection's `content/` folder
and publishes it under an assigned route.

## Start a new collection

1. Create a new repository from this template, or clone it and change the
   remote:

   ```bash
   git clone https://github.com/mr-pig-wiki/template-wiki.git my-wiki
   cd my-wiki
   git remote set-url origin https://github.com/mr-pig-wiki/my-wiki.git
   ```

2. Update the collection title in `hugo.yaml` and `content/_index.md`.
3. Replace or remove `content/example-page/`.
4. Preview the collection locally:

   ```bash
   make preview
   ```

   Hugo opens a local preview, normally at <http://localhost:1313/>.

5. Commit and push the content repository.
6. Send Lincoln and Jay the repository URL and publishing branch. They
   currently operate the shared host repository, add content repositories as
   submodules, configure routes, and publish the unified site.

## Repository structure

```text
my-wiki/
├── README.md
├── CONTRIBUTING.md
├── Makefile
├── hugo.yaml                 # Local preview configuration
├── archetypes/               # New-page template
├── layouts/                  # Local preview layouts
├── static/                   # Local preview styling
└── content/                  # Mounted into the shared host
    ├── _index.md             # Collection landing page
    └── example-page/
        ├── index.md          # Page Markdown
        └── example-data.txt  # Page asset
```

Only `content/` is mounted into the shared host. The preview configuration,
layouts, scripts, and documentation remain local to this repository.

## Common commands

```bash
make preview                 # Start the local development server
make build                   # Validate a production build
make new-page PAGE=my-page   # Create content/my-page/index.md
```

The commands require the Hugo extended CLI. Installation instructions are at
<https://gohugo.io/installation/>.

## Routing model

Lincoln and Jay assign the collection a mount target in the host repository.
For example:

```yaml
source: content-sources/my-wiki/content
target: content/my-route
```

The page bundle `content/example-page/index.md` is then published at:

```text
/my-route/example-page/
```

Keep published page-folder names stable because changing a folder changes its
public URL.

