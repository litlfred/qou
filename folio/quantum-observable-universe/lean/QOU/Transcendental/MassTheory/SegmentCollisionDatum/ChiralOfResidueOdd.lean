import QOU.Transcendental.MassTheory.SegmentCollisionDatum.MirrorSymmetricIffResidueEven
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

/-!
# `SegmentCollisionDatum`, step 7 of 7: `chiral_of_residue_odd`

Split from `QOU.Transcendental.MassTheory.SegmentCollisionDatum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chiral_of_residue_odd
-/

set_option autoImplicit false

namespace QOU.MassTheory.SegmentCollision

section PartG
open Real QOU.Brings.UTContactChirality

/-- **A residue-sensitive energy is chiral**: Part D's achirality hypothesis fails. -/
theorem chiral_of_residue_odd (E : ℝ → ℚ → ℝ) (hcov : ∀ θ ℓ, E (π - θ) ℓ = E θ (-ℓ))
    (ℓ : ℚ) (θ₀ : ℝ) (hodd : E θ₀ (-ℓ) ≠ E θ₀ ℓ) : ¬ ∀ θ, E (π - θ) ℓ = E θ ℓ := by
  intro h
  exact hodd ((mirror_symmetric_iff_residue_even E hcov ℓ).1 h θ₀)

end PartG



end QOU.MassTheory.SegmentCollision
