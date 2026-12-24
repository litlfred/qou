---
# qou-wv8g
$schema: bean/1.0.0
title: 'Salvage review: 12 Lean modules exist only on 7 unlanded branches'
status: completed
type: task
tags:
    - reorg-2026-10-04
    - orphan-census
    - needs-owner
created_at: 2026-10-04T15:31:24Z
updated_at: 2026-12-22T15:09:51Z
parent: qou-trd0
---

Sample of the 60 newest unlanded branches: 27 carry content not on main. Branch-only modules include ModularDoubleLocusSeparation, TLCarrierBridge, BondCutSymmetryFibreTower(+Bound), CyclotomicEvaluationRingHom, SingleCrossingChainFactorizes and six Casimir/Wenzl files on p-neq-np-gaps-n8dxxl. All use pre-move content/ paths. Full census: 461 branches marked salvage-review; none may be deleted.

Found by the orphaned-content census 2026-10-04 (inventory: 3,383 rows). Report only: no math or physics content is to be changed; this item links, builds or places existing content.

## 2026-10-12 — one of the twelve landed: CyclotomicEvaluationRingHom

Salvaged from `claude/habiro-cyclotomic-binding-2026-09-12` (PR #7225, never
merged) onto `folio/quantum-observable-universe/lean/QOU/Habiro/`, within this
bean's own scope — *"this item links, builds or places existing content"*. No
mathematics was changed.

**Verified rather than assumed**, because the olean cache is a month-old
snapshot and both of this file's QOU dependencies were stale against it
(`QOU.Common.CyclotomicValueTruncates` and `QOU.Habiro.CyclotomicEvaluation`:
oleans 2026-08-30, sources 2026-09-27). The whole three-module cone was rebuilt
**from today's source** with `lean -DautoImplicit=false -s 65536`, exit 0; all
**21** declarations print `[propext, Classical.choice, Quot.sound]`, no
`sorryAx`; `check-sidecars.sh` reports the file §7c-clean ("no ℝ, generic OK").

Two salvage notes for whoever takes the other eleven:

1. **Repathing the file is not the whole job.** This one's docstring cited
   `QOU.Habiro.CyclotomicEvaluationAtSubstrate`, which has never existed — and
   could not, since §4 of the same file proves there is nothing at the substrate
   pin to instantiate. Check a branch-only module's *internal* references, not
   just its path.
2. **`lean`-direct against the restored cache would have been a false green
   here.** The deps were stale by a month; only the from-source rebuild of the
   cone is evidence about `main`.

Bean stays `todo`: eleven modules remain, and the census decision is tagged
`needs-owner`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: needs-owner. Verdict: open; tagged needs-owner. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — closed: all twelve modules are on main (thread "Drain the stability backlog chores")

Re-measured on origin/main 25651c4f38. Each of the twelve branch-only modules this item named now has a file on main (the six Casimir/Wenzl files from p-neq-np-gaps-n8dxxl landed under HeckeTemperleyLieb/ and BraidKnotOctonion/):

- `CyclotomicEvaluationRingHom`: `folio/quantum-observable-universe/lean/QCalculus/CyclotomicEvaluationRingHom.lean`
- `ModularDoubleLocusSeparation`: `folio/quantum-observable-universe/lean/QOU/Nuclear/ModularDoubleLocusSeparation.lean`
- `TLCarrierBridge`: `folio/quantum-observable-universe/lean/BraidKnotOctonion/TLCarrierBridge.lean`
- `BondCutSymmetryFibreTower`: `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/BondCutSymmetryFibreTower.lean`
- `BondCutSymmetryFibreTowerBound`: `folio/quantum-observable-universe/lean/QOU/Core/BondCutSymmetryFibreTowerBound.lean`
- `SingleCrossingChainFactorizes`: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/SingleCrossingChainFactorizes.lean`
- `CasimirBlockValue`: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/CasimirBlockValue.lean`
- `TauDualBasis`: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/TauDualBasis.lean`
- `CasimirBasisIndependence`: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/CasimirBasisIndependence.lean`
- `CasimirBlockScalar`: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/CasimirBlockScalar.lean`
- `CasimirTransport`: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/CasimirTransport.lean`
- `WenzlCandidateNormalisation`: `folio/quantum-observable-universe/lean/BraidKnotOctonion/WenzlCandidateNormalisation.lean`

The item's scope was "links, builds or places existing content"; that is done. The wider census of 461 salvage-review branches stays with its own item; no branch was deleted.
