---
# qou-m8zb
$schema: bean/1.0.0
title: 'GAP: deprecated aliases + call-site migration for the 10 cellContent / 3 axialDistance copies (cdup follow-up)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-24T19:50:56Z
updated_at: 2026-12-27T15:10:00Z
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
