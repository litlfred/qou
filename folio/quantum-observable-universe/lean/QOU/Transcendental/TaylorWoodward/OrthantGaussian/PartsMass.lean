/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.TendstoDecay

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `parts_mass`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

/-- the first relation -/
theorem parts_mass (h : Unital C) (k : Fin (n + 1)) : 2 * ∑ i, C k i * moment C i = mass (drop C k) := by
  have e := integral_deriv k (F := fun s => Real.exp (-quad C s))
    (F' := fun s => -(2 * ∑ i, C k i * (s i * Real.exp (-quad C s))))
    ((integrable_finset_sum _ fun i _ => (integrable_moment h i).const_mul (C k i)).const_mul 2).neg
    (fun y t => by
      have := (hasDerivAt_quad h k y t).neg.exp
      refine this.congr_deriv ?_
      simp only [Finset.mul_sum, ← Finset.sum_neg_distrib, mul_neg, Pi.neg_apply]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring)
    (fun y hy => by simpa using tendsto_decay h k hy (p := fun _ => 1) (c := 1) fun t ht => by simpa using ht)
  rw [integral_neg, neg_inj, integral_const_mul, integral_finset_sum _ fun i _ => (integrable_moment h i).const_mul (C k i)] at e
  simp only [integral_const_mul, quad_insert_zero] at e
  exact e

end parts

end

end MathlibExt.OrthantGaussian
