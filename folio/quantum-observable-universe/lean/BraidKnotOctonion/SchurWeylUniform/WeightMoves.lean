import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
# Every weight is reached from `(1, …, 1, 0, …, 0)`

Let `μ` be a function `Fin d → ℕ` of sum `n ≤ d`. Take one unit from an entry and put it in a
neighbouring entry that is `0`. `weight_induction`: a property that holds for `(1, …, 1, 0, …, 0)`
(`n` ones), and that holds for `μ` as soon as it holds after such a move of `μ`, holds for every
`μ`.

If an entry of `μ` is `≥ 2`, some entry is `0`. Take such a pair at the smallest distance: the
entries between them are `1`, so they can be moved away, and then the large entry is split. This
lowers the number of zeros. When all entries are `≤ 1`, move the ones to the left.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.UniformDuality

open Finset

variable {d : ℕ}

/-- `μ` with one unit moved from `y` to `z`. -/
def move (μ : Fin d → ℕ) (y z : Fin d) (x : Fin d) : ℕ :=
  if x = z then μ x + 1 else if x = y then μ x - 1 else μ x

/-- `(1, …, 1, 0, …, 0)`, with `n` ones. -/
def eps (d n : ℕ) (x : Fin d) : ℕ := if (x : ℕ) < n then 1 else 0

/-- Neighbouring indices. -/
def Adj (y z : Fin d) : Prop := (z : ℕ) = y + 1 ∨ (y : ℕ) = z + 1

theorem Adj.ne {y z : Fin d} (h : Adj y z) : y ≠ z := fun e => by
  rcases h with h | h <;> rw [e] at h <;> omega

theorem sum_move (f : Fin d → ℕ) {μ : Fin d → ℕ} {y z : Fin d} (hyz : y ≠ z) (hy : 0 < μ y) :
    ∑ x, f x * move μ y z x + f y = ∑ x, f x * μ x + f z := by
  have key : ∀ x, f x * move μ y z x + (if x = y then f x else 0)
      = f x * μ x + if x = z then f x else 0 := fun x => by
    unfold move
    by_cases h1 : x = z
    · rw [if_pos h1, if_neg (fun h => hyz (h.symm.trans h1)), if_pos h1]; ring
    · by_cases h2 : x = y
      · rw [if_neg h1, if_pos h2, if_pos h2, if_neg h1, h2]
        obtain ⟨k, hk⟩ : ∃ k, μ y = k + 1 := ⟨μ y - 1, by omega⟩
        rw [hk, Nat.add_sub_cancel]; ring
      · rw [if_neg h1, if_neg h2, if_neg h2, if_neg h1]
  have h := sum_congr rfl fun x (_ : x ∈ univ) => key x
  rw [sum_add_distrib, sum_add_distrib, sum_ite_eq', sum_ite_eq', if_pos (mem_univ _),
    if_pos (mem_univ _)] at h
  exact h

theorem sum_move_one {μ : Fin d → ℕ} {y z : Fin d} (hyz : y ≠ z) (hy : 0 < μ y) :
    ∑ x, move μ y z x = ∑ x, μ x := by
  simpa using sum_move (fun _ => 1) hyz hy

/-- The number of zeros. -/
def zeros (μ : Fin d → ℕ) : ℕ := (univ.filter fun x => μ x = 0).card

theorem eq_eps {n : ℕ} {μ : Fin d → ℕ} (h1 : ∀ x, μ x ≤ 1) (hs : ∑ x, μ x = n)
    (h : ∀ y z : Fin d, (y : ℕ) = z + 1 → μ y = 1 → μ z = 1) : μ = eps d n := by
  have hle : ∀ (k : ℕ) (y z : Fin d), (y : ℕ) = z + k → μ y = 1 → μ z = 1 := by
    intro k
    induction k with
    | zero => intro y z e hy; rwa [show z = y from Fin.ext (by omega)]
    | succ k ih =>
      intro y z e hy
      have hy' := y.isLt
      exact h ⟨z + 1, by omega⟩ z rfl (ih y ⟨z + 1, by omega⟩ (by simp only; omega) hy)
  have hc : ∀ k ≤ d, ∑ x : Fin d, (if (x : ℕ) < k then 1 else 0) = k := fun k hk => by
    rw [Fin.sum_univ_eq_sum_range (fun x => if x < k then 1 else 0) d, ← card_filter]
    have : (range d).filter (fun x => x < k) = range k := by
      ext x; simp only [mem_filter, mem_range]; omega
    rw [this, card_range]
  funext x
  have hx := x.isLt
  unfold eps
  split_ifs with hxn
  · by_contra h0
    have h0' : μ x = 0 := by have := h1 x; omega
    have : ∑ y, μ y ≤ ∑ y : Fin d, if (y : ℕ) < x then 1 else 0 := by
      refine sum_le_sum fun y _ => ?_
      split_ifs with hy
      · exact h1 y
      · by_contra hy0
        have := hle (y - x) y x (by omega) (by have := h1 y; omega)
        omega
    rw [hs, hc _ hx.le] at this
    omega
  · by_contra h0
    have h0' : μ x = 1 := by have := h1 x; omega
    have : (∑ y : Fin d, if (y : ℕ) < x + 1 then 1 else 0) ≤ ∑ y, μ y := by
      refine sum_le_sum fun y _ => ?_
      split_ifs with hy
      · exact (hle (x - y) x y (by omega) h0').ge
      · exact Nat.zero_le _
    rw [hs, hc _ hx] at this
    omega

variable {n : ℕ} {G : (Fin d → ℕ) → Prop} (h0 : G (eps d n))
  (hG : ∀ (μ : Fin d → ℕ) (y z : Fin d), Adj y z → μ z = 0 → 0 < μ y → ∑ x, μ x = n →
    G (move μ y z) → G μ)

include h0 hG

theorem induction_of_le_one : ∀ (N : ℕ) (μ : Fin d → ℕ), ∑ x : Fin d, (x : ℕ) * μ x = N →
    (∀ x, μ x ≤ 1) → ∑ x, μ x = n → G μ := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  intro μ hN h1 hs
  by_cases h : ∀ y z : Fin d, (y : ℕ) = z + 1 → μ y = 1 → μ z = 1
  · rw [eq_eps h1 hs h]; exact h0
  · push_neg at h
    obtain ⟨y, z, hyz, hy, hz⟩ := h
    have hz0 : μ z = 0 := by have := h1 z; omega
    have ha : Adj y z := Or.inr hyz
    have hm := sum_move (fun x => (x : ℕ)) ha.ne (by omega : 0 < μ y)
    simp only at hm
    refine hG μ y z ha hz0 (by omega) hs (ih _ (by omega) _ rfl (fun x => ?_)
      ((sum_move_one ha.ne (by omega)).trans hs))
    unfold move
    have := h1 x
    split_ifs with e
    · rw [e, hz0]
    · omega
    · exact this

/-- **Induction on weights** by moves of one unit into a neighbouring zero. -/
theorem weight_induction (hn : n ≤ d) : ∀ μ : Fin d → ℕ, ∑ x, μ x = n → G μ := by
  suffices H : ∀ (Z D : ℕ) (μ : Fin d → ℕ) (i z : Fin d), zeros μ = Z → ∑ x, μ x = n → 2 ≤ μ i →
      μ z = 0 → ((i : ℕ) - z) + (z - i) = D → G μ by
    intro μ hs
    by_cases h1 : ∀ x, μ x ≤ 1
    · exact induction_of_le_one h0 hG _ μ rfl h1 hs
    push_neg at h1
    obtain ⟨i, hi⟩ := h1
    obtain ⟨z, hz⟩ : ∃ z, μ z = 0 := by
      by_contra hz
      push_neg at hz
      have : ∑ _x : Fin d, 1 < ∑ x, μ x :=
        sum_lt_sum (fun x _ => Nat.one_le_iff_ne_zero.2 (hz x)) ⟨i, mem_univ _, hi⟩
      simp at this
      omega
    exact H _ _ μ i z rfl hs hi hz rfl
  intro Z
  induction Z using Nat.strong_induction_on with
  | _ Z ihZ =>
  intro D
  induction D using Nat.strong_induction_on with
  | _ D ihD =>
  intro μ i z hZ hs hi hz hD
  have hiz : (i : ℕ) ≠ z := fun e => by
    rw [show i = z from Fin.ext e, hz] at hi; omega
  have hil := i.isLt
  have hzl := z.isLt
  -- the neighbour `y` of `z` on the side of `i`
  obtain ⟨y, ha, hy⟩ : ∃ y : Fin d, Adj y z ∧ (((i : ℕ) - y) + (y - i)) + 1 = D := by
    rcases Nat.lt_or_gt_of_ne hiz with h | h
    · exact ⟨⟨z - 1, by omega⟩, Or.inl (by simp only; omega), by simp only; omega⟩
    · exact ⟨⟨z + 1, by omega⟩, Or.inr rfl, by simp only; omega⟩
  -- the entries of `μ` after the move from `y` to `z`
  have mz : move μ y z z = 1 := by rw [move, if_pos rfl, hz]
  have my : move μ y z y = μ y - 1 := by rw [move, if_neg ha.ne, if_pos rfl]
  have mx : ∀ x, x ≠ y → x ≠ z → move μ y z x = μ x := fun x h1 h2 => by
    rw [move, if_neg h2, if_neg h1]
  by_cases hy0 : μ y = 0
  · exact ihD _ (by omega) μ i y hZ hs hi hy0 rfl
  have hs' := (sum_move_one ha.ne (Nat.pos_of_ne_zero hy0)).trans hs
  refine hG μ y z ha hz (Nat.pos_of_ne_zero hy0) hs ?_
  by_cases hy2 : 2 ≤ μ y
  · -- the move lowers the number of zeros
    have hlt : zeros (move μ y z) < Z := by
      rw [← hZ]
      refine card_lt_card ((ssubset_iff_of_subset fun x hx => ?_).2 ⟨z, ?_, ?_⟩)
      · rw [mem_filter] at hx ⊢
        refine ⟨mem_univ _, ?_⟩
        by_cases e1 : x = z
        · rw [e1, hz]
        · by_cases e2 : x = y
          · rw [e2, my] at hx; omega
          · rw [← mx x e2 e1]; exact hx.2
      · exact mem_filter.2 ⟨mem_univ _, hz⟩
      · rw [mem_filter, mz]; simp
    by_cases h1 : ∀ x, move μ y z x ≤ 1
    · exact induction_of_le_one h0 hG _ _ rfl h1 hs'
    push_neg at h1
    obtain ⟨i', hi'⟩ := h1
    obtain ⟨z', hz'⟩ : ∃ z', move μ y z z' = 0 := by
      by_contra hc
      push_neg at hc
      have : ∑ _x : Fin d, 1 < ∑ x, move μ y z x :=
        sum_lt_sum (fun x _ => Nat.one_le_iff_ne_zero.2 (hc x)) ⟨i', mem_univ _, hi'⟩
      simp at this
      omega
    exact ihZ _ hlt _ _ i' z' rfl hs' hi' hz' rfl
  · -- `μ y = 1`: the zero moves to `y`
    have hy1 : μ y = 1 := by omega
    have hiy : i ≠ y := fun e => by rw [e] at hi; omega
    have hc : zeros (move μ y z) = Z := by
      rw [← hZ]
      refine card_bij (fun x _ => Equiv.swap y z x) (fun x hx => ?_)
        (fun a _ b _ e => (Equiv.swap y z).injective e) fun x hx => ⟨Equiv.swap y z x, ?_, by simp⟩
      · rw [mem_filter] at hx ⊢
        refine ⟨mem_univ _, ?_⟩
        change μ (Equiv.swap y z x) = 0
        by_cases e1 : x = z
        · rw [e1, mz] at hx; omega
        · by_cases e2 : x = y
          · rw [e2, Equiv.swap_apply_left, hz]
          · rw [Equiv.swap_apply_of_ne_of_ne e2 e1, ← mx x e2 e1]; exact hx.2
      · rw [mem_filter] at hx ⊢
        refine ⟨mem_univ _, ?_⟩
        change move μ y z (Equiv.swap y z x) = 0
        by_cases e1 : x = z
        · rw [e1, Equiv.swap_apply_right, my, hy1]
        · by_cases e2 : x = y
          · rw [e2, hy1] at hx; omega
          · rw [Equiv.swap_apply_of_ne_of_ne e2 e1, mx x e2 e1]; exact hx.2
    exact ihD _ (by omega) _ i y hc hs' (by rwa [mx i hiy (fun e => hiz (congrArg Fin.val e))])
      (by rw [my, hy1]) rfl

end QOU.SchurWeyl.UniformDuality
