import QOU.Transcendental.MassTheory.SegmentCollisionDatum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

/-!
# `SegmentCollisionDatum`, step 2 of 7: `segEnergy_reflect`

Split from `QOU.Transcendental.MassTheory.SegmentCollisionDatum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 segEnergy_reflect
-/

set_option autoImplicit false

namespace QOU.MassTheory.SegmentCollision

section PartC
open Real

/-- **The local O'Hara term is chirality-blind**: `E(π − θ) = E(θ)`. -/
theorem segEnergy_reflect (d θ ℓ : ℝ) : segEnergy d (π - θ) ℓ = segEnergy d θ ℓ := by
  /- Reversing one segment is the reflection `t ↦ −t`. -/
  have segKernel_reflect (d θ s t : ℝ) :
      segKernel d (π - θ) s t = segKernel d θ s (-t) := by
    simp only [segKernel, Real.cos_pi_sub]
    ring_nf
  unfold segEnergy
  congr 1
  funext s
  simp_rw [segKernel_reflect]
  rw [intervalIntegral.integral_comp_neg (fun t => segKernel d θ s t), neg_neg]

end PartC

end QOU.MassTheory.SegmentCollision
