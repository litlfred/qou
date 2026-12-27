import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue.HasDerivAtPath

/-!
# `continuous_pathDeriv`

Archimedean step: T1 continuous_pathDeriv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuous_pathDeriv {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) (i j : Fin 2) :
    Continuous fun x => pathDeriv F x i j := (hF i j).continuous_deriv (by norm_num)

end QOU.HyperbolicVolume.Neumann
