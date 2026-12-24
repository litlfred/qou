---
name: mathlib4-fork-status
description: litlfred/mathlib4 fork: 25 expository volumes, one PR per volume; all 25 now have PRs (as of 2026-12-04 05:00Z)
metadata:
  type: project
---
litlfred/mathlib4 fork, overlay `folio/mathlib-<lib>/` (never touch `Mathlib/`). Pages on gh-pages /root; default branch main (cut from 22d79a1); volumes live on master. Issues disabled on fork. Platform mount: `.github/mount-from-lock.sh`, symlink node_modules/@litlfred/*.

User rule (2026-12-04): volumes must read as expository papers that weave results, not lists. Every def/thm needs at least 25 words of prose before and after it. Chapters are organised by thread, and module guides are written as sentences. QA check is `lean-narrative-flow` (folio-assistant-sci PR #263; `scripts/lean-narrative-flow.ts --folio folio/<slug>`). The user merges; post a preview link only after the Pages deploy.

One branch `claude/project-thread-nlpr8f-<vol>` and one PR off master per volume. Preview: litlfred.github.io/mathlib4/branches/claude-project-thread-nlpr8f-<vol>/en/mathlib-<vol>/index.html

PRs #4–#30 cover all 25 volumes (IT #4 … Algebraic topology #27, Algebraic geometry #28, Data #29, Basic #30). Previews for #28 and #29 posted; #30 deployed 04:57Z. 2026-12-04 07:20Z: cross-volume links + glossary links (own volume :refterm, other volume ../<vol>/index.html#term-<slug>) pushed on all 25 branches; volume-QA thread re-pins the QA check (folio-assistant-sci PR 264) and adds guide-block docs links. Remaining: user review and merges.

Pipeline scripts (vollib, guide, flow, matter, check, wp2) lived only in the session scratchpad and are lost with it.
