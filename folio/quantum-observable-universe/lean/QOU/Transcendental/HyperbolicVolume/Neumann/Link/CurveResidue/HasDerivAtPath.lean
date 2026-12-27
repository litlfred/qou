import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue

/-!
# `hasDerivAt_path`

Archimedean step: T1 hasDerivAt_path
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem hasDerivAt_path {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) (i j : Fin 2) (x : ℝ) :
    HasDerivAt (fun x => F x i j) (pathDeriv F x i j) x := ((hF i j).differentiable (by norm_num) x).hasDerivAt

end QOU.HyperbolicVolume.Neumann
