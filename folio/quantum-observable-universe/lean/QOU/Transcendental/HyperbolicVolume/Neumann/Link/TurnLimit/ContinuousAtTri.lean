import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.RadialTurnField

/-!
# `continuousAt_tri`

Archimedean step: T1 continuousAt_tri
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuousAt_tri {X R : Type*} [TopologicalSpace X] [CommRing R] [TopologicalSpace R] [IsTopologicalRing R] {a b c : X → Fin 3 → R} {x : X}
    (ha : ∀ i, ContinuousAt (fun y => a y i) x) (hb : ∀ i, ContinuousAt (fun y => b y i) x) (hc : ∀ i, ContinuousAt (fun y => c y i) x) :
    ContinuousAt (fun y => tri (a y) (b y) (c y)) x :=
  (((ha 0).mul (((hb 1).mul (hc 2)).sub ((hb 2).mul (hc 1)))).sub ((hb 0).mul (((ha 1).mul (hc 2)).sub ((ha 2).mul (hc 1))))).add
    ((hc 0).mul (((ha 1).mul (hb 2)).sub ((ha 2).mul (hb 1))))

end QOU.HyperbolicVolume.Neumann
