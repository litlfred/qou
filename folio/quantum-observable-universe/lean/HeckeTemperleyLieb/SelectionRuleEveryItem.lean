import HeckeTemperleyLieb.QHookDimension
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-! # The selection rule for one and three components: the whole statement over a ring

The quantum dimension of a shape is `[n]!` divided by the product of the quantum integers of the
hooks. Over a commutative ring the quotient is replaced by its defining equation: `D` is a quantum
dimension of the shape when `D · ∏ [hook] = [n]!`. Over an ordered ring with `q > 0` the product is
positive, so there is at most one such `D`; for the shapes used here it exists. -/

set_option autoImplicit false

namespace QOU.Mass.SelectionRule

/-- The quantum integer `[n] = q^(n-1) + q^(n-3) + ⋯ + q^(1-n)`, with `qi` the inverse of `q`. -/
def qInteger {R : Type*} [CommRing R] (q qi : R) (n : ℕ) : R :=
  ((List.range n).map fun t => q ^ (n - 1 - t) * qi ^ t).sum

/-- `D` is the quantum dimension of the shape `l`: `D` times the product of the quantum integers of
the hook lengths of `l` is the quantum factorial of the number of boxes. -/
def IsQDim {R : Type*} [CommRing R] (q qi : R) (l : List ℕ) (D : R) : Prop :=
  D * ((hooks l).map (qInteger q qi)).prod
    = ((List.range l.sum).map fun i => qInteger q qi (i + 1)).prod

/-- The partitions of `2` and of `4`. -/
theorem partitions_two_four (l : List ℕ) :
    (l.Pairwise (· ≥ ·) ∧ (∀ a ∈ l, 0 < a) ∧ l.sum = 2 ↔ l ∈ [[2], [1, 1]]) ∧
    (l.Pairwise (· ≥ ·) ∧ (∀ a ∈ l, 0 < a) ∧ l.sum = 4 ↔
      l ∈ [[4], [3, 1], [2, 2], [2, 1, 1], [1, 1, 1, 1]]) := by
  rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨f, t⟩⟩⟩⟩⟩ <;>
    simp only [List.pairwise_cons, List.Pairwise.nil, List.mem_cons, List.not_mem_nil,
      List.sum_cons, List.sum_nil, List.cons.injEq, forall_eq_or_imp, forall_eq, ge_iff_le, false_implies, implies_true,
      and_true, true_and, or_false, false_or, and_false, reduceCtorEq] <;>
    constructor <;> constructor <;> intro h <;> first | omega | (exfalso; exact h)

/-- **The selection rule at one and three components, every item.** Let `R` be an ordered commutative
ring in which `2` is invertible (`2 e = 1`), and let `q > 0` with `q qi = 1`. The quantum dimensions
of the partitions of `2` and of `4` exist and are unique, and with `h = q - q⁻¹`: half the sum over
the partitions of `2` is `1`, and a quarter of the sum over the partitions of `4` is
`(3 q² + 4 + 3 q⁻²) / 4 = 5/2 + (3/4) h²`. -/
theorem selection_rule_every_item {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi e : R} (hq : 0 < q) (h : q * qi = 1) (he : 2 * e = 1) :
    (∀ l : List ℕ, (l.Pairwise (· ≥ ·) ∧ (∀ a ∈ l, 0 < a) ∧ l.sum = 2 ↔ l ∈ [[2], [1, 1]]) ∧
      (l.Pairwise (· ≥ ·) ∧ (∀ a ∈ l, 0 < a) ∧ l.sum = 4 ↔
        l ∈ [[4], [3, 1], [2, 2], [2, 1, 1], [1, 1, 1, 1]])) ∧
    (∀ l ∈ [[2], [1, 1], [4], [3, 1], [2, 2], [2, 1, 1], [1, 1, 1, 1]], ∃! D : R, IsQDim q qi l D) ∧
    (∀ a b : R, IsQDim q qi [2] a → IsQDim q qi [1, 1] b → e * (a + b) = 1) ∧
    ∀ a b c d f : R, IsQDim q qi [4] a → IsQDim q qi [3, 1] b → IsQDim q qi [2, 2] c →
      IsQDim q qi [2, 1, 1] d → IsQDim q qi [1, 1, 1, 1] f →
      e ^ 2 * (a + b + c + d + f) = e ^ 2 * (3 * q ^ 2 + 4 + 3 * qi ^ 2) ∧
      e ^ 2 * (a + b + c + d + f) = 5 * e + 3 * e ^ 2 * (q - qi) ^ 2 := by
  have hqi : 0 < qi := (pos_iff_pos_of_mul_pos (h ▸ one_pos)).1 hq
  have h1 : qInteger q qi 1 = 1 := by simp [qInteger]
  have h2 : qInteger q qi 2 = q + qi := by simp [qInteger, List.range_succ]
  have h3 : qInteger q qi 3 = q ^ 2 + 1 + qi ^ 2 := by simp [qInteger, List.range_succ, h]; ring
  have h4 : qInteger q qi 4 = (q + qi) * (q ^ 2 + qi ^ 2) := by
    simp [qInteger, List.range_succ]; ring
  have p2 : 0 < q + qi := by positivity
  have p3 : 0 < q ^ 2 + 1 + qi ^ 2 := by positivity
  have p4 : 0 < q ^ 2 + qi ^ 2 := by positivity
  have k4 : hooks [4] = [4, 3, 2, 1] := by decide
  have k31 : hooks [3, 1] = [4, 2, 1, 1] := by decide
  have k22 : hooks [2, 2] = [3, 2, 2, 1] := by decide
  have k211 : hooks [2, 1, 1] = [4, 1, 2, 1] := by decide
  have k1111 : hooks [1, 1, 1, 1] = [4, 3, 2, 1] := by decide
  have key : ∀ (l : List ℕ) (P v : R), 0 < P → ((hooks l).map (qInteger q qi)).prod = P →
      ((List.range l.sum).map fun i => qInteger q qi (i + 1)).prod = v * P →
      ∀ D, IsQDim q qi l D ↔ D = v := fun l P v hP e1 e2 D => by
    rw [IsQDim, e1, e2]
    exact ⟨fun hD => mul_right_cancel₀ hP.ne' hD, fun hD => by rw [hD]⟩
  have d2 := key [2] (q + qi) 1 p2 (by simp [hooks_two, h1, h2])
    (by simp [List.range_succ, h1, h2])
  have d11 := key [1, 1] (q + qi) 1 p2 (by simp [hooks_one_one, h1, h2])
    (by simp [List.range_succ, h1, h2])
  have F : ((List.range 4).map fun i => qInteger q qi (i + 1)).prod
      = (q + qi) ^ 2 * (q ^ 2 + 1 + qi ^ 2) * (q ^ 2 + qi ^ 2) := by
    simp [List.range_succ, h1, h2, h3, h4]; ring
  have d4 := key [4] ((q + qi) ^ 2 * (q ^ 2 + 1 + qi ^ 2) * (q ^ 2 + qi ^ 2)) 1 (by positivity)
    (by simp [k4, h1, h2, h3, h4]; ring) (by rw [one_mul]; exact F)
  have d31 := key [3, 1] ((q + qi) ^ 2 * (q ^ 2 + qi ^ 2)) (q ^ 2 + 1 + qi ^ 2) (by positivity)
    (by simp [k31, h1, h2, h4]; ring) (F.trans (by ring))
  have d22 := key [2, 2] ((q + qi) ^ 2 * (q ^ 2 + 1 + qi ^ 2)) (q ^ 2 + qi ^ 2) (by positivity)
    (by simp [k22, h1, h2, h3]; ring) (F.trans (by ring))
  have d211 := key [2, 1, 1] ((q + qi) ^ 2 * (q ^ 2 + qi ^ 2)) (q ^ 2 + 1 + qi ^ 2) (by positivity)
    (by simp [k211, h1, h2, h4]; ring) (F.trans (by ring))
  have d1111 := key [1, 1, 1, 1] ((q + qi) ^ 2 * (q ^ 2 + 1 + qi ^ 2) * (q ^ 2 + qi ^ 2)) 1
    (by positivity) (by simp [k1111, h1, h2, h3, h4]; ring) (by rw [one_mul]; exact F)
  have ex : ∀ (l : List ℕ) (v : R), (∀ D, IsQDim q qi l D ↔ D = v) → ∃! D : R, IsQDim q qi l D :=
    fun l v hl => ⟨v, (hl v).2 rfl, fun D hD => (hl D).1 hD⟩
  refine ⟨partitions_two_four, ?_, fun a b ha hb => ?_, fun a b c d f ha hb hc hd hf => ?_⟩
  · intro l hl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hl
    rcases hl with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [ex _ _ d2, ex _ _ d11, ex _ _ d4, ex _ _ d31, ex _ _ d22, ex _ _ d211, ex _ _ d1111]
  · rw [(d2 a).1 ha, (d11 b).1 hb]; linear_combination he
  · rw [(d4 a).1 ha, (d31 b).1 hb, (d22 c).1 hc, (d211 d).1 hd, (d1111 f).1 hf]
    exact ⟨by ring, by linear_combination (6 * e ^ 2) * h + 5 * e * he⟩

end QOU.Mass.SelectionRule
