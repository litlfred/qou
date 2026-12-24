import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope

/-!
# The zeta function of `ℙ¹` as `q → 1` (the analytic half of the F₁ track)

**Human-readable statement** (semantic equivalent required by the owner ruling
of 2026-11-28; prose in
`speculative-open-problems/riemann-hypothesis-framing/riemann-hypothesis-framing-intro.md`):

> For a finite field with `q` elements, the zeta function of the projective
> line is `ζ_{ℙ¹/𝔽_q}(s) = 1 / ((1 − q^{−s})(1 − q^{1−s}))`; it comes from
> the point counts `1 + q^m` of `ℙ¹(𝔽_{q^m})`. Treat `q` as a real variable.
> For real `s ∉ {0, 1}`, the renormalised function `(q − 1)² ζ_{ℙ¹/𝔽_q}(s)`
> tends to `1 / (s(s − 1))` as `q → 1`.

The limit `1/(s(s−1))` is the "zeta function of `ℙ¹` over `F₁`". Its poles at
`s = 0, 1` are the two poles of the finite-field zeta, and it is symmetric
under `s ↦ 1 − s`, as the finite-field function is. It has no zeros, so it
carries no information about a Riemann hypothesis. The proof is two
derivatives of `x ↦ x^{−s}` at `x = 1`. Real powers and limits make it
analytic, so it lives behind the transcendental boundary; the algebraic half
(`#ℙ^{n−1}(𝔽_q) = 1 + q + ⋯ + q^{n−1}`) is
`QOU.FieldWithOneElement.ProjectiveCount`.
-/

set_option autoImplicit false

open Filter Topology

namespace QOU.Transcendental.FieldWithOneElement

/-- The zeta function of `ℙ¹` over a field with `q` elements, `q` real. -/
noncomputable def projectiveLineZeta (q s : ℝ) : ℝ :=
  1 / ((1 - q ^ (-s)) * (1 - q ^ (1 - s)))

/-- `(1 − q^{−a})/(q − 1) → a` as `q → 1`: the slope of `x ↦ −x^{−a}` at `1`. -/
theorem tendsto_one_sub_rpow_neg_div (a : ℝ) :
    Tendsto (fun q : ℝ => (1 - q ^ (-a)) / (q - 1)) (𝓝[≠] 1) (𝓝 a) := by
  have hd : HasDerivAt (fun x : ℝ => -(x ^ (-a))) (-((-a) * (1 : ℝ) ^ (-a - 1))) 1 :=
    (Real.hasDerivAt_rpow_const (Or.inl one_ne_zero)).neg
  have h := hasDerivAt_iff_tendsto_slope.mp hd
  simp only [Real.one_rpow, mul_one, neg_neg] at h
  refine h.congr' (Eventually.of_forall fun q => ?_)
  simp only [slope_def_field, Real.one_rpow]
  ring

/-- **The F₁ limit.** For real `s ∉ {0, 1}`,
`(q − 1)² ζ_{ℙ¹/𝔽_q}(s) → 1/(s(s − 1))` as `q → 1`. -/
theorem tendsto_projectiveLineZeta {s : ℝ} (h0 : s ≠ 0) (h1 : s ≠ 1) :
    Tendsto (fun q : ℝ => (q - 1) ^ 2 * projectiveLineZeta q s) (𝓝[≠] 1)
      (𝓝 (1 / (s * (s - 1)))) := by
  have hA := tendsto_one_sub_rpow_neg_div s
  have hB : Tendsto (fun q : ℝ => (1 - q ^ (1 - s)) / (q - 1)) (𝓝[≠] 1) (𝓝 (s - 1)) := by
    have := tendsto_one_sub_rpow_neg_div (s - 1)
    simpa [neg_sub] using this
  have hne : s * (s - 1) ≠ 0 := mul_ne_zero h0 (sub_ne_zero.mpr h1)
  have hP := (hA.mul hB).inv₀ hne
  rw [one_div]
  refine hP.congr' (Eventually.of_forall fun q => ?_)
  simp only [projectiveLineZeta, div_eq_mul_inv, mul_inv, inv_inv, one_mul]
  ring

/-- The `F₁` limit is symmetric under `s ↦ 1 − s`, as each finite-field zeta of
`ℙ¹` is up to the factor `q^{1−2s}`. -/
theorem f1_limit_symm (s : ℝ) : 1 / ((1 - s) * ((1 - s) - 1)) = 1 / (s * (s - 1)) := by
  ring_nf

end QOU.Transcendental.FieldWithOneElement
