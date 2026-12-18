---
thread: Strangle hyperbolic volume modules
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMJFUZX46Zy8Loyej51ox9kg
state: review_ready
updated: 2026-12-11T14:40Z
---
# Strangle hyperbolic volume modules

## Goal and state
Bean qou-tnz6 (milestone qou-tnz0): move the algebra of the hyperbolic-volume family out of QOU/Transcendental and leave each module with one archimedean step. The family's T3 step, D(z) = the chimney's hyperbolic measure, is tagged in MassTheory/IdealTetVolumeChimneyBridge. Batch 1 (#11530) and batch 2 (#11615) are merged. The Core files are IdealTetrahedronShapeCycle, HorizontalTranslationGroup and UnitSphereInversion. The Bloch-group descent was later covered by the one-step-per-module split (#12834) and QOU.Core.BlochGroupComplexPentagon. Batch 3 is open.

## Open PRs and branches
- qou#13442 Hyperbolic volume strangler batch 3: trefoil shape algebra and H³ action out of Transcendental — open, gates clean
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-hyperbolic-volume-tnz6-b3 && git pull
- Batches 1 and 2 are merged (#11530, #11615). Their branches need no action.

## Next derivation step
The family's remaining algebraic debt is small and spread out: about 110 across 49 modules, 1–3 each, measured Dec 11. Next candidates are ManifoldVolumeBridge (rotateAt lemmas would need a Core triangulation structure) and HyperbolicNormalization (coordinate algebra of the inversion). Check the open strangler PRs' file lists first, because other siblings own FloorRemainder/PretzelRemainder, BlochWignerFiveTermInstance and HyperbolicMetric.

## Waiting on Carl (cards and taps)
- None from this thread.

## Beans
- qou-tnz6 hyperbolic volume / Bloch–Wigner family — in progress (3 batches)

## Notes for the next session
Memory note: hyperbolic-volume-strangler-tnz6.md. Core must be CommRing (a [Field] or field_simp in Core is a base-ring crossing). Use `(x := x)` / `(R := ℝ)` at ℝ use sites of implicit-R Core lemmas. Main's per-theorem baseline is stale (6814 vs 5612), so lower only your own entries. Build cones from source when main has moved, because stale oleans give false errors. No empirical values, no fitting.
