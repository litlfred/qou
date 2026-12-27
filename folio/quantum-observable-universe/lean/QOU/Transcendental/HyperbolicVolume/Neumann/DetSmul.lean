import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# An element of `SL(2, ℂ)` preserves the orientation of `ℍ³`

Archimedean step: T1 det_fderiv_smul_pos
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The Jacobian determinant of an element of `SL(2, ℂ)` is positive.** -/
theorem det_fderiv_smul_pos (γ : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : 0 < (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p).det := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp
  have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
  rw [hφ.fderiv]
  have h1 : (0 : ℝ) < QOU.Core.QuaternionPoincare.poincareExt γ p 2 := by
    have h2 : (γ • p) 2 = _ := congrFun (mobiusSMul_of_mem hp) 2
    rw [← h2]
    exact (mobiusSMul_mem_iff γ p).2 hp
  exact pos_of_mul_pos_left (hdet ▸ pow_pos h1 3) (pow_pos (show (0 : ℝ) < p 2 from hp) 3).le

end QOU.HyperbolicVolume.Neumann
