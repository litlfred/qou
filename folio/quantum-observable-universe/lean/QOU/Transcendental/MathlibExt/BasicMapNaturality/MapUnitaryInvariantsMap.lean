import QOU.Transcendental.MathlibExt.BasicMapNaturality.TrivialMapApply

/-!
# Restriction maps and the classes of basic forms, step 5 of 8: `map_unitaryInvariantsMap`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.map_unitaryInvariantsMap`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

variable {Γ Γ' A : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A]
  [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* Aˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A)‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) {α : Γ' →* Γ} {g : Aˣ}

theorem map_unitaryInvariantsMap (h : ∀ γ, g * f (α γ) = f' γ * g) (n : ℕ)
    (β : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) :
    groupCohomology.map α (SmoothAction.coeffMap (1 : Aˣ →* (F →L[ℝ] F)) h) n
      (unitaryInvariantsMap f hf hA n β) = unitaryInvariantsMap f' hf' hA n β := by
  let σ : Aˣ →* (F →L[ℝ] F) := 1
  let η := (invariantForms (F := F) n).symm β
  let c := (action A).invariantClass σ f (fun _ => d_eq_zero_of_invariant) η
  have h₁ := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (Cutoff.invariantFormsIso_res (action A) σ h (cutoff f hf) (cutoff f' hf') ⟨1, one_mem_squares⟩
      hA n)) c
  refine h₁.symm.trans ?_
  exact congrArg (coneIso f' hf' hA (σ.comp f') n).hom.hom
    ((action A).homologyMap_invariantClass σ h (fun _ => d_eq_zero_of_invariant) η)

end MathlibExt.HermitianSquares
