import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.FiveTwoSaddleSumRule
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal.SumReCLiTwoExtEqIntegral

/-!
# The integral of the three saddles of `5_2`: every item in one theorem

The three roots of `X³ - 2X² + 3X - 1` are a real `t` in `(0, 1)` and a conjugate pair `a, ā` outside the
unit disc. The continued dilogarithm integral converges at each of them, the real parts of the three values
add up to one real integral, and the saddle sum rule evaluates that integral.

Archimedean step: T2 fiveTwo_saddle_integral_every_item
-/

set_option autoImplicit false

namespace QOU.QBeta.FiveTwoComplexPentagon

open QOU.MathlibExt _root_.FiveTwo MeasureTheory

/-- **Every item of the proposition on the saddle integral of `5_2`.** For the roots `y₁, y₂, y₃` of
`X³ - 2X² + 3X - 1`: the integrand of the continued dilogarithm is absolutely integrable on `[0, 1]` at each
root; `Σ Re Li₂(yⱼ) = -∫₀¹ log(1 - 2s + 3s² - s³) ds/s`; and the polynomial is positive on `[0, 1]`. There
are a real root `t` in `(0, 1)` and a root `a` in the upper half-plane with real part `(2 - t)/2` and
`|a| > 1`, the roots are `a, ā, t`, and the integral equals `π²/6 + (log t)²/2 - (2/3)(arg a - π)²`. -/
theorem fiveTwo_saddle_integral_every_item :
    (∀ y₁ y₂ y₃ : ℂ, y₁ + y₂ + y₃ = 2 → y₁ * y₂ + y₁ * y₃ + y₂ * y₃ = 3 → y₁ * y₂ * y₃ = 1 →
      (∀ y ∈ [y₁, y₂, y₃], y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 ∧
        IntervalIntegrable (fun s : ℝ => Complex.log (1 - y * (s : ℂ)) / (s : ℂ)) volume 0 1) ∧
      (cLiTwoExt y₁).re + (cLiTwoExt y₂).re + (cLiTwoExt y₃).re =
        -∫ s in (0 : ℝ)..1, Real.log (1 - 2 * s + 3 * s ^ 2 - s ^ 3) / s) ∧
    (∀ s : ℝ, 0 ≤ s → s ≤ 1 → 0 < 1 - 2 * s + 3 * s ^ 2 - s ^ 3) ∧
    ∃ (t : ℝ) (a : ℂ), (0 < t ∧ t < 1 ∧ 0 < a.im ∧ a.re = (2 - t) / 2 ∧ 1 < ‖a‖) ∧
      (∀ y : ℂ, y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 ↔ y = a ∨ y = (starRingEnd ℂ) a ∨ y = t) ∧
      ∫ s in (0 : ℝ)..1, Real.log (1 - 2 * s + 3 * s ^ 2 - s ^ 3) / s =
        Real.pi ^ 2 / 6 + Real.log t ^ 2 / 2 - (2 / 3) * (a.arg - Real.pi) ^ 2 := by
  have hint : ∀ y : ℂ, y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 →
      IntervalIntegrable (fun s : ℝ => Complex.log (1 - y * (s : ℂ)) / (s : ℂ)) volume 0 1 := fun y hy => by
    refine intervalIntegrable_log_one_sub_div_of_notCut ?_
    by_contra hc
    rw [not_or, not_not, not_lt] at hc
    have e : y = (y.re : ℂ) := Complex.ext rfl (by simpa using hc.1)
    rw [e] at hy
    have h : y.re ^ 3 - 2 * y.re ^ 2 + 3 * y.re - 1 = 0 := by exact_mod_cast hy
    nlinarith [hc.2, mul_nonneg (by linarith [hc.2] : 0 ≤ y.re) (sq_nonneg (y.re - 1))]
  have part1 : ∀ y₁ y₂ y₃ : ℂ, y₁ + y₂ + y₃ = 2 → y₁ * y₂ + y₁ * y₃ + y₂ * y₃ = 3 → y₁ * y₂ * y₃ = 1 →
      (∀ y ∈ [y₁, y₂, y₃], y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 ∧
        IntervalIntegrable (fun s : ℝ => Complex.log (1 - y * (s : ℂ)) / (s : ℂ)) volume 0 1) ∧
      (cLiTwoExt y₁).re + (cLiTwoExt y₂).re + (cLiTwoExt y₃).re =
        -∫ s in (0 : ℝ)..1, Real.log (1 - 2 * s + 3 * s ^ 2 - s ^ 3) / s := by
    intro y₁ y₂ y₃ e1 e2 e3
    have c : ∀ y ∈ [y₁, y₂, y₃], y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 := by
      intro y hy
      have h : (y - y₁) * (y - y₂) * (y - y₃) = 0 := by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with rfl | rfl | rfl <;> ring
      linear_combination h + y ^ 2 * e1 - y * e2 + e3
    exact ⟨fun y hy => ⟨c y hy, hint y (c y hy)⟩, sum_re_cLiTwoExt_eq_integral e1 e2 e3
      (hint _ (c _ (by simp))) (hint _ (c _ (by simp))) (hint _ (c _ (by simp)))⟩
  refine ⟨part1, fun s h0 h1 => ?_, ?_⟩
  · nlinarith [mul_nonneg h0 (sq_nonneg (s - 1)), sq_nonneg (s - 1), mul_nonneg (sub_nonneg.2 h1) h0,
      mul_nonneg (mul_nonneg h0 h0) (sub_nonneg.2 h1), sq_nonneg (2 * s - 1)]
  · obtain ⟨t, h0, h1, hc⟩ := SaddleRoots.exists_real_root
    set S := SaddleRoots.ofRealRoot h0 h1 hc with hS
    have hst : S.t = t := rfl
    have hn : 1 < ‖S.a‖ := by
      have h := S.norm_sq_eq
      rw [hst] at h
      by_contra hle
      have h2 : ‖S.a‖ ^ 2 ≤ 1 := pow_le_one₀ (norm_nonneg _) (not_lt.1 hle)
      nlinarith
    refine ⟨t, S.a, ⟨h0, h1, S.him, by linarith [S.two_re], hn⟩, fun y => ?_, ?_⟩
    · have hf : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 =
          (y - S.a) * (y - (starRingEnd ℂ) S.a) * (y - (t : ℂ)) := by
        have a1 := S.hsum; have a2 := S.hp2; have a3 := S.hprod
        rw [hst] at a1 a2 a3
        linear_combination y ^ 2 * a1 - y * a2 + a3
      rw [hf, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero, or_assoc]
    · have h := S.sum_cLiTwoExt_closed
      have h2 := (part1 _ _ _ S.hsum S.hp2 S.hprod).2
      rw [hst] at h h2
      have h3 := congrArg Complex.re h
      rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, Complex.re_ofReal_mul, Complex.ofReal_re, Complex.add_re,
        Complex.add_re, h2] at h3
      linarith

end QOU.QBeta.FiveTwoComplexPentagon
