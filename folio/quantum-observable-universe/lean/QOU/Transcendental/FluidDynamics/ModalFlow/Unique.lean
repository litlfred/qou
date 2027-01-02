/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.FluidDynamics.ModalFlow.Bound
import QOU.Transcendental.FluidDynamics.EnstrophyGronwall.EqZeroOfRate

/-!
# A flow of finitely many modes is determined by its start

Archimedean step: T3 `flow_unique` (Gronwall for the difference, with the all-time bound)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalFlow

open Finset ModalEstimates

variable {ι : Type*} [AddCommGroup ι]

/-- **Uniqueness.** Two flows with the same start, for which the advection does no work on the
velocity, agree for all time. -/
theorem flow_unique [DecidableEq ι] {F : Finset ι} {c : ι → ι → ℝ} {w : ι → ℝ} {ν : ℝ}
    {u v : ℝ → ι → ℝ} (hν : 0 < ν) (hc : ∀ m k, |c m k| ≤ |w k|) (hu : IsFlow F c w ν u)
    (hv : IsFlow F c w ν v)
    (hEu : ∀ t, 0 ≤ t → ∑ m ∈ F, u t m * bil F c (u t) (u t) m = 0)
    (hEv : ∀ t, 0 ≤ t → ∑ m ∈ F, v t m * bil F c (v t) (v t) m = 0)
    (h0 : u 0 = v 0) {t : ℝ} (ht : 0 ≤ t) : u t = v t := by
  set S := ∑ k ∈ F, (1 + w k ^ 2)⁻¹ with hS
  have hS0 : 0 ≤ S := sum_nonneg fun k _ => by positivity
  have hEanti : ∀ s, 0 ≤ s → ∑ k ∈ F, v s k ^ 2 ≤ ∑ k ∈ F, v 0 k ^ 2 := fun s hs => by
    have hd : ∀ r ∈ Set.Icc 0 s, HasDerivAt (fun t => ∑ k ∈ F, v t k ^ 2)
        (∑ m ∈ F, 2 * v r m * (-bil F c (v r) (v r) m - ν * (w m ^ 2 * v r m))) r :=
      fun r hr => HasDerivAt.fun_sum fun m hm => by simpa using (hv.deriv r hr.1 m hm).fun_pow 2
    have := EnstrophyGronwall.le_mul_exp (g := fun _ => (0 : ℝ)) (g' := fun _ => 0) hd
      (fun r _ => hasDerivAt_const r 0) (fun r hr => ?_) (t := s) ⟨hs, le_rfl⟩
    · simpa using this
    · have e : ∑ m ∈ F, 2 * v r m * (-bil F c (v r) (v r) m - ν * (w m ^ 2 * v r m))
          = -2 * ∑ m ∈ F, v r m * bil F c (v r) (v r) m
            - 2 * ν * ∑ m ∈ F, (w m * v r m) ^ 2 := by
        simp only [mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun m _ => by ring
      have : 0 ≤ ν * ∑ m ∈ F, (w m * v r m) ^ 2 :=
        mul_nonneg hν.le (sum_nonneg fun _ _ => sq_nonneg _)
      rw [e, hEv r hr.1]; linarith
  have hZ := EnstrophyGronwall.eq_zero_of_rate (T := t) (ν := ν) (S := S)
    (Z := fun s => ∑ k ∈ F, (u s k - v s k) ^ 2)
    (Z' := fun s => ∑ m ∈ F, 2 * (u s m - v s m)
      * (-(bil F c (u s) (fun k => u s k - v s k) m + bil F c (fun k => u s k - v s k) (v s) m)
        - ν * (w m ^ 2 * (u s m - v s m))))
    (G := fun s => ∑ k ∈ F, (w k * u s k) ^ 2
      + (∑ k ∈ F, v s k ^ 2 + ∑ k ∈ F, (w k * v s k) ^ 2)) hν hS0
    (fun _ _ => sum_nonneg fun _ _ => sq_nonneg _) (fun s hs => ?_)
    (fun s hs => add_le_add (flow_enstrophy_le hν hc le_rfl hu hEu hs.1)
      (add_le_add (hEanti s hs.1) (flow_enstrophy_le hν hc le_rfl hv hEv hs.1)))
    (fun s hs => ?_) (by simp [h0]) (t := t) ⟨ht, le_rfl⟩
  · funext k
    by_cases hk : k ∈ F
    · have := (sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).1 hZ k hk
      exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)
    · rw [hu.supp t ht k hk, hv.supp t ht k hk]
  · refine HasDerivAt.fun_sum fun m hm => ?_
    convert ((hu.deriv s hs.1 m hm).sub (hv.deriv s hs.1 m hm)).fun_pow 2 using 1
    have b := bil_sub F c (u s) (v s) m
    simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, Pi.sub_apply]
    linear_combination (2 * (u s m - v s m)) * b
  · have h := difference_rate_le (F := F) (w := w) (i := fun k => (1 + w k ^ 2)⁻¹)
      (ν := ν) (μ := ν⁻¹) hν.le (by positivity) (mul_inv_cancel₀ hν.ne')
      (fun k => inv_mul_cancel₀ (by positivity)) (u := u s) (v := v s)
      (z := fun k => u s k - v s k) (hv.supp s hs.1)
      (fun k hk => by rw [hu.supp s hs.1 k hk, hv.supp s hs.1 k hk, sub_zero])
      (fun m _ => abs_bil_le hc (u s) (fun k => u s k - v s k) m)
      (fun m _ => abs_bil_le hc (fun k => u s k - v s k) (v s) m)
    refine h.trans (le_of_eq ?_)
    rw [← hS]; ring

end QOU.FluidDynamics.ModalFlow
