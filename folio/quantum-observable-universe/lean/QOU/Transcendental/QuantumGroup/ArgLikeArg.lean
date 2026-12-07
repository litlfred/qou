/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import QOU.QuantumGroup.CayleyArgWrap

/-!
# The archimedean step: `Complex.arg` is an abstract argument

Archimedean step: T3 `arg_argLike`   `Complex.arg` with half-period `π` satisfies `ArgLike`.

Every other statement about argument cuts in the Cayley chart (`QOU/QuantumGroup/CayleyArgWrap.lean`)
is algebra over `ArgLike`; this is the one place `arg` and `π` enter. Audit:
`docs/audits/2026-12-07-podles-bring-galois-connection.md` §2. No measured value enters.
-/

namespace QOU.QuantumGroup.CayleyBranchCuts

open Complex

theorem arg_argLike : ArgLike Complex.arg Real.pi where
  pos := Real.pi_pos
  lower := neg_pi_lt_arg
  upper := arg_le_pi
  nonneg_iff := fun _ => arg_nonneg_iff
  neg_iff := fun _ => arg_neg_iff
  pos_of_im_pos := fun z h => by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 h.le) ?_
    intro h0; have := (arg_eq_zero_iff.1 h0.symm).2; linarith
  lt_of_im_ne := fun _ h => arg_lt_pi_iff.2 (Or.inr h)
  eq_P_iff := fun _ => arg_eq_pi_iff
  abs_lt_half_iff := fun z hz => by
    rw [abs_arg_lt_pi_div_two_iff]
    exact ⟨fun h => h.resolve_right hz, Or.inl⟩
  eq_zero_iff := fun _ => arg_eq_zero_iff
  mul_cases := fun x y hx hy => by
    have h := arg_mul_coe_angle hx hy
    rw [← Real.Angle.coe_add, Real.Angle.angle_eq_iff_two_pi_dvd_sub] at h
    obtain ⟨k, hk⟩ := h
    have pi_pos := Real.pi_pos
    have b1 := neg_pi_lt_arg (x * y); have b2 := arg_le_pi (x * y)
    have b3 := neg_pi_lt_arg x; have b4 := arg_le_pi x
    have b5 := neg_pi_lt_arg y; have b6 := arg_le_pi y
    have hk1 : (k : ℝ) < 2 := by
      by_contra hc; push_neg at hc; nlinarith
    have hk2 : (-2 : ℝ) < k := by
      by_contra hc; push_neg at hc; nlinarith
    have hk1' : k < 2 := by exact_mod_cast hk1
    have hk2' : -2 < k := by exact_mod_cast hk2
    interval_cases k
    · right; left; push_cast at hk; linarith
    · left; push_cast at hk; linarith
    · right; right; push_cast at hk; linarith

end QOU.QuantumGroup.CayleyBranchCuts
