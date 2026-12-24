import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.TransAtInfinity
import QOU.Transcendental.HyperbolicVolume.Cusped.SmulBNone

/-!
# The group of a cusp is commutative

Let `Γ` act freely on `H³` through `SL₂(ℂ)`, with a system of cusps. The elements of `Γ` that fix a cusp
commute with each other (`CuspSystem.commute_of_fix`).

**Why.** Move the cusp to `∞`. An element of `SL₂(ℂ)` that fixes `∞` and the horoballs there acts as
`(z, t) ↦ (a² z + b, t)` with `|a| = 1`. If `a² ≠ 1` it fixes a vertical line, so it is the identity. If
`a² = 1` it is a translation (`exists_eq_transH`).

Archimedean step: T3 CuspSystem.commute_of_fix
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

variable {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
  {pt : S → Option ℂ} {κ : S → ℝ}

/-- **The group of a cusp is commutative.** -/
theorem CuspSystem.commute_of_fix (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {c : S} {γ γ' : Γ} (hγ : γ • c = c)
    (hγ' : γ' • c = c) : γ * γ' = γ' * γ := by
  obtain ⟨g, hg⟩ := exists_smulB_none (pt c)
  obtain ⟨r, hr, e⟩ := liftB_smulB g none
  rw [hg] at e
  -- conjugates of the elements that fix the cusp are translations
  have key : ∀ γ : Γ, γ • c = c → ∃ b : ℂ, ∀ p, γ • smulH g p = smulH g (transH b p) := fun γ hγ => by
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
  obtain ⟨b, hb⟩ := key γ hγ
  obtain ⟨b', hb'⟩ := key γ' hγ'
  refine inv_mul_eq_one.1 (hfree _ (smulH g basePt) ?_) |>.symm
  rw [mul_smul, mul_smul, hb', hb, inv_smul_eq_iff, mul_smul, hb, hb']
  exact congrArg _ (H3.ext (add_right_comm _ _ _) rfl)

end QOU.HyperbolicVolume
