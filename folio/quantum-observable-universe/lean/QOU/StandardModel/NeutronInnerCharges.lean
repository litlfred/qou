import Mathlib.Tactic

/-!
# Doublet average charge and the leading-log coefficients (generic field)

Section 1 of `QOU.Transcendental.StandardModel.NeutronInnerRadiativeBox`, moved here by the
per-theorem transcendental strangler (issue #11909): pure field algebra, no analysis. Names
and namespace are unchanged. By Gell-Mann–Nishijima, `Q = I₃ + Y/2`, the isospin cancels in
the doublet average, `Q̄ = Y/2`; the axial-log coefficient is `6 Q̄ = 3 Y` and the total
leading-log coefficient `3 (1 + 2 Q̄) = 3 + 3 Y`, equal to `4` exactly when `Y = 1/3`.

-- Ref: [leitner2026] Weak sector, free-neutron lifetime item (open).
-/

namespace QOU.StandardModel.NeutronInnerRadiativeBox

/-! ## Section 1: the doublet average charge is half the hypercharge -/

section Charges

variable {F : Type*} [Field F]

/-- Gell-Mann–Nishijima charge `Q = I₃ + Y/2`. -/
def charge (I3 Y : F) : F := I3 + Y / 2

/-- Average charge of an isospin doublet `(I₃ = 1/2, I₃ = -1/2)` with common hypercharge `Y`. -/
def doubletAvgCharge (Y : F) : F := (charge (1 / 2) Y + charge (-(1 / 2)) Y) / 2

/-- The isospin cancels: `Q̄ = Y/2`. -/
theorem doubletAvgCharge_eq (Y : F) : doubletAvgCharge Y = Y / 2 := by
  unfold doubletAvgCharge charge
  by_cases h2 : (2 : F) = 0
  · simp [h2]
  · field_simp
    ring

/-- Coefficient of the axial (`γW` box) leading log, `6 Q̄`. -/
def axialLogCoeff (Y : F) : F := 6 * doubletAvgCharge Y

/-- Total leading-log coefficient of the inner correction, `3 (1 + 2 Q̄)`. -/
def leadingLogCoeff (Y : F) : F := 3 * (1 + 2 * doubletAvgCharge Y)

theorem axialLogCoeff_eq (h2 : (2 : F) ≠ 0) (Y : F) : axialLogCoeff Y = 3 * Y := by
  unfold axialLogCoeff
  rw [doubletAvgCharge_eq]
  field_simp
  ring

theorem leadingLogCoeff_eq (h2 : (2 : F) ≠ 0) (Y : F) : leadingLogCoeff Y = 3 + 3 * Y := by
  unfold leadingLogCoeff
  rw [doubletAvgCharge_eq]
  field_simp

/-- The axial log carries unit coefficient exactly when the quark hypercharge is `1/3`
(in a field where `3 ≠ 0`). -/
theorem axialLogCoeff_eq_one_iff (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0) (Y : F) :
    axialLogCoeff Y = 1 ↔ Y = 1 / 3 := by
  rw [axialLogCoeff_eq h2]
  constructor
  · intro h
    field_simp
    linear_combination h
  · intro h
    rw [h]
    have h' : (3 : F) * (1 / 3) = 1 := by field_simp
    exact h'

/-- The total leading log is `4 · ln` (the `2α/π` short-distance enhancement) exactly when
`Y = 1/3`. -/
theorem leadingLogCoeff_eq_four_iff (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0) (Y : F) :
    leadingLogCoeff Y = 4 ↔ Y = 1 / 3 := by
  rw [leadingLogCoeff_eq h2]
  constructor
  · intro h
    field_simp
    linear_combination h
  · intro h
    rw [h]
    have h' : (3 : F) * (1 / 3) = 1 := by field_simp
    linear_combination h'

end Charges

end QOU.StandardModel.NeutronInnerRadiativeBox
