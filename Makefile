SHELL := /bin/bash
.DEFAULT_GOAL := help

IMAGES_URL ?= https://cloud.uni-hamburg.de/s/MsqQbgRkswr2aFj/download
IMAGES_ARCHIVE ?= images.zip
IMAGES_DIR ?= images
QUARTO ?= quarto

.PHONY: help
help: ## Show available make targets.
	@awk 'BEGIN {FS = ":.*##"; printf "Available targets:\n"} /^[a-zA-Z_-]+:.*##/ {printf "  %-14s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

.PHONY: preview
preview: ## Preview the presentation locally.
	$(QUARTO) preview

.PHONY: render
render: ## Render the presentation to _site/.
	$(QUARTO) render index.qmd

.PHONY: check
check: render ## Run the default local project check.

.PHONY: deploy
deploy: clean-site ## Publish the presentation to GitHub Pages.
	$(QUARTO) publish gh-pages

.PHONY: images
images: ## Download and extract presentation images.
	@mkdir -p $(IMAGES_DIR)
	@if command -v curl >/dev/null 2>&1; then \
		curl -fsSL $(IMAGES_URL) -o $(IMAGES_ARCHIVE); \
	elif command -v wget >/dev/null 2>&1; then \
		wget $(IMAGES_URL) -O $(IMAGES_ARCHIVE); \
	else \
		echo "Either curl or wget is required to download images." >&2; \
		exit 1; \
	fi
	unzip -j -o $(IMAGES_ARCHIVE) -d $(IMAGES_DIR)
	rm -f $(IMAGES_ARCHIVE)

.PHONY: clean-site
clean-site: ## Remove generated Quarto output.
	rm -rf _site .quarto

.PHONY: clean-images
clean-images: ## Remove downloaded image assets.
	rm -rf $(IMAGES_DIR) $(IMAGES_ARCHIVE)

.PHONY: clean
clean: clean-site ## Remove generated Quarto output, preserving downloaded images.
