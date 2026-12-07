import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.StandardModel.NeutronInnerCharges
import QOU.Core.InnerRadiativeBoxAlgebra

/-!
# Inner radiative correction `Δ_R^V` to neutron decay: what the model fixes

Companion of `NeutronOuterRadiativeCorrection.lean` (bean `qou-serz`).

In the standard decomposition (Sirlin, Rev. Mod. Phys. 50 (1978) 573; Marciano–Sirlin,
Phys. Rev. Lett. 96 (2006) 032002, eq. 4) the inner correction is

  `Δ_R^V = (α/2π) · [3 ln(M_Z/m_p) + 6 Q̄ ln(M_Z/m_A) + 2 C_Born + A_g] + (higher order)`,

where `Q̄ = (Q_u + Q_d)/2` is the average charge of the quark doublet (`6 Q̄ = 1` for the
Standard Model charges). The `γW` box enters through the `6 Q̄` log, `C_Born` and `A_g`
(Seng–Gorchtein–Patel–Ramsey-Musolf, Phys. Rev. Lett. 121 (2018) 241804, eq. 9).

**Section 1 (generic field, proved; now in `QOU.StandardModel.NeutronInnerCharges`).** By Gell-Mann–Nishijima, `Q = I₃ + Y/2`, the isospin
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

open QOU.Core.InnerRadiativeBoxAlgebra (bracketOf bracketOf_scale affine_shift)


/-! ## Section 2: the decomposition as a conjecture class -/

section Box

/-- The bracket of the inner correction, `3 ln(M_Z/m_p) + 6 Q̄ ln(M_Z/m_A) + 2 C_Born + A_g`. -/
noncomputable def innerBracket (Y MZ mp mA CBorn Ag : ℝ) : ℝ :=
  bracketOf Real.log (axialLogCoeff Y) (MZ / mp) (MZ / mA) CBorn Ag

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

/-- Under the class, the inner correction recomputed at a rescaled high scale differs by
`(α/2π)(3 + 3Y) ln k`: the choice of high scale is a choice of `Δ_R^V`. This is the module's
one archimedean statement; its algebra (`bracketOf_scale`, `affine_shift`) is in
`QOU.Core.InnerRadiativeBoxAlgebra`, and what remains here is additivity of `Real.log` and the
`π` of the prefactor. -/
theorem deltaRV_scale_shift [inst : InnerRadiativeBoxClass] (k : ℝ) (hk : 0 < k) :
    inst.alpha / (2 * Real.pi) *
        innerBracket inst.Y (k * inst.MZ) inst.mp inst.mA inst.CBorn inst.Ag + inst.rest =
      inst.deltaRV + inst.alpha / (2 * Real.pi) * (3 + 3 * inst.Y) * Real.log k := by
  have e1 : k * inst.MZ / inst.mp = k * (inst.MZ / inst.mp) := by ring
  have e2 : k * inst.MZ / inst.mA = k * (inst.MZ / inst.mA) := by ring
  have hb : innerBracket inst.Y (k * inst.MZ) inst.mp inst.mA inst.CBorn inst.Ag =
      innerBracket inst.Y inst.MZ inst.mp inst.mA inst.CBorn inst.Ag
        + (3 + 3 * inst.Y) * Real.log k := by
    unfold innerBracket
    rw [e1, e2, ← axialLogCoeff_eq (two_ne_zero : (2 : ℝ) ≠ 0) inst.Y]
    exact bracketOf_scale Real.log _ _ _ _ _ k
      (Real.log_mul hk.ne' (div_pos inst.MZ_pos inst.mp_pos).ne')
      (Real.log_mul hk.ne' (div_pos inst.MZ_pos inst.mA_pos).ne')
  rw [affine_shift _ _ _ _ _ hb, inst.deltaRV_eq]
  ring

end Box

end QOU.StandardModel.NeutronInnerRadiativeBox
