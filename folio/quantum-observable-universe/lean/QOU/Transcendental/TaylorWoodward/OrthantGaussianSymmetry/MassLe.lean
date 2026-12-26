/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianSymmetry.MassNonneg

set_option autoImplicit false

/-!
# Symmetry and bounds of the Gaussian integral over an orthant: `mass_le`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory

variable {n : ℕ} {C : Fin n → Fin n → ℝ}

theorem mass_le (h : Unital C) : mass C ≤ mass (fun i j : Fin n => if i = j then 1 else 0) := by
  have u : Unital (fun i j : Fin n => if i = j then (1 : ℝ) else 0) :=
    ⟨fun i j => by simp only [eq_comm], fun i => by simp, fun i j => by split_ifs <;> norm_num⟩
  refine integral_mono_ae (integrable_mass h) (integrable_mass u) ?_
  filter_upwards [ae_pos n] with s hs
  refine Real.exp_le_exp.2 (neg_le_neg ?_)
  refine le_trans (le_of_eq ?_) (le_quad h fun i => (hs i).le)
  unfold quad
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [sq]

end MathlibExt.OrthantGaussian
