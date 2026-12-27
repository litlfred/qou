import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionContinuousPoint

/-!
# The Jacobian determinant of the action

Archimedean step: T3 det_fderiv_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.QuaternionPoincare (SL2C)
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The Jacobian determinant of the action** is the cube of the quotient of the heights. -/
theorem det_fderiv_smul (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    HasFDerivAt (fun q : Fin 3 → ℝ => g • q) (fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p) p ∧
      (fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p).det * p 2 ^ 3 = (g • p) 2 ^ 3 ∧ 0 < (fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p).det := by
  obtain ⟨L, hL, hd⟩ := hasFDerivAt_poincareExt g p hp
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have h1 : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [hopen.mem_nhds hp] with r hr using mobiusSMul_of_mem hr)
  have h2 : (g • p) 2 = poincareExt g p 2 := congrFun (mobiusSMul_of_mem hp) 2
  have h3 : 0 < (g • p) 2 := (mobiusSMul_mem_iff g p).2 hp
  have h4 : 0 < p 2 := hp
  rw [h1.fderiv]
  refine ⟨h1, by rw [hd, h2], ?_⟩
  rw [← h2] at hd
  by_contra hc
  have := mul_nonneg (neg_nonneg.2 (not_lt.1 hc)) (pow_pos h4 3).le
  have := pow_pos h3 3
  linarith

end QOU.HyperbolicVolume.Neumann
