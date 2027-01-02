import Mathlib.Analysis.Complex.Norm
import Mathlib.Order.Filter.AtTopBot.Archimedean

/-!
# `|τ + n|` is unbounded

Archimedean step: T3 tendsto_norm_add_nat
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology

theorem tendsto_norm_add_nat (τ : ℂ) : Tendsto (fun n : ℕ => ‖τ + n‖) atTop atTop := by
  refine tendsto_atTop_mono (f := fun n : ℕ => (n : ℝ) + -‖τ‖) (fun n => ?_)
    (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop)
  have := norm_sub_norm_le (n : ℂ) (-τ)
  rw [norm_neg, sub_neg_eq_add, add_comm (n : ℂ), norm_natCast] at this
  linarith

end QOU.Transcendental.QCalculus.ModularLaw
