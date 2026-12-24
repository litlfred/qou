import QOU.Transcendental.MassTheory.SegmentCollisionDatum.ΘstarEqPiDivTwoOfAchiral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

/-!
# `SegmentCollisionDatum`, step 6 of 7: `mirror_symmetric_iff_residue_even`

Split from `QOU.Transcendental.MassTheory.SegmentCollisionDatum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mirror_symmetric_iff_residue_even
-/

set_option autoImplicit false

namespace QOU.MassTheory.SegmentCollision

section PartG
open Real QOU.Brings.UTContactChirality

/-- **Reflection symmetry at a residue is residue-evenness**, for a covariant energy. -/
theorem mirror_symmetric_iff_residue_even (E : ℝ → ℚ → ℝ)
    (hcov : ∀ θ ℓ, E (π - θ) ℓ = E θ (-ℓ)) (ℓ : ℚ) :
    (∀ θ, E (π - θ) ℓ = E θ ℓ) ↔ (∀ θ, E θ (-ℓ) = E θ ℓ) := by
  constructor
  · intro h θ; rw [← hcov]; exact h θ
  · intro h θ; rw [hcov]; exact h θ

end PartG

end QOU.MassTheory.SegmentCollision
