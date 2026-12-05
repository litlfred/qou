import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-!
# QOU.Core.LiouvilleGeneral — Liouville's theorem over an ordered commutative ring

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:55Z:
"Liouville over comm ring R?").

Liouville's argument needs neither a field nor `ℝ`. Its inputs:

* a densely ordered commutative ring `K` (the real place: `ℚ`, a real number
  field, any ordered `ℚ`-algebra); no division is used;
* a subring `Z` of **integers** that is *discrete*: every nonzero `z ∈ Z` has
  `|z| ≥ 1` (the product formula, read at the real place);
* stages `sₙ` with a tail rate, denominators `Dₙ > 0` that clear `P`:
  `Dₙᵈ·P(sₙ) ∈ Z`.

Then (`not_root_general`): *if `C·rₙ·Dₙᵈ < 1` eventually for every `C` and the
stages take infinitely many values, the stage values `P(sₙ)` do not tend to `0`.*
`QOU.Core.Profile.not_root_of_liouvilleScale` is the case `K = ℚ`, `Z = ℤ`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LiouvilleGeneral

open Polynomial

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem pow_sub_pow_le (M : K) (hM : 0 ≤ M) :
    ∀ k : ℕ, ∃ L : K, 0 ≤ L ∧ ∀ a b : K, |a| ≤ M → |b| ≤ M →
      |a ^ k - b ^ k| ≤ L * |a - b| := by
  intro k
  induction k with
  | zero => exact ⟨0, le_rfl, fun a b _ _ => by simp⟩
  | succ k ih =>
    obtain ⟨L, hL0, hL⟩ := ih
    refine ⟨M * L + M ^ k, by positivity, fun a b ha hb => ?_⟩
    have e : a ^ (k + 1) - b ^ (k + 1) = a * (a ^ k - b ^ k) + b ^ k * (a - b) := by ring
    rw [e]
    calc |a * (a ^ k - b ^ k) + b ^ k * (a - b)|
        ≤ |a| * |a ^ k - b ^ k| + |b| ^ k * |a - b| := by
          refine (abs_add_le _ _).trans (le_of_eq ?_)
          rw [abs_mul, abs_mul, abs_pow]
      _ ≤ M * (L * |a - b|) + M ^ k * |a - b| := by
          gcongr
          exact hL a b ha hb
      _ = (M * L + M ^ k) * |a - b| := by ring

/-- Polynomials over `K` are Lipschitz on boxes. -/
theorem exists_lipschitz (P : K[X]) (M : K) (hM : 0 ≤ M) :
    ∃ L : K, 0 ≤ L ∧ ∀ a b : K, |a| ≤ M → |b| ≤ M →
      |P.eval a - P.eval b| ≤ L * |a - b| := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨L₁, h₁0, h₁⟩ := hp
    obtain ⟨L₂, h₂0, h₂⟩ := hq
    refine ⟨L₁ + L₂, by positivity, fun a b ha hb => ?_⟩
    rw [eval_add, eval_add]
    calc |p.eval a + q.eval a - (p.eval b + q.eval b)|
        = |(p.eval a - p.eval b) + (q.eval a - q.eval b)| := by ring_nf
      _ ≤ |p.eval a - p.eval b| + |q.eval a - q.eval b| := abs_add_le _ _
      _ ≤ L₁ * |a - b| + L₂ * |a - b| := add_le_add (h₁ a b ha hb) (h₂ a b ha hb)
      _ = (L₁ + L₂) * |a - b| := by ring
  | monomial k c =>
    obtain ⟨L, hL0, hL⟩ := pow_sub_pow_le M hM k
    refine ⟨|c| * L, by positivity, fun a b ha hb => ?_⟩
    rw [eval_monomial, eval_monomial, ← mul_sub, abs_mul, mul_assoc]
    exact mul_le_mul_of_nonneg_left (hL a b ha hb) (abs_nonneg c)

/-- **Liouville over an ordered commutative ring with discrete integers.** -/
theorem not_root_general [DenselyOrdered K] (Z : Subring K) (hZ : ∀ z ∈ Z, z ≠ 0 → 1 ≤ |z|)
    (s rate den : ℕ → K) (tail : ∀ n m, n ≤ m → |s m - s n| ≤ rate n)
    (hden : ∀ n, 0 < den n) (P : K[X]) (hP0 : P ≠ 0) (d : ℕ)
    (hint : ∀ n, den n ^ d * P.eval (s n) ∈ Z)
    (hscale : ∀ C : K, ∃ N, ∀ n, N ≤ n → C * rate n * den n ^ d < 1)
    (hinj : Function.Injective s) :
    ¬ ∀ ε : K, 0 < ε → ∃ N, ∀ n, N ≤ n → |P.eval (s n)| ≤ ε := by
  intro hP
  set M := |s 0| + rate 0
  have hb : ∀ n, |s n| ≤ M := fun n => by
    have h := tail 0 n (Nat.zero_le n)
    calc |s n| = |(s n - s 0) + s 0| := by ring_nf
      _ ≤ |s n - s 0| + |s 0| := abs_add_le _ _
      _ ≤ M := by simp only [M]; linarith
  have hM : 0 ≤ M := (abs_nonneg _).trans (hb 0)
  obtain ⟨L, hL0, hLip⟩ := exists_lipschitz P M hM
  have hup : ∀ n, |P.eval (s n)| ≤ L * rate n := fun n => by
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨N, hN⟩ := hP ε hε
    set m := max n N
    have h1 := hN m (le_max_right _ _)
    have h2 := hLip (s n) (s m) (hb n) (hb m)
    have h3 := tail n m (le_max_left _ _)
    rw [abs_sub_comm] at h3
    calc |P.eval (s n)| = |(P.eval (s n) - P.eval (s m)) + P.eval (s m)| := by ring_nf
      _ ≤ |P.eval (s n) - P.eval (s m)| + |P.eval (s m)| := abs_add_le _ _
      _ ≤ L * |s n - s m| + ε := add_le_add h2 h1
      _ ≤ L * rate n + ε := by gcongr
  obtain ⟨N, hN⟩ := hscale L
  have hzero : ∀ n, N ≤ n → P.eval (s n) = 0 := by
    intro n hn
    by_contra hne
    have hD : 0 < den n ^ d := pow_pos (hden n) d
    have hz := hZ _ (hint n) (mul_ne_zero hD.ne' hne)
    rw [abs_mul, abs_of_pos hD] at hz
    have h1 : 1 ≤ den n ^ d * (L * rate n) :=
      hz.trans (mul_le_mul_of_nonneg_left (hup n) hD.le)
    have h2 := hN n hn
    nlinarith
  have hmem : ∀ k : ℕ, s (N + k) ∈ (P.roots.toFinset : Set K) := by
    intro k
    rw [Finset.mem_coe, Multiset.mem_toFinset, mem_roots hP0, IsRoot.def]
    exact hzero (N + k) (Nat.le_add_right N k)
  have hinj' : Function.Injective fun k : ℕ => s (N + k) :=
    fun a b h => by simpa using hinj h
  exact Set.infinite_of_injective_forall_mem hinj' hmem (P.roots.toFinset.finite_toSet)

end QOU.Core.LiouvilleGeneral
