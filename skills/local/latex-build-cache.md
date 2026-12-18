---
name: latex-build-cache
roles: [collaborator, owner]
user_invocable: true
description: >
  qou overlay of the folio-assistant-sci `latex-build-cache` skill (LaTeX
  build performance: the iterative loop, and why there is no preamble or
  diagram cache). Holds only qou's measurements, CI image and history; read
  the sci skill first.
allowed-tools: Read Bash Grep Glob Edit Write Skill
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# LaTeX build performance (qou overlay)

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`repo-cache-manager`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/repo-cache-manager.md), those win. In short: questions only on cards; beans are the tracker; threads never self-merge and send the PR number and full head SHA to the merge manager; the KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge; merges run under time-boxed grants, with the owner's card outside one; no repository secrets; one shared non-constructive axiom; no unverified external report as a source. The LaTeX build cache is refreshed by the merge manager after merges that touch its inputs.

**Read the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/latex-build-cache.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/latex-build-cache.md)
(`skill_fetch("latex-build-cache")`). It has the iterative loop
(`latex-preflight` → `tex-install` → `paper-feature-build` → full build), the
negative results for every caching mechanism tried, the measurements and the
fast-preview flag. This file holds only what is qou's. Where the two differ,
the sci skill wins (bean qou-feso Q3, 2026-12-07).

## qou's paper, which the sci measurements were taken on

- A 35-chapter / ~2900-block `report` (about 1712 pages) with a heavy
  `pgf`/`tikz`/`tikz-cd`/`hyperref` preamble and 74 tikz-cd diagrams.
- Preamble format: the format was `qou.fmt` (`%&qou`); the manifest macros
  it dropped include `\ordw`.
- memoize: all 74 diagrams are `tikzcd`, 0 are `tikzpicture`, so 0 boxes ever
  cache. Census for the standalone-diagram measurement: 94 `tikzcd` blocks /
  79 files; 6 `tikzpicture`.
- Hotspots of the 14.0 s pass: `mass-theory` (3.5 s) +
  `quantum-observable-universes` (3.3 s) ≈ 40% (math/table-heavy); the rest
  a ~1 s/chapter tail.
- Fast preview: qou's old name for the flag is `QOU_FAST_PREVIEW=1`; it is
  still honoured, but use `FAST_PREVIEW`.

## qou's CI image

**The only real win — the prebuilt CI image** (PR #2310): `publish.yml`'s
3 TeX jobs now `container: ghcr.io/litlfred/qou-paper-builder` instead of
`apt-get install texlive-full` ×3; `paper-builder-image.yml` now triggers
on main pushes (touching the Dockerfile) + monthly cron — it previously
only ran on `workflow_dispatch`, so the image was never actually built.

## qou references

- Strategy + full investigation log:
  [`docs/workplans/2026-06-14-latex-build-caching-strategy.md`](../../docs/workplans/2026-06-14-latex-build-caching-strategy.md)
- CI billing signature: [`qou-qa-gates`](qou-qa-gates.md) §"CI billing failures".
- Building and verifying the PDF: [`build-pdf`](build-pdf.md).
