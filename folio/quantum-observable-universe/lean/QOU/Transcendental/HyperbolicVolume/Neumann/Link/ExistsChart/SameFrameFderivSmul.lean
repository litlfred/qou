import Mathlib.Analysis.Normed.Module.FiniteDimension
import QOU.Transcendental.HyperbolicVolume.Neumann.BoostDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.LocalInverse
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame

/-!
# `SameFrame.fderiv_smul`

The derivatives of the motions of `g` and `-g` agree.

Archimedean step: T1 SameFrame.fderiv_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The derivatives of the motions of `g` and `-g` agree. -/
theorem SameFrame.fderiv_smul {g g' : SL2C} (h : SameFrame g g') {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p = fderiv ℝ (fun q : Fin 3 → ℝ => g' • q) p := by
  rcases h with rfl | rfl
  · rfl
  · refine Filter.EventuallyEq.fderiv_eq ?_
    filter_upwards [(isOpen_lt continuous_const (continuous_apply 2) : IsOpen upperHalfSpace).mem_nhds hp] with q hq
    have h1 := pointFrame_smul_origin hq
    calc (-g') • q = (-g' * pointFrame q) • origin := by rw [mul_smul, h1]
      _ = (-(g' * pointFrame q)) • origin := by rw [neg_mul]
      _ = g' • q := by rw [neg_smul_origin, mul_smul, h1]

end QOU.HyperbolicVolume.Neumann
