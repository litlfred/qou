import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.SmulBNone
import QOU.Transcendental.HyperbolicVolume.Cusped.TransAtInfinity

/-!
# The elements that fix a cusp are translations

Move the cusp to `∞`. Then each element of `Γ` that fixes the cusp is a translation, if `Γ` acts freely.

Archimedean step: T3 CuspSystem.exists_translation
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

variable {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
  {pt : S → Option ℂ} {κ : S → ℝ}

/-- **With the cusp at `∞`, the elements that fix it are translations.** -/
theorem CuspSystem.exists_translation (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) (c : S) :
    ∃ (g : SL2) (r : ℝ), 0 < r ∧ liftB (pt c) = r • hermAct (ent g) (liftB none) ∧
      ∀ γ : Γ, γ • c = c → ∃ b : ℂ, ∀ p, γ • smulH g p = smulH g (transH b p) := by
  obtain ⟨g, hg⟩ := exists_smulB_none (pt c)
  obtain ⟨r, hr, e⟩ := liftB_smulB g none
  rw [hg] at e
  refine ⟨g, r, hr, e, fun γ hγ => ?_⟩
  have h1 : hermAct (ent (φ γ)) (liftB (pt c)) = liftB (pt c) := by
    have := h.equi γ c
    rw [hγ, cuspVec, hermAct_smul] at this
    exact (smul_right_injective _ (h.pos c).ne' this).symm
  have h2 : hermAct (ent (g⁻¹ * φ γ * g)) (liftB none) = liftB none := by
    have h3 : hermAct (ent (φ γ)) (hermAct (ent g) (liftB none)) = hermAct (ent g) (liftB none) := by
      rw [e, hermAct_smul] at h1
      exact smul_right_injective _ hr.ne' h1
    rw [ent_mul, ent_mul, hermAct_mul, hermAct_mul, h3, hermAct_inv_mul]
  have h4 : ∀ p, smulH g (smulH (g⁻¹ * φ γ * g) p) = γ • smulH g p := fun p => by
    rw [← smulH_mul, ← h.act, ← smulH_mul, mul_assoc, mul_inv_cancel_left]
  obtain ⟨b, hb⟩ := exists_eq_transH h2 fun p hp q => by
    have h5 : γ = 1 := hfree γ (smulH g p) (by rw [← h4, hp])
    have h6 := (h4 q).trans (show γ • smulH g q = smulH g q by rw [h5, one_smul])
    have h8 : ∀ x, smulH g⁻¹ (smulH g x) = x := fun x => by
      rw [← smulH_mul, inv_mul_cancel, smulH_one]
    have h7 := congrArg (smulH g⁻¹) h6
    rwa [h8, h8] at h7
  exact ⟨b, fun p => by rw [← h4, hb]⟩

end QOU.HyperbolicVolume
