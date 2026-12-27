import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.ContinuousAtTri

/-!
# `continuousAt_pairVec`

Archimedean step: T1 continuousAt_pairVec
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuousAt_pairVec {X : Type*} [TopologicalSpace X] {a b : X → ℂ} {x : X} (ha : ContinuousAt a x) (hb : ContinuousAt b x) (i : Fin 4) :
    ContinuousAt (fun y => pairVec (a y) (b y) i) x := by
  fin_cases i
  exacts [Complex.continuous_re.continuousAt.comp ha, Complex.continuous_im.continuousAt.comp ha,
    Complex.continuous_re.continuousAt.comp hb, Complex.continuous_im.continuousAt.comp hb]

end QOU.HyperbolicVolume.Neumann
