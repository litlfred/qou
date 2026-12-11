import QOU.Transcendental.MassTheory.BlochRigidity.Rigidity.OmegaSubMul

/-!
# `Rigidity`, step 2 of 4: `gamma_sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Rigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Rigidity.lean`.

Archimedean step: T1 gamma_sub_mul
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

variable {φ D : ℂ → ℝ}
/-- `γ` is linear in the function, on `{0,1}ᶜ`, for smooth functions. -/
theorem gamma_sub_mul (c : ℝ) (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (hD : ContDiffOn ℝ (⊤ : ℕ∞) D {0, 1}ᶜ) {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) :
    gamma (fun v => φ v - c * D v) z = gamma φ z - c * gamma D z := by
  have hev : omega (fun v => φ v - c * D v) =ᶠ[nhds z]
      fun v => omega φ v - (c : ℂ) * omega D v := by
    filter_upwards [isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨h0, h1⟩)] with v hv
    obtain ⟨v0, v1⟩ := mem_compl_zero_one.1 hv
    exact omega_sub_mul c (differentiableAt_of_U hφ v0 v1) (differentiableAt_of_U hD v0 v1)
  have hfd : fderiv ℝ (omega (fun v => φ v - c * D v)) z
      = fderiv ℝ (omega φ) z - (c : ℂ) • fderiv ℝ (omega D) z := by
    rw [hev.fderiv_eq, fderiv_fun_sub (differentiableAt_omega hφ h0 h1)
      ((differentiableAt_omega hD h0 h1).const_mul _),
      fderiv_const_mul (differentiableAt_omega hD h0 h1)]
  simp only [gamma, hfd, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply,
    smul_eq_mul]
  ring

end QOU.Archimedean.BlochRigidity
