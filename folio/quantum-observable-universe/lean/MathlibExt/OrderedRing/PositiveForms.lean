import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Weak duality for positive semidefinite programs over an ordered commutative ring

`R` is a linearly ordered commutative ring and `ι` a finite index type. A form is a table
`M : ι → ι → R`; it is positive semidefinite (`IsPSD`) when it is symmetric and
`∑ᵢⱼ vᵢ Mᵢⱼ vⱼ ≥ 0` for every `v`. The pairing is `⟪S, X⟫ = ∑ᵢⱼ Sᵢⱼ Xⱼᵢ`.

* `pair_nonneg`: `⟪S, X⟫ ≥ 0` for positive semidefinite `S` and `X`. The proof completes squares:
  if `d = S_aa > 0` then `d S = s sᵀ + S'`, where `s` is the row `a` of `S` and `S'` is positive
  semidefinite with row `a` equal to `0`; if `S_aa = 0` the row `a` of `S` is already `0`. So the
  rows are removed one after the other. There is no division, no square root and no eigenvalue.
* `sdp_weak_duality`: weak duality, equality for zero slack, and optimality of such a pair.
-/

namespace MathlibExt.OrderedRing.PositiveForms

open Finset

variable {R : Type*} [CommRing R] {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- The pairing `⟪Y, Z⟫ = ∑ᵢⱼ Yᵢⱼ Zⱼᵢ`, the trace of the product. -/
def pair (Y Z : ι → ι → R) : R := ∑ i, ∑ j, Y i j * Z j i

/-- The value `∑ᵢⱼ vᵢ Mᵢⱼ vⱼ` of a form. -/
def quad (M : ι → ι → R) (v : ι → R) : R := ∑ i, ∑ j, v i * M i j * v j

theorem pair_add_left (Y Y' Z : ι → ι → R) :
    pair (fun i j => Y i j + Y' i j) Z = pair Y Z + pair Y' Z := by
  simp only [pair, add_mul, sum_add_distrib]

theorem pair_sum_left (y : κ → R) (A : κ → ι → ι → R) (Z : ι → ι → R) :
    pair (fun i j => ∑ k, y k * A k i j) Z = ∑ k, y k * pair (A k) Z := by
  simp only [pair, sum_mul, mul_sum]
  rw [sum_comm (s := (univ : Finset κ))]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun k _ => sum_congr rfl fun j _ => mul_assoc _ _ _

/-- The form along `α w + β e_a`. -/
theorem quad_line [DecidableEq ι] {M : ι → ι → R} (hM : ∀ i j, M i j = M j i) (w : ι → R)
    (a : ι) (α β : R) :
    quad M (fun i => α * w i + if i = a then β else 0) =
      α ^ 2 * quad M w + 2 * α * β * (∑ j, M a j * w j) + β ^ 2 * M a a := by
  have e : ∀ i j, (α * w i + if i = a then β else 0) * M i j * (α * w j + if j = a then β else 0)
      = α ^ 2 * (w i * M i j * w j) + (if j = a then α * β * (M j i * w i) else 0)
        + (if i = a then α * β * (M i j * w j) + (if j = a then β ^ 2 * M i j else 0) else 0) := by
    intro i j
    rw [hM j i]
    split_ifs <;> ring
  have e1 : ∀ i, ∑ j, (if i = a then α * β * (M i j * w j) + (if j = a then β ^ 2 * M i j else 0)
      else 0) = if i = a then α * β * (∑ j, M i j * w j) + β ^ 2 * M i a else 0 := by
    intro i
    split_ifs with h
    · simp only [sum_add_distrib, sum_ite_eq', mem_univ, if_true, mul_sum]
    · simp
  simp only [quad, e, sum_add_distrib, e1, sum_ite_eq', mem_univ, if_true, ← mul_sum]
  ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- Positive semidefinite: symmetric with non-negative values. -/
def IsPSD (M : ι → ι → R) : Prop := (∀ i j, M i j = M j i) ∧ ∀ v, 0 ≤ quad M v

omit [IsStrictOrderedRing R] in
/-- Diagonal entries are non-negative. -/
theorem IsPSD.diag [DecidableEq ι] {M : ι → ι → R} (hM : IsPSD M) (a : ι) : 0 ≤ M a a := by
  have h := hM.2 (fun i => 0 * (0 : R) + if i = a then 1 else 0)
  rw [quad_line hM.1 (fun _ => 0)] at h
  simpa using h

/-- A zero on the diagonal forces a zero row. -/
theorem IsPSD.row_eq_zero [DecidableEq ι] {M : ι → ι → R} (hM : IsPSD M) {a : ι} (ha : M a a = 0)
    (j : ι) : M a j = 0 := by
  have h := hM.2 (fun i => M a j * (if i = j then 1 else 0) + if i = a then -(M j j + 1) else 0)
  rw [quad_line hM.1 (fun i => if i = j then 1 else 0)] at h
  have hq : quad M (fun i => if i = j then 1 else 0) = M j j := by simp [quad]
  have hl : (∑ i, M a i * if i = j then 1 else 0) = M a j := by simp
  rw [hq, hl, ha] at h
  have hj := hM.diag j
  by_contra hne
  have hpos : 0 < M a j ^ 2 := by positivity
  nlinarith

/-- Completing the square: `d M - m mᵀ` is positive semidefinite, `d = M_aa > 0`, `m` the row. -/
theorem IsPSD.schur [DecidableEq ι] {M : ι → ι → R} (hM : IsPSD M) {a : ι} (ha : 0 < M a a) :
    IsPSD (fun i j => M a a * M i j - M a i * M a j) := by
  refine ⟨fun i j => by simp only [hM.1 i j]; ring, fun w => ?_⟩
  have h := hM.2 (fun i => M a a * w i + if i = a then -(∑ j, M a j * w j) else 0)
  rw [quad_line hM.1] at h
  have e : quad (fun i j => M a a * M i j - M a i * M a j) w
      = M a a * quad M w - (∑ j, M a j * w j) ^ 2 := by
    rw [pow_two, sum_mul_sum]
    simp only [quad, mul_sum, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  rw [e]
  refine nonneg_of_mul_nonneg_right (a := M a a) ?_ ha
  linarith

/-- **The pairing of two positive semidefinite forms is non-negative.** -/
theorem pair_nonneg [DecidableEq ι] {S X : ι → ι → R} (hS : IsPSD S) (hX : IsPSD X) : 0 ≤ pair S X := by
  have key : ∀ s : Finset ι, ∀ S : ι → ι → R, IsPSD S → (∀ i ∉ s, ∀ j, S i j = 0) → 0 ≤ pair S X := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro S _ h0
      have : pair S X = 0 := by simp [pair, h0]
      exact this.ge
    | insert a s ha ih =>
      intro S hS h0
      rcases (hS.diag a).eq_or_lt with hd | hd
      · refine ih S hS fun i hi j => ?_
        by_cases hia : i = a
        · rw [hia]; exact hS.row_eq_zero hd.symm j
        · exact h0 i (by simp [hia, hi]) j
      · have h1 := ih _ (hS.schur hd) (fun i hi j => by
          by_cases hia : i = a
          · rw [hia]; ring
          · have hz := h0 i (by simp [hia, hi])
            rw [hz j, hS.1 a i, hz a]; ring)
        have h2 := hX.2 (S a)
        have e : S a a * pair S X
            = pair (fun i j => S a a * S i j - S a i * S a j) X + quad X (S a) := by
          simp only [pair, quad, mul_sum, ← sum_add_distrib]
          exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [hX.1 i j]; ring
        refine nonneg_of_mul_nonneg_right (a := S a a) ?_ hd
        rw [e]; exact add_nonneg h1 h2
  exact key univ S hS fun i hi => absurd (mem_univ i) hi

/-- A primal feasible point. -/
def Primal (A : κ → ι → ι → R) (b : κ → R) (X : ι → ι → R) : Prop :=
  (∀ k, pair (A k) X = b k) ∧ IsPSD X

/-- A dual feasible pair. -/
def Dual (C : ι → ι → R) (A : κ → ι → ι → R) (y : κ → R) (S : ι → ι → R) : Prop :=
  (∀ i j, (∑ k, y k * A k i j) + S i j = C i j) ∧ IsPSD S

omit [IsStrictOrderedRing R] in
/-- The duality gap is the pairing of the slack with the primal point. -/
theorem gap {C : ι → ι → R} {A : κ → ι → ι → R} {b : κ → R} {X S : ι → ι → R} {y : κ → R}
    (hX : Primal A b X) (hS : Dual C A y S) : pair C X = ∑ k, b k * y k + pair S X := by
  have hC : C = fun i j => (∑ k, y k * A k i j) + S i j := by
    funext i j; exact (hS.1 i j).symm
  rw [hC, pair_add_left, pair_sum_left]
  exact congrArg (· + _) (sum_congr rfl fun k _ => by rw [hX.1 k, mul_comm])

/-- **Weak duality over an ordered commutative ring**, with the zero-slack certificate. -/
theorem sdp_weak_duality [DecidableEq ι] (C : ι → ι → R) (A : κ → ι → ι → R) (b : κ → R) :
    (∀ S X : ι → ι → R, IsPSD S → IsPSD X → 0 ≤ pair S X) ∧
    (∀ X y S, Primal A b X → Dual C A y S → ∑ k, b k * y k ≤ pair C X) ∧
    ∀ X y S, Primal A b X → Dual C A y S → pair S X = 0 →
      ∑ k, b k * y k = pair C X ∧ (∀ X', Primal A b X' → pair C X ≤ pair C X') ∧
        ∀ y' S', Dual C A y' S' → ∑ k, b k * y' k ≤ ∑ k, b k * y k := by
  have weak : ∀ X y S, Primal A b X → Dual C A y S → ∑ k, b k * y k ≤ pair C X := by
    intro X y S hX hS
    rw [gap hX hS]; exact le_add_of_nonneg_right (pair_nonneg hS.2 hX.2)
  refine ⟨fun S X hS hX => pair_nonneg hS hX, weak, fun X y S hX hS h0 => ?_⟩
  have e : ∑ k, b k * y k = pair C X := by rw [gap hX hS, h0, add_zero]
  exact ⟨e, fun X' hX' => e ▸ weak X' y S hX' hS, fun y' S' hS' => e ▸ weak X y' S' hX hS'⟩

end MathlibExt.OrderedRing.PositiveForms
