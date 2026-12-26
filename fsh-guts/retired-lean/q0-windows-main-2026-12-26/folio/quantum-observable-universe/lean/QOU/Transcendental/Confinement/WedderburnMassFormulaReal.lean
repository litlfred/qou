/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `Real.log` Specialization of the Wedderburn Mass Formula (`ℝ` Companion)

Specializes `QOU.Confinement.WedderburnMassFormula` (`bindingTermWith`, `wedderburnMassWith`) to
`Real.log` (`epic qou-dk7p`).

-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
-- Ref: [wedderburn1908] https://doi.org/10.1112/plms/s2-6.1.77
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Interactions

open scoped BigOperators

/-- The three-invariant Wedderburn binding term `α · Σᵢ ln |V̂ᵢ^full|`. -/
noncomputable def bindingTerm (Z N : ℕ) [HasHoefsmitData Z N] (q : ℝ) : ℝ :=
  bindingTermWith Real.log Z N q

/-- **Wedderburn neutral-atom mass.**
    `M(Z, N) = Z · m_p + N · m_n + Z · m_e + α · Σᵢ ln |V̂ᵢ^full|`. -/
noncomputable def wedderburnMass (Z N : ℕ) [HasHoefsmitData Z N] (q : ℝ) : ℝ :=
  wedderburnMassWith Real.log Z N q

/-- **Wedderburn mass formula (definitional expansion).** -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
-- Ref: [wedderburn1908]
theorem wedderburnMass_split (Z N : ℕ) [HasHoefsmitData Z N] (q : ℝ) :
    wedderburnMass Z N q
      = (Z : ℝ) * m_p + (N : ℝ) * m_n + (Z : ℝ) * m_e
        + bindingTerm Z N q :=
  wedderburnMassWith_split Real.log Z N q

/-- **Mass shift along the proton-rich axis (`Z ↦ Z + 1`).** -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem wedderburnMass_succ_Z (Z N : ℕ)
    [HasHoefsmitData Z N] [HasHoefsmitData (Z + 1) N] (q : ℝ) :
    wedderburnMass (Z + 1) N q - wedderburnMass Z N q
      = m_p + m_e
        + (bindingTerm (Z + 1) N q - bindingTerm Z N q) :=
  wedderburnMassWith_succ_Z Real.log Z N q

/-- **Mass shift along the neutron-rich axis (`N ↦ N + 1`).** -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem wedderburnMass_succ_N (Z N : ℕ)
    [HasHoefsmitData Z N] [HasHoefsmitData Z (N + 1)] (q : ℝ) :
    wedderburnMass Z (N + 1) q - wedderburnMass Z N q
      = m_n
        + (bindingTerm Z (N + 1) q - bindingTerm Z N q) :=
  wedderburnMassWith_succ_N Real.log Z N q

end QOU.Interactions
