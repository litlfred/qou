import QOU.Transcendental.MathlibExt.GrossKoblitz.NormDworkSeriesLe

/-!
# Gross–Koblitz formula: `coeffBound_le_one`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 coeffBound_le_one
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem coeffBound_le_one (hp2 : p ≠ 2) (n : ℕ) : coeffBound (p := p) hp2 n ≤ 1 := norm_le_one _

end MoritaGamma
