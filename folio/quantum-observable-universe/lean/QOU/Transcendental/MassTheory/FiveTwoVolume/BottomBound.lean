import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Transcendental.MathlibExt.CyclicPoch.NormLiTwo
import QOU.Transcendental.MathlibExt.CyclicPoch.UpperAsymp
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# The lower side of the contour

Archimedean step: T3 exists_bottom_bound
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex QOU.MathlibExt _root_.MathlibExt.CyclicPoch ComplexConjugate

/-- For every `δ > 0` the lower side can be placed at a height `-βN` where the integral is at most `C N e^{δN}`: the elementary factors are bounded
there, and the dilogarithm of `e^{-2πβ}` is small. -/
theorem exists_bottom_bound {δ : ℝ} (hδ : 0 < δ) : ∃ β C : ℝ, 0 < β ∧ 0 ≤ C ∧ ∀ N : ℕ, N ≠ 0 →
    ‖∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), lower N (x + ((-(β * N) : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((-(β * N) : ℝ) : ℂ) * I)) - 1)‖ ≤
      C * N * Real.exp (δ * N) := by
  have hπ := Real.pi_gt_three
  -- the radius
  obtain ⟨r, hr0, hr1, hr2⟩ : ∃ r : ℝ, 0 < r ∧ r ≤ 1 / 2 ∧ 2 * r ≤ δ := ⟨min (1 / 2) (δ / 2), by positivity, min_le_left _ _, by
    linarith [min_le_right (1 / 2) (δ / 2)]⟩
  obtain ⟨β, hβ⟩ : ∃ β : ℝ, β = -Real.log r / (2 * Real.pi) := ⟨_, rfl⟩
  have hlr : Real.log r < 0 := Real.log_neg hr0 (by linarith)
  have hβ0 : 0 < β := hβ ▸ div_pos (by linarith) (by positivity)
  have hβr : Real.exp (-(2 * Real.pi * β)) = r := by
    rw [hβ, mul_div_cancel₀ _ (by positivity), neg_neg, Real.exp_log hr0]
  obtain ⟨C, hC, h⟩ := upperLog_asymp hr0.le (by linarith : r < 1) (A := 1 + β) (by positivity)
  refine ⟨β, 2 * Real.exp (3 * (C + 1)), hβ0, by positivity, fun N hN => ?_⟩
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  have hbN : 0 < β * N := by positivity
  have key : ∀ x ∈ Set.uIoc (-(1 / 2) : ℝ) (N - 1 / 2),
      ‖lower N (x + ((-(β * N) : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((-(β * N) : ℝ) : ℂ) * I)) - 1)‖ ≤
        2 * Real.exp (3 * (C + 1)) * Real.exp (δ * N) := fun x hx => by
    rw [Set.uIoc_of_le (by linarith)] at hx
    set z : ℂ := x + ((-(β * N) : ℝ) : ℂ) * I with hz
    have hcz : conj z = x + ((β * N : ℝ) : ℂ) * I := by rw [hz, map_add, map_mul, conj_ofReal, conj_ofReal, conj_I]; push_cast; ring
    -- the dilogarithm part
    have hX : ‖cexp (2 * Real.pi * I / N * conj z)‖ = r := by
      rw [norm_exp, ← hβr, hcz]; congr 1
      rw [show 2 * Real.pi * I / N * (x + ((β * N : ℝ) : ℂ) * I) = ((2 * Real.pi / N : ℝ) : ℂ) * (I * (x + ((β * N : ℝ) : ℂ) * I)) by push_cast; ring,
        re_ofReal_mul, I_mul_re, add_im, ofReal_im, im_ofReal_mul, I_im]
      field_simp; ring
    have hnz : ‖conj z‖ ≤ (1 + β) * N := by
      rw [hcz]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_I, mul_one, norm_real, norm_real, Real.norm_of_nonneg hbN.le, Real.norm_eq_abs]
      have : |x| ≤ N := abs_le.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩
      nlinarith
    have h1 := h N hN (conj z) hX.le hnz
    set X := cexp (2 * Real.pi * I / N * conj z)
    have b2 : ‖cLiTwo X‖ ≤ 2 * r := by
      refine (norm_cLiTwo_le_geom (by rw [hX]; linarith)).trans ?_
      rw [hX, div_le_iff₀ (by linarith)]; nlinarith
    have b1 : ‖log (1 - X)‖ ≤ 1 := by
      have := norm_log_one_add_half_le_self (z := -X) (by rw [norm_neg, hX]; exact hr1)
      rw [norm_neg, ← sub_eq_add_neg, hX] at this; linarith
    have b3 : ‖upperLog N (conj z)‖ ≤ C + 1 + δ / 3 * N := by
      have c1 := norm_le_norm_add_norm_sub' (upperLog N (conj z)) (-(N / (2 * Real.pi * I)) * cLiTwo X + log (1 - X) / 2)
      have c2 := norm_add_le (-(N / (2 * Real.pi * I)) * cLiTwo X) (log (1 - X) / 2)
      have c3 : ‖-(N / (2 * Real.pi * I)) * cLiTwo X‖ ≤ N / (2 * Real.pi) * (2 * r) := by
        rw [norm_mul, norm_neg, norm_div, Complex.norm_natCast, norm_mul, norm_mul, norm_I, RCLike.norm_ofNat, norm_real,
          Real.norm_of_nonneg Real.pi_pos.le, mul_one]
        gcongr
      have c4 : N / (2 * Real.pi) * (2 * r) ≤ δ / 3 * N := by
        rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
        nlinarith [mul_pos hδ (by linarith : (0 : ℝ) < N)]
      have c5 : ‖log (1 - X) / 2‖ ≤ 1 := by rw [norm_div, RCLike.norm_ofNat]; linarith
      have c6 : C / N ≤ C := div_le_self hC hNr
      linarith
    -- the elementary factors
    have b4 : ‖gauss N z * cexp (2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2)) ^ 3‖ ≤ Real.exp (2 * Real.pi * (β * N)) := by
      rw [gauss, ← exp_nat_mul, ← exp_add, norm_exp]
      refine Real.exp_le_exp.2 ?_
      have e : Real.pi * I * z - 2 * Real.pi * I / N * (z * (z + 1) / 2) + ((3 : ℕ) : ℂ) * (2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2)) =
          ((Real.pi / N : ℝ) : ℂ) * (I * (2 * z ^ 2 - (2 * N - 2) * z)) := by push_cast; field_simp; ring
      have e2 : (2 * z ^ 2 - (2 * N - 2) * z).im = -(4 * x * (β * N)) + (2 * N - 2) * (β * N) := by
        rw [hz]; simp [sq]; ring
      rw [e, re_ofReal_mul, I_mul_re, e2, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
      have : x * (β * N) ≤ (N - 1 / 2) * (β * N) := by gcongr; exact hx.2
      nlinarith
    have b5 : Real.exp (2 * Real.pi * (β * N)) / 2 ≤ ‖cexp (2 * Real.pi * I * z) - 1‖ := by
      have c1 : ‖cexp (2 * Real.pi * I * z)‖ = Real.exp (2 * Real.pi * (β * N)) := by
        rw [norm_exp, show 2 * Real.pi * I * z = ((2 * Real.pi : ℝ) : ℂ) * (I * z) by push_cast; ring, re_ofReal_mul, I_mul_re, hz]
        congr 1; simp
      have c2 := norm_sub_norm_le (cexp (2 * Real.pi * I * z)) 1
      rw [c1, norm_one] at c2
      have c3 : (2 : ℝ) ≤ Real.exp (2 * Real.pi * (β * N)) := by
        have d1 : Real.exp (2 * Real.pi * β) = r⁻¹ := by rw [← hβr, ← Real.exp_neg, neg_neg]
        have d2 : (2 : ℝ) ≤ r⁻¹ := by rw [le_inv_comm₀ (by norm_num) hr0]; linarith
        rw [← d1] at d2
        refine d2.trans (Real.exp_le_exp.2 ?_)
        have : β ≤ β * N := le_mul_of_one_le_right hβ0.le hNr
        nlinarith
      linarith
    have b6 : ‖conj (cexp (upperLog N (conj z)))‖ ^ 3 ≤ Real.exp (3 * (C + 1)) * Real.exp (δ * N) := by
      rw [RCLike.norm_conj, norm_exp, ← Real.exp_nat_mul, ← Real.exp_add]
      refine Real.exp_le_exp.2 ?_
      have := (re_le_norm _).trans b3
      push_cast; linarith
    have hp : 0 < Real.exp (2 * Real.pi * (β * N)) := Real.exp_pos _
    rw [lower, mul_pow, ← mul_assoc, norm_div, norm_mul, norm_pow, div_le_iff₀ (by linarith)]
    calc _ ≤ Real.exp (2 * Real.pi * (β * N)) * (Real.exp (3 * (C + 1)) * Real.exp (δ * N)) := by gcongr
      _ = 2 * Real.exp (3 * (C + 1)) * Real.exp (δ * N) * (Real.exp (2 * Real.pi * (β * N)) / 2) := by ring
      _ ≤ _ := by gcongr
  refine (intervalIntegral.norm_integral_le_of_norm_le_const key).trans (le_of_eq ?_)
  rw [show (N : ℝ) - 1 / 2 - -(1 / 2) = N by ring, abs_of_pos (by linarith)]; ring

end QOU.Mass.FiveTwoVolume
