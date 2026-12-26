/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.SimplexShift.ShiftMem
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Shifts of a simplex: a shift is injective

The overview is in `QOU.Transcendental.SimplexShift`.

Archimedean step: T3 `shift_injOn`
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset

variable {ι : Type*} [Fintype ι]

/-- **The shift by an antisymmetric matrix is injective.** If `p` and `p'` have the same image, then
`log p - log p' + S (p - p')` is constant. Its product with `p - p'` has sum zero, and so has
`(p - p') * S (p - p')`. So `∑ (p - p') (log p - log p') = 0`, but no term is negative. -/
theorem shift_injOn (S : ι → ι → ℝ) (hS : ∀ u v, S v u = -S u v) : Set.InjOn (shift S) (stdSimplex ℝ ι) := by
  intro p hp p' hp' h
  obtain ⟨hZ, -, h0⟩ := shift_mem S hp
  obtain ⟨hZ', -, h0'⟩ := shift_mem S hp'
  set Z := ∑ u, p u * factor S p u
  set Z' := ∑ u, p' u * factor S p' u
  have hz : ∀ v, p v = 0 ↔ p' v = 0 := fun v => by rw [← h0, ← h0', h]
  have hlog : ∀ v, p v ≠ 0 → Real.log (p v) - Real.log (p' v) =
      Real.log Z - Real.log Z' - ∑ u, S v u * (p u - p' u) := by
    intro v hv
    have hv' : p' v ≠ 0 := fun e => hv ((hz v).2 e)
    have h1 := congrArg Real.log (congrFun h v)
    have e : ∀ (q : ι → ℝ) (Y : ℝ), q v ≠ 0 → Y ≠ 0 → Real.log (q v * factor S q v / Y) =
        Real.log (q v) + ∑ u, S v u * q u - Real.log Y := fun q Y hq hY => by
      rw [factor, Real.log_div (mul_ne_zero hq (Real.exp_pos _).ne') hY, Real.log_mul hq (Real.exp_pos _).ne',
        Real.log_exp]
    have h2 : Real.log (p v * factor S p v / Z) = Real.log (p' v * factor S p' v / Z') := h1
    rw [e p Z hv hZ.ne', e p' Z' hv' hZ'.ne'] at h2
    simp only [mul_sub, sum_sub_distrib]
    linarith
  have hterm : ∀ v, (p v - p' v) * (Real.log (p v) - Real.log (p' v)) =
      (p v - p' v) * (Real.log Z - Real.log Z') - (p v - p' v) * ∑ u, S v u * (p u - p' u) := by
    intro v
    by_cases hv : p v = 0
    · rw [hv, (hz v).1 hv]; simp
    · rw [hlog v hv]; ring
  have hskew : ∑ v, (p v - p' v) * ∑ u, S v u * (p u - p' u) = 0 := by
    have e : ∑ v, (p v - p' v) * ∑ u, S v u * (p u - p' u) = -∑ v, (p v - p' v) * ∑ u, S v u * (p u - p' u) := by
      simp only [mul_sum]
      conv_lhs => rw [sum_comm]
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun v _ => ?_
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun u _ => ?_
      rw [hS v u]; ring
    linarith
  have hsum : ∑ v, (p v - p' v) * (Real.log (p v) - Real.log (p' v)) = 0 := by
    simp only [hterm, sum_sub_distrib, hskew, ← sum_mul]
    rw [hp.2, hp'.2]; ring
  have hnn : ∀ v, 0 ≤ (p v - p' v) * (Real.log (p v) - Real.log (p' v)) := by
    intro v
    rcases (hp.1 v).eq_or_lt with hv | hv
    · rw [← hv, (hz v).1 hv.symm]; simp
    · have hv' : 0 < p' v := lt_of_le_of_ne (hp'.1 v) fun e => hv.ne' ((hz v).2 e.symm)
      rcases le_total (p v) (p' v) with hl | hl
      · exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.2 hl) (sub_nonpos.2 (Real.log_le_log hv hl))
      · exact mul_nonneg (sub_nonneg.2 hl) (sub_nonneg.2 (Real.log_le_log hv' hl))
  funext v
  have h1 := (sum_eq_zero_iff_of_nonneg fun v _ => hnn v).1 hsum v (mem_univ v)
  rcases mul_eq_zero.1 h1 with h2 | h2
  · exact sub_eq_zero.1 h2
  · by_cases hv : p v = 0
    · rw [hv, (hz v).1 hv]
    · have hv' : p' v ≠ 0 := fun e => hv ((hz v).2 e)
      exact Real.log_injOn_pos (lt_of_le_of_ne (hp.1 v) (Ne.symm hv)) (lt_of_le_of_ne (hp'.1 v) (Ne.symm hv'))
        (sub_eq_zero.1 h2)

end QOU.Archimedean.SimplexShift
