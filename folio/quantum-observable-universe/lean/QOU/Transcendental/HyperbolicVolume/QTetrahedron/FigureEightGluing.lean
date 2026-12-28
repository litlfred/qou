import QOU.Transcendental.HyperbolicVolume.QTetrahedron.FigureEightOnlyAtOne
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.VolumeMaxOnlyAtOne
import QOU.Transcendental.HyperbolicVolume.FourVertex.VolIdealTetInfty

set_option autoImplicit false

/-!
# Ideal q-tetrahedra in the figure-eight complement: `figure_eight_only_at_one`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `figure_eight_only_at_one`

-- Ref: [thurston1978] eq. 4.6.1
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume.QTetrahedron
open QOU.Core.QTetrahedronShape

/-- **The ideal q-tetrahedron and the figure-eight knot.** Let `q > 0`. Two ideal q-tetrahedra,
each for `q` or for `q⁻¹` and each with any of its three edge parameters in the first place, can
satisfy the edge equation of the figure-eight gluing exactly when `q = 1`. The volume of the
ideal q-tetrahedron is smaller than that of the regular ideal tetrahedron exactly when `q ≠ 1`. -/
theorem figure_eight_only_at_one {q : ℝ} (hq : 0 < q) :
    ((∃ (q₀ q₁ : ℝ) (j k : Fin 3) (p₀ p₁ : ℂ), (q₀ = q ∨ q₀ = q⁻¹) ∧ (q₁ = q ∨ q₁ = q⁻¹) ∧
        EdgeParam (qShape q₀) j p₀ ∧ EdgeParam (qShape q₁) k p₁ ∧
        p₀ * p₁ * (1 - p₀) * (1 - p₁) = 1) ↔ q = 1) ∧
    (H3.vol (idealTet ![none, some 0, some 1, some (qShape q)])
      < ENNReal.ofReal (blochD ωReg) ↔ q ≠ 1) := by
  constructor
  · constructor
    · rintro ⟨q₀, q₁, j, k, p₀, p₁, h₀, h₁, hp₀, hp₁, e⟩
      exact eq_one_of_glues hq h₀ h₁ hp₀ hp₁ e
    · rintro rfl
      refine ⟨1, 1, 0, 0, qShape 1, qShape 1, Or.inl rfl, Or.inl rfl, rfl, rfl, ?_⟩
      have h := (qShapePair one_pos).quadratic
      simp only [inv_one, map_one] at h
      have h' : qShape 1 * (1 - qShape 1) = 1 := by linear_combination -(1 / 2 : ℂ) * h
      linear_combination (qShape 1 * (1 - qShape 1) + 1) * h'
  · rw [← blochD_qShape_lt_iff hq, vol_idealTet_infty (zero_ne_one : (0 : ℂ) ≠ 1),
      ENNReal.ofReal_lt_ofReal_iff_of_nonneg (abs_nonneg _)]
    simp

end QOU.HyperbolicVolume.QTetrahedron
