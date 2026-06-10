# Quarto Presentation

[![Quarto Publish](https://github.com/lnnrtwttkhn/quarto-presentation/actions/workflows/publish.yml/badge.svg)](https://github.com/lnnrtwttkhn/quarto-presentation/actions/workflows/publish.yml)
[![Codespell](https://github.com/lnnrtwttkhn/quarto-presentation/actions/workflows/codespell.yml/badge.svg)](https://github.com/lnnrtwttkhn/quarto-presentation/actions/workflows/codespell.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## About

This template repository contains code to quickly set up a new presentation with [Quarto](https://quarto.org/).
Click the green **Use this template** button to get started, then update the presentation metadata and content for your talk.

## Prerequisites

- [Quarto](https://quarto.org/docs/get-started/) (run `make install-quarto` to install the workflow-matched CLI locally into `.tools/quarto`)
- R with the packages restored through [`renv`](https://rstudio.github.io/renv/)
- `curl` or `wget`, plus `unzip`, to download the external image bundle

## Quick start

```bash
make install-quarto  # install the workflow-matched Quarto CLI locally
make images           # download the external image assets
make preview          # start an interactive Quarto preview
make render           # render the presentation into _site/; bootstraps Quarto if needed
```

Run `make help` to see all available project commands.

If Quarto is already installed somewhere else, run commands with `QUARTO_BIN=/path/to/quarto`. If your network requires a mirror, set `QUARTO_DOWNLOAD_URL` before running `make install-quarto`.

## Template setup checklist

- [ ] Rename the `.Rproj` file
- [ ] Update the tracking URL in `plausible.html`
- [ ] Update `IMAGES_URL` in `Makefile` if your presentation uses a different image bundle
- [ ] Update `title`, `subtitle`, `project-name`, `license`, and `doi` in `_variables.yml`
- [ ] Update the `date` field in `index.qmd`
- [ ] Replace the default presentation content in `index.qmd`
- [ ] Update the project description, badges, license, and contributor information in `README.md`
- [ ] Verify the Quarto version in `.github/workflows/publish.yml`

## Project structure

- `_quarto.yml` configures the Quarto website and RevealJS output.
- `_variables.yml` stores reusable presentation metadata, links, badges, and contact details.
- `index.qmd` contains the presentation slides.
- `custom.scss` contains RevealJS theme customizations.
- `Makefile` provides common local development, rendering, cleanup, Quarto-install, and image-download commands.
- `scripts/install-quarto.sh` bootstraps the Quarto CLI version used by the publishing workflow into `.tools/quarto`.
- `scripts/quarto.sh` runs a system Quarto CLI when available and otherwise installs and uses the local copy.

## License

The repository code is distributed under the [MIT License](LICENSE). Presentation content is configured for [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) in `_variables.yml` and citation metadata.

## Contributors

[Lennart Wittkuhn](mailto:lennart.wittkuhn@uni-hamburg.de)
