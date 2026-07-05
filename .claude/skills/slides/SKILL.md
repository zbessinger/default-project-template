---
name: slides
description: Create or update the project's Slidev deck (slides/slides.md) from the work in this repo, with interactive guidance from the presenter. Use when the user asks to make slides, a talk, a presentation, or a deck about this project.
---

# Build a slide deck from this repo's work

The deck lives in `slides/` — a [Slidev](https://sli.dev) project: `slides.md` (the deck),
`style.css` (styling), `package.json` (`dev` = live presenter on localhost:3030, `export` =
PDF, `build` = static site). Do not restructure this; only edit `slides.md`, `style.css`, and
add assets under `slides/`.

Follow these phases in order. Do not skip the interview or the outline approval.

## 1. Gather context

Read, in this order, whatever exists: `README.md`, `paper/main.tex` (abstract, intro,
results tables), `paper/figs/`, `notebooks/`, recent `git log --oneline -30`, and any
results/metrics files. Goal: understand the project's story — problem, approach, evidence.

## 2. Interview the presenter

Ask (AskUserQuestion or plain questions) before writing anything:

- **Audience & venue**: who is this for, what do they already know, what's the occasion?
- **Duration**: how many minutes? Budget roughly 1–1.5 slides per minute.
- **Key message**: the one sentence the audience should remember.
- **Tone & depth**: technical deep-dive vs. high-level pitch; how much math/code.
- Anything to explicitly include or avoid (results not yet public, credits, etc.).

## 3. Propose an outline

Present a slide-by-slide outline (title + one line of content per slide) sized to the
duration. Wait for approval or edits before writing the deck.

## 4. Write the deck

Rewrite `slides/slides.md` in Slidev markdown:

- Slides separated by `---`; per-slide frontmatter for layouts (`layout: two-cols`,
  `layout: center`, `layout: image-right`, ...). Speaker notes in `<!-- ... -->` comments.
- Reuse the repo's material: copy figures into `slides/` (e.g. from `paper/figs/`) and
  reference them relative to `slides.md`; pull real code snippets from `src/`; use real
  numbers from results — never invent data.
- One idea per slide; prefer figures and short code over walls of bullets.
- Keep the title slide's presenter/venue/date line accurate from the interview.

## 5. Iterate live

Start `npm run dev` in `slides/` (background) so the presenter can watch at
localhost:3030 while giving feedback — Slidev hot-reloads on save. Apply feedback in
small passes. When approved, `npm run export` for the PDF. Pushing `slides/**` to `main`
deploys the deck to GitHub Pages via `.github/workflows/slides.yml`.
