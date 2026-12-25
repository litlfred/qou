import MathlibExt.KanComplex.HomotopyGroup
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The relation between the faces of a simplex in a homotopy group

Let `f 0, …, f (n + 3)` be spheres of dimension `n + 2 ≥ 2` in a Kan complex that are the faces of an
`(n + 3)`-simplex. Then `f 0 - f 1 + f 2 - … = 0` in the homotopy group, which is written
multiplicatively here (`SSet.KanPi.prod_faces`). This is the homotopy addition theorem.

The proof moves the first member of the family that is not constant to the next place, one step at a
time: `f p` and `f (p + 1)` are replaced by `1` and `f (p + 1) - f p`. Two consecutive rows of a set of
labels are the family before and after the step. The other rows have at most three members that are
not constant, at consecutive places, so they are known to bound.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial Finset

universe u

namespace SSet

namespace Sphere

variable {X : SSet.{u}} {x : X _⦋0⦌} {n : ℕ}

/-- The family moved by `p` places. -/
def shift (p : ℕ) (f : ℕ → Sphere x n) (j : ℕ) : Sphere x n := if j < p then 1 else f (j - p)

theorem row_shift (p : ℕ) (c : ℕ → ℕ → Sphere x n) (m : ℕ) :
    row (fun i j => if i < p then 1 else c (i - p) (j - p)) (m + p) = shift p (row c m) := by
  funext j
  by_cases h : j < p
  · simp only [row, shift, if_pos h, if_pos (show j < m + p by omega)]
  · obtain ⟨l, rfl⟩ : ∃ l, j = l + p := ⟨j - p, by omega⟩
    have h₁ : ¬ l + p < p := by omega
    have h₂ : ¬ m + p < p := by omega
    simp only [row, shift, if_neg h₁, if_neg h₂, Nat.add_sub_cancel, Nat.add_lt_add_iff_right,
      show l + p + 1 - p = l + 1 by omega]

/-- `Bounds.of_ten` at the places after `p`. -/
theorem Bounds.of_ten_shift [HornFilling X]
    {c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ : Sphere x n} (p k : ℕ) (hk : k + p < n + 4)
    (h : ∀ m < 5, m ≠ k →
      Bounds (shift p (tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ m))) :
    Bounds (shift p (tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ k)) := by
  let c := ten c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄
  have hc (m : ℕ) : row c m = tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ m :=
    funext fun j => row_ten ..
  rw [← hc, ← row_shift]
  refine Bounds.of_labels _ _ hk fun m hm hmk => ?_
  by_cases hp : m < p
  · refine bounds_one.congr fun j _ => ?_
    simp only [row, if_pos hp]
    split_ifs <;> first | rfl | omega
  · obtain ⟨l, rfl⟩ : ∃ l, m = l + p := ⟨m - p, by omega⟩
    rw [row_shift, hc]
    by_cases h5 : l < 5
    · exact h l h5 fun h => hmk (by rw [h])
    · obtain ⟨l, rfl⟩ : ∃ i, l = i + 5 := ⟨l - 5, by omega⟩
      refine bounds_one.congr fun j _ => ?_
      simp only [shift, tenRow]
      split_ifs <;> rfl

theorem bounds_shift_pair (a : Sphere x n) (p q : ℕ) (hq : q + p < n + 2) {f : ℕ → Sphere x n}
    (hf : ∀ j, f j = if j = q ∨ j = q + 1 then a else 1) : Bounds (shift p f) :=
  (bounds_pair a (q + p) hq).congr fun j _ => by
    simp only [shift, hf]
    split_ifs <;> first | rfl | omega

theorem shift_four_succ (p : ℕ) (a b c : Sphere x n) :
    shift (p + 1) (four a b c 1) = shift p (four 1 a b c) := by
  funext j
  rcases lt_trichotomy j p with h | rfl | h
  · simp only [shift, if_pos h, if_pos (Nat.lt_succ_of_lt h)]
  · simp only [shift, if_pos (Nat.lt_succ_self j), lt_irrefl, if_false, Nat.sub_self, four]
  · obtain ⟨l, rfl⟩ : ∃ l, j = l + (p + 1) := ⟨j - (p + 1), by omega⟩
    have h₁ : ¬ l + (p + 1) < p + 1 := by omega
    have h₂ : ¬ l + (p + 1) < p := by omega
    simp only [shift, if_neg h₁, if_neg h₂, Nat.add_sub_cancel,
      show l + (p + 1) - p = l + 1 by omega]
    rcases l with _ | _ | _ | _ | l <;> rfl

end Sphere

namespace KanPi

open Sphere

variable {X : SSet.{u}} [HornFilling X] {x : X _⦋0⦌} {n : ℕ}

/-- The relation given by three consecutive spheres, at any place. -/
theorem bounds_shift_iff (p : ℕ) (hp : p < n + 2) :
    ∀ {a b c : Sphere x (n + 1)}, Bounds (shift p (four a b c 1)) ↔ mk b = mk a * mk c := by
  induction p with
  | zero => exact fun {a b c} => bounds_iff₃.trans (by rw [mul_comm])
  | succ p ih =>
    intro a b c
    rw [shift_four_succ, mul_comm, ← ih (by omega)]
    have h₀ : Bounds (shift p (four 1 1 c c)) := bounds_shift_pair c p 2 (by omega) fun j => by
      rcases j with _ | _ | _ | _ | j <;> simp [four]
    have h₂ : Bounds (shift p (four 1 a a 1)) := bounds_shift_pair a p 1 (by omega) fun j => by
      rcases j with _ | _ | _ | _ | j <;> simp [four]
    have h₄ : Bounds (shift p (four c c 1 1)) := bounds_shift_pair c p 0 (by omega) fun j => by
      rcases j with _ | _ | _ | _ | j <;> simp [four]
    constructor <;> intro h
    · refine Bounds.of_ten_shift (c₀₁ := 1) (c₀₂ := 1) (c₀₃ := c) (c₀₄ := c) (c₁₂ := a) (c₁₃ := b)
        (c₁₄ := c) (c₂₃ := a) (c₂₄ := 1) (c₃₄ := 1) p 3 (by omega) fun m hm hk => ?_
      interval_cases m
      exacts [h₀, h, h₂, absurd rfl hk, h₄]
    · refine Bounds.of_ten_shift (c₀₁ := 1) (c₀₂ := 1) (c₀₃ := c) (c₀₄ := c) (c₁₂ := a) (c₁₃ := b)
        (c₁₄ := c) (c₂₃ := a) (c₂₄ := 1) (c₃₄ := 1) p 1 (by omega) fun m hm hk => ?_
      interval_cases m
      exacts [h₀, absurd rfl hk, h₂, h, h₄]

/-- The labels for one step: row `p + 3` is `f`, and row `p + 2` is the next family. -/
def stepLabels (f : ℕ → Sphere x n) (p : ℕ) (w y : Sphere x n) (a b : ℕ) : Sphere x n :=
  if a = p then (if b = p + 1 then w else if b = p + 3 then f p else 1)
  else if a = p + 1 then (if b = p + 2 then y else if b = p + 3 then f (p + 1) else 1)
  else if a = p + 2 then f (b - 1) else if a = p + 3 then f (b - 1) else 1

omit [HornFilling X] in
theorem row_stepLabels_source {f : ℕ → Sphere x n} {p : ℕ} (h1 : ∀ j < p, f j = 1)
    (w y : Sphere x n) (j : ℕ) : row (stepLabels f p w y) (p + 3) j = f j := by
  by_cases hj : j < p
  · rw [h1 j hj]
    simp only [row, stepLabels]
    split_ifs <;> first | rfl | omega
  · simp only [row, stepLabels]
    split_ifs <;> first | rfl | omega | (refine congrArg f ?_; omega)

omit [HornFilling X] in
theorem row_stepLabels_target {f : ℕ → Sphere x n} {p : ℕ} (h1 : ∀ j < p, f j = 1)
    (w y : Sphere x n) (j : ℕ) : row (stepLabels f p w y) (p + 2) j =
      if j = p then 1 else if j = p + 1 then y else f j := by
  by_cases hj : j < p
  · rw [h1 j hj]
    simp only [row, stepLabels]
    split_ifs <;> first | rfl | omega
  · simp only [row, stepLabels]
    split_ifs <;> first | rfl | omega

omit [HornFilling X] in
theorem row_stepLabels_left (f : ℕ → Sphere x n) (p : ℕ) (w y : Sphere x n) (j : ℕ) :
    shift p (four w 1 (f p) 1) j = row (stepLabels f p w y) p j := by
  by_cases hj : j < p
  · simp only [shift, row, stepLabels, if_pos hj]
    split_ifs <;> first | rfl | omega
  · obtain ⟨l, rfl⟩ : ∃ l, j = l + p := ⟨j - p, by omega⟩
    simp only [shift, row, stepLabels, if_neg hj, Nat.add_sub_cancel, if_pos]
    rcases l with _ | _ | _ | _ | l <;> simp only [four] <;>
      split_ifs <;> first | rfl | omega

omit [HornFilling X] in
theorem row_stepLabels_right (f : ℕ → Sphere x n) (p : ℕ) (w y : Sphere x n) (j : ℕ) :
    shift p (four w y (f (p + 1)) 1) j = row (stepLabels f p w y) (p + 1) j := by
  by_cases hj : j < p
  · simp only [shift, row, stepLabels, if_pos hj]
    split_ifs <;> first | rfl | omega
  · obtain ⟨l, rfl⟩ : ∃ l, j = l + p := ⟨j - p, by omega⟩
    simp only [shift, row, stepLabels, if_neg hj, Nat.add_sub_cancel]
    rcases l with _ | _ | _ | _ | l <;> simp only [four] <;>
      split_ifs <;> first | rfl | omega

/-- One step: the first member that is not constant moves to the next place. -/
theorem exists_step (f : ℕ → Sphere x (n + 1)) (p : ℕ) (hp : p < n + 2) (h : Bounds f)
    (h1 : ∀ j < p, f j = 1) : ∃ y : Sphere x (n + 1), mk y = mk (f (p + 1)) / mk (f p) ∧
      Bounds (fun j => if j = p then 1 else if j = p + 1 then y else f j) := by
  obtain ⟨w, hw⟩ := mk_surjective (mk (f p))⁻¹
  obtain ⟨y, hy⟩ := mk_surjective (mk (f (p + 1)) / mk (f p))
  refine ⟨y, hy, ?_⟩
  refine (Bounds.of_labels (stepLabels f p w y) (p + 2) (by omega) fun m hm hmk => ?_).congr
    fun j _ => row_stepLabels_target h1 w y j
  by_cases h₃ : m = p + 3
  · subst h₃
    exact h.congr fun j _ => (row_stepLabels_source h1 w y j).symm
  by_cases h₀ : m = p
  · subst h₀
    exact ((bounds_shift_iff m hp (a := w) (b := 1) (c := f m)).mpr (by
      rw [hw, mk_one, inv_mul_cancel])).congr fun j _ => row_stepLabels_left f m w y j
  by_cases h₁ : m = p + 1
  · subst h₁
    exact ((bounds_shift_iff p hp (a := w) (b := y) (c := f (p + 1))).mpr (by
      rw [hw, hy, div_eq_inv_mul])).congr fun j _ => row_stepLabels_right f p w y j
  by_cases h₄ : m < p
  · refine bounds_one.congr fun j _ => ?_
    simp only [row, stepLabels]
    split_ifs <;> first | rfl | omega
  · refine (bounds_pair (f (m - 1)) (p + 2) (by omega)).congr fun j _ => ?_
    simp only [row, stepLabels]
    split_ifs <;> first | rfl | omega

/-- **The faces of a simplex, if they are spheres, have alternating sum zero in the homotopy group.** -/
theorem prod_faces (f : ℕ → Sphere x (n + 1)) (h : Bounds f) :
    ∏ j ∈ range (n + 4), mk (f j) ^ ((-1 : ℤ) ^ j) = 1 := by
  have key : ∀ q p, q + p = n + 2 → ∀ f : ℕ → Sphere x (n + 1), Bounds f → (∀ j < p, f j = 1) →
      ∏ j ∈ range (n + 4), mk (f j) ^ ((-1 : ℤ) ^ j) = 1 := by
    intro q
    induction q with
    | zero =>
      intro p hp f hf h1
      obtain rfl : p = n + 2 := by omega
      have h₁ : mk (f (n + 2)) = mk (f (n + 3)) := by
        rw [← one_mul (mk (f (n + 3))), ← mk_one, ← bounds_shift_iff (n + 1) (by omega)]
        refine hf.congr fun j hj => ?_
        by_cases hj' : j < n + 1
        · rw [h1 j (by omega), shift, if_pos hj']
        · obtain ⟨l, rfl⟩ : ∃ l, j = l + (n + 1) := ⟨j - (n + 1), by omega⟩
          rw [shift, if_neg hj', Nat.add_sub_cancel]
          rcases l with _ | _ | _ | l
          · exact h1 _ (by omega)
          · exact congrArg f (by omega)
          · exact congrArg f (by omega)
          · omega
      rw [prod_range_succ, prod_range_succ, prod_eq_one, one_mul, h₁,
        show (-1 : ℤ) ^ (n + 3) = -(-1) ^ (n + 2) by rw [pow_succ, mul_neg_one],
        zpow_neg, mul_inv_cancel]
      intro j hj
      rw [h1 j (mem_range.mp hj), mk_one, one_zpow]
    | succ q ih =>
      intro p hp f hf h1
      obtain ⟨y, hy, hg⟩ := exists_step f p (by omega) hf h1
      have h₁ := ih (p + 1) (by omega) _ hg fun j hj => by
        by_cases h : j = p
        · rw [if_pos h]
        · rw [if_neg h, if_neg (by omega), h1 j (by omega)]
      rw [← div_one (∏ j ∈ _, _)]
      conv_lhs => rw [← h₁]
      rw [← prod_div_distrib,
        prod_eq_mul p (p + 1) (by omega) (fun j _ hj => ?_) (fun h => absurd (mem_range.mpr (by omega)) h)
          fun h => absurd (mem_range.mpr (by omega)) h]
      · rw [if_pos rfl, if_neg (Nat.succ_ne_self p), if_pos rfl, hy, mk_one, one_zpow, div_one,
          pow_succ, mul_neg_one, zpow_neg, zpow_neg, div_zpow, inv_div_inv, div_div_cancel_left,
          mul_inv_cancel]
      · (try dsimp only)
        rw [if_neg hj.1, if_neg hj.2, div_self']
  exact key (n + 2) 0 rfl f h fun j hj => absurd hj (Nat.not_lt_zero j)

end KanPi

end SSet
