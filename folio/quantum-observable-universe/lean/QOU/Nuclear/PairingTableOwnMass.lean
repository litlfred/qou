import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Linarith

/-!
# The pairing gap of a nucleus needs no reference mass number

`gap ω d` is the pairing gap at level spacing `ω` and smooth gap `d`. Every energy in the gap
equations scales with the unit, so `gap (c ω) (c d) = c (gap ω d)` (`Homogeneous`). At mass number
`A` the two inputs are `ω A` and `d A`.

A table stores the ratio `ρ` of the gap to `d` at one reference mass number `a`, and multiplies it
by `d A`. The gap itself is `gap (ω A) (d A)`, in which `a` does not occur. This file states what
the table does to it:

* `gap_eq_of_same_ratio`: the gap depends on `A` through the ratio `ω A : d A` and the unit;
* `table_exact_at_reference`: the table is exact at its own reference mass number;
* `table_exact_iff`: for `d A` a unit it is exact at `A` if and only if the stored ratio at `a`
  equals the one at `A`;
* `table_exact_all_iff`: it is exact for every `A` if and only if the ratio does not depend on `A`,
  and then every reference gives the same table.

So a reference mass number is an approximation made by the table, and a gap evaluated at each
nucleus's own mass number has none to choose. No measured value.
-/

namespace QOU.Nuclear.PairingTableOwnMass

variable {R : Type*} [CommRing R]

/-- The gap scales with the unit of energy. -/
def Homogeneous (gap : R → R → R) : Prop := ∀ c ω d, gap (c * ω) (c * d) = c * gap ω d

/-- The gap at the nucleus's own mass number. -/
def ownGap {M : Type*} (gap : R → R → R) (ω d : M → R) (A : M) : R := gap (ω A) (d A)

/-- `ρ` is the stored ratio: the gap in units of the smooth gap. -/
def IsRatio {M : Type*} (gap : R → R → R) (ω d ρ : M → R) : Prop :=
  ∀ A, ownGap gap ω d A = d A * ρ A

/-- The table with reference `a`. -/
def tableGap {M : Type*} (d ρ : M → R) (a A : M) : R := d A * ρ a

/-- Two mass numbers with proportional inputs have proportional gaps. -/
theorem gap_eq_of_same_ratio {M : Type*} {gap : R → R → R} (h : Homogeneous gap) (ω d : M → R)
    {A B : M} {c : R} (hω : ω B = c * ω A) (hd : d B = c * d A) :
    ownGap gap ω d B = c * ownGap gap ω d A := by
  unfold ownGap; rw [hω, hd, h]

/-- With `d A = u A * ω A`, the gap is `ω A` times a function of the pure number `u A`. -/
theorem ownGap_eq_unit_mul {M : Type*} {gap : R → R → R} (h : Homogeneous gap) (ω d u : M → R)
    (hu : ∀ A, d A = ω A * u A) (A : M) : ownGap gap ω d A = ω A * gap 1 (u A) := by
  unfold ownGap; rw [hu, ← h, mul_one]

theorem table_exact_at_reference {M : Type*} {gap : R → R → R} {ω d ρ : M → R}
    (hρ : IsRatio gap ω d ρ) (a : M) : tableGap d ρ a a = ownGap gap ω d a := (hρ a).symm

theorem table_exact_iff {M : Type*} {gap : R → R → R} {ω d ρ : M → R}
    (hρ : IsRatio gap ω d ρ) (a A : M) (hd : IsUnit (d A)) :
    tableGap d ρ a A = ownGap gap ω d A ↔ ρ a = ρ A := by
  rw [hρ A]; exact hd.mul_right_inj

/-- The table is exact for every mass number exactly when the ratio is constant. -/
theorem table_exact_all_iff {M : Type*} {gap : R → R → R} {ω d ρ : M → R}
    (hρ : IsRatio gap ω d ρ) (hd : ∀ A, IsUnit (d A)) (a : M) :
    (∀ A, tableGap d ρ a A = ownGap gap ω d A) ↔ ∀ A B, ρ A = ρ B := by
  constructor
  · intro h A B
    exact ((table_exact_iff hρ a A (hd A)).mp (h A)).symm.trans
      ((table_exact_iff hρ a B (hd B)).mp (h B))
  · intro h A; exact (table_exact_iff hρ a A (hd A)).mpr (h a A)

/-- If the ratio takes different values at two mass numbers, every reference is wrong somewhere. -/
theorem every_reference_wrong {M : Type*} {gap : R → R → R} {ω d ρ : M → R}
    (hρ : IsRatio gap ω d ρ) (hd : ∀ A, IsUnit (d A)) {B C : M} (hne : ρ B ≠ ρ C) (a : M) :
    ∃ A, tableGap d ρ a A ≠ ownGap gap ω d A := by
  by_contra h
  push Not at h
  exact hne ((table_exact_all_iff hρ hd a).mp h B C)

end QOU.Nuclear.PairingTableOwnMass
