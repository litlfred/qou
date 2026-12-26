/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.PartsMass

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `parts_moment`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

/-- the second relation, away from the diagonal -/
theorem parts_moment (h : Unital C) (k : Fin (n + 1)) (j : Fin n) :
    2 * ∑ i, C k i * moment₂ C i (k.succAbove j) = moment (drop C k) j := by
  have e := integral_deriv k (F := fun s => s (k.succAbove j) * Real.exp (-quad C s))
    (F' := fun s => -(2 * ∑ i, C k i * (s i * s (k.succAbove j) * Real.exp (-quad C s))))
    ((integrable_finset_sum _ fun i _ => (integrable_moment₂ h i (k.succAbove j)).const_mul (C k i)).const_mul 2).neg
    (fun y t => by
      have := (hasDerivAt_insertNth k (k.succAbove j) y t).mul (hasDerivAt_quad h k y t).neg.exp
      refine this.congr_deriv ?_
      simp only [Fin.succAbove_ne, if_false, zero_mul, zero_add, Finset.mul_sum, ← Finset.sum_neg_distrib, mul_neg, Pi.neg_apply]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring)
    (fun y hy => by
      simp only [Fin.insertNth_apply_succAbove]
      exact tendsto_decay h k hy (p := fun _ => y j) (c := y j) fun t ht => by rw [abs_of_pos (hy j)]; linarith)
  rw [integral_neg, neg_inj, integral_const_mul,
    integral_finset_sum _ fun i _ => (integrable_moment₂ h i (k.succAbove j)).const_mul (C k i)] at e
  simp only [integral_const_mul, quad_insert_zero, Fin.insertNth_apply_succAbove] at e
  exact e

end parts

end

end MathlibExt.OrthantGaussian
