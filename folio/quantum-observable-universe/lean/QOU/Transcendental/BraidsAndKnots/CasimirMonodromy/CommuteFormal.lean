import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffIntertwine

/-!
# What commutes with the residues and the lifts commutes with the formal monodromy

`BraidedResidues.commute_coeff`: in a finite-dimensional algebra, an element that commutes with the lifts `S_j` and with the residues `Ω_ab` commutes with every
coefficient of the formal monodromy.

*Proof.* It commutes with the monodromy at every number `h`. The coefficients of a convergent series are determined by its values. ∎

Archimedean step: T3 `BraidedResidues.commute_coeff`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]

theorem BraidedResidues.commute_coeff (D : BraidedResidues m (Module.End ℂ V)) {c : Module.End ℂ V} (j : Fin m) (hS : Commute c (D.S j))
    (hΩ : ∀ a b, a ≠ b → Commute c (D.Ω a b)) (n : ℕ) : Commute c (PowerSeries.coeff n ((D.formalRep (σ j) : (PowerSeries (Module.End ℂ V))ˣ) : PowerSeries (Module.End ℂ V))) := by
  have h1 : ∀ κ : ℂ, Commute c (D.monodromyRep κ (σ j) : Module.End ℂ V) := fun κ => by
    rw [BraidedResidues.monodromyRep_σ]
    exact hS.mul_right (LinearMap.ext fun v => LinearMap.congr_fun
      (genFundOf_mem_fin (LinearMap.intertwined c) D.fourT D.fourT (fun a b hab => hΩ a b hab) κ j) v)
  refine LinearMap.ext fun v => ?_
  rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
  intro φ
  let F : Module.End ℂ V →ₗ[ℂ] ℂ := φ ∘ₗ c ∘ₗ LinearMap.applyₗ v
  let G : Module.End ℂ V →ₗ[ℂ] ℂ := φ ∘ₗ LinearMap.applyₗ (c v)
  have h2 := ConvergentSeries.eq_of_hasSum (fun κ => hasSum_apply D κ j F) (v := fun n => G (PowerSeries.coeff n ((D.formalRep (σ j) : (PowerSeries (Module.End ℂ V))ˣ) : PowerSeries (Module.End ℂ V))))
    fun κ => by
      rw [show F (D.monodromyRep κ (σ j) : Module.End ℂ V) = G (D.monodromyRep κ (σ j) : Module.End ℂ V) from congrArg φ (LinearMap.congr_fun (h1 κ).eq v)]
      exact hasSum_apply D κ j G
  rw [map_sub, sub_eq_zero]
  exact congrFun h2 n

end KZHolonomy
