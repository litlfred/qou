import QOU.Transcendental.MathlibExt.GrossKoblitz.NormGammaZpSubLe

/-!
# Gross–Koblitz formula: `continuous_gammaZp`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 continuous_gammaZp
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem continuous_gammaZp (hp2 : p ≠ 2) : Continuous (gammaZp (p := p) hp2) :=
  (LipschitzWith.of_dist_le' (K := 1) fun x y => by
    rw [dist_eq_norm, dist_eq_norm, one_mul]; exact norm_gammaZp_sub_le hp2 x y).continuous

end MoritaGamma
