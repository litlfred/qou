import Mathlib.CategoryTheory.Monoidal.Preadditive
import QOU.Observations.KinematicInertiaEquivalence
import QOU.Observations.VacuumRingSqrtQ
import MathlibExt.PivotalDuality

/-!
# The inertia classes at the vacuum ring `End (𝟙_ C)`

`End (𝟙_ C)` is a commutative ring in any preadditive monoidal category
(`MathlibExt.endUnitCommRing`), so the generic classes of
`QOU.Observations.KinematicInertiaEquivalence` apply with `R := End (𝟙_ C)` and `q` a scalar.
The premises (U-1, the chain symbol with `u * u = q`) stay hypotheses; the existence of `u`
is the conjecture `QOU.Observations.VacuumRingSqrtQ`.

Not compiled in the authoring sandbox (the category-theory oleans were absent): to be checked
in a container that has the Mathlib cache.
-/

set_option autoImplicit false

namespace QOU.Observations

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  [MonoidalPreadditive C]

/-- At the vacuum ring the chain mass of one strand is `u` times the shell inertia. -/
theorem chain_eq_u_mul_shell_vacuum (q : End (𝟙_ C))
    (P : EnergyUnitU1 (End (𝟙_ C)) q) (K : ChainSymbolPremise (End (𝟙_ C)) q) :
    K.chainOne = K.u * ((q - 1) ^ 2 * P.e0) :=
  chain_eq_u_mul_shell P K

/-- Under the conjecture `VacuumRingSqrtQ`, the witnesses for `ChainSymbolPremise` exist. -/
theorem chain_witnesses_vacuum (q : End (𝟙_ C)) (h : VacuumRingSqrtQ (End (𝟙_ C)) q) :
    ∃ u ui : End (𝟙_ C), u * ui = 1 ∧ u * u = q :=
  h.witnesses

end QOU.Observations
