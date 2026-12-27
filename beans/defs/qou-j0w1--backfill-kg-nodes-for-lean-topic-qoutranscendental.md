---
# qou-j0w1
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Transcendental (392 modules)
status: todo
type: task
created_at: 2026-11-28T20:58:26Z
updated_at: 2026-12-22T21:15:27Z
parent: qou-qm2d
targets:
    - 'prop:five-two-volume-constant'
    - 'lem:five-two-shape-bounds'
    - 'lem:five-two-angles-exceed-two-ninths-pi'
    - 'prop:figure-eight-volume-below-five-two'
    - 'lem:rogers-dilogarithm-reflection'
    - 'thm:rogers-abel-five-term'
    - 'prop:five-two-branch-data-reflection-sum'
---

Library modules in topic `QOU.Transcendental` with no block in the paper: 392 need a block, 11 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Transcendental`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-05 batch 1 (thread "Backfill the KG for Transcendental modules")
- Re-measured: 917 need a block, 54 covered (the topic grew from 392).
- PR https://github.com/litlfred/qou/pull/11793: six blocks for the figure-eight volume cluster (FigureEightVolume, ...Saddle, ...Squeeze, FigureEightTriangulation, FigureEightComplexVolume, FigureEightQuarticCoefficient); FigureEightKashaevHabiroReading marked internal (alias module). Now 910 need a block.
- Process per batch: read Lean, write block, gen-block-jsonld, run-validate, qa-sweep, then a blind round-trip QA by a separate agent (batch 1: 12 defects found and fixed).
- Known false positive: term-linking wants "ideal" (ideal tetrahedron) linked to the ring-ideal glossary entry.
- Left for later: FigureEightDeformedMeridianWindingReal (its generic parent BraidKnotOctonion.FigureEightDeformedMeridianWinding also needs a block, in another topic).

## 2026-12-05 batch 2
PR 11793 (same branch), commit f208a7991. Blocks: prop:five-two-volume-constant, lem:five-two-shape-bounds, lem:five-two-angles-exceed-two-ninths-pi, prop:figure-eight-volume-below-five-two. FiveTwoAngleSum triaged internal. Coverage for QOU.Transcendental is now 64 covered / 905 needs-block / 2 internal. Blind QA found no math errors, and its 11 wording fixes are applied. Deferred: the Clausen, ClausenValueBounds, WhiteheadSaddleClausen and BlochWigner* modules, until tnz8 PRs 11689 and 11655 land, because they move those modules to Core. Next: FiveTwoNinthPower is covered; remaining 5₂ modules are MathlibExt.FiveTwo* and Nuclear.FiveTwo* (check S-MX PR 11666 renames first).

## 2026-12-05 batch 3
PR 11990. Blocks: lem:rogers-dilogarithm-reflection, thm:rogers-abel-five-term, prop:five-two-branch-data-reflection-sum. Ledger regenerated (main's had drifted); internal dispositions for FigureEightKashaevHabiroReading and FiveTwoAngleSum re-applied, since a changed file hash had dropped them. Coverage 75 / 1029 / 3. Next: the Ohtsuki 5₂ chain (Nuclear.FiveTwo*, MassTheory.FiveTwo*); note that other modules in the topic are being moved by tnz PRs.

## 2026-12-05 batches 4-7 (merged)
- 11996 Ohtsuki 5_2 growth rate (conditional on OhtsukiAsymptotic + FiveTwoTriangulation; no claim the 5_2 volume conjecture is proved)
- 11997 unit-circle root structure of the deformed 5_2 cubic (proved)
- 12000 saddle-pair collision at arccos c* (proved)
- 12001 level-seven log correction sums to -pi^2 (proved)
- Finding: FiveTwoLevelSevenBridge.lean / FiveTwoLevelSevenAssembly.lean headers say the 5_2 sum rule is both open and proved, and carry working-log phrases; stale text, not edited.
- Remaining 5_2 chain: Envelope{Assembly,Instance,Sum,Wiring}, ExtendIdentification, FlattenedPentagon, RootLabelling, Transport, ReflectionDischarged, BranchPinned{,B}, CurveDeriv, DeformedSaddleBranch, StepALogAlgebra, SumRuleIntegrandReal, DiscriminantReal, Horn/Inner*.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T17:04Z thread "Drain the exposition backlog lane"

Claimed by thread "Drain the exposition backlog lane" (issue comments and drafts there). Wording goes to the owner on a card before any pull request.

## 2026-12-22T17:13Z thread "Drain the exposition backlog lane"

## 2026-12-22 drafts ready, waiting for the owner
Drafts are in /mnt/project-files/exposition-lane/intro-wording/ (`intro-wording.patch` against main 893b683db6, `intro-wording.md` before/after list, `draft-blocks.md`). One card in thread "Drain the exposition backlog lane" asks about both this bean and its pair (qou-wwb2 wording, qou-j0w1 three blocks). Q5 with the draft applied: 1 hit left, a person's name (Kashaev) in finite-fields-intro. No pull request before the answer.

## 2026-12-22T18:49Z thread "Drain the exposition backlog lane"

2026-12-22 18:50Z: PR #17493 is open, draft, with the three blocks. Two independent agreement reads, the second passes all three on both criteria and is recorded in `test/attestations`. Graph nodes generated; KG check, preflight and result completeness pass at 568d7bef7c; ratchet comparison running. The merge waits for an owner card.

## 2026-12-22T21:15Z thread "Drain the exposition backlog lane"

PR #17493 merged 2026-12-22 21:11Z (owner card tap "Merge both", 20:13Z): the three dilogarithm blocks are in. Issue #17479 is closed. Released to todo, since the backfill goes on. `scripts/lean-kg-coverage.py --topic QOU.Transcendental` now lists 6,662 modules, because the topic was split into one module per theorem; count results through the chain roots, not modules, when choosing the next batch. The stale 5₂ headers noted on 2026-12-05 are corrected on branch `claude/text-slips` (qou-3fb8), which waits for an owner card.
