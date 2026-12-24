import QOU.Transcendental.Observations.CoulombLaplace.KernelMeasurable

/-!
# CoulombLaplace: `bound_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 bound_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

theorem bound_integrable (u : L2) (k : ℕ) {q : ℝ} (hq : 0 < q) :
    Integrable (fun r => expPoly q (X ^ k) r * ‖u r‖) (volume.restrict (Ioi 0)) :=
  ((by simpa using (expPoly_memLp hq (X ^ k)).re :
    MemLp (expPoly q (X ^ k)) 2 (volume.restrict (Ioi 0)))).integrable_mul (Lp.memLp u).norm

end QOU.Transcendental.Observations.CoulombLaplace
