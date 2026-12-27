import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.WedgeField.DiagAtMulLeft

/-!
# The 2-form of two frames: `diagAt_congr`

Archimedean step: T3 diagAt_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

theorem diagAt_congr {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {B B' : E → SL2C} {r : E}
    (h : (∀ᶠ q in 𝓝 r, B q = B' q) ∨ ∀ᶠ q in 𝓝 r, B q = -B' q) (v : E) : diagAt B r v = diagAt B' r v := by
  rcases h with h | h
  · have : ∀ i j, fderiv ℝ (fun q => B q i j) r = fderiv ℝ (fun q => B' q i j) r := fun i j =>
      EventuallyEq.fderiv_eq (h.mono fun q hq => by show (B q) i j = _; rw [hq])
    simp only [diagAt, this, formH, h.self_of_nhds]
  · have : ∀ i j, fderiv ℝ (fun q => B q i j) r = -fderiv ℝ (fun q => B' q i j) r := fun i j => by
      rw [← fderiv_fun_neg]
      exact EventuallyEq.fderiv_eq (h.mono fun q hq => by show (B q) i j = _; rw [hq]; rfl)
    simp only [diagAt, this, formH, h.self_of_nhds, ContinuousLinearMap.neg_apply, QOU.Core.VectorAction.entry_neg]
    ring

end QOU.HyperbolicVolume.Neumann
