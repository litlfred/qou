/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.IntegrandAnalytic
import QCalculus.ContiguityDescent

/-!
# Two relations between integrands with neighbouring parameters

With `c = b⁻¹` and `x = e^{2πi c w}`, multiplying the integrand by `x^l` replaces `z` by `z - l c`. The first relation
is the shift equation of the reciprocals, the second is the translation `w ↦ w + c`.

Archimedean step: T3 `integrand_translate`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

open QCalculus.ContiguityDescent (linProd linProd_degree_le)

variable {ι : Type*} [Fintype ι] {b z w : ℂ} {A B : ι → ℂ}

theorem expMul_add_right (c x y : ℂ) : expMul c (x + y) = expMul c x * expMul c y := by
  unfold expMul; rw [← exp_add]; congr 1; ring

theorem exp_sub_mul (c z w : ℂ) (l : ℕ) : exp (-(2 * Real.pi * I * (z - l * c) * w)) =
    expMul c w ^ l * exp (-(2 * Real.pi * I * z * w)) := by
  unfold expMul; rw [← exp_nat_mul, ← exp_add]; congr 1; ring

theorem prod_eq_sum (a : ι → ℂ) (x : ℂ) :
    ∏ i, (1 - x * a i) = ∑ l ∈ Finset.range (Fintype.card ι + 1), (linProd a).coeff l * x ^ l := by
  rw [← Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le (Polynomial.natDegree_le_of_degree_le (linProd_degree_le a))),
    linProd, Polynomial.eval_prod]
  exact Finset.prod_congr rfl fun i _ => by
    simp only [Polynomial.eval_sub, Polynomial.eval_one, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, mul_comm x]

/-- **The shift equation of the reciprocals.** -/
theorem integrand_lower (hb : 0 < b.re) (hw : w ∉ rightPoles b fun i => A i + b⁻¹) :
    integrand b z A B w = ∑ l ∈ Finset.range (Fintype.card ι + 1), (linProd fun i => expMul b⁻¹ (A i)).coeff l *
      integrand b (z - l * b⁻¹) (fun i => A i + b⁻¹) B w := by
  have h : ∀ i, recip b (w + A i) = (1 - expMul b⁻¹ w * expMul b⁻¹ (A i)) * recip b (w + (A i + b⁻¹)) := fun i => by
    rw [← expMul_add_right, ← add_assoc]
    exact recip_step hb (Or.inr rfl) fun h => hw ⟨i, by rwa [← add_assoc]⟩
  simp only [integrand, h, Finset.prod_mul_distrib, prod_eq_sum, exp_sub_mul, Finset.sum_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun l _ => by ring

/-- **The translation `w ↦ w + b⁻¹`.** -/
theorem integrand_translate (hb : 0 < b.re) (hw : w ∉ leftPoles b B) :
    integrand b z A B (w + b⁻¹) = ∑ l ∈ Finset.range (Fintype.card ι + 1),
      (expMul b⁻¹ (-z) * (linProd fun i => expMul b⁻¹ (B i)).coeff l) *
        integrand b (z - l * b⁻¹) (fun i => A i + b⁻¹) B w := by
  have h : ∀ i, extension b (w + b⁻¹ + B i) = (1 - expMul b⁻¹ w * expMul b⁻¹ (B i)) * extension b (w + B i) := fun i => by
    rw [← expMul_add_right, add_right_comm]
    exact extension_step hb (Or.inr rfl) fun h => hw ⟨i, h⟩
  have h2 : ∀ i, w + b⁻¹ + A i = w + (A i + b⁻¹) := fun i => by ring
  have h3 : exp (-(2 * Real.pi * I * z * (w + b⁻¹))) = expMul b⁻¹ (-z) * exp (-(2 * Real.pi * I * z * w)) := by
    unfold expMul; rw [← exp_add]; congr 1; ring
  simp only [integrand, h, h2, h3, Finset.prod_mul_distrib, prod_eq_sum, exp_sub_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun l _ => by ring

end Complex.Faddeev
