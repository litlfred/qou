import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.MurakamiSEq

/-!
# Murakami's theorem for the figure-eight knot

For `0 < u < log ((3 + √5)/2)` and `ξ = u + 2πi`, the colored Jones polynomial `J_N(4₁; e^{ξ/N})` is
asymptotic to `√(-π)/(2 sinh (u/2)) · T(u)^{1/2} · (N/ξ)^{1/2} · e^{N S(u)/ξ}`.

`phiOf_unique` identifies the branch of `arccosh`. The square root in `T(u)` is a positive multiple
of `i`, and the outer powers `1/2` are principal, as in the source.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 murakami_theorem_1_4
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- **Murakami, Theorem 1.4.** Let `0 < u < log ((3 + √5)/2)` and `ξ = u + 2πi`. The colored Jones
polynomial `J_N` of the figure-eight knot at `exp (ξ/N)` is asymptotically equivalent, as `N → ∞`,
to `√(-π) / (2 sinh (u/2)) · T(u)^(1/2) · (N/ξ)^(1/2) ·
exp (N/ξ · S(u))`.

`J_N` is the Habiro–Le sum that the source starts from. `S` and `T` are the source's functions of
`φ(u) = arccosh (cosh u - 1/2)`, with `-π/3 < Im φ < 0`; `phiOf_unique` shows that this fixes `φ`.
The source goes through a contour integral of the Faddeev quantum dilogarithm. The proof here
interpolates the sum by `q`-Pochhammer symbols, writes it as a contour integral around a rectangle,
and applies Laplace's method on the edge through the saddle point.

Cited result: arxiv-1102.3530v1#theorem:1.4 -/
theorem murakami_theorem_1_4 (hu : 0 < u) (hu1 : u < Real.log ((3 + √5) / 2)) :
    (fun N : ℕ => coloredJones41 (exp (xiOf u / N)) N) ~[atTop] fun N : ℕ =>
      ((-Real.pi : ℝ) : ℂ) ^ (1 / 2 : ℂ) / (2 * sinh (u / 2)) * murakamiT u ^ (1 / 2 : ℂ) *
        (N / xiOf u) ^ (1 / 2 : ℂ) * exp (N / xiOf u * murakamiS u) := by
  have hu2 := two_cosh_lt hu hu1
  have hS := murakamiS_eq hu hu2
  have hc := constant_eq hu hu2
  have h := sum_asymptotics hu hu2
  have hx0 : xiOf u ≠ 0 := norm_pos_iff.1 (xiOf_norm_pos hu)
  set D := rateB u * (halfSinhInv u *
        (2 * Real.pi / ((2 * Real.sin (saddleAngle u) : ℝ) * rateB u)) ^ (1 / 2 : ℂ)) with hD
  have hsinh : halfSinhInv u ≠ 0 := div_ne_zero (exp_ne_zero _) (one_sub_exp_ne hu)
  have hD2 : D = ((-Real.pi : ℝ) : ℂ) ^ (1 / 2 : ℂ) / (2 * sinh (u / 2)) * murakamiT u ^
      (1 / 2 : ℂ) *
      (1 / xiOf u) ^ (1 / 2 : ℂ) := by
    rw [hD, show ∀ a b c : ℂ, a * (b * c) = b *
        (a * c) by intros; ring, hc, halfSinhInv_eq hu]; ring
  have hsin : 0 < Real.sin (saddleAngle u) := by
    have hm := saddleAngle_mem hu hu2
    exact Real.sin_pos_of_pos_of_lt_pi hm.1 (by linarith [hm.2, Real.pi_pos])
  have hD0 : D ≠ 0 := by
    have hb : rateB u ≠ 0 := div_ne_zero I_ne_zero hx0
    refine mul_ne_zero hb (mul_ne_zero hsinh ?_)
    rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]; left
    refine div_ne_zero (by exact_mod_cast (Real.two_pi_pos).ne') (mul_ne_zero ?_ hb)
    exact_mod_cast (by positivity : (2 * Real.sin (saddleAngle u)) ≠ 0)
  have hpow : ∀ N : ℕ, 0 < N → ((N : ℂ) / xiOf u) ^ (1 / 2 : ℂ) = √N * (1 / xiOf u) ^ (1 / 2 : ℂ) :=
      fun N hN => by
    have hN' : (0 : ℝ) < N := by exact_mod_cast hN
    have h1 : (1 / xiOf u) ≠ 0 := one_div_ne_zero hx0
    have h2 : ((N : ℝ) : ℂ) * (1 / xiOf u) ≠ 0 := mul_ne_zero (by exact_mod_cast hN'.ne') h1
    rw [show (N : ℂ) / xiOf u = ((N : ℝ) : ℂ) * (1 / xiOf u) by push_cast; ring,
      Complex.cpow_def_of_ne_zero h2, Complex.cpow_def_of_ne_zero h1, Complex.log_ofReal_mul hN' h1,
      add_mul, Complex.exp_add, Real.sqrt_eq_rpow, Real.rpow_def_of_pos hN', Complex.ofReal_exp]
    push_cast; rfl
  have hexp : ∀ N : ℕ, exp (N / xiOf u * murakamiS u) =
      (exp (-(N * rateB u * growthG u (2 * Real.pi - saddleAngle u))))⁻¹ := fun N => by
    rw [← Complex.exp_neg, neg_neg, hS, rateB]; congr 1; ring
  have hform : ∀ N : ℕ, 0 < N → ((-Real.pi : ℝ) : ℂ) ^ (1 / 2 : ℂ) / (2 * sinh (u / 2)) *
      murakamiT u ^ (1 / 2 : ℂ) * (N / xiOf u) ^ (1 / 2 : ℂ) * exp (N / xiOf u * murakamiS u) =
      D * √N * (exp (-(N * rateB u * growthG u (2 * Real.pi - saddleAngle u))))⁻¹ := fun N hN => by
    rw [hpow N hN, hexp, hD2]; ring
  have hs : ∀ N : ℕ, 0 < N → (√N : ℂ) ≠ 0 := fun N hN => by
    have : 0 < √(N : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hN)
    exact_mod_cast this.ne'
  refine isEquivalent_of_tendsto_one ?_ ?_
  · filter_upwards [eventually_gt_atTop 0] with N hN h0
    rw [hform N hN] at h0
    exact absurd h0 (mul_ne_zero (mul_ne_zero hD0 (hs N hN)) (inv_ne_zero (exp_ne_zero _)))
  · have h1 := h.div_const D
    rw [div_self hD0] at h1
    refine h1.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    rw [Pi.div_apply, hform N hN, coloredJones41_eq u hN hu]
    have := hs N hN
    have := exp_ne_zero (-(N * rateB u * growthG u (2 * Real.pi - saddleAngle u)))
    field_simp

end MathlibExt.FigureEightGrowth
