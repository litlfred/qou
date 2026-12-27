---
# qou-bxeb
$schema: bean/1.0.0
title: 'Issue #8902: Knot theory from PL topology in Lean: Reidemeister, Alexander, Markov without citation'
status: in-progress
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/8902 (no bean was named in it).
Merged PRs that reference it: #10061, #10314, #8906, #8913, #8920, #8938, #8941, #8943, #8944, #8946, #8962, #9052, #9067, #9071, #9084.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner decision, 2026-11-21 (decision card in the Whitehead/coloured-Jones thread): build the knot-theory infrastructure in Lean, down to piecewise-linear topology, so that **no** topological theorem stays cited. This goes past what `QOU/MathlibExt/MarkovMoves.lean` covers. That file proves only the algebraic descent of an invariant to Markov classes, and its docstring states that Markov's theorem is cited.

Mathlib has no braid groups (the repo supplies `MathlibExt/BraidGroup.lean`), and no links, diagrams, isotopy or PL topology.

## Proposed stages (each its own PR)

1. **Polygonal links.** Closed polygonal curves in ℝ³ (finite vertex lists, embedded, pairwise disjoint). Equivalence by Reidemeister's Δ-moves across triangles disjoint from the rest of the link. This is the classical combinatorial definition (Reidemeister 1932; Burde–Zieschang Ch. 1).
2. **Δ-moves vs ambient PL isotopy.** Prove that Δ-equivalence coincides with ambient PL isotopy, so the definition in stage 1 is not just a convention. This is the hardest foundational stage.
3. **Regular projections.** Every polygonal link is Δ-equivalent to one with a regular projection (general position).
4. **Diagrams.** Planar diagram codes; the diagram of a regular projection; the R1, R2 and R3 moves.
5. **Reidemeister's theorem.** Polygonal links are Δ-equivalent if and only if their diagrams are related by R-moves.
6. **Alexander's theorem** (Vogel / Yamada) and **Markov's theorem** (Traczyk's combinatorial proof).
7. *

[... truncated; see the issue]

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. Done: stage 1 (#8906), Delta => PL isotopy (#8920), stage 3 regular projections (#9052), PL general-position groundwork (#10061, #10314), C1 isotopy => Delta and Moise-Bing as a named gap (#9071), converse groundwork (#9067, #9084). Open: PL isotopy => Delta converse, Moise-Bing, finiteness/transversality of double points, stage 4-5 diagrams and Reidemeister, stage 6 Alexander and Markov.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

_2026-12-24T00:34:21Z_ — Claimed by aq30b — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Claimed by thread 'Drain the open-conjectures backlog lane'. Re-measured on main 2026-12-24: stage 6 is DONE. Alexander's theorem: QOU/BraidsAndKnots/Braiding/WordAlexander.lean `exists_closureLink` (every polygonal link is Δ-equivalent to the closure of a braid word) and GenBraid/LinkTypes.lean `alexanderTheorem_linkTypes`; Markov's theorem: GenBraid/PathFinal.lean `GeomBraid.markov` and BraidKnotOctonion/Topology/PL/Markov/Geometric.lean `closedBraidEquiv_iff_deltaEquiv`. New (local branch bxeb, standard axioms, owner card pending): QOU/BraidsAndKnots/GenBraid/ReidemeisterOfDelta.lean `reidemeisterEquiv_of_deltaEquiv` — Δ-equivalent links have Reidemeister equivalent closure-code diagrams (stage 5, space to diagrams, in PLDiagram.ReidemeisterEquiv, where chains may pass through non-planar codes). Still open: (1) PL ambient isotopy => Δ-equivalence (stage 2 converse); (2) Moise–Bing (named gap PLMoiseGap.MoiseBing); (3) that the chains of Reidemeister moves stay planar and that closure codes are planar; (4) the converse of Reidemeister's theorem (planar Reidemeister equivalent diagrams come from Δ-equivalent links). See MathlibExt/LinkDiagramPlanar.lean 'What this file does not do'.

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 15:30Z released (thread "Drain stability beans, slice 2 of 5")
Not worked: remaining stages (PL isotopy converse via Moise-Bing, Reidemeister theorem, Markov theorem) are long Lean programmes; stage 6 Alexander is done per the 12-24 note. Claim released.

## 2026-12-27 15:00Z re-measure (thread "Drain stability beans, slice 2 of 5")
GenBraid/ReidemeisterOfDelta.lean is now on main (stage 5, space to diagrams). Open items unchanged: (1) PL isotopy => Delta, (2) Moise-Bing, (3) planarity of the R-move chains and closure codes, (4) converse of Reidemeister. Each is a multi-session Lean programme; not started here (no Lean toolchain in this container).

## 2026-12-27 17:05Z claimed (thread "Drain stability beans, slice 2 of 5", coordinator ask): first stage, PL ambient isotopy => Delta-equivalence.

## 2026-12-27 18:05Z progress (thread "Drain stability beans, slice 2 of 5")
Stage "PL isotopy => Delta" started. Plan in docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md (5 steps: edge track PL; critical times of the cell arrangement; open strips via deltaEquiv_of_preconnected; gluing at critical times by dropping merged vertices; assembly). Step 1 done: BraidKnotOctonion/PLEdgeTrack.lean (IsPL.edgeTrack, IsPL.edgeSlice), sorry-free, PR #20817. Next: step 2, the finite line-arrangement lemma. Claim kept.

## 2026-12-27 18:40Z step 2a (thread "Drain stability beans, slice 2 of 5")
BraidKnotOctonion/PLCrossTimes.lean: crossTimes, lt_iff_of_avoid, ne_of_avoid (lines keep their order between crossing times), sorry-free, PR #20817 (2986ab28ab). Next, step 2b: extract the bend lines u t + v s = r from the halfspaces of the IsPL pieces of the edge track (non-vertical: m = -u/v, c = r/v; vertical ones add critical times), and show the slice is affine between consecutive lines on a strip.

## 2026-12-27 18:50Z step 2b (thread "Drain stability beans, slice 2 of 5")
BraidKnotOctonion/PLBendLines.lean: IsPL.exists_bendLines (finitely many bend lines; f affine on each open slice segment no bend point crosses), sorry-free, PR #20817 (211b6257de). Step 2 done modulo vertical lines adding critical times (trivial). Next: step 3, open strips via deltaEquiv_of_preconnected; needs the slice polygon to realise H_t(L) (continuity of track at the bend points).

## 2026-12-27 19:20Z step 3a
QOU/Transcendental/BraidKnotOctonion/PLSliceSegment.lean: IsPL.exists_bendLines_segment, sorry-free (PR #20817, 1682f8a4ca). Next 3b: refined vertex lists realise H_t L on each strip; see plan doc progress section.

## 2026-12-27 20:05Z step 3b
PLImageStraight.lean (image link under injective edge-straight map) and PLStripDeltaEquiv.lean (deltaEquiv_imageStraight_of_preconnected), sorry-free, PR #20817 (7464faf203). Left in step 3: instantiate W (refined vertex lists from 2a/2b), g = H_t, edge condition from 3a, on a strip.

## 2026-12-27 20:40Z step 3c
BraidKnotOctonion/PLRefine.lean: refinement words keep simplicity and carrier; refineFn continuous in the parameter (PR #20817, a5ee4071c7). Next 3d: instantiate on a strip from the isotopy.

## 2026-12-27 21:05Z steps 3c-3d(ii)
PLRefine.lean, PLSubsegmentImage.lean, PLRefineStraight.lean, all sorry-free (PR #20817, up to 7615f28ca1). Next 3d(iii): sorted cut list on a strip, then the strip assembly; see plan doc.

## 2026-12-27 23:05Z step 3d(iii)
BraidKnotOctonion/PLSortedCuts.lean sorry-free (PR #20817, 1f55be6e07). Next 3e: word from cut lists (validity: openSegment from strict order; straightness from 3a+3d(i)) and the strip assembly.
