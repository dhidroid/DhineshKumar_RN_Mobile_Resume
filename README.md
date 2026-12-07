# DhineshKumar Thirupathi: React Native resume

ATS-friendly, one-page React Native resume maintained in LaTeX.

## Latest PDF

[Download the latest PDF](https://dhidroid.github.io/DhineshKumar_RN_Mobile_Resume/resume.pdf) · [PDF publishing workflow](https://github.com/dhidroid/DhineshKumar_RN_Mobile_Resume/actions/workflows/build-resume.yml)

The workflow builds and publishes the PDF to GitHub Pages on pushes to `main` and once daily. The Pages URL serves the latest successful build.

## Edit the resume

Edit content in `sections/*.tex`; `main.tex` controls layout, ATS settings, and section order. The document uses a single-column layout with selectable, parsable text.

| File | Content |
|---|---|
| `sections/header.tex` | Name, mobile developer headline, and contact links |
| `sections/summary.tex` | Mobile delivery summary |
| `sections/skills.tex` | Mobile, testing, release, backend, cloud, and tool skills |
| `sections/experience.tex` | Natobotics and freelance experience |
| `sections/projects.tex` | Selected projects |
| `sections/education.tex`, `sections/leadership.tex` | Education and leadership |

The resume emphasizes end-to-end React Native delivery for iOS and Android: custom UI, APIs, offline support, authentication, push notifications, testing, CI/CD, and store releases. AI is presented as project-specific experience (LLM API app and RAG chatbot); .NET experience is described as application development and debugging, not AI engineering. Native Swift/Kotlin experience is not claimed. LuaLaTeX embeds the Inter body font.

## Build locally

Use the included Dev Container for the LaTeX dependencies, then run:

```sh
make pdf
make verify
```

The generated PDF is at `build/main.pdf`. `make verify` checks that the PDF is one page.

## Project architecture

See [docs/architecture.md](docs/architecture.md) for the source layout, build pipeline, and publishing flow.
