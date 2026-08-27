.PHONY: preview build new-page

preview:
	hugo server --buildDrafts --disableFastRender --openBrowser --cacheDir "$(CURDIR)/.hugo-cache"

build:
	hugo --gc --minify --cacheDir "$(CURDIR)/.hugo-cache"

new-page:
	@test -n "$(PAGE)" || (echo "Usage: make new-page PAGE=my-page" && exit 1)
	@echo "$(PAGE)" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$$' || (echo "PAGE must use lowercase kebab-case" && exit 1)
	hugo new content "$(PAGE)/index.md" --cacheDir "$(CURDIR)/.hugo-cache"
