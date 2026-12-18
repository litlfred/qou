import QOU.Transcendental.MassTheory.FormCTwoLoopStructure
import QOU.MassTheory.FormCTwoLoopChannelShare
import QOU.MassTheory.EmPerLoopMeasureConditional
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Fin

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `FormCTwoLoopNormalisation`, step 1 of 2: `theta_selected_channel`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopNormalisation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopNormalisation.lean`.

Archimedean step: T3 theta_selected_channel
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace FormCTwoLoopNormalisation

open Real MeasureTheory
open QOU.Archimedean.FormCTwoLoopStructure
open QOU.MassTheory.EmPerLoopMeasureConditional (channelCount channelCount_eq_two)
open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure Factorizes)

/-- The same with the Gaussian total from `twoLoop_plane_factor` (`a₀ = 1/(4π)`): with
`μ₁ = 1/(8π)` the selected channel of the normalised two-loop θ integral is `μ₁² / U`. -/
theorem theta_selected_channel {C : Type*} [Fintype C] [DecidableEq C]
    (hC : (Fintype.card C : ℝ) = channelCount) {t₁ t₂ t₃ : ℝ}
    (h₁ : 0 < t₁ + t₃) (hU : 0 < (t₁ + t₃) * (t₂ + t₃) - t₃ ^ 2)
    (w : (Fin 2 → C) → ℝ) (hloc : ∀ x i c, w (Function.update x i c) = w x)
    (htot : ∑ y, w y = ((1 / (2 * π)) ^ 2 *
        ∫ y : ℝ, ∫ x : ℝ, exp (-((t₁ + t₃) * x ^ 2 + 2 * t₃ * x * y + (t₂ + t₃) * y ^ 2))) ^ 2)
    (x : Fin 2 → C) :
    w x = mu1 ^ 2 * (1 / (t₁ * t₂ + t₁ * t₃ + t₂ * t₃)) := by
  have hU' : 0 < t₁ * t₂ + t₁ * t₃ + t₂ * t₃ := by rw [← theta_symanzik]; exact hU
  rw [twoLoop_plane_factor h₁ hU, theta_symanzik] at htot
  set U := t₁ * t₂ + t₁ * t₃ + t₂ * t₃
  -- rescale the weight by `U` and apply the share theorem with `a₀ = 1/(4π)`.
  have hloc' : ∀ x i c, (fun z => w z * U) (Function.update x i c) = (fun z => w z * U) x := by
    intro x i c; simp only [hloc]
  have htot' : ∑ y, (fun z => w z * U) y = (1 / (4 * π)) ^ 2 := by
    simp only
    rw [← Finset.sum_mul, htot]; field_simp
  have hΦ : (channelCount : ℝ) * mu1 = 1 / (4 * π) := by
    rw [channelCount_eq_two]; unfold mu1; field_simp; ring
  have h := twoLoop_share_eq_mu1_sq hC mu1 (1 / (4 * π)) hΦ (fun z => w z * U) hloc' htot' x
  (try simp only at h)
  field_simp
  linear_combination h

/-! ## Part (2): the Reeb–charge factor separates from the plane Gaussian -/

end FormCTwoLoopNormalisation
end QOU.Archimedean
