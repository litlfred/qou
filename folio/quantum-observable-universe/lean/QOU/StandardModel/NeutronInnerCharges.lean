import Mathlib.Tactic

/-!
# Doublet average charge and the leading-log coefficients (commutative ring, integer units)

Section 1 of `QOU.Transcendental.StandardModel.NeutronInnerRadiativeBox`, moved here by the
per-theorem transcendental strangler (issue #11909) and restated without fractions over a
commutative ring (owner ruling 2026-12-07, *"No fractions"*; issue #12834). Names and namespace
are unchanged. The field form (`Q = I₃ + Y/2`, `Y = 1/3`) is in the Recycle Bin
(`fsh-guts/retired-lean/standard-model/`).

Everything is in integer units, as in `QOU.Core.CrossNucleonPairWedderburnZRemoval`:

| Field form | Integer units |
|---|---|
| `Q = I₃ + Y/2` | `twiceCharge (2I₃) Y = 2Q = 2I₃ + Y` |
| `Q̄ = (Q₊ + Q₋)/2 = Y/2` | `doubletAvgCharge Y = 4Q̄ = 2Q₊ + 2Q₋ = 2Y` |
| `6Q̄ = 3Y` | `2 · axialLogCoeff Y = 3 · (4Q̄)`, `axialLogCoeff Y = 3Y` |
| `3(1 + 2Q̄) = 3 + 3Y` | `2 · leadingLogCoeff Y = 6 + 3 · (4Q̄)`, `leadingLogCoeff Y = 3 + 3Y` |
| `6Q̄ = 1 ↔ Y = 1/3` | `axialLogCoeff Y = 1 ↔ 3Y = 1` |
| `3(1 + 2Q̄) = 4 ↔ Y = 1/3` | `leadingLogCoeff Y = 4 ↔ 3Y = 1` |

By Gell-Mann–Nishijima the isospin cancels in the doublet average; the axial-log coefficient
is `6 Q̄ = 3 Y` and the total leading-log coefficient `3 (1 + 2 Q̄) = 3 + 3 Y`, equal to `4`
exactly when `3 Y = 1`. No hypothesis on the characteristic is needed.

-- Ref: [leitner2026] Weak sector, free-neutron lifetime item (open).
-/

namespace QOU.StandardModel.NeutronInnerRadiativeBox

/-! ## Section 1: the doublet average charge is half the hypercharge -/

section Charges

variable {R : Type*} [CommRing R]

/-- Gell-Mann–Nishijima charge in integer units: `2Q = 2I₃ + Y`, from the doubled isospin
`twoI3 = 2I₃` and the hypercharge `Y`. -/
def charge (twoI3 Y : R) : R := twoI3 + Y

/-- Average charge of an isospin doublet `(2I₃ = 1, 2I₃ = -1)` with common hypercharge `Y`, in
integer units: `4Q̄ = 2Q₊ + 2Q₋`. -/
def doubletAvgCharge (Y : R) : R := charge 1 Y + charge (-1) Y

/-- The isospin cancels: `4Q̄ = 2Y`, that is `Q̄ = Y/2`. -/
theorem doubletAvgCharge_eq (Y : R) : doubletAvgCharge Y = 2 * Y := by
  unfold doubletAvgCharge charge
  ring

/-- Coefficient of the axial (`γW` box) leading log, `6 Q̄ = 3Y`. -/
def axialLogCoeff (Y : R) : R := 3 * Y

/-- Total leading-log coefficient of the inner correction, `3 (1 + 2 Q̄) = 3 + 3Y`. -/
def leadingLogCoeff (Y : R) : R := 3 + 3 * Y

/-- `6Q̄` in terms of `4Q̄`: `2 · (6Q̄) = 3 · (4Q̄)`. -/
theorem two_mul_axialLogCoeff (Y : R) : 2 * axialLogCoeff Y = 3 * doubletAvgCharge Y := by
  rw [doubletAvgCharge_eq]; unfold axialLogCoeff; ring

/-- `3(1 + 2Q̄)` in terms of `4Q̄`: `2 · 3(1 + 2Q̄) = 6 + 3 · (4Q̄)`. -/
theorem two_mul_leadingLogCoeff (Y : R) :
    2 * leadingLogCoeff Y = 6 + 3 * doubletAvgCharge Y := by
  rw [doubletAvgCharge_eq]; unfold leadingLogCoeff; ring

theorem axialLogCoeff_eq (Y : R) : axialLogCoeff Y = 3 * Y := rfl

theorem leadingLogCoeff_eq (Y : R) : leadingLogCoeff Y = 3 + 3 * Y := rfl

/-- The axial log carries unit coefficient exactly when `3Y = 1`. -/
theorem axialLogCoeff_eq_one_iff (Y : R) : axialLogCoeff Y = 1 ↔ 3 * Y = 1 := Iff.rfl

/-- The total leading log is `4 · ln` (the `2α/π` short-distance enhancement) exactly when
`3Y = 1`. -/
theorem leadingLogCoeff_eq_four_iff (Y : R) : leadingLogCoeff Y = 4 ↔ 3 * Y = 1 := by
  unfold leadingLogCoeff
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

end Charges

end QOU.StandardModel.NeutronInnerRadiativeBox
