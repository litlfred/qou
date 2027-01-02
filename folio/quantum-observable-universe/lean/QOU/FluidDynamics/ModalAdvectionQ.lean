/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.FluidDynamics.CascadeClosure
import QOU.FluidDynamics.ModalAdvection

/-!
# The stated `L²` bounds fail for the balanced quantum integers

The balanced quantum integers `[k]_q`, `q ≥ 1`, are increasing and positive for `k ≥ 1`, so the
counterexample of `ModalAdvection` applies to them. Over an ordered commutative ring in which
the inverses that occur are given.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalAdvection

open Finset CascadeClosure

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem qNum_succ (q p : K) (k : ℕ) : qNum q p (k + 1) = q * qNum q p k + p ^ k := by
  rw [qNum, sum_range_succ, qNum, mul_sum]
  congr 1
  · refine sum_congr rfl fun j hj => ?_
    rw [mem_range] at hj
    rw [show k + 1 - 1 - j = (k - 1 - j) + 1 by omega, pow_succ]; ring
  · simp

theorem weights_qNum {q p : K} (hq : 1 ≤ q) (p0 : 0 < p) {i : ℕ → K}
    (hi : ∀ k, 1 ≤ k → qNum q p k * i k = 1) : Weights (qNum q p) i where
  mono := monotone_nat_of_le_succ fun k => by
    have h0 : 0 ≤ qNum q p k := sum_nonneg fun j _ => by positivity
    rw [qNum_succ]
    have := pow_pos p0 k
    nlinarith [mul_nonneg (sub_nonneg.2 hq) h0]
  zero := by simp [qNum]
  one := by simp [qNum]
  inv := hi

/-- **Both bounds with the plain norm fail, for every constant `C`**, for velocities with
finitely many modes and the weights `[k]_q`. -/
theorem stated_bounds_fail {q p : K} (hq : 1 ≤ q) (p0 : 0 < p) {i : ℕ → K}
    (hi : ∀ k, 1 ≤ k → qNum q p k * i k = 1) {ν μ : K} (hν : 0 < ν) (hμ : ν * μ = 1) (C : ℕ)
    {κ : K} (hκ : 16 * ((C : K) + 1) * κ = 1) :
    (∃ (R : ℕ) (v : ℕ → K),
      (C : K) * (energy v R * enstrophy (qNum q p) v R) < advSq (qNum q p) v R) ∧
    ∃ (R : ℕ) (v : ℕ → K), ((C : K) * energy v R * μ - ν) * enstrophy (qNum q p) v R
      < enstrophyRate (qNum q p) v ν R :=
  ⟨ladyzhenskaya_fails (weights_qNum hq p0 hi) C,
    enstrophy_rate_bound_fails (weights_qNum hq p0 hi) hν hμ C hκ⟩

end QOU.FluidDynamics.ModalAdvection
