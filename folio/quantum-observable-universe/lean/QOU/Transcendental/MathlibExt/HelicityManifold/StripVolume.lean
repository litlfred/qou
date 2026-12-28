import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-!
# The volume of a thin slab in a ball of `ℝ³`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T3 `volume_strip_le`
-/

set_option autoImplicit false
open MeasureTheory Set

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- The part of the ball of radius `R` with first coordinate in `[0, δ]` has volume at most
`δ (2R)²`. -/
theorem volume_strip_le {R δ : ℝ} (hR : 0 ≤ R) (hδ : 0 ≤ δ) :
    volume {u : V3 | ‖u‖ ≤ R ∧ 0 ≤ u 0 ∧ u 0 ≤ δ} ≤ ENNReal.ofReal (δ * (2 * R) ^ 2) := by
  have hp : MeasurePreserving (WithLp.ofLp : V3 → Fin 3 → ℝ) volume volume :=
    PiLp.volume_preserving_ofLp (Fin 3)
  let S : Set (Fin 3 → ℝ) := Icc ![0, -R, -R] ![δ, R, R]
  have hsub : {u : V3 | ‖u‖ ≤ R ∧ 0 ≤ u 0 ∧ u 0 ≤ δ} ⊆ WithLp.ofLp ⁻¹' S := by
    rintro u ⟨h1, h2, h3⟩
    have h4 : ∀ i, |u i| ≤ R := fun i => (PiLp.norm_apply_le u i).trans h1
    refine ⟨fun i => ?_, fun i => ?_⟩ <;> fin_cases i
    exacts [h2, (abs_le.1 (h4 1)).1, (abs_le.1 (h4 2)).1, h3, (abs_le.1 (h4 1)).2,
      (abs_le.1 (h4 2)).2]
  refine (measure_mono hsub).trans ?_
  rw [hp.measure_preimage measurableSet_Icc.nullMeasurableSet, Real.volume_Icc_pi]
  rw [← ENNReal.ofReal_prod_of_nonneg, Fin.prod_univ_three]
  · refine ENNReal.ofReal_le_ofReal (le_of_eq ?_)
    change (δ - 0) * (R - -R) * (R - -R) = _
    ring
  · intro i _
    fin_cases i
    exacts [sub_nonneg.2 hδ, sub_nonneg.2 (by change -R ≤ R; linarith),
      sub_nonneg.2 (by change -R ≤ R; linarith)]

end MathlibExt.HelicityManifold
