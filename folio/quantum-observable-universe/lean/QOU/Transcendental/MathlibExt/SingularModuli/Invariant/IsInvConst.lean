import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.IsInvSmul

/-!
# Invariant functions are polynomials in `j`: `IsInv.const`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.const`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

variable {f g : ℂ → ℂ}

/-- A bounded invariant function is constant. -/
theorem IsInv.const (hf : IsInv f) (hb : ∃ C R : ℝ, ∀ τ : ℂ, 0 < τ.im → R ≤ τ.im → ‖f τ‖ ≤ C) :
    ∃ c, ∀ τ : ℂ, 0 < τ.im → f τ = c := by
  have hs : ∀ γ : SL(2, ℤ), (fun τ : ℍ => f τ) ∣[(0 : ℤ)] γ = fun τ : ℍ => f τ := fun γ => by
    funext τ
    rw [SL_slash_apply, neg_zero, zpow_zero, mul_one, hf.smul γ τ]
  have hB : IsBoundedAtImInfty fun τ : ℍ => f τ := by
    obtain ⟨C, R, hb⟩ := hb
    exact isBoundedAtImInfty_iff.2 ⟨C, R, fun τ h => hb τ τ.2 h⟩
  let F : ModularForm Γ(1) 0 :=
    { toFun := fun τ => f τ
      slash_action_eq' := by
        rintro _ ⟨γ, -, rfl⟩
        exact hs γ
      holo' := by
        rw [UpperHalfPlane.mdifferentiable_iff]
        intro z hz
        refine DifferentiableAt.differentiableWithinAt ?_
        refine (hf.diff z hz).congr_of_eventuallyEq ?_
        filter_upwards [isOpen_upperHalfPlaneSet.mem_nhds hz] with w hw
        simp [Function.comp, ofComplex_apply_of_im_pos hw]
      bdd_at_cusps' := by
        intro c hc
        rw [Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z] at hc
        rw [OnePoint.isBoundedAt_iff_forall_SL2Z hc]
        intro γ _
        show IsBoundedAtImInfty ((fun τ : ℍ => f τ) ∣[(0 : ℤ)] γ)
        rw [hs γ]; exact hB }
  obtain ⟨c, hc⟩ := ModularFormClass.levelOne_weight_zero_const F
  exact ⟨c, fun τ h => congrFun hc ⟨τ, h⟩⟩

end

end MathlibExt.SingularModuli
