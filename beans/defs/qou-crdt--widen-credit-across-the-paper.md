---
# qou-crdt
$schema: bean/1.0.0
title: 'Widen credit across the paper: 40 names and notes (PR 21555)'
status: in-progress
type: task
priority: normal
tags:
    - exposition
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-29T16:40:00Z
---

Thread "Widen credit across the paper". PR: https://github.com/litlfred/qou/pull/21555 (branch claude/widen-credits-2026-12-29, head 428a93f12cf4).

## Done
- [x] 32 credits (owner cards 2026-12-29 15:59Z and 16:00Z) and 8 more (card 16:30Z, "Add all eight"), with 50 references. Notes only; no mathematical statement changes.
- [x] KG check, bibliography check and paper preflight pass at 428a93f12cf4.

## Waiting on
- [ ] The merge steward merges PR 21555. #21542 and #21546 edit other paragraphs of the axiom notes page.

## Next step
If GitHub reports a conflict, merge main into the branch, regenerate `references.bib` (`bun run scripts/check-references-bib.ts --write`) and the block nodes (`scripts/kg-update-check.sh`), and push. Close this bean when the PR merges.

## Not done
- Lean comments were not searched for missing credits.
- Walter Elsasser and Bibha Chowdhuri were offered and not chosen.
