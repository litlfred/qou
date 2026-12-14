import QOU.Transcendental.MassTheory.SegmentCollisionDatum.SegEnergyReflect
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

/-!
# `SegmentCollisionDatum`, step 3 of 7: `segEnergy_neg_d`

Split from `QOU.Transcendental.MassTheory.SegmentCollisionDatum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 segEnergy_neg_d
-/

set_option autoImplicit false

namespace QOU.MassTheory.SegmentCollision

section PartC
open Real

/-- **The local O'Hara term is blind to over/under**: `E(−d) = E(d)`. -/
theorem segEnergy_neg_d (d θ ℓ : ℝ) : segEnergy (-d) θ ℓ = segEnergy d θ ℓ := by
  /- Swapping which segment passes over (`d ↦ −d`) leaves the kernel unchanged. -/
  have segKernel_neg_d (d θ s t : ℝ) : segKernel (-d) θ s t = segKernel d θ s t := by
    simp only [segKernel, neg_sq]
  simp only [segEnergy, segKernel_neg_d]

end PartC

end QOU.MassTheory.SegmentCollision
