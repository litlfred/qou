import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.JInvEq
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.Summable
import Mathlib.Analysis.Complex.Periodic
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeRangeSubset

/-!
# `G₄` and `G₆` in theta nullvalues: `per_apply`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `per_apply`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- The lattice `ℤ τ + ℤ`. -/
def per (τ : ℂ) : (Fin 2 → ℤ) →+ ℂ where
  toFun v := v 0 * τ + v 1
  map_zero' := by simp
  map_add' v w := by simp only [Pi.add_apply]; push_cast; ring

theorem per_apply (τ : ℂ) (v : Fin 2 → ℤ) : per τ v = v 0 * τ + v 1 := rfl

end

end MathlibExt.ModularInvariantOrbits
