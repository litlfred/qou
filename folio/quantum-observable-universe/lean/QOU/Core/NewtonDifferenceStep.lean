import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr

/-!
# QOU.Core.NewtonDifferenceStep — forward differences over a commutative ring

The finite-place half of the Hasse–Sondow continuation of `ζ`
(`QOU.Transcendental.Zeta.HasseConvergence`). For `f : ℕ → R` over any commutative ring,
`Δ_n f = Σ_{k ≤ n} (−1)^k C(n,k) f(k)`. Two facts carry the continuation step `s ↦ s − 1`, and
neither needs analysis:

* `newtonDiff_succ_natMul` (**the shift recurrence**): multiplying `f(k)` by `k + 1` gives
  `Δ_{m+1}((k+1) f) = (m+2) Δ_{m+1} f − (m+1) Δ_m f`. At `f(k) = (k+1)^{−s}` this is
  `Δ_n(s − 1) = (n+1) Δ_n(s) − n Δ_{n−1}(s)`; the identity is
  `(k+1) C(m+1,k) = (m+2) C(m+1,k) − (m+1) C(m,k)`, i.e. Pascal's rule.
* `size_newtonDiff_succ_natMul_le` (**one step down costs one factor of `n + 1`**): for any size
  function `v : R → S` into an ordered commutative ring that is subadditive on differences and
  satisfies `v(n·a) ≤ n·v(a)`, a bound `v(Δ_m f) ≤ C (m+1)^i` for every `m` gives
  `v(Δ_n((k+1) f)) ≤ 2C (n+1)^{i+1}`. The complex norm is one such `v`.

No `ℝ`, no field, no limit. Sorry-free, axiom-free.
-/

namespace QOU.Core.NewtonDifferenceStep

open Finset

variable {R : Type*} [CommRing R]

/-- The `n`-th (signed) forward difference `Δ_n f = Σ_{k ≤ n} (−1)^k C(n,k) f(k)`. -/
def newtonDiff (f : ℕ → R) (n : ℕ) : R :=
  ∑ k ∈ range (n + 1), (-1 : R) ^ k * (n.choose k : R) * f k

@[simp] theorem newtonDiff_zero (f : ℕ → R) : newtonDiff f 0 = f 0 := by
  simp [newtonDiff]

/-- **The shift recurrence.** `Δ_{m+1}((k+1) f) = (m+2) Δ_{m+1} f − (m+1) Δ_m f`. -/
theorem newtonDiff_succ_natMul (f : ℕ → R) (m : ℕ) :
    newtonDiff (fun k => ((k : R) + 1) * f k) (m + 1) =
      (m + 2 : R) * newtonDiff f (m + 1) - (m + 1 : R) * newtonDiff f m := by
  have hB : (m + 1 : R) * newtonDiff f m = ∑ k ∈ range (m + 1 + 1),
      (m + 1 : R) * ((-1 : R) ^ k * (m.choose k : R) * f k) := by
    rw [Finset.sum_range_succ, Nat.choose_succ_self, newtonDiff, Finset.mul_sum]; simp
  rw [hB, newtonDiff, newtonDiff, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ m + 1 := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
  have hc : (m.choose k : R) * (m + 1) = ((m + 1).choose k : R) * ((m + 1 : R) - k) := by
    have := congrArg (fun x : ℕ => (x : R)) (Nat.choose_mul_succ_eq m k)
    push_cast [Nat.cast_sub hk'] at this; exact this
  linear_combination ((-1 : R) ^ k * f k) * hc

/-- **One step down costs one factor of `n + 1`.** `v` is any size function into an ordered
commutative ring with `v(a − b) ≤ v a + v b` and `v(n·a) ≤ n·v a` for natural `n`. -/
theorem size_newtonDiff_succ_natMul_le {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (v : R → S) (hv0 : ∀ a, 0 ≤ v a)
    (hvsub : ∀ a b, v (a - b) ≤ v a + v b) (hvnat : ∀ (n : ℕ) a, v ((n : R) * a) ≤ n * v a)
    {f : ℕ → R} {C : S} {i : ℕ} (h : ∀ m : ℕ, v (newtonDiff f m) ≤ C * ((m : S) + 1) ^ i)
    (n : ℕ) :
    v (newtonDiff (fun k => ((k : R) + 1) * f k) n) ≤ 2 * C * ((n : S) + 1) ^ (i + 1) := by
  have hC0 : 0 ≤ C := by
    have := (hv0 _).trans (h 0); simpa using this
  rcases n with _ | m
  · have h0 := h 0
    simp only [newtonDiff_zero, Nat.cast_zero, zero_add, one_mul, one_pow, mul_one] at h0 ⊢
    nlinarith
  · rw [newtonDiff_succ_natMul]
    have h1 := h (m + 1)
    have h2 := h m
    push_cast at h1 ⊢
    have hm : ((m : S) + 1) ^ i ≤ ((m : S) + 1 + 1) ^ i :=
      pow_le_pow_left₀ (by positivity) (by linarith) i
    calc v ((m + 2 : R) * newtonDiff f (m + 1) - (m + 1 : R) * newtonDiff f m)
        ≤ v ((m + 2 : R) * newtonDiff f (m + 1)) + v ((m + 1 : R) * newtonDiff f m) :=
          hvsub _ _
      _ ≤ ((m : S) + 2) * (C * ((m : S) + 1 + 1) ^ i) + ((m : S) + 1) * (C * ((m : S) + 1) ^ i) := by
          have a := hvnat (m + 2) (newtonDiff f (m + 1))
          have b := hvnat (m + 1) (newtonDiff f m)
          push_cast at a b
          have a' := a.trans (mul_le_mul_of_nonneg_left h1 (by positivity))
          have b' := b.trans (mul_le_mul_of_nonneg_left h2 (by positivity))
          linarith
      _ ≤ 2 * C * ((m : S) + 1 + 1) ^ (i + 1) := by
          rw [pow_succ]
          nlinarith [mul_le_mul_of_nonneg_left hm (show 0 ≤ C * ((m : S) + 1) by positivity),
            pow_nonneg (show (0 : S) ≤ (m : S) + 1 + 1 by positivity) i]

end QOU.Core.NewtonDifferenceStep
