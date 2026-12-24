import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsIsMaxOnPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum
import QOU.Transcendental.MassTheory.BlochWignerPositive.HasDerivAtLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The critical point of the phase function: definitions

Definitions for `CriticalPoint.lean`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- The four angles `π (x - T i)`. -/
noncomputable def aOf (θ : Fin 6 → ℝ) (x : ℝ) (i : Fin 4) : ℝ := π * (x - triSum θ i)

/-- The four angles `π (Q j - x)` and `π (2 - x)`. -/
noncomputable def bOf (θ : Fin 6 → ℝ) (x : ℝ) : Fin 4 → ℝ :=
  ![π * (sqSum θ 0 - x), π * (sqSum θ 1 - x), π * (sqSum θ 2 - x), π * (2 - x)]

/-- The right end of the interval for each of the four angles `bOf`. -/
noncomputable def qOf (θ : Fin 6 → ℝ) : Fin 4 → ℝ := ![sqSum θ 0, sqSum θ 1, sqSum θ 2, 2]

end QOU.HyperbolicVolume.TruncatedTetrahedron
