# DhineshKumar Thirupathi: React Native resume

ATS-friendly, one-page React Native resume maintained in LaTeX.

## Latest PDF

[Download the latest PDF](https://dhidroid.github.io/DhineshKumar_RN_Mobile_Resume/resume.pdf) · [PDF publishing workflow](https://github.com/dhidroid/DhineshKumar_RN_Mobile_Resume/actions/workflows/build-resume.yml)

The workflow builds and publishes the PDF to GitHub Pages on pushes to `main` and once daily. The Pages URL always serves the latest successful build.

## 1. How to use it in Overleaf
1. Overleaf > **New Project > Upload Project** > choose the `.zip`.
2. Menu > **Compiler: pdfLaTeX**, **Main document: `main.tex`**.
3. Edit content only in `sections/*.tex`; `main.tex` holds fonts, spacing and the section commands.

| File | What it holds |
|---|---|
| `main.tex` | Page setup, ATS settings (`glyphtounicode`), the `\resumeItem` / `\resumeSubheading` / `\resumeProject` commands, and the order of sections |
| `sections/header.tex` | Name, title line, contact links |
| `sections/summary.tex` | 4-line professional summary |
| `sections/skills.tex` | Grouped keyword skills, plus **commented-out optional lines** (see section 4) |
| `sections/experience.tex` | Natobotics and freelance roles, plus a commented-out optional bullet |
| `sections/projects.tex` | One-line key projects |
| `sections/education.tex`, `leadership.tex` | B.Tech and EDC secretary |

To reorder sections, change the `\input{sections/...}` lines in `main.tex`. Single column, plain headings, no icons or images: ATS parsers read this reliably.

## Build locally

Use the included [Dev Container](.devcontainer/devcontainer.json), which provides the same LaTeX dependencies as the publishing workflow. Then run:

```sh
make pdf
make verify
```

The generated PDF is at `build/main.pdf`. `make verify` checks that it is exactly one page.

## Project architecture

See [docs/architecture.md](docs/architecture.md) for the source layout, build pipeline, and publishing flow.

## 2. What the ATS report said (1 Dec 2026, 74% "Moderate Fit", "Consider")
- **Mandatory skills matched:** AI APIs, AI workflows, Artificial Intelligence, REST APIs, native iOS/Android development.
- **Mandatory skills missing (0%):** Kotlin/Java, Swift/Objective-C, Xcode and iOS SDK.
- **Secondary:** store deployment 50%; communication, problem-solving, teamwork 100%.
- **AI Factuality 47% (10 flags).** Read this correctly: the tool *said* you matched skills such as "AI APIs", "REST APIs" and "Teamwork", but those exact words were not in the resume text. It is a keyword-grounding problem, not an accusation about your work. The fix is to state those skills in the resume's own words, which this version does (see the table).

## 3. Gap-by-gap: what is fixed, what is not

| Requirement from the report | Status | What this resume does |
|---|---|---|
| AI APIs | Fixed (wording) | "AI APIs (OpenAI, Claude)" in skills; "LLM APIs" in the RAG bullet; AI mobile app first in projects |
| AI-powered application workflows | Fixed (wording) | Exact phrase in skills; RAG chatbot and n8n bullets |
| Artificial Intelligence | Fixed (wording) | Exact phrase in skills and summary |
| REST APIs | Fixed (wording) | Exact phrase in skills and in the API-integration bullet |
| Communication, teamwork, problem-solving | Fixed (wording) | "Soft Skills" line, and a mentoring bullet (you coordinate and mentor interns) |
| iOS and Android development | Partly | "iOS and Android App Development", Notes app on iOS and Android, Xcode and Android Studio listed |
| **Native** iOS / Android development | **Real gap** | Not claimed. You build cross-platform with React Native, and the resume says so |
| Xcode and iOS SDK | Partly | Xcode and Android Studio listed (keep only if you build with them). iOS SDK is not claimed |
| App Store / Google Play deployment | **Unknown, you must confirm** | Commented-out skills line and bullet; uncomment only if you really released apps |
| Code reviews, testing, releases | **Unknown, you must confirm** | Commented-out bullet; the report could not verify it before |
| **Kotlin / Java, Swift / Objective-C** | **Real gap** | Not listed anywhere, on purpose (section 4) |

## 4. Why Kotlin, Swift and Java are not on the resume
Wording cannot close these gaps. The report's own interview guide has probes for exactly these ("Describe your experience with native development in Kotlin or Swift"), and a claim you cannot defend in the first five minutes costs more than the missing keyword does. This version stays truthful about what you have, and gives you a fast way to make the claims true.

**The 4-week fix (one deliverable, then update the resume)**
- **Week 1:** Swift basics in Xcode. Write a small native iOS module for React Native (for example haptics or device info) and call it from JS.
- **Week 2:** Kotlin basics in Android Studio. Write the same module for Android.
- **Week 3:** Release dry run. Push the Notes or Habit app (or a small demo) through TestFlight and the Google Play internal testing track.
- **Week 4:** Put it on GitHub with a README, then uncomment the three optional lines:
  - `skills.tex`: the **Releases** line and the **Native** line
  - `experience.tex`: the release bullet (reword it to what you actually did)

**Space warning:** uncommenting all three adds about 48pt and the page has about 30pt spare. Delete the "Stock Management Application" project line and shorten the Leadership line, then recompile to confirm it is still one page.

## 5. Confirm these before you send it
1. **Crash-free rate:** your old resume said 95%, you told me 90%. This version says 90%; use the true number (summary and first bullet).
2. **Client wording:** the old resume called the Admin Panel "internal"; this says "for a Natobotics client". Make sure your company allows that, and do not name the client.
3. **Admin Panel platforms:** the resume implies a cross-platform app. Confirm it ships on both iOS and Android.
4. **Offline storage tech:** written as "SQLite, Supabase". Swap in MMKV / AsyncStorage / WatermelonDB if that is what the app uses.
5. **Xcode and Android Studio:** keep them only if you build and run apps with them.
6. **"Claude" under AI APIs:** keep it only for APIs you have actually called in a project.

## 6. Interview prep for the three probes in the report
Be honest and specific; the goal is a credible answer, not a polished one.
- **Native development:** "My production work is React Native; here is how the native layer sits under it (bridge/JSI, Podfile/Gradle, permissions, push setup) and what I have touched. I am building a Swift + Kotlin native module to go deeper." (True only after the 4-week plan.)
- **Store deployment:** walk through the real steps you did: signing, build, TestFlight / internal track, store listing, review, rollout. If you have not done a release, say that and describe your dry run.
- **AI integration:** pick one project (Git Commit/PR Generator or the RAG chatbot), then explain the problem, the model/API choice, the prompt or retrieval design, one failure you hit (wrong or empty answers, latency, cost), and how you fixed it.

## 7. Tailoring for other jobs
- Swap the title line in `header.tex` and the first skills line in `skills.tex` to match the posting's wording (same words, same order).
- Move the 2-3 most relevant bullets to the top of the Natobotics role.
- Keep every claim true and checkable: numbers, dates and project names should match your LinkedIn and GitHub.
