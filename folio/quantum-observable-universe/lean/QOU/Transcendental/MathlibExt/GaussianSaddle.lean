import QOU.Transcendental.MathlibExt.GaussianSaddle.HalfLine
import QOU.Transcendental.MathlibExt.GaussianSaddle.Primitive

/-!
# The Gaussian saddle point on a complex path, with an explicit error

Bean qou-vlow, first step. This is Proposition 3.1 of T. Ohtsuki, *On the asymptotic expansion of
the Kashaev invariant of the 5₂ knot* (Quantum Topology 7, 2016, `library/ki52`), on which the
steepest-descent argument of that paper is built: for `a ≠ 0` and a path `C` joining the two
components of `{Re (a z²) < 0}`,

  `∫_C exp (N a z²) dz = √π / (√(-a) √N) + O(exp (-ε N))`.

**Statement** (`norm_integral_sub_le`). Choose `c` with `a c² = -1`; this is the choice of
`1/√(-a)`. Write the endpoints as `c A` and `c B`. Then `Re (a (c A)²) = -Re A²`, and the two
components are `Re A < 0` and `Re B > 0`, `Re A²`, `Re B²` positive. For a continuously
differentiable path,

  `|∫_C exp (N a z²) dz - c √(π/N)| ≤ |c| (exp (-N Re A²)/(2N |Re A|) + exp (-N Re B²)/(2N Re B))`.

The bound holds for every `N > 0`, and it does not depend on the path.

**Why.** The integrand is entire, so it has a primitive (`exists_primitive`) and the integral
depends on the endpoints only. After `z = c w` the integrand is `exp (-N w²)`. From `0` to `B`, go
along the real axis to infinity and come back along the horizontal ray `B + t`. The first part gives
`½ √(π/N)`. On the ray `|exp (-N w²)| ≤ exp (-N Re B²) exp (-2N t Re B)`, which integrates to the
error (`norm_primitive_sub_le`). The part from `A` to `0` is the same with `w` replaced by `-w`.

The full expansion for a perturbed Gaussian is `exists_saddle_expansion` in
`QOU.Transcendental.MathlibExt.SaddleExpansion`.

**What is not here.** The version in several variables, and the check of its hypotheses for the
potential of `5₂`.

Archimedean step: T3 norm_integral_sub_le
-/

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- **Gaussian saddle point on a complex path.** For `a c² = -1` and a path from `c A` to `c B` with
`Re A < 0 < Re B`, the integral of `exp (N a z²)` is `c √(π/N)`, up to an error that is
exponentially small when `Re A²` and `Re B²` are positive. -/
theorem norm_integral_sub_le {N : ℝ} (hN : 0 < N) {a c : ℂ} (hc : a * c ^ 2 = -1)
    {A B : ℂ} (hA : A.re < 0) (hB : 0 < B.re) {γ γ' : ℝ → ℂ}
    (hγ : ∀ t ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt γ (γ' t) t) (hγ' : ContinuousOn γ' (Set.uIcc (0 : ℝ) 1))
    (h0 : γ 0 = c * A) (h1 : γ 1 = c * B) :
    ‖(∫ t in (0 : ℝ)..1, cexp (N * a * γ t ^ 2) * γ' t) - c * (Real.sqrt (Real.pi / N) : ℝ)‖
      ≤ ‖c‖ * (Real.exp (-N * (A ^ 2).re) / (2 * N * -A.re)
        + Real.exp (-N * (B ^ 2).re) / (2 * N * B.re)) := by
  have hc0 : c ≠ 0 := by rintro rfl; simp at hc
  obtain ⟨F, hF⟩ := exists_primitive (f := fun z => cexp (-N * z ^ 2)) (by fun_prop)
  have hG : ∀ z, HasDerivAt (fun z => c * F (c⁻¹ * z)) (cexp (N * a * z ^ 2)) z := by
    intro z
    have h := ((hF (c⁻¹ * z)).comp z ((hasDerivAt_id z).const_mul c⁻¹)).const_mul c
    have e : c * (cexp (-N * (c⁻¹ * z) ^ 2) * (c⁻¹ * 1)) = cexp (N * a * z ^ 2) := by
      have : -(N : ℂ) * (c⁻¹ * z) ^ 2 = N * a * z ^ 2 := by
        have ha : a = -(c⁻¹) ^ 2 := by field_simp; exact hc
        rw [ha]; ring
      rw [this]; field_simp
    rw [← e]; exact h
  have hcont : ContinuousOn γ (Set.uIcc (0 : ℝ) 1) :=
    fun t ht => (hγ t ht).continuousAt.continuousWithinAt
  have hint : (∫ t in (0 : ℝ)..1, cexp (N * a * γ t ^ 2) * γ' t) = c * F B - c * F A := by
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun t ht => (hG (γ t)).comp_of_eq t (hγ t ht) rfl)
      ((ContinuousOn.mul (by fun_prop) hγ').intervalIntegrable)
    rw [this]
    simp only [Function.comp, h0, h1, inv_mul_cancel_left₀ hc0]
  have b1 := norm_primitive_sub_le hN hF hB
  have hF2 : ∀ z, HasDerivAt (fun z => -F (-z)) (cexp (-N * z ^ 2)) z := by
    intro z
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using ((hF (-z)).comp z (hasDerivAt_neg z)).neg
  have b2 := norm_primitive_sub_le hN hF2 (B := -A) (by simpa using hA)
  simp only [neg_neg, neg_zero, even_two, Even.neg_pow, Complex.neg_re] at b2
  rw [hint]
  have e : c * F B - c * F A - c * (Real.sqrt (Real.pi / N) : ℝ)
      = c * ((-F A - -F 0 - (Real.sqrt (Real.pi / N) / 2 : ℝ))
        + (F B - F 0 - (Real.sqrt (Real.pi / N) / 2 : ℝ))) := by
    push_cast; ring
  rw [e, norm_mul]
  exact mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add b2 b1)) (norm_nonneg _)

end GaussianSaddle
