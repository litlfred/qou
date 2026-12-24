import QOU.Transcendental.MathlibExt.GrossKoblitz.HasSumGammaDiff

/-!
# Gross–Koblitz formula: `tendsto_gammaDiff`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tendsto_gammaDiff
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem tendsto_gammaDiff (hp2 : p ≠ 2) (a : ℕ) :
    Tendsto (gammaDiff (p := p) hp2 a) atTop (𝓝 0) := by
  exact PadicInt.fwdDiff_tendsto_zero (gammaShift hp2 a)

end MoritaGamma
