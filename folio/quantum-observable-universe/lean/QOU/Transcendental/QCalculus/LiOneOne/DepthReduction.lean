/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.QCalculus.LiOneOne
import QOU.Transcendental.QCalculus.LiOneOne.LogDiv
import QOU.Transcendental.QCalculus.LiOneOne.DilogSlope
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtZero

/-!
# Depth reduction of `Li_{1,1}` for complex arguments

For `‖y‖ < 1` and `‖x y‖ < 1`, with the principal branch `cLiTwoExt` of the dilogarithm on
`ℂ ∖ [1, ∞)`,

  `Li_{1,1}(x, y) = Li₂(y (x - 1) / (1 - y)) - Li₂(y / (y - 1)) - Li₂(x y)`.

Both sides vanish at `y = 0` and have the derivative `-log (1 - x y) / (1 - y)` in `y`. The first two
arguments can lie outside the unit disc, but never on the cut: `1 -` argument is
`(1 - x y) / (1 - y)` and `1 / (1 - y)`, quotients of numbers with positive real part.
The formal version over any commutative `ℚ`-algebra is `MathlibExt.Polylog.LiOneOne_eq`.

-- Ref: [gangl2016-weight4] §1.1, §3.1

Archimedean step: T1 hasSum_liOneOne
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open Metric

/-- **Depth reduction of `Li_{1,1}`** for `‖y‖ < 1`, `‖x y‖ < 1`. -/
theorem hasSum_liOneOne {x y : ℂ} (hy : ‖y‖ < 1) (hxy : ‖x * y‖ < 1) :
    HasSum (fun n => liOneOneCoeff x n * y ^ n) (cLiTwoExt (y * (x - 1) / (1 - y))
      - cLiTwoExt (y / (y - 1)) - cLiTwoExt (x * y)) := by
  have re1 : ∀ w : ℂ, ‖w‖ < 1 → 0 < (1 - w).re := fun w hw => by
    have := (Complex.re_le_norm w).trans_lt hw
    rw [Complex.sub_re, Complex.one_re]; linarith
  have inU : ∀ z ∈ {z : ℂ | ‖z‖ < 1 ∧ ‖x * z‖ < 1},
      HasDerivAt (fun z => cLiTwoExt (z * (x - 1) / (1 - z)) - cLiTwoExt (z / (z - 1))
        - cLiTwoExt (x * z)) (-Complex.log (1 - x * z) / (1 - z)) z := by
    rintro z ⟨hz, hxz⟩
    have hz1 : 1 - z ≠ 0 := fun h => by have := re1 z hz; simp [h] at this
    have hz2 : z - 1 ≠ 0 := fun h => hz1 (by linear_combination -h)
    have e1 : 1 - z * (x - 1) / (1 - z) = (1 - x * z) / (1 - z) := by
      rw [eq_div_iff hz1, sub_mul, div_mul_cancel₀ _ hz1]; ring
    have e2 : 1 - z / (z - 1) = 1 / (1 - z) := by
      rw [eq_div_iff hz1, sub_mul, ← neg_sub z 1, mul_neg, mul_neg, div_mul_cancel₀ _ hz2]; ring
    obtain ⟨l1, s1⟩ := log_div_of_re_pos (re1 _ hxz) (re1 _ hz)
    obtain ⟨l2, s2⟩ := log_div_of_re_pos (a := 1) (by simp) (re1 _ hz)
    obtain ⟨D1, d1, m1, o1⟩ := exists_hasDerivAt_cLiTwoExt (z := z * (x - 1) / (1 - z)) (by rwa [e1])
    obtain ⟨D2, d2, m2, o2⟩ := exists_hasDerivAt_cLiTwoExt (z := z / (z - 1)) (by rwa [e2])
    obtain ⟨D3, d3, m3, o3⟩ := exists_hasDerivAt_cLiTwoExt (z := x * z) (Or.inl (re1 _ hxz))
    have f1 : HasDerivAt (fun z => z * (x - 1) / (1 - z))
        ((1 * (x - 1) * (1 - z) - z * (x - 1) * (-1)) / (1 - z) ^ 2) z :=
      ((hasDerivAt_id z).mul_const (x - 1)).div ((hasDerivAt_id z).const_sub 1) hz1
    have f2 : HasDerivAt (fun z => z / (z - 1)) ((1 * (z - 1) - z * 1) / (z - 1) ^ 2) z :=
      (hasDerivAt_id z).div ((hasDerivAt_id z).sub_const 1) hz2
    have f3 : HasDerivAt (fun z => x * z) (x * 1) z := (hasDerivAt_id z).const_mul x
    have G := ((d1.comp z f1).sub (d2.comp z f2)).sub (d3.comp z f3)
    refine G.congr_deriv ?_
    rcases eq_or_ne z 0 with rfl | h0
    · rw [o1 (by simp), o2 (by simp), o3 (by simp)]
      simp
    · rw [e1, l1] at m1
      rw [e2, l2, Complex.log_one] at m2
      rw [eq_div_iff hz1]
      refine mul_left_cancel₀ h0 ?_
      have k1 : D1 * ((1 * (x - 1) * (1 - z) - z * (x - 1) * (-1)) / (1 - z) ^ 2) * (z * (1 - z))
          = D1 * (z * (x - 1) / (1 - z)) := by
        field_simp; ring
      have k2 : D2 * ((1 * (z - 1) - z * 1) / (z - 1) ^ 2) * (z * (1 - z))
          = D2 * (z / (z - 1)) := by
        field_simp; ring
      rw [m1] at k1
      rw [m2] at k2
      linear_combination k1 - k2 - (1 - z) * m3
  have hconv : Convex ℝ {z : ℂ | ‖z‖ < 1 ∧ ‖x * z‖ < 1} := by
    have h1 : Convex ℝ {z : ℂ | ‖z‖ < 1} := by simpa [ball, dist_zero_right] using convex_ball (0 : ℂ) 1
    have h2 := h1.linear_preimage (LinearMap.mulLeft ℝ x)
    exact h1.inter h2
  have hopen : IsOpen {z : ℂ | ‖z‖ < 1 ∧ ‖x * z‖ < 1} :=
    (isOpen_lt continuous_norm continuous_const).inter
      (isOpen_lt (continuous_const.mul continuous_id).norm continuous_const)
  have h0 : ∑' n, liOneOneCoeff x n * (0 : ℂ) ^ n = 0 := by
    refine (tsum_congr fun n => ?_).trans tsum_zero
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [liOneOneCoeff]
    · rw [zero_pow hn.ne', mul_zero]
  refine (hasDerivAt_liOneOne hy hxy).1.hasSum_iff.2 ?_
  exact hopen.eqOn_of_deriv_eq hconv.isPreconnected
    (fun z hz => (hasDerivAt_liOneOne hz.1 hz.2).2.differentiableAt.differentiableWithinAt)
    (fun z hz => (inU z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => (hasDerivAt_liOneOne hz.1 hz.2).2.deriv.trans (inU z hz).deriv.symm)
    (show (0 : ℂ) ∈ {z : ℂ | ‖z‖ < 1 ∧ ‖x * z‖ < 1} by simp) (by simp [h0]) ⟨hy, hxy⟩

end QOU.MathlibExt
