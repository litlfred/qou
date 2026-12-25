import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasSumCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist
import QOU.Transcendental.MathlibExt.ConvergentSeries.Unique

/-!
# Operators that intertwine the coefficients of the formal monodromy

`casimirCoeff_intertwine`: a linear map `L` that intertwines the Tits lifts and the residues `x_ab x_ba + x_ba x_ab` intertwines every coefficient of the formal
monodromy of the Casimir connection.

*Proof.* `L` intertwines the numerical monodromies for all couplings, and a power series is determined by its sums. ∎

Archimedean step: T3 `casimirCoeff_intertwine`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W]
  [FiniteDimensional ℂ W] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {y : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W}

theorem casimirCoeff_intertwine (hx : GLRelations x) (hy : GLRelations y) {L : V →ₗ[ℂ] W} (j : Fin m) (hS : L ∘ₗ titsEnd x j = titsEnd y j ∘ₗ L)
    (hK : ∀ a b, a ≠ b → L ∘ₗ casimirK x a b = casimirK y a b ∘ₗ L) (n : ℕ) : L ∘ₗ casimirCoeff hx j n = casimirCoeff hy j n ∘ₗ L := by
  have h1 : ∀ κ : ℂ, L ∘ₗ (casimirRep hx κ (σ j) : Module.End ℂ V) = (casimirRep hy κ (σ j) : Module.End ℂ W) ∘ₗ L := fun κ => by
    rw [show (casimirRep hx κ (σ j) : Module.End ℂ V) = titsEnd x j * halfTurnEnd (casimirK_fourT hx) κ j from BraidedResidues.monodromyRep_σ _ _ _,
      show (casimirRep hy κ (σ j) : Module.End ℂ W) = titsEnd y j * halfTurnEnd (casimirK_fourT hy) κ j from BraidedResidues.monodromyRep_σ _ _ _]
    exact LinearMap.comp_mul_of hS (genFundOf_mem_fin (LinearMap.intertwined L) (casimirK_fourT hx) (casimirK_fourT hy) hK κ j)
  refine LinearMap.ext fun v => ?_
  rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
  intro φ
  let F : Module.End ℂ V →ₗ[ℂ] ℂ := φ ∘ₗ L ∘ₗ LinearMap.applyₗ v
  let G : Module.End ℂ W →ₗ[ℂ] ℂ := φ ∘ₗ LinearMap.applyₗ (L v)
  have h2 := ConvergentSeries.eq_of_hasSum (fun κ => hasSum_casimirCoeff hx j κ F) (v := fun n => G (casimirCoeff hy j n)) fun κ => by
    rw [show F (casimirRep hx κ (σ j) : Module.End ℂ V) = G (casimirRep hy κ (σ j) : Module.End ℂ W) from congrArg φ (LinearMap.congr_fun (h1 κ) v)]
    exact hasSum_casimirCoeff hy j κ G
  rw [map_sub, sub_eq_zero]
  exact congrFun h2 n

end KZHolonomy
