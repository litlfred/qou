import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdComp

/-!
# `bd_tri`

Archimedean step: T1 bd_tri
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem bd_tri {R : Type*} [NormedCommRing R] {a b c : (Fin 3 → ℝ) → Fin 3 → R} (ha : ∀ i, Bd K fun y => a y i) (hb : ∀ i, Bd K fun y => b y i)
    (hc : ∀ i, Bd K fun y => c y i) : Bd K fun y => tri (a y) (b y) (c y) :=
  (((ha 0).mul (((hb 1).mul (hc 2)).sub ((hb 2).mul (hc 1)))).sub ((hb 0).mul (((ha 1).mul (hc 2)).sub ((ha 2).mul (hc 1))))).add
    ((hc 0).mul (((ha 1).mul (hb 2)).sub ((ha 2).mul (hb 1))))

end QOU.HyperbolicVolume.Neumann
