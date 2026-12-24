/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.DiscreteWronskian
import QOU.Transcendental.TaylorWoodward.TurningResidual

set_option autoImplicit false

/-!
# Stability by the Wronskian

Gronwall's inequality going down, and the change of the Wronskian of an exact and an approximate solution in one step.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

/-- Gronwall's inequality, going down -/
theorem gronwall_back {c : ℕ → ℂ} {g : ℕ → ℝ} {m n : ℕ} (hmn : m ≤ n) (hg : ∀ k, m ≤ k → k < n → g (k + 1) ≤ g k)
    (h : ∀ k, m ≤ k → k < n → ‖c k - c (k + 1)‖ ≤ (g k - g (k + 1)) * ‖c (k + 1)‖) :
    ‖c m - c n‖ ≤ (Real.exp (g m - g n) - 1) * ‖c n‖ := by
  induction hmn using Nat.decreasingInduction with
  | self => simp
  | of_succ k hk ih =>
    have ih := ih (fun j hj hjn => hg j (by omega) hjn) fun j hj hjn => h j (by omega) hjn
    have h0 := h k le_rfl hk
    have hg := hg k le_rfl hk
    have e : Real.exp (g k - g n) = Real.exp (g k - g (k + 1)) * Real.exp (g (k + 1) - g n) := by rw [← Real.exp_add]; ring_nf
    have b1 : g k - g (k + 1) + 1 ≤ Real.exp (g k - g (k + 1)) := Real.add_one_le_exp _
    have n1 : ‖c (k + 1)‖ ≤ Real.exp (g (k + 1) - g n) * ‖c n‖ := by
      have := norm_add_le (c (k + 1) - c n) (c n)
      rw [sub_add_cancel] at this
      linarith
    have t : ‖c k - c n‖ ≤ ‖c k - c (k + 1)‖ + ‖c (k + 1) - c n‖ := by
      rw [← sub_add_sub_cancel (c k) (c (k + 1)) (c n)]; exact norm_add_le _ _
    rw [e]
    have p := norm_nonneg (c (k + 1))
    calc _ ≤ (Real.exp (g k - g (k + 1)) - 1) * ‖c (k + 1)‖ + (Real.exp (g (k + 1) - g n) - 1) * ‖c n‖ :=
          t.trans (add_le_add (h0.trans (mul_le_mul_of_nonneg_right (by linarith) p)) ih)
      _ ≤ (Real.exp (g k - g (k + 1)) - 1) * (Real.exp (g (k + 1) - g n) * ‖c n‖) + (Real.exp (g (k + 1) - g n) - 1) * ‖c n‖ :=
          add_le_add (mul_le_mul_of_nonneg_left n1 (by linarith)) le_rfl
      _ = _ := by ring

end

end QOU.TaylorWoodward.TurningPoint
