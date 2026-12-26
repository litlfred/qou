import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Defs

/-!
# The vacuum ring contains a unit square root of `q` (hypothesis class)

Over any commutative ring `R` (the vacuum ring `End (𝟙_ C)` is one, see
`QOU.PreTranscription.T2VacuumRing`), the hypothesis is that the scalar `q` has a square
root `u` that is a unit. `thm:vacuum-ring-sqrt-q` derives it from a braiding of the form
`r • c_q` on a fibre of rank two with a cup and a cap. It supplies the `u` of `QOU.Observations.ChainSymbolPremise`.
-/

set_option autoImplicit false

namespace QOU.Observations

/-- The scalars contain a unit `u` with `u * u = q`. -/
class VacuumRingSqrtQ (R : Type*) [CommRing R] (q : R) : Prop where
  exists_unit_sqrt : ∃ u : R, IsUnit u ∧ u * u = q

/-- A unit square root yields the witnesses `u`, `ui` used by `ChainSymbolPremise`. -/
theorem VacuumRingSqrtQ.witnesses {R : Type*} [CommRing R] {q : R} (h : VacuumRingSqrtQ R q) :
    ∃ u ui : R, u * ui = 1 ∧ u * u = q := by
  obtain ⟨u, ⟨v, hv⟩, hu⟩ := h.exists_unit_sqrt
  exact ⟨u, ((v⁻¹ : Rˣ) : R), by rw [← hv]; exact v.mul_inv, hu⟩

end QOU.Observations
