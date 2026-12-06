OUT_DIR ?= public
CF_PROJECT ?= website
CF_BRANCH ?= main

.PHONY: help build serve clean deploy deploy-preview

help:
	@echo "make build           Build the site into $(OUT_DIR)/"
	@echo "make serve           Serve locally with live reload (drafts + future posts)"
	@echo "make clean           Remove build output"
	@echo "make deploy          Build and deploy to Cloudflare Pages (production)"
	@echo "make deploy-preview  Build and deploy a preview branch"
	@echo "Vars: CF_PROJECT=$(CF_PROJECT) CF_BRANCH=$(CF_BRANCH)"
	@echo "Requires: hugo (brew install hugo)"

build:
	hugo --gc --minify --destination $(OUT_DIR)

serve:
	hugo server -D -F

clean:
	rm -rf $(OUT_DIR) resources .hugo_build.lock

# Requires `npx wrangler login` or CLOUDFLARE_API_TOKEN + CLOUDFLARE_ACCOUNT_ID
deploy: clean build
	npx --yes wrangler pages deploy $(OUT_DIR) --project-name $(CF_PROJECT) --branch $(CF_BRANCH)

deploy-preview: clean build
	npx --yes wrangler pages deploy $(OUT_DIR) --project-name $(CF_PROJECT) --branch preview
