---
# qou-c69j
$schema: bean/1.0.0
title: 'Lean validation write-back: check the remaining 951 not_checked blocks'
status: in-progress
type: task
created_at: 2026-12-22T11:07:41Z
updated_at: 2026-12-27T15:30:00Z
parent: qou-5vkl
---

Filed 2026-12-22 from work item `qou-fjpw` sub-item (a), using the text its audit left ready to file (`docs/audits/2026-12-07-structural-cleanup-fjpw.md`, "Ready-to-file bean").

After a fresh `lake build QOU QOUBlocks` (or a reseeded lake-cache branch built from current `main`), run `python3 scripts/lean-validation-sync.py --write` and commit the `.ts` changes. Also wire the tool into the post-merge QA run so the field cannot drift again, and triage the 46 refs the declaration index cannot resolve (appendix of that audit) with `scripts/lean-ref-check.py --list block`.

## Done when
`not_checked` counts only blocks whose Lean has `sorryAx`, and each unresolvable ref is repointed or listed for the owner.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PR #17409: 31 blocks and one glossary entry repointed, checker indexes `foo.{u}` and `alias`. Four glossary entries still name modules absent from main (CyclotomicPrincipalPart, SortingColorEnergyGap, TruncatedAction, DequantisedAction). Remainder: a current Lean build and `scripts/lean-validation-sync.py --write`.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PR #17409 merged (b8c4dc88b1d).

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 15:30Z released (thread "Drain stability beans, slice 2 of 5")
Blocked here: lean-validation-sync.py needs oleans built from current main. The cache branch lake-cache/qou-v4-24-0 is still 7c61a1b (2026-11-21), five weeks behind, and this container has no Lean toolchain and 4 cores, so a rebuild is not practical in a drain slice. Needs a cache reseed from current main first (lean-cache-manager lane), then `--write`. Claim released.

## 2026-12-27 15:30Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" on the coordinator's assignment; waits on lake-cache-refresh run 52125081979. Session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.
