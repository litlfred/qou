import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card
import Mathlib.Order.UpperLower.Basic
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Boxes of `r`-partitions, and their contents

A box `(c, i, j)` lies in row `i` and column `j` of the component `c`; an `r`-partition is a finite
set of boxes that is closed under going up and to the left (`IsLowerSet` for the order inside each
component). The content of a box is `u_c q^{2(j-i)}` (Halverson–Ram (2.1)).

`Sep` is the hypothesis that `q^{2d} - 1`, `0 < d ≤ n`, and `u_c q^{2d} - u_{c'}`, `|d| < n`,
`c ≠ c'`, are units. `Sep.unit_sub`: then the contents of two boxes of an `r`-partition with at most
`n + 1` boxes differ by a unit, unless the boxes are on one diagonal of one component.
-/

namespace ArikiKoike

/-- A box: component, row, column. -/
@[ext] structure Box (ι : Type*) where
  comp : ι
  row : ℕ
  col : ℕ
deriving DecidableEq

variable {ι : Type*}

/-- `x ≤ y` if both are in one component and `x` is weakly above and to the left of `y`. -/
instance : PartialOrder (Box ι) where
  le x y := x.comp = y.comp ∧ x.row ≤ y.row ∧ x.col ≤ y.col
  le_refl x := ⟨rfl, le_rfl, le_rfl⟩
  le_trans x y z h k := ⟨h.1.trans k.1, h.2.1.trans k.2.1, h.2.2.trans k.2.2⟩
  le_antisymm x y h k := Box.ext h.1 (le_antisymm h.2.1 k.2.1) (le_antisymm h.2.2 k.2.2)

theorem Box.le_def {x y : Box ι} : x ≤ y ↔ x.comp = y.comp ∧ x.row ≤ y.row ∧ x.col ≤ y.col :=
  Iff.rfl

instance [DecidableEq ι] : DecidableRel ((· ≤ ·) : Box ι → Box ι → Prop) := fun x y =>
  inferInstanceAs (Decidable (x.comp = y.comp ∧ x.row ≤ y.row ∧ x.col ≤ y.col))

theorem Box.mk_le {c : ι} {i j : ℕ} {y : Box ι} (h : c = y.comp) (h1 : i ≤ y.row)
    (h2 : j ≤ y.col) : (⟨c, i, j⟩ : Box ι) ≤ y := ⟨h, h1, h2⟩

/-- Column minus row. -/
def Box.diag (x : Box ι) : ℤ := (x.col : ℤ) - x.row

/-- The boxes `(c, 0, j)`, `j ≤ a`, and `(c', i, 0)`, `i ≤ b`, for `c ≠ c'`. -/
theorem card_two_arms {s : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι))) {x y : Box ι}
    (hx : x ∈ s) (hy : y ∈ s) (h : x.comp ≠ y.comp) : x.col + 1 + (y.row + 1) ≤ s.card := by
  let F : Fin (x.col + 1) ⊕ Fin (y.row + 1) → Box ι :=
    Sum.elim (fun j => ⟨x.comp, 0, j⟩) (fun i => ⟨y.comp, i, 0⟩)
  have hF : Function.Injective F := by
    rintro (i | i) (j | j) e
    · exact congrArg _ (Fin.ext (congrArg Box.col e))
    · exact absurd (congrArg Box.comp e) h
    · exact absurd (congrArg Box.comp e).symm h
    · exact congrArg _ (Fin.ext (congrArg Box.row e))
  have := Finset.card_le_card_of_injOn (s := Finset.univ) (t := s) F (by
    rintro (i | i) -
    · exact hs (Box.mk_le rfl (Nat.zero_le _) (Nat.lt_succ_iff.1 i.2)) hx
    · exact hs (Box.mk_le rfl (Nat.lt_succ_iff.1 i.2) (Nat.zero_le _)) hy) hF.injOn
  simpa using this

/-- The boxes `(c, 0, j)`, `j ≤ a`, and `(c', i, 0)`, `0 < i ≤ b`, also for `c = c'`. -/
theorem card_hook {s : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι))) {x y : Box ι}
    (hx : x ∈ s) (hy : y ∈ s) : x.col + 1 + y.row ≤ s.card := by
  let F : Fin (x.col + 1) ⊕ Fin y.row → Box ι :=
    Sum.elim (fun j => ⟨x.comp, 0, j⟩) (fun i => ⟨y.comp, i + 1, 0⟩)
  have hF : Function.Injective F := by
    rintro (i | i) (j | j) e
    · exact congrArg _ (Fin.ext (congrArg Box.col e))
    · exact absurd (congrArg Box.row e) (by simp [F])
    · exact absurd (congrArg Box.row e) (by simp [F])
    · exact congrArg _ (Fin.ext (by simpa [F] using congrArg Box.row e))
  have := Finset.card_le_card_of_injOn (s := Finset.univ) (t := s) F (by
    rintro (i | i) -
    · exact hs (Box.mk_le rfl (Nat.zero_le _) (Nat.lt_succ_iff.1 i.2)) hx
    · exact hs (Box.mk_le rfl i.2 (Nat.zero_le _)) hy) hF.injOn
  simpa using this

variable {R : Type*} [CommRing R]

/-- The content `u_c q^{2(j-i)}` of a box, as a unit. -/
def ct (q : Rˣ) (u : ι → Rˣ) (x : Box ι) : Rˣ := u x.comp * q ^ (2 * x.diag)

/-- The hypothesis on the parameters, for `r`-partitions of size `n`. -/
structure Sep (q : Rˣ) (u : ι → Rˣ) (n : ℕ) : Prop where
  unit_q : ∀ d : ℕ, 0 < d → d ≤ n → IsUnit ((q : R) ^ (2 * d) - 1)
  unit_u : ∀ c c', c ≠ c' → ∀ d : ℤ, |d| < n →
    IsUnit ((u c : R) * ((q ^ (2 * d) : Rˣ) : R) - (u c' : R))

namespace Sep

variable {q : Rˣ} {u : ι → Rˣ} {n : ℕ} (S : Sep q u n)
include S

theorem unit_zpow {d : ℤ} (h0 : d ≠ 0) (h : |d| ≤ n) :
    IsUnit (((q ^ (2 * d) : Rˣ) : R) - 1) := by
  obtain ⟨m, rfl | rfl⟩ := Int.eq_nat_or_neg d
  · have := S.unit_q m (by omega) (by simpa using h)
    have e : (q ^ (2 * (m : ℤ)) : Rˣ) = q ^ (2 * m) := by exact_mod_cast zpow_natCast q (2 * m)
    rwa [e, Units.val_pow_eq_pow_val]
  · have := S.unit_q m (by omega) (by simpa using h)
    have e : (q ^ (2 * (-(m : ℤ))) : Rˣ) = (q ^ (2 * m))⁻¹ := by
      rw [mul_neg, zpow_neg]; congr 1
    rw [e]
    have e2 : (((q ^ (2 * m))⁻¹ : Rˣ) : R) - 1
        = -(((q ^ (2 * m))⁻¹ : Rˣ) : R) * ((q : R) ^ (2 * m) - 1) := by
      have := (q ^ (2 * m)).inv_mul
      rw [Units.val_pow_eq_pow_val] at this
      linear_combination this
    rw [e2]
    exact (Units.isUnit _).neg.mul this

/-- `q^{2e} ct x - ct y` is a unit in the stated range. -/
theorem unit_shift {x y : Box ι} (e : ℤ)
    (h1 : x.comp ≠ y.comp → |x.diag - y.diag + e| < n)
    (h2 : x.comp = y.comp → x.diag - y.diag + e ≠ 0 ∧ |x.diag - y.diag + e| ≤ n) :
    IsUnit (((q ^ (2 * e) : Rˣ) : R) * (ct q u x : R) - (ct q u y : R)) := by
  have key : ∀ d : ℤ, d = x.diag - y.diag + e →
      ((q ^ (2 * e) : Rˣ) : R) * (ct q u x : R) - (ct q u y : R)
        = ((u x.comp : R) * ((q ^ (2 * d) : Rˣ) : R) - u y.comp) *
          ((q ^ (2 * y.diag) : Rˣ) : R) := by
    rintro d rfl
    have : (q ^ (2 * e) * ct q u x : Rˣ)
        = u x.comp * q ^ (2 * (x.diag - y.diag + e)) * q ^ (2 * y.diag) := by
      rw [ct, mul_assoc (u x.comp), ← zpow_add, mul_left_comm, ← zpow_add]
      congr 2; ring
    rw [sub_mul, ← Units.val_mul, this, ct]
    push_cast; ring
  rw [key _ rfl]
  refine IsUnit.mul ?_ (Units.isUnit _)
  by_cases h : x.comp = y.comp
  · have := S.unit_zpow (h2 h).1 (h2 h).2
    have e2 : (u x.comp : R) * ((q ^ (2 * (x.diag - y.diag + e)) : Rˣ) : R) - u y.comp
        = u y.comp * (((q ^ (2 * (x.diag - y.diag + e)) : Rˣ) : R) - 1) := by rw [h]; ring
    rw [e2]; exact (Units.isUnit _).mul this
  · exact S.unit_u _ _ h _ (h1 h)

/-- Contents of boxes of one `r`-partition with at most `n + 1` boxes. -/
theorem unit_sub {s : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι))) (hc : s.card ≤ n + 1)
    {x y : Box ι} (hx : x ∈ s) (hy : y ∈ s) (h : x.comp = y.comp → x.diag ≠ y.diag) :
    IsUnit ((ct q u x : R) - (ct q u y : R)) := by
  have := S.unit_shift (x := x) (y := y) 0 (fun h' => by
      have a1 := card_two_arms hs hx hy h'
      have a2 := card_two_arms hs hy hx (Ne.symm h')
      rw [abs_lt]; unfold Box.diag; omega) (fun h' => by
      have a1 := card_hook hs hx hy
      have a2 := card_hook hs hy hx
      have := h h'
      refine ⟨by omega, ?_⟩
      rw [abs_le]; unfold Box.diag; omega)
  simpa using this

end Sep
end ArikiKoike
