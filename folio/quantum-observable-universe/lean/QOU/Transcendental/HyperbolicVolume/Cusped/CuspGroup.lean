import QOU.Transcendental.HyperbolicVolume.Cusped.CuspTranslation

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
  obtain ⟨g, -, -, -, key⟩ := h.exists_translation hfree c
  obtain ⟨b, hb⟩ := key γ hγ
  obtain ⟨b', hb'⟩ := key γ' hγ'
  refine inv_mul_eq_one.1 (hfree _ (smulH g basePt) ?_) |>.symm
  rw [mul_smul, mul_smul, hb', hb, inv_smul_eq_iff, mul_smul, hb, hb']
  exact congrArg _ (H3.ext (add_right_comm _ _ _) rfl)

end QOU.HyperbolicVolume
