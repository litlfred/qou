import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Sum

/-!
# Newton forward differences and the Newton kernel, over a generic commutative ring

Moved out of `QOU.Transcendental.Zeta.HasseConvergence` (strangler paydown, Hasse family).
Nothing here is analytic. For any sequence `f : ℕ → R` over a commutative ring `R`:

* `fwdDiff n f = Σ_{k ≤ n} (−1)^k C(n,k) f(k)`, the `n`-th forward difference at `0`.
* `fwdDiff_zero`: `fwdDiff 0 f = f 0`.
* `fwdDiff_shift_mul`: the shift recurrence
  `Δ_{m+1}((k+1) f) = (m+2) Δ_{m+1} f − (m+1) Δ_m f`, from
  `(k+1) C(m+1,k)`-type binomial identity `C(m,k)(m+1) = C(m+1,k)(m+1−k)`.
* `newtonKernel n x = x (1−x)^n`, the Newton kernel as a polynomial in `x`.
* `newtonKernel_expand`: `Σ_{k ≤ n} (−1)^k C(n,k) x^{k+1} = x (1−x)^n`.
* `newtonKernel_nonneg`, `newtonKernel_le`: for `0 ≤ x ≤ 1` in an ordered ring,
  `0 ≤ x(1−x)^n ≤ x`.

The analytic reading (`x = e^{−t}`) is done by the caller.
-/

set_option autoImplicit false

namespace QOU.Core.NewtonDifference

open Finset

section Ring
variable {R : Type*} [CommRing R]

/-- The `n`-th forward difference at `0` of a sequence. -/
def fwdDiff (n : ℕ) (f : ℕ → R) : R :=
  ∑ k ∈ range (n + 1), (-1 : R) ^ k * (n.choose k : R) * f k

theorem fwdDiff_zero (f : ℕ → R) : fwdDiff 0 f = f 0 := by simp [fwdDiff]

/-- **Shift recurrence.** Multiplying the sequence by `k + 1` gives
`Δ_{m+1}((k+1) f) = (m+2) Δ_{m+1} f − (m+1) Δ_m f`. -/
theorem fwdDiff_shift_mul (m : ℕ) (f : ℕ → R) :
    fwdDiff (m + 1) (fun k => ((k : R) + 1) * f k)
      = ((m : R) + 2) * fwdDiff (m + 1) f - ((m : R) + 1) * fwdDiff m f := by
  have hB : ((m : R) + 1) * fwdDiff m f = ∑ k ∈ range (m + 1 + 1),
      ((m : R) + 1) * ((-1 : R) ^ k * (m.choose k : R) * f k) := by
    rw [Finset.sum_range_succ, Nat.choose_succ_self, fwdDiff, Finset.mul_sum]; simp
  rw [hB, fwdDiff, fwdDiff, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ m + 1 := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
  have hc : (m.choose k : R) * (m + 1) = ((m + 1).choose k : R) * ((m + 1 : R) - k) := by
    have := congrArg (fun x : ℕ => (x : R)) (Nat.choose_mul_succ_eq m k)
    push_cast [Nat.cast_sub hk'] at this; exact this
  linear_combination ((-1 : R) ^ k * f k) * hc

/-- Scalars pull out of a forward difference. -/
theorem fwdDiff_mul_left (n : ℕ) (c : R) (f : ℕ → R) :
    fwdDiff n (fun k => c * f k) = c * fwdDiff n f := by
  rw [fwdDiff, fwdDiff, Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- **Pascal step.** `Δ_{n+1} f = Δ_n f − Δ_n (f ∘ succ)`, from
`C(n+1, k+1) = C(n, k) + C(n, k+1)`. -/
theorem fwdDiff_succ (n : ℕ) (f : ℕ → R) :
    fwdDiff (n + 1) f = fwdDiff n f - fwdDiff n (fun i => f (i + 1)) := by
  have h1 : fwdDiff n f = ∑ k ∈ range (n + 1 + 1), (-1 : R) ^ k * (n.choose k : R) * f k := by
    rw [Finset.sum_range_succ _ (n + 1), Nat.choose_succ_self]; simp [fwdDiff]
  have h2 : ∀ k : ℕ, (-1 : R) ^ (k + 1) * (((n + 1).choose (k + 1) : ℕ) : R) * f (k + 1)
      = (-1 : R) ^ (k + 1) * (n.choose (k + 1) : R) * f (k + 1)
        - (-1 : R) ^ k * (n.choose k : R) * f (k + 1) := fun k => by
    rw [Nat.choose_succ_succ']; push_cast; ring
  rw [h1, fwdDiff, fwdDiff, Finset.sum_range_succ', Finset.sum_range_succ' _ (n + 1)]
  simp only [h2, Finset.sum_sub_distrib]
  simp only [pow_zero, Nat.choose_zero_right, Nat.cast_one, one_mul]
  ring

/-- **Composition of differences.** `Δ_{j+k} f = Δ_j (i ↦ Δ_k (l ↦ f (i + l)))`: the operator
`(1 − E)^{j+k}` is `(1 − E)^j (1 − E)^k`, `E` the shift. -/
theorem fwdDiff_add (j k : ℕ) (f : ℕ → R) :
    fwdDiff (j + k) f = fwdDiff j (fun i => fwdDiff k (fun l => f (i + l))) := by
  induction j generalizing f with
  | zero => simp only [zero_add, fwdDiff_zero]
  | succ j ih =>
    rw [show j + 1 + k = j + k + 1 by omega, fwdDiff_succ, ih, ih, fwdDiff_succ j]
    congr 1
    congr 1
    funext i
    congr 1
    funext l
    rw [add_right_comm]

/-- The Newton kernel as a polynomial in `x`. -/
def newtonKernel (n : ℕ) (x : R) : R := x * (1 - x) ^ n

/-- Binomial expansion of the Newton kernel. -/
theorem newtonKernel_expand (n : ℕ) (x : R) :
    ∑ k ∈ range (n + 1), (-1 : R) ^ k * (n.choose k : R) * x ^ (k + 1) = newtonKernel n x := by
  rw [newtonKernel, show 1 - x = -x + 1 by ring, add_pow, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [neg_pow, one_pow]
  ring

end Ring

section Ordered
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem newtonKernel_nonneg (n : ℕ) {x : R} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    0 ≤ newtonKernel n x :=
  mul_nonneg h0 (pow_nonneg (by linarith) _)

theorem newtonKernel_le (n : ℕ) {x : R} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    newtonKernel n x ≤ x :=
  mul_le_of_le_one_right h0 (pow_le_one₀ (by linarith) (by linarith))

end Ordered

end QOU.Core.NewtonDifference
