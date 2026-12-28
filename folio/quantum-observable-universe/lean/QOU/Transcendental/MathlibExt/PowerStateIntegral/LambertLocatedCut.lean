import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut

/-!
# The two Lambert series are located cuts

One step of `PowerStateIntegral.lean`.

The series `L₁` and `L₂` converge with the rate `|q|ᴺ`.

Archimedean step: T3 lambert_convergesTo
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.Core.CutLimit in
/-- The two Lambert series are pairs of located cuts, with the rate `|q|ᴺ`. -/
theorem lambert_convergesTo {q : ℂ} (hq : ‖q‖ < 1) :
    (ConvergesTo (fun N => (lamOne q N).re) (lamOneInf q).re ∧
      ConvergesTo (fun N => (lamOne q N).im) (lamOneInf q).im) ∧
    (ConvergesTo (fun N => (lamTwo q N).re) (lamTwoInf q).re ∧
      ConvergesTo (fun N => (lamTwo q N).im) (lamTwoInf q).im) := by
  have q0 := norm_nonneg q
  have h1 : 0 < 1 - ‖q‖ := sub_pos.2 hq
  have low : ∀ j : ℕ, 1 - ‖q‖ ≤ ‖1 - q ^ (j + 1)‖ := fun j => by
    have h2 : ‖q ^ (j + 1)‖ ≤ ‖q‖ := by
      rw [norm_pow]; exact pow_le_of_le_one q0 hq.le j.succ_ne_zero
    have h3 := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
    rw [norm_one] at h3
    linarith
  have bd : ∀ k j : ℕ, ‖q ^ (j + 1) / (1 - q ^ (j + 1)) ^ k‖ ≤ ‖q‖ / (1 - ‖q‖) ^ k * ‖q‖ ^ j := fun k j => by
    rw [norm_div, norm_pow, norm_pow, div_mul_eq_mul_div, ← pow_succ']
    exact div_le_div_of_nonneg_left (by positivity) (by positivity) (pow_le_pow_left₀ h1.le (low j) k)
  have A := QOU.Transcendental.ComplexGeometricMajorantLocatedCut.convergesTo_re_im_tsum_of_geometric_majorant
    q0 hq (bd 1)
  have B := QOU.Transcendental.ComplexGeometricMajorantLocatedCut.convergesTo_re_im_tsum_of_geometric_majorant
    q0 hq (bd 2)
  simp only [pow_one] at A
  exact ⟨⟨A.1, A.2.1⟩, B.1, B.2.1⟩

end Complex.Faddeev
