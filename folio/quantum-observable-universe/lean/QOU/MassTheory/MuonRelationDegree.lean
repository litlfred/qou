import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# How much mass a relation of degree `d` removes from a freely dressed state

The vacuum ring on two letters has `n + 1` states in degree `n`, and a state dressed freely by it weighs `(1 - p)⁻²` times the undressed
state. Suppose the lowest state satisfies relations, the first one in degree `d`. Multiples of that relation are removed, and since the
ring has no zero divisors there are at least `n + 1` of them in degree `n + d` (`removed_ge`). At most everything of degree `d` and above
is removed. So the share of the mass that is lost lies between `p ^ d` and `p ^ d * (1 + d * (1 - p))` (`loss_ge`, `loss_le`).

If instead the lowest state satisfies no relation, nothing is lost: every module that contains it weighs at least as much
(`mass_ge_of_free`). Sums are finite, so no limit is taken. No measured value enters.
-/

namespace QOU.MassTheory.MuonRelationDegree

open Finset

/-- **Multiples of a relation.** If multiplication by a relation embeds the `n + 1` states of degree `n` into the removed states `I`,
then at least `n + 1` states are removed. -/
theorem removed_ge {R V I : Type*} [CommRing R] [Nontrivial R] [AddCommGroup V] [Module R V] [AddCommGroup I] [Module R I]
    [Module.Finite R I] {n : ℕ} (hV : Module.finrank R V = n + 1) (f : V →ₗ[R] I) (hf : Function.Injective f) :
    n + 1 ≤ Module.finrank R I :=
  hV ▸ LinearMap.finrank_le_finrank_of_injective hf

/-- The numbers `r n` of states removed in degree `n` when the first relation has degree `d`. -/
structure Removed (d : ℕ) (r : ℕ → ℕ) : Prop where
  low : ∀ n < d, r n = 0
  multiples : ∀ n, n + 1 ≤ r (n + d)
  bounded : ∀ n, r n ≤ n + 1

variable {E : Type*} [CommRing E]

/-- The count of the first `N` degrees, in closed form. -/
theorem count_closed (p : E) (N : ℕ) :
    (1 - p) ^ 2 * ∑ n ∈ range N, ((n : E) + 1) * p ^ n = 1 - p ^ N * (1 + N * (1 - p)) := by
  induction N with
  | zero => simp
  | succ N ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

variable [LinearOrder E] [IsStrictOrderedRing E]

omit [LinearOrder E] [IsStrictOrderedRing E] in
theorem removed_low_sum {d : ℕ} {r : ℕ → ℕ} (h : Removed d r) (p : E) : ∑ n ∈ range d, (r n : E) * p ^ n = 0 :=
  sum_eq_zero fun n hn => by rw [h.low n (mem_range.mp hn)]; simp

/-- **Least loss.** A first relation of degree `d` removes at least the share `p ^ d` of the full count. -/
theorem loss_ge {d : ℕ} {r : ℕ → ℕ} (h : Removed d r) {p : E} (hp : 0 ≤ p) (N : ℕ) :
    p ^ d * ∑ n ∈ range N, ((n : E) + 1) * p ^ n ≤ ∑ n ∈ range (d + N), (r n : E) * p ^ n := by
  rw [sum_range_add, removed_low_sum h, zero_add, mul_sum]
  refine sum_le_sum fun n _ => ?_
  have h1 : (n : E) + 1 ≤ (r (d + n) : E) := by rw [add_comm d n]; exact_mod_cast h.multiples n
  calc p ^ d * (((n : E) + 1) * p ^ n) = ((n : E) + 1) * p ^ (d + n) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right h1 (pow_nonneg hp _)

/-- **Greatest loss.** A first relation of degree `d` removes at most the share `p ^ d * (1 + d * (1 - p))`. -/
theorem loss_le {d : ℕ} {r : ℕ → ℕ} (h : Removed d r) {p : E} (hp : 0 ≤ p) (hp1 : p ≤ 1) (N : ℕ) :
    (1 - p) ^ 2 * ∑ n ∈ range (d + N), (r n : E) * p ^ n ≤ p ^ d * (1 + d * (1 - p)) := by
  have h1 : ∑ n ∈ range (d + N), (r n : E) * p ^ n + ∑ n ∈ range d, ((n : E) + 1) * p ^ n
      ≤ ∑ n ∈ range (d + N), ((n : E) + 1) * p ^ n := by
    rw [sum_range_add, sum_range_add (fun n => ((n : E) + 1) * p ^ n), removed_low_sum h, zero_add, add_comm]
    gcongr with n _
    exact_mod_cast h.bounded (d + n)
  have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (1 - p))
  rw [mul_add, count_closed, count_closed] at h2
  have h3 : 0 ≤ p ^ (d + N) * (1 + ((d + N : ℕ) : E) * (1 - p)) :=
    mul_nonneg (pow_nonneg hp _) (add_nonneg zero_le_one (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hp1)))
  linarith

/-- **No relation, no loss.** If a state of degree `0` satisfies no relation, its multiples give at least `n + 1` states in each degree
of the module, and every truncated count is at least the full one. -/
theorem mass_ge_of_free {a : ℕ → ℕ} (h : ∀ n, n + 1 ≤ a n) {p : E} (hp : 0 ≤ p) (N : ℕ) :
    ∑ n ∈ range N, ((n : E) + 1) * p ^ n ≤ ∑ n ∈ range N, (a n : E) * p ^ n :=
  sum_le_sum fun n _ => mul_le_mul_of_nonneg_right (by exact_mod_cast h n) (pow_nonneg hp _)

/-- Both bounds are attained: one relation and its multiples, and everything from degree `d` on. -/
theorem removed_single (d : ℕ) : Removed d fun n => n + 1 - d :=
  ⟨fun n hn => by omega, fun n => by omega, fun n => by omega⟩

theorem removed_all (d : ℕ) : Removed d fun n => if n < d then 0 else n + 1 :=
  ⟨fun n hn => by simp [hn], fun n => by simp, fun n => by split <;> omega⟩

end QOU.MassTheory.MuonRelationDegree
