/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Algebraic Stuffle Product & Truncated Multiple Zeta Identities (`MathlibExt.MultipleZeta`)

Pure combinatorial and generic-field `[Field K]` / `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
formalisation (`0` `ℝ`/`ℂ` imports, `0 sorry`) of the quasi-shuffle (stuffle) product and finite
truncated multiple zeta identities:

* `stuffle`, `Admissible`, `admissible_of_mem_stuffle`: combinatorial stuffle product on words in `ℕ`
  and closure of admissible words (`s_i ≥ 1`, `s_1 ≥ 2`).
* `zetaTruncField` & `zetaTruncField_mul`: over **any `[Field K]`**, the truncated multiple zeta
  sum `ζ_N(s₁, …, s_k) = ∑_{N ≥ n₁ > ⋯ > n_k ≥ 1} ∏ n_i^{-s_i}` satisfies the exact stuffle
  product law `ζ_N(u) * ζ_N(v) = ∑_{w ∈ u ∗ v} ζ_N(w)` at every truncation level `N : ℕ`.
* `zetaTruncField_nonneg` & `zetaTruncField_monotone`: nonnegativity and monotonicity over any
  strict ordered field `K`.
* `sum_telescope_field`: Euler's finite telescoping identity
  `∑_{k < M} 1 / ((n+1)(k+1)(n+k+2)) = (ζ_{n+1}(1) - ∑_{i ≤ n} 1/(M+i+1)) / (n+1)²` over any
  characteristic-zero field `K`.
* `geom_pair_identity_field`: Granville–Zagier depth-two geometric-progression identity
  `∑_{j=2}^{k+2} 1 / ((a+b)^j a^{k+3-j}) + 1 / (b (a+b)^{k+2}) = 1 / (a^{k+1} b (a+b))` over any
  field `K` (`a ≠ 0`, `b ≠ 0`, `a + b ≠ 0`).

The archimedean `ciSup` convergence `mzv : List ℕ → ℝ`, `ENNReal` double-series rearrangements, and
`π²/6, π⁴/90, π⁴/120, π⁴/360` evaluations live behind `QOU/Transcendental/MathlibExt/MultipleZetaReal.lean`,
`MultipleZetaEuler.lean`, and `MultipleZetaSum.lean`.

TODO upstream: `Mathlib.Combinatorics.QuasiShuffle` — stuffle product and truncated MZV homomorphism over fields.

-- Ref: [ihara-kaneko-zagier2006] K. Ihara, M. Kaneko, D. Zagier, Compos. Math. 142 (2006) 307–338.
-- Ref: [kontsevich-zagier2001] M. Kontsevich, D. Zagier, Mathematics Unlimited — 2001 and Beyond, 771–808.
-/

set_option autoImplicit false

namespace MZV

open Finset

/-! ## Combinatorial Stuffle Product & Admissibility -/

/-- The **stuffle** (quasi-shuffle, harmonic) product of two words, as a list of words counted
with multiplicity. -/
def stuffle : List ℕ → List ℕ → List (List ℕ)
  | [], v => [v]
  | a :: u, [] => [a :: u]
  | a :: u, b :: v =>
      (stuffle u (b :: v)).map (a :: ·) ++ (stuffle (a :: u) v).map (b :: ·) ++
        (stuffle u v).map ((a + b) :: ·)
termination_by u v => u.length + v.length

@[simp] theorem stuffle_nil_left (v : List ℕ) : stuffle [] v = [v] := by
  simp [stuffle]

@[simp] theorem stuffle_nil_right (u : List ℕ) : stuffle u [] = [u] := by
  cases u <;> simp [stuffle]

/-- Recursive unfolding of `stuffle` on two non-empty words. -/
theorem stuffle_cons_cons (a b : ℕ) (u v : List ℕ) :
    stuffle (a :: u) (b :: v) =
      (stuffle u (b :: v)).map (a :: ·) ++ (stuffle (a :: u) v).map (b :: ·) ++
        (stuffle u v).map ((a + b) :: ·) := by
  rw [stuffle]

/-- A word is **admissible** when every letter is at least `1` and the first is at least `2`. -/
def Admissible (l : List ℕ) : Prop := (∀ s ∈ l, 1 ≤ s) ∧ ∀ s ∈ l.head?, 2 ≤ s

/-- Singleton `[s]` is admissible whenever `2 ≤ s`. -/
theorem admissible_singleton {s : ℕ} (hs : 2 ≤ s) : Admissible [s] :=
  ⟨by simp; omega, by simpa using hs⟩

private theorem pos_of_mem_stuffle : ∀ u v : List ℕ, (∀ s ∈ u, 1 ≤ s) → (∀ s ∈ v, 1 ≤ s) →
    ∀ w ∈ stuffle u v, ∀ s ∈ w, 1 ≤ s := by
  intro u
  induction u with
  | nil => intro v _ hv w hw; simp at hw; subst hw; exact hv
  | cons a u ihu =>
    intro v
    induction v with
    | nil => intro hu _ w hw; simp at hw; subst hw; exact hu
    | cons b v ihv =>
      intro hu hv w hw
      have ha : 1 ≤ a := hu a (by simp)
      have hb : 1 ≤ b := hv b (by simp)
      have hu' : ∀ s ∈ u, 1 ≤ s := fun s hs => hu s (by simp [hs])
      have hv' : ∀ s ∈ v, 1 ≤ s := fun s hs => hv s (by simp [hs])
      rw [stuffle_cons_cons] at hw
      simp only [List.mem_append, List.mem_map] at hw
      rcases hw with (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩
      · intro s hs
        rcases List.mem_cons.mp hs with rfl | hs
        · exact ha
        · exact ihu (b :: v) hu' hv x hx s hs
      · intro s hs
        rcases List.mem_cons.mp hs with rfl | hs
        · exact hb
        · exact ihv hu hv' x hx s hs
      · intro s hs
        rcases List.mem_cons.mp hs with rfl | hs
        · omega
        · exact ihu v hu' hv' x hx s hs

/-- Every word in the stuffle product of two admissible words is admissible. -/
theorem admissible_of_mem_stuffle {u v : List ℕ} (hu : Admissible u) (hv : Admissible v) :
    ∀ w ∈ stuffle u v, Admissible w := by
  intro w hw
  refine ⟨pos_of_mem_stuffle u v hu.1 hv.1 w hw, ?_⟩
  rcases u with _ | ⟨a, u⟩
  · simp at hw; subst hw; exact hv.2
  rcases v with _ | ⟨b, v⟩
  · simp at hw; subst hw; exact hu.2
  have ha : 2 ≤ a := hu.2 a (by simp)
  have hb : 2 ≤ b := hv.2 b (by simp)
  rw [stuffle_cons_cons] at hw
  simp only [List.mem_append, List.mem_map] at hw
  rcases hw with (⟨x, _, rfl⟩ | ⟨x, _, rfl⟩) | ⟨x, _, rfl⟩ <;> intro s hs <;>
    simp at hs <;> omega

/-! ## Truncated Multiple Zeta Sums & Exact Stuffle Homomorphism Over `[Field K]` -/

/-- Truncated multiple zeta sum `ζ_N(s₁, …, s_k) = ∑_{N ≥ n₁ > ⋯ > n_k ≥ 1} ∏ n_i^{-s_i}`
over an arbitrary field `K` (computable `def` whenever `K` has computable field operations). -/
def zetaTruncField {K : Type*} [Field K] : List ℕ → ℕ → K
  | [], _ => 1
  | s :: l, N => ∑ n ∈ range N, (1 / ((n : K) + 1) ^ s) * zetaTruncField l n

@[simp] theorem zetaTruncField_nil {K : Type*} [Field K] (N : ℕ) :
    zetaTruncField (K := K) [] N = 1 := rfl

/-- Recursive unfolding of `zetaTruncField (s :: l) N`. -/
theorem zetaTruncField_cons {K : Type*} [Field K] (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTruncField (K := K) (s :: l) N =
      ∑ n ∈ range N, (1 / ((n : K) + 1) ^ s) * zetaTruncField l n := rfl

@[simp] theorem zetaTruncField_cons_zero {K : Type*} [Field K] (s : ℕ) (l : List ℕ) :
    zetaTruncField (K := K) (s :: l) 0 = 0 := by
  simp [zetaTruncField_cons]

/-- One-step truncation increment `ζ_{N+1}(s :: l) = ζ_N(s :: l) + (N + 1)^{-s} ζ_N(l)`. -/
theorem zetaTruncField_cons_succ {K : Type*} [Field K] (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTruncField (K := K) (s :: l) (N + 1) =
      zetaTruncField (s :: l) N + (1 / ((N : K) + 1) ^ s) * zetaTruncField l N := by
  simp [zetaTruncField_cons, sum_range_succ]

private theorem sum_cons_succ_field {K : Type*} [Field K] (c : ℕ) (ws : List (List ℕ)) (N : ℕ) :
    (ws.map fun w => zetaTruncField (K := K) (c :: w) (N + 1)).sum =
      (ws.map fun w => zetaTruncField (K := K) (c :: w) N).sum +
        (1 / ((N : K) + 1) ^ c) * (ws.map fun w => zetaTruncField (K := K) w N).sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, zetaTruncField_cons_succ]
    ring

/-- **The stuffle relation for truncated sums over ANY field `K`:**
for every `N : ℕ` and `u, v : List ℕ`, `ζ_N(u) * ζ_N(v) = ∑_{w ∈ u ∗ v} ζ_N(w)`. -/
theorem zetaTruncField_mul {K : Type*} [Field K] (N : ℕ) : ∀ u v : List ℕ,
    zetaTruncField (K := K) u N * zetaTruncField (K := K) v N =
      ((stuffle u v).map fun w => zetaTruncField (K := K) w N).sum := by
  induction N with
  | zero =>
    intro u v
    rcases u with _ | ⟨a, u⟩
    · simp
    rcases v with _ | ⟨b, v⟩
    · simp
    simp only [stuffle_cons_cons, List.map_append, List.map_map, List.sum_append,
      Function.comp_def, zetaTruncField_cons_zero]
    simp
  | succ N ih =>
    intro u v
    rcases u with _ | ⟨a, u⟩
    · simp
    rcases v with _ | ⟨b, v⟩
    · simp
    have h0 := ih (a :: u) (b :: v)
    have h1 := ih u (b :: v)
    have h2 := ih (a :: u) v
    have h3 := ih u v
    rw [stuffle_cons_cons, List.map_append, List.map_append, List.map_map, List.map_map,
      List.map_map] at h0 ⊢
    simp only [List.sum_append, Function.comp_def] at h0 ⊢
    rw [sum_cons_succ_field, sum_cons_succ_field, sum_cons_succ_field,
      zetaTruncField_cons_succ, zetaTruncField_cons_succ, ← h1, ← h2, ← h3, pow_add]
    simp only [one_div, mul_inv]
    linear_combination h0

/-- Nonnegativity of `zetaTruncField` over any strict ordered field `K`. -/
theorem zetaTruncField_nonneg {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    ∀ (l : List ℕ) (N : ℕ), 0 ≤ zetaTruncField (K := K) l N
  | [], _ => by simp
  | s :: l, N => by
    rw [zetaTruncField_cons]
    exact sum_nonneg fun n _ => mul_nonneg (by positivity) (zetaTruncField_nonneg l n)

/-- Monotonicity of `N ↦ zetaTruncField l N` over any strict ordered field `K`. -/
theorem zetaTruncField_monotone {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (l : List ℕ) : Monotone (zetaTruncField (K := K) l) := by
  cases l with
  | nil => intro _ _ _; simp
  | cons s l =>
    refine monotone_nat_of_le_succ fun N => ?_
    rw [zetaTruncField_cons_succ]
    have h1 := zetaTruncField_nonneg (K := K) l N
    have h2 : (0 : K) ≤ 1 / ((N : K) + 1) ^ s := by positivity
    nlinarith

/-! ## Finite Euler Telescoping & Granville–Zagier Geometric Pair Identity Over `[Field K]` -/

private theorem shift_sum_field {K : Type*} [Field K] (M n : ℕ) :
    ∑ i ∈ range (n + 1), 1 / (((M + 1 : ℕ) : K) + i + 1) =
      ∑ i ∈ range (n + 1), 1 / ((M : K) + i + 1) - 1 / ((M : K) + 1) +
        1 / ((M : K) + n + 2) := by
  have h1 := sum_range_succ' (fun i : ℕ => 1 / ((M : K) + i + 1)) (n + 1)
  have h2 := sum_range_succ (fun i : ℕ => 1 / ((M : K) + i + 1)) (n + 1)
  have h3 : ∑ i ∈ range (n + 1), 1 / (((M + 1 : ℕ) : K) + i + 1) =
      ∑ i ∈ range (n + 1), 1 / ((M : K) + ((i : K) + 1) + 1) := by
    apply sum_congr rfl; intro i _; push_cast; ring_nf
  rw [h3]
  push_cast at h1 h2
  have e1 : (M : K) + ((n : K) + 1) + 1 = (M : K) + n + 2 := by ring
  rw [e1] at h2
  simp only [add_zero] at h1
  linear_combination h2 - h1

/-- **Euler's finite telescoping identity over any characteristic-zero field `K`:**
`∑_{k < M} 1 / ((n+1)(k+1)(n+k+2)) = (ζ_{n+1}(1) - ∑_{i ≤ n} 1 / (M+i+1)) / (n+1)²`. -/
theorem sum_telescope_field {K : Type*} [Field K] [CharZero K] (n M : ℕ) :
    ∑ k ∈ range M, 1 / (((n : K) + 1) * ((k : K) + 1) * ((n : K) + k + 2)) =
      (zetaTruncField (K := K) [1] (n + 1) -
        ∑ i ∈ range (n + 1), 1 / ((M : K) + i + 1)) / ((n : K) + 1) ^ 2 := by
  induction M with
  | zero =>
    simp [zetaTruncField_cons]
  | succ M ih =>
    have hn : (n : K) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
    have hm : (M : K) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero M
    have hnm : (n : K) + M + 2 ≠ 0 := by
      exact_mod_cast (show n + M + 2 ≠ 0 by omega)
    rw [sum_range_succ, ih, shift_sum_field,
      show (M : K) + (n : K) + 2 = (n : K) + (M : K) + 2 by ring]
    field_simp [hn, hm, hnm]
    ring

/-- **Granville–Zagier depth-two geometric progression identity over ANY field `K`:**
For `a ≠ 0`, `b ≠ 0`, `a + b ≠ 0`, and `k : ℕ` (weight `w = k + 3`),
`∑_{j=2}^{k+2} 1 / ((a+b)^j a^{k+3-j}) + 1 / (b (a+b)^{k+2}) = 1 / (a^{k+1} b (a+b))`. -/
theorem geom_pair_identity_field {K : Type*} [Field K] {a b : K}
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a + b ≠ 0) (k : ℕ) :
    ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 - j)) + 1 / (b * (a + b) ^ (k + 2)) =
      1 / (a ^ (k + 1) * b * (a + b)) := by
  induction k with
  | zero =>
    simp only [zero_add, show Ico 2 3 = {2} from rfl, sum_singleton]
    norm_num
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-(a + b)⁻¹*(a*a⁻¹*b⁻¹*(a + b)⁻¹ - a⁻¹*b⁻¹ + a⁻¹*(a + b)⁻¹ + b⁻¹*(a
        + b)⁻¹)) * (mul_inv_cancel₀ ha) + (-a*a⁻¹^2*(a + b)⁻¹*(a*b⁻¹*(a + b)⁻¹ + b*b⁻¹*(a
        + b)⁻¹ - b⁻¹ + (a + b)⁻¹)) * (mul_inv_cancel₀ hb) + (a*b*a⁻¹^2*b⁻¹^2*(a
        + b)⁻¹) * (mul_inv_cancel₀ hab)
  | succ k ih =>
    rw [show k + 1 + 3 = (k + 3) + 1 by ring, sum_Ico_succ_top (by omega),
      show k + 3 + 1 - (k + 3) = 1 by omega]
    have hs : ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 + 1 - j)) =
        (1 / a) * ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 - j)) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro j hj
      rw [show k + 3 + 1 - j = (k + 3 - j) + 1 by have := (mem_Ico.mp hj).2; omega, pow_succ]
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · ring
    rw [hs, eq_sub_of_add_eq ih]
    field_simp [ha, hb, hab]
    ring

end MZV
