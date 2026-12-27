import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.BddOfMeasurable

/-!
# The two transforms and their difference equations: `Bdd.const`

A step of `Equation`.

Archimedean step: T2 Bdd.const
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Bdd.const (c : ℂ) : L.Bdd fun _ => c := .of_measurable measurable_const fun _ => le_rfl

end MathlibExt.TwoLevel.LaplaceKernel
