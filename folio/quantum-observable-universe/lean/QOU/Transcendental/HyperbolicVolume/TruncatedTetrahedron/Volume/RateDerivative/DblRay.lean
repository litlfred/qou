import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateForm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Envelope
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# The derivative of the growth rate: `dbl_ray`

A step of `RateDerivative.lean`.

Archimedean step: T3 dbl_ray
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem dbl_ray (θ : Fin 6 → ℝ) (x : ℝ) (e : Fin 6) :
    dbl (aOf θ x) (bOf θ x) e = 2 * π * θ e := by
  fin_cases e <;>
  · simp only [dbl, aOf, bOf, triSum, sqSum, Fin.sum_univ_four, Fin.sum_univ_three, triple, square]
    simp
    ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
