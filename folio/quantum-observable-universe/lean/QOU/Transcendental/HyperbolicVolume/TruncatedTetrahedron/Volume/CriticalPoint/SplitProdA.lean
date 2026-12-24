import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsIsMaxOnPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum
import QOU.Transcendental.MassTheory.BlochWignerPositive.HasDerivAtLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The critical point of the phase function: `Split.prod_a`

A step of `CriticalPoint.lean`.

Archimedean step: T3 Split.prod_a
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem Split.prod_a {a b : Fin 4 → ℝ} (h : Split a b) : 0 < ∏ i, sin (a i) :=
  Finset.prod_pos fun i _ => h.sin_a i

end QOU.HyperbolicVolume.TruncatedTetrahedron
