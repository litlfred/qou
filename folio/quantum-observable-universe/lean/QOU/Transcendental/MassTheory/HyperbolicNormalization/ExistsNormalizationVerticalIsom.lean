import QOU.Transcendental.MassTheory.HyperbolicNormalization.ExistsNormalizationGeneral

/-!
# `HyperbolicNormalization`, step 6 of 8: `exists_normalization_vertical_isom`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_normalization_vertical_isom
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **WALL-2 — vertical (shared-horizontal) normalization, INVERTIBLE form
(DERIVED, sorry-free).**  As `exists_normalization_vertical`, but also exposing the
`dH`-isometry left inverse `Ψ = (· − b)` of the single horizontal translation
`Φ = (· + b)`, `b = zpt x₂ − x`. -/
theorem exists_normalization_vertical_isom {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH)
    (h0 : x 0 = y 0) (h1 : x 1 = y 1) :
    ∃ (Φ Ψ : E → E), ∃ (_ : IsDHIsometry Φ) (_ : IsDHIsometry Ψ),
      Function.LeftInverse Ψ Φ ∧ Φ x ∈ zAxis ∧ Φ y ∈ zAxis := by
  refine ⟨(fun p => p + (zpt (x 2) - x)), (fun p => p + (-(zpt (x 2) - x))),
    horizTranslationIsom (zAxisShift_height x),
    horizTranslationIsom (horiz_neg (zAxisShift_height x)),
    (fun p => by simp only [add_neg_cancel_right]), ?_, ?_⟩
  · -- `Φ x = x + (zpt x₂ − x) = (0,0,x₂)`
    refine ⟨?_, ?_, ?_⟩
    · show (x + (zpt (x 2) - x)) 0 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord0]; ring
    · show (x + (zpt (x 2) - x)) 1 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord1]; ring
    · show 0 < (x + (zpt (x 2) - x)) 2
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_height]
      have h : x 2 + (x 2 - x 2) = x 2 := by ring
      rw [h]; exact hx
  · -- `Φ y = y + (zpt x₂ − x) = (0,0,y₂)`, using the shared horizontal part
    refine ⟨?_, ?_, ?_⟩
    · show (y + (zpt (x 2) - x)) 0 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord0]
      rw [← h0]; ring
    · show (y + (zpt (x 2) - x)) 1 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord1]
      rw [← h1]; ring
    · show 0 < (y + (zpt (x 2) - x)) 2
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_height]
      have h : y 2 + (x 2 - x 2) = y 2 := by ring
      rw [h]; exact hy

end QOU.Archimedean
