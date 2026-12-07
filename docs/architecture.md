# Architecture

## Source of truth

`main.tex` defines the document layout and includes the resume content from `sections/*.tex`. Edit the section files rather than maintaining a separate PDF by hand. The document is compiled with pdfLaTeX to keep text selectable and ATS-readable.

## Build and publish flow

```mermaid
flowchart LR
    A["main.tex + sections/*.tex"] --> B["GitHub Actions"]
    B --> C["latexmk / pdfLaTeX"]
    C --> D["One-page PDF validation"]
    D --> E["GitHub Pages site"]
    E --> F["Stable resume.pdf link"]
```

The `Build and publish resume` workflow runs on pushes to `main`, on a daily UTC schedule, and on manual dispatch. It compiles the PDF, rejects builds that are not exactly one page, then deploys `site/` to GitHub Pages. The deployed page embeds the PDF and links directly to it.

## Local development

The Dev Container installs the LaTeX packages and `pdfinfo` used by CI. Run `make pdf` to compile to `build/main.pdf`, or `make verify` to compile and enforce the one-page requirement.

## GitHub setup

The repository is public so the Pages URL is accessible without authentication. Pages must use the GitHub Actions deployment source. The repository's GitHub Copilot app settings are in `.github/github-app.yml`.
