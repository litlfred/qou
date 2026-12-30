---
# qou-m8zb
$schema: bean/1.0.0
title: 'GAP: deprecated aliases + call-site migration for the 10 cellContent / 3 axialDistance copies (cdup follow-up)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-24T19:50:56Z
updated_at: 2026-12-30T17:35:00Z
parent: qou-5vkl
---

Follow-up to `qou-cdup`, opened from PR #5704 (additive tranche). Two halves of
the bean's suggested disposition were **not** done there, deliberately, and this
records why so the next agent does not redo the reasoning.

## What #5704 did do

Added `axialDistance` to `QOU.MathlibExt.YoungDiagramCells` and bridged every
remaining copy. Measured from the tree, the counts in `cdup` were understated:
**ten** reachable `content` copies in the library, not eight, four of them never
recorded anywhere (`QOU.SchurWeyl.cellContent` -- which a `cdup` note claimed does
not exist; `QOU.QBeta.WenzlWeight.content`; `QOU.Hecke.content`;
`QOU.HeckeAlgebra.JonesMarkovWenzl.cellContent`, which hides behind an unused
`Partition` argument). Three `axialDistance` copies, all now bridged, including
`QOU.Hecke.axialDistance`, which was set aside as out of scope on signature
grounds and is not.

## What is left, and why it was not done

**1. `@[deprecated]` aliases.** The `cdup` disposition asks for the existing
names to become deprecated aliases. Not done: attaching `@[deprecated]` to ten
declarations makes every one of their 80+ call sites emit a warning, across eight
files whose dependent cones were not verifiable in that session (restored olean
cache, no CI). A warning is not a break, but landing 80+ of them unverified is
not obviously better than leaving them silent. Wants a session with a real build.

**2. Call-site migration.** `cdup` part 3 measured this at 80+ occurrences across
eight files, several of them `rw` / `simp only` definitional unfolds inside live
sorry-free proofs, and **declined it with the numbers on the table**. That
recommendation still stands as far as the measurement goes -- but note the
measurement predates the four unrecorded copies, so 80+ is itself a floor, not a
total.

**3. The two standalone content-block siblings** (`QOU.BraidsAndKnots.cellContent`
in `y-lambda-recipe-from-partition.lean`, and the `cellContent` in
`jucys-murphy-central-elements-qou.lean`) remain unbridgeable -- nothing can import
them. Draining those needs a content-block sibling promoted to a library module
first, which is a different and larger task than a `rfl` lemma.

## What changed in the argument

`cdup`'s "close the drain half, this is cosmetic" verdict was reached before the
`axialDistance` escalation. The hazard there is not duplicated effort: the
enclosing namespace beats `open`, so a `rw` across two rfl-equal-but-distinct
`axialDistance` constants **fails silently**, printing both sides identically.
That is a correctness hazard rather than tidiness -- but it is now *mitigated by
the bridges*, so it argues for finishing the aliases, not for forcing the
migration.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-27 14:15Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" (unparented qou-5vkl beans, third fifth by id), session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-27 re-measure (thread "Drain stability beans, slice 3 of 5"; no change made)
On origin/main 801f7d798f the canonical module is `HeckeTemperleyLieb/YoungDiagramCells.lean` (namespace `QOU.MathlibExt.YoungDiagramCells`); the bridges live in `QOU/Core/YoungDiagramCellsBridges.lean` (41 rfl/theorem lines: IdentityAArmLeg, JucysMurphy, TableauContent, Hoefsmit, QPartitionCombinatorics, WenzlSchurElement, WenzlWeight, SchurWeyl, Hecke, JonesMarkovWenzl, BraidsAndKnots) and `QOU/Core/HookLengthAndContentCompleteBridges.lean` (OcneanuRankFamily, TypeBCrystal, BraidKnot.axialDistance). The two content-block siblings this bean called unbridgeable now are bridged (`jucys-murphy-central-elements-qou.lean:86`, `y-lambda-recipe-from-partition.lean:124`). New copies of `content = j − i` with no bridge found by grep: `QOU/Core/BianeTransitionMeasure.lean:21`, `QOU/MassTheory/Backing/WedderburnWeightCanonical.lean:40`, `QOU/Nuclear/SymmetryContentIdentities.lean:31` (on ℤ×ℤ), `QOU/Probes/DopplerBranching.lean:29`, `mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge.lean:117`. No copy carries `@[deprecated]` yet. Both remaining halves (aliases, call-site migration) are refactors: they need the owner's OK and a real build. Claim released.

## 2026-12-27 15:10Z owner card: "Deprecate names only"
Owner chose to mark the old names @[deprecated] and leave call sites unchanged; verify with the library sweep on the fresh cache, then a Lean PR. Claimed by thread "Drain stability beans, slice 3 of 5".

## 2026-12-30 Ready PR #21690 (Lean v4.35.0 @[deprecated] aliases) + #21664 rebase note
- Session: `https://claude.ai/code/session_553e3ab2d4054519984f5c6e8f19df5d`
- Authored Ready PR `#21690` (`1459e14594a64436d55d5df91e3aaea46fa92061`, `Closes #21689`, `merge:guard` `9/9 PASS`) on `claude/m8zb-deprecate-cellcontent-copies-2026-12-30` off `origin/main` (`6e5cfaac663`), attaching `Lean v4.35.0` `@[deprecated QOU.MathlibExt.YoungDiagramCells.{content,axialDistance} (since := "2026-12-30")]` attributes to all `20` remaining in-repo duplicate declarations (`17` cell-content + `3` `axialDistance`) across `17` `.lean` files (`0` call-site edits; `8` upstream `MathlibContrib`-migrated modules left untouched).
- Verified on `Lean v4.35.0` (`-j 1`) across `76` library modules + `10` consumers + `14`-bridge co-import harness (`0` errors, `0 sorry`), `16/16` strangler ratchets clean, `lean-best-practices-lint.py --diff` (`critical=0, major=0`), and `KG-UPDATE: PASS`.
- **Rebase note against open PR `#21664` (`claude/meqou-paper-folders-2026-12-29`, `5fc6a431d088`, 5-volume MEQOU paper split):** `14` of `#21690`'s `17` files live under `folio/quantum-observable-universe/lean/` and stay at identical paths in `#21664`. If `#21664` merges before `#21690`, only the `3` standalone content-block sidecar `.lean` files move via pure `git mv`:
  1. `folio/quantum-observable-universe/mass-theory/jucys-murphy-central-elements-qou.lean` -> `folio/meqou-standard-model/mass-archimedean-realisation/jucys-murphy-central-elements-qou.lean`
  2. `folio/quantum-observable-universe/mass-habiro-plancherel/y-lambda-recipe-from-partition.lean` -> `folio/meqou-standard-model/mass-habiro-plancherel/y-lambda-recipe-from-partition.lean`
  3. `folio/quantum-observable-universe/mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge.lean` -> `folio/meqou-standard-model/mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge.lean`

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21690` (`076f62c6bb54`, owner card `2026-12-27 15:10Z` *"Deprecate names only"*): attached Lean `v4.35.0` `@[deprecated QOU.MathlibExt.YoungDiagramCells.{content,axialDistance} (since := "2026-12-30")]` attributes across all 20 remaining in-repo duplicate declarations in 17 `.lean` files with `0` errors across the 76-module + 10-consumer cone.
