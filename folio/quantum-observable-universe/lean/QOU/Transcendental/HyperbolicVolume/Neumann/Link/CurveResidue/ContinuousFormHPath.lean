import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue.ContinuousPathDeriv

/-!
# `continuous_formH_path`

Archimedean step: T1 continuous_formH_path
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuous_formH_path {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) : Continuous fun x => formH (F x) (pathDeriv F x) :=
  ((hF 1 1).continuous.mul (continuous_pathDeriv hF 0 0)).sub ((hF 0 1).continuous.mul (continuous_pathDeriv hF 1 0))

end QOU.HyperbolicVolume.Neumann
