# Phone-width audit of the published site (qou-uimb)

Date: 2026-12-11. UI milestone `qou-ufju`, child `qou-uimb`; owner card
2026-12-11 "Phone layout (qou-uimb)".

## Method

gh-pages at the tip fetched on 2026-12-11 (site built from main `08df7223c55`),
served locally and opened in Chromium with Playwright's **Pixel 5** profile
(393 px wide, Android user agent). Pages: front page (`/`), the paper
(`/en/quantum-observable-universe/`), the review page (`/en/review/`), the Lean
index (`/en/lean/`) and the QA index (`/en/qa/`). For each page: the document's
scroll width against the viewport, every element running past the right edge
outside a scroll box, and every control (link outside running text, button,
summary, input) smaller than 44 x 44 px.

**Not checked here:** maths and tables inside the chapters. The chapters load
as the reader scrolls, and the maths library comes from `cdn.jsdelivr.net`,
which this sandbox's network does not allow, so no chapter rendered. That part
needs a check on a real phone or a runner with that host.

## Findings

| # | Where | What | Size | Fix belongs to |
|---|---|---|---|---|
| 1 | all five pages | No sideways scroll: scroll width = 393 px, no element past the edge | – | (passes) |
| 2 | paper, rail | The rail opens and closes with one tap on a 44 x 44 toggle and lists Vol 0–4 | – | (passes; `qou-ugjg` holds) |
| 3 | header, every page | Search and language buttons are under 44 px tall | 41 x 39, 61 x 39 | platform CSS (`navbar-row.css`) |
| 4 | paper title | "Translation details" chip | 122 x 22 | platform CSS (`docs-ui.css`) |
| 5 | front page blocks | "Actions on this block" button | 20 x 20 | platform CSS |
| 6 | contents card and rail | Fold triangles 24 px; contents links 15–20 px tall rows, packed with little gap | 24, 15–20 px | platform CSS (`narrow-viewport.css`): pad rows to 44 px under 600 px width |
| 7 | QA index | "2 pages" / "4 pages" summaries | 49 x 15 | platform CSS |
| 8 | paper title | A stray "TR" label sits alone under the status chips | – | platform (front-matter render) |
| 9 | site root | `build.json` is requested and 404s; also `assets/qa/translation-qa-pages.json` and `assets/todos/index.json` | – | platform publisher; `build.json` is the site's build stamp (`qou-uist`) |

WCAG 2.2 sets 24 px as the AA minimum (2.5.8) and 44 px as AAA (2.5.5);
the bean asks for 44 px, since the owner reviews on a phone. Rows 3–7 meet
neither 44 px nor, for 4, 5 and 7, 24 px.

## Next

Rows 3–8 are one platform CSS PR (folio-assistant-core / cat-harness-tools)
and a qou re-pin; row 9 goes with the `qou-uist` platform follow-up. The chapter
maths check (not done above) stays open on `qou-uimb`.
