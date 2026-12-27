import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul

/-!
# The 2-form of two frames: `diagAt_mul_left`

Archimedean step: T3 diagAt_mul_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- The connection form does not depend on a constant left factor. -/
theorem diagAt_mul_left {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (g : SL2C) {B : E → SL2C} {r : E}
    (hB : ∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) (v : E) : diagAt (fun q => g * B q) r v = diagAt B r v := by
  have h : ∀ i j, fderiv ℝ (fun q => (g * B q) i j) r v = g i 0 * fderiv ℝ (fun q => B q 0 j) r v + g i 1 * fderiv ℝ (fun q => B q 1 j) r v := fun i j => by
    have e : (fun q => (g * B q) i j) = fun q => g i 0 * B q 0 j + g i 1 * B q 1 j := funext fun q => mul_entry _ _ _ _
    rw [e, fderiv_fun_add ((hB 0 j).const_mul _) ((hB 1 j).const_mul _), fderiv_const_mul (hB 0 j), fderiv_const_mul (hB 1 j)]; rfl
  have hd := sl_det g
  simp only [diagAt, formH]
  rw [h, h]
  simp only [mul_entry]
  linear_combination (B r 1 1 * fderiv ℝ (fun q => B q 0 0) r v - B r 0 1 * fderiv ℝ (fun q => B q 1 0) r v) * hd

end QOU.HyperbolicVolume.Neumann
