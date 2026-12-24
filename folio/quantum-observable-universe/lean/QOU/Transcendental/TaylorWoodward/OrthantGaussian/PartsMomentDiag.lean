/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.PartsMoment

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `parts_moment_diag`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

/-- the second relation, on the diagonal -/
theorem parts_moment_diag (h : Unital C) (k : Fin (n + 1)) : 2 * ∑ i, C k i * moment₂ C i k = mass C := by
  have e := integral_deriv k (F := fun s => s k * Real.exp (-quad C s))
    (F' := fun s => Real.exp (-quad C s) - 2 * ∑ i, C k i * (s i * s k * Real.exp (-quad C s)))
    ((integrable_mass h).sub ((integrable_finset_sum _ fun i _ => (integrable_moment₂ h i k).const_mul (C k i)).const_mul 2))
    (fun y t => by
      have := (hasDerivAt_insertNth k k y t).mul (hasDerivAt_quad h k y t).neg.exp
      refine this.congr_deriv ?_
      simp only [if_true, one_mul, Finset.mul_sum, mul_neg, Pi.neg_apply, sub_eq_add_neg, ← Finset.sum_neg_distrib]
      congr 1
      refine Finset.sum_congr rfl fun i _ => ?_
      ring)
    (fun y hy => by
      simp only [Fin.insertNth_apply_same]
      exact tendsto_decay h k hy (p := fun t => t) (c := 0) fun t ht => by rw [abs_of_nonneg ht]; linarith)
  rw [integral_sub (integrable_mass h) ((integrable_finset_sum _ fun i _ => (integrable_moment₂ h i k).const_mul (C k i)).const_mul 2),
    integral_const_mul, integral_finset_sum _ fun i _ => (integrable_moment₂ h i k).const_mul (C k i)] at e
  simp only [integral_const_mul, Fin.insertNth_apply_same, zero_mul, integral_zero, neg_zero] at e
  exact (sub_eq_zero.1 e).symm

end parts

end

end MathlibExt.OrthantGaussian
