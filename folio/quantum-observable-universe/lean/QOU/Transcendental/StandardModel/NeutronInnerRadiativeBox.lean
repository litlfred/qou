import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Inner radiative correction `Δ_R^V` to neutron decay: what the model fixes

Companion of `NeutronOuterRadiativeCorrection.lean` (bean `qou-serz`).

In the standard decomposition (Sirlin, Rev. Mod. Phys. 50 (1978) 573; Marciano–Sirlin,
Phys. Rev. Lett. 96 (2006) 032002, eq. 4) the inner correction is

  `Δ_R^V = (α/2π) · [3 ln(M_Z/m_p) + 6 Q̄ ln(M_Z/m_A) + 2 C_Born + A_g] + (higher order)`,

where `Q̄ = (Q_u + Q_d)/2` is the average charge of the quark doublet (`6 Q̄ = 1` for the
Standard Model charges). The `γW` box enters through the `6 Q̄` log, `C_Born` and `A_g`
(Seng–Gorchtein–Patel–Ramsey-Musolf, Phys. Rev. Lett. 121 (2018) 241804, eq. 9).

**Section 1 (generic field, proved).** By Gell-Mann–Nishijima, `Q = I₃ + Y/2`, the isospin
cancels in the doublet average: `Q̄ = Y/2` (any field). The coefficient identities need `2 ≠ 0`. So the axial-log coefficient is `6 Q̄ = 3 Y`
and the total leading-log coefficient is `3 (1 + 2 Q̄) = 3 + 3 Y`; it equals `4` exactly when
`Y = 1/3`. In the model, the quark hypercharge is an open quantity
(`flavor-charge-assignments`), so the box's log coefficient is fixed by an open input.

**Section 2 (archimedean, conjecture class, no instance).** `InnerRadiativeBoxClass` states
that the model's inner correction has the decomposition above with the model's `α` and the
model's quark hypercharge, the remaining scales and hadronic constants being given values.
Under the class, rescaling `M_Z` by `k` moves `Δ_R^V` by `(α/2π)(3 + 3Y) ln k`; so choosing
the high scale is choosing `Δ_R^V` (theorem `deltaRV_scale_shift`). Nothing here proves the
identification or supplies `M_Z`, `m_A`, `C_Born` or `A_g` from the model.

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

/-! ## Section 2: the decomposition as a conjecture class -/

section Box

/-- The bracket of the inner correction, `3 ln(M_Z/m_p) + 6 Q̄ ln(M_Z/m_A) + 2 C_Born + A_g`. -/
noncomputable def innerBracket (Y MZ mp mA CBorn Ag : ℝ) : ℝ :=
  3 * Real.log (MZ / mp) + axialLogCoeff Y * Real.log (MZ / mA) + 2 * CBorn + Ag

/-- **Conjecture (open, no instance).** The model's inner radiative correction to neutron
decay has the Sirlin–Marciano decomposition with the model's fine-structure constant `alpha`
and the model's quark hypercharge `Y`; `MZ`, `mp`, `mA`, `CBorn`, `Ag` and the higher-order
remainder `rest` are given values. The model supplies none of the last six today: that is
what an instance would have to provide. -/
class InnerRadiativeBoxClass where
  alpha : ℝ
  Y : ℝ
  MZ : ℝ
  mp : ℝ
  mA : ℝ
  CBorn : ℝ
  Ag : ℝ
  rest : ℝ
  /-- The model's inner correction. -/
  deltaRV : ℝ
  deltaRV_eq : deltaRV = alpha / (2 * Real.pi) * innerBracket Y MZ mp mA CBorn Ag + rest
  alpha_pos : 0 < alpha
  MZ_pos : 0 < MZ
  mp_pos : 0 < mp
  mA_pos : 0 < mA

/-- Rescaling the high scale `M_Z ↦ k · M_Z` shifts the bracket by `(3 + 3Y) ln k`. -/
theorem innerBracket_scale (Y MZ mp mA CBorn Ag k : ℝ)
    (hMZ : 0 < MZ) (hmp : 0 < mp) (hmA : 0 < mA) (hk : 0 < k) :
    innerBracket Y (k * MZ) mp mA CBorn Ag =
      innerBracket Y MZ mp mA CBorn Ag + (3 + 3 * Y) * Real.log k := by
  unfold innerBracket
  rw [axialLogCoeff_eq two_ne_zero]
  have e1 : k * MZ / mp = k * (MZ / mp) := by ring
  have e2 : k * MZ / mA = k * (MZ / mA) := by ring
  rw [e1, e2, Real.log_mul hk.ne' (div_pos hMZ hmp).ne',
    Real.log_mul hk.ne' (div_pos hMZ hmA).ne']
  ring

/-- Under the class, the inner correction recomputed at a rescaled high scale differs by
`(α/2π)(3 + 3Y) ln k`: the choice of high scale is a choice of `Δ_R^V`. -/
theorem deltaRV_scale_shift [inst : InnerRadiativeBoxClass] (k : ℝ) (hk : 0 < k) :
    inst.alpha / (2 * Real.pi) *
        innerBracket inst.Y (k * inst.MZ) inst.mp inst.mA inst.CBorn inst.Ag + inst.rest =
      inst.deltaRV + inst.alpha / (2 * Real.pi) * (3 + 3 * inst.Y) * Real.log k := by
  rw [innerBracket_scale _ _ _ _ _ _ _ inst.MZ_pos inst.mp_pos inst.mA_pos hk,
    inst.deltaRV_eq]
  ring

end Box

end QOU.StandardModel.NeutronInnerRadiativeBox
