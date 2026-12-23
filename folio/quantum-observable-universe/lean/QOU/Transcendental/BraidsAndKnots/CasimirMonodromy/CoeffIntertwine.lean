import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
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

theorem casimirRep_σ (hx : GLRelations x) (κ : ℂ) (j : Fin m) :
    (casimirRep hx κ (σ j) : Module.End ℂ V) = titsEnd x j * halfTurnEnd (casimirK_fourT hx) κ j :=
  BraidedResidues.monodromyRep_σ _ _ _

theorem casimirCoeff_intertwine (hx : GLRelations x) (hy : GLRelations y) {L : V →ₗ[ℂ] W} (j : Fin m) (hS : L ∘ₗ titsEnd x j = titsEnd y j ∘ₗ L)
    (hK : ∀ a b, a ≠ b → L ∘ₗ casimirK x a b = casimirK y a b ∘ₗ L) (n : ℕ) : L ∘ₗ casimirCoeff hx j n = casimirCoeff hy j n ∘ₗ L := by
  have h1 : ∀ κ : ℂ, L ∘ₗ (casimirRep hx κ (σ j) : Module.End ℂ V) = (casimirRep hy κ (σ j) : Module.End ℂ W) ∘ₗ L := fun κ => by
    rw [casimirRep_σ, casimirRep_σ]
    change L ∘ₗ (_ ∘ₗ _) = (_ ∘ₗ _) ∘ₗ L
    rw [← LinearMap.comp_assoc, hS, LinearMap.comp_assoc, genFundOf_intertwine (casimirK_fourT hx) (casimirK_fourT hy) hK, LinearMap.comp_assoc]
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

/-- Maps of modules intertwine every coefficient of the formal monodromy. -/
theorem casimirCoeff_natural (hx : GLRelations x) (hy : GLRelations y) {L : V →ₗ[ℂ] W} (h : ∀ a b, a ≠ b → L ∘ₗ x a b = y a b ∘ₗ L) (j : Fin m) (n : ℕ) :
    L ∘ₗ casimirCoeff hx j n = casimirCoeff hy j n ∘ₗ L := by
  have hmul : ∀ {z z' : Module.End ℂ V} {w w' : Module.End ℂ W}, L ∘ₗ z = w ∘ₗ L → L ∘ₗ z' = w' ∘ₗ L →
      L ∘ₗ (z * z') = (w * w') ∘ₗ L := fun {z z' w w'} e e' => by
    change L ∘ₗ (z ∘ₗ z') = (w ∘ₗ w') ∘ₗ L
    rw [← LinearMap.comp_assoc, e, LinearMap.comp_assoc, e']; rfl
  have hne := (Fin.castSucc_lt_succ (i := j)).ne
  have hneg : L ∘ₗ (-x j.succ j.castSucc) = (-y j.succ j.castSucc) ∘ₗ L := by
    rw [LinearMap.comp_neg, h _ _ hne.symm, LinearMap.neg_comp]
  refine casimirCoeff_intertwine hx hy j (hmul (hmul (exp_intertwine (h _ _ hne)) (exp_intertwine hneg)) (exp_intertwine (h _ _ hne))) (fun a b hab => ?_) n
  exact (LinearMap.comp_add _ _ _).trans ((congrArg₂ _ (hmul (h a b hab) (h b a hab.symm)) (hmul (h b a hab.symm) (h a b hab))).trans
    (LinearMap.add_comp _ _ _).symm)

end KZHolonomy
