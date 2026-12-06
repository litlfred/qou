import Mathlib.Tactic
import QOU.StandardModel.NeutronInnerCharges

/-!
# The inner-correction bracket over an abstract logarithm (generic field)

Algebra of `QOU.Transcendental.StandardModel.NeutronInnerRadiativeBox`, moved here by the
per-theorem strangler (issue #12311). Nothing here names `ℝ`, `Real.log` or `π`: the logarithm
is an arbitrary function `L : F → F`, and the only property used is its additivity on the two
products that occur, supplied as hypotheses. The archimedean step (additivity of `Real.log`,
and the `π` in the prefactor `α/2π`) stays in the Transcendental module as its single
archimedean statement.

-- Ref: [leitner2026] Weak sector, free-neutron lifetime item (open).
-/

namespace QOU.Core.InnerRadiativeBoxAlgebra

open QOU.StandardModel.NeutronInnerRadiativeBox (axialLogCoeff axialLogCoeff_eq)

variable {F : Type*} [Field F]

/-- The bracket `3 L(M_Z/m_p) + 6 Q̄ L(M_Z/m_A) + 2 C_Born + A_g` for an abstract logarithm `L`. -/
def bracketOf (L : F → F) (Y MZ mp mA CBorn Ag : F) : F :=
  3 * L (MZ / mp) + axialLogCoeff Y * L (MZ / mA) + 2 * CBorn + Ag

/-- Rescaling the high scale `M_Z ↦ k · M_Z` shifts the bracket by `(3 + 3Y) L(k)`, given that
`L` is additive on the two products `k · (M_Z/m_p)` and `k · (M_Z/m_A)`. -/
theorem bracketOf_scale (h2 : (2 : F) ≠ 0) (L : F → F) (Y MZ mp mA CBorn Ag k : F)
    (h₁ : L (k * (MZ / mp)) = L k + L (MZ / mp))
    (h₂ : L (k * (MZ / mA)) = L k + L (MZ / mA)) :
    bracketOf L Y (k * MZ) mp mA CBorn Ag = bracketOf L Y MZ mp mA CBorn Ag + (3 + 3 * Y) * L k := by
  unfold bracketOf
  rw [axialLogCoeff_eq h2]
  have e1 : k * MZ / mp = k * (MZ / mp) := by ring
  have e2 : k * MZ / mA = k * (MZ / mA) := by ring
  rw [e1, e2, h₁, h₂]
  ring

/-- A value `a · B + rest` moves by `a · c` when the bracket `B` moves by `c`. -/
theorem affine_shift {R : Type*} [CommRing R] (a B B' c rest : R) (h : B' = B + c) :
    a * B' + rest = (a * B + rest) + a * c := by
  subst h
  ring

end QOU.Core.InnerRadiativeBoxAlgebra
