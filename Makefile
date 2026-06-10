SHELL := /bin/bash
.DEFAULT_GOAL := help

IMAGES_URL ?= https://cloud.uni-hamburg.de/s/MsqQbgRkswr2aFj/download
IMAGES_ARCHIVE ?= images.zip
IMAGES_DIR ?= images
QUARTO_VERSION ?= 1.3.450
QUARTO_INSTALL_DIR ?= .tools/quarto
QUARTO_LOCAL_BIN := $(QUARTO_INSTALL_DIR)/bin/quarto
QUARTO ?= scripts/quarto.sh

.PHONY: help
help: ## Show available make targets.
	@awk 'BEGIN {FS = ":.*##"; printf "Available targets:\n"} /^[a-zA-Z_-]+:.*##/ {printf "  %-16s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

.PHONY: install-quarto
install-quarto: ## Install the Quarto CLI into .tools/quarto.
	QUARTO_VERSION=$(QUARTO_VERSION) QUARTO_INSTALL_DIR=$(QUARTO_INSTALL_DIR) scripts/install-quarto.sh

.PHONY: ensure-quarto
ensure-quarto: ## Verify that the Quarto CLI is available, installing it locally if needed.
	@$(QUARTO) --version

.PHONY: preview
preview: ensure-quarto ## Preview the presentation locally.
	$(QUARTO) preview

.PHONY: render
render: ensure-quarto ## Render the presentation to _site/.
	$(QUARTO) render index.qmd

.PHONY: check
check: render ## Run the default local project check.

.PHONY: deploy
deploy: clean-site ensure-quarto ## Publish the presentation to GitHub Pages.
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

.PHONY: clean-tools
clean-tools: ## Remove locally installed development tools.
	rm -rf .tools

.PHONY: clean
clean: clean-site ## Remove generated Quarto output, preserving downloaded images and tools.
