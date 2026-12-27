import QOU.Core.SlTwoThreeFrames
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField

/-!
# The 2-forms between three frames

For a frame field `s` and the linear frames `L = s u⁻¹`, `L' = s v⁻¹` at two ideal points, the difference of the 2-forms that compare `s` with
`L` and with `L'` is the 2-form between `L` and `L'` and a term `tr(u⁻¹du ∧ v⁻¹dv)`. All frames have the base point `p`, so `u` and `v` are
rotations. This moves the integral of the density of `s` from the tetrahedra of an ideal triangulation to their faces.

Archimedean step: T3 mixedField_three
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.QuaternionPoincare (SL2C)
open QOU.Core.SlTwoForm QOU.Core.SlTwoEntries QOU.Core.MobiusDivisionRing

/-- **The 2-forms between three frames** `s`, `s u⁻¹` and `s v⁻¹`. -/
theorem mixedField_three {s u v : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hs : ∀ i j, ContDiffAt ℝ 2 (fun q => s q i j) p)
    (hu : ∀ i j, ContDiffAt ℝ 2 (fun q => u q i j) p) (hv : ∀ i j, ContDiffAt ℝ 2 (fun q => v q i j) p) :
    mixedField s u p - mixedField s v p + mixedField (fun q => s q * (u q)⁻¹) (fun q => v q * (u q)⁻¹) p = -mixedField u v p := by
  have h : ∀ i j, mixed s u i j p - mixed s v i j p + mixed (fun q => s q * (u q)⁻¹) (fun q => v q * (u q)⁻¹) i j p = -mixed u v i j p :=
    fun i j => by
    simp only [mixed, logDeriv_mul_inv hs hu, logDeriv_mul_inv hv hu,
      tr_conj (show u p 1 1 * u p 0 0 - -(u p 0 1) * -(u p 1 0) = 1 by linear_combination sl_det (u p))]
    exact tr_three _ _ _ _ _ _
  funext i
  fin_cases i
  exacts [h 1 2, h 2 0, h 0 1]

end QOU.HyperbolicVolume.Neumann
