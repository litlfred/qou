import QOU.Transcendental.Observations.CoulombLaplace.NormKernel

/-!
# CoulombLaplace: `kernel_measurable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 kernel_measurable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

theorem kernel_measurable (k : ℕ) (z : ℂ) :
    AEStronglyMeasurable (fun r : ℝ => (r : ℂ) ^ k * Complex.exp (-(z * r)) * u r)
      (volume.restrict (Ioi 0)) :=
  ((by fun_prop : Continuous fun r : ℝ => (r : ℂ) ^ k
    * Complex.exp (-(z * r))).aestronglyMeasurable).mul (Lp.memLp u).aestronglyMeasurable

end QOU.Transcendental.Observations.CoulombLaplace
