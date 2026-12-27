import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# The Jacobian determinant of an invariant map is a form on the quotient

Archimedean step: T3 det_fderiv_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- If `G ∘ γ = G` near `p`, then `t³ det DG` has the same value at `p` and at `γ p`. -/
theorem det_fderiv_smul {G : (Fin 3 → ℝ) → Fin 3 → ℝ} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (hd : DifferentiableAt ℝ G (γ • p)) (h : ∀ᶠ q in 𝓝 p, G (γ • q) = G q) :
    ((γ • p) 2) ^ 3 * (fderiv ℝ G (γ • p)).det = (p 2) ^ 3 * (fderiv ℝ G p).det := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp
  have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
  have e : fderiv ℝ G p = (fderiv ℝ G (γ • p)).comp L :=
    ((hd.hasFDerivAt.comp p hφ).congr_of_eventuallyEq (h.mono fun q hq => hq.symm)).fderiv
  have e2 : (fderiv ℝ G p).det = (fderiv ℝ G (γ • p)).det * L.det := by
    rw [e]; exact LinearMap.det_comp _ _
  have hdet' : L.det * (p 2) ^ 3 = ((γ • p) 2) ^ 3 := by
    have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp) 2
    rw [this]; exact hdet
  rw [e2, ← hdet']; ring

end QOU.HyperbolicVolume.Neumann
