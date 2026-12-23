import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirTwist
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpIntertwine
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.MonodromySigma
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMem

/-!
# The monodromy of the Casimir connection on a finite-dimensional module

Let `𝔤𝔩_{m+1}` act on a finite-dimensional complex vector space `V`, by operators `x_{ab}`. `casimirRep hx κ` is the monodromy
representation of the braid group `B_{m+1}` on `V`, for the connection

  `d − κ Σ_{a ≠ b} (x_{ab} x_{ba} + x_{ba} x_{ab}) d(z_a − z_b) / (z_a − z_b)`,

with the Tits lifts `exp(x_{j,j+1}) exp(−x_{j+1,j}) exp(x_{j,j+1})` of the transpositions. All norms on `End V` are equivalent, so
no norm occurs in the statement.

**`casimirRep_intertwine`**: a map of modules intertwines the monodromies.

*Proof.* The pairs `(x, y)` with `L x = y L` form a closed subalgebra of `End V × End W`. It contains the pairs of residues, hence
the pairs of transports. The lifts are products of exponentials (`exp_intertwine`). ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), §2.

Archimedean step: T3 `casimirRep_intertwine`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W]
  [FiniteDimensional ℂ W] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {y : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W}

/-- **The monodromy of the Casimir connection** on a finite-dimensional `𝔤𝔩_{m+1}`-module. -/
noncomputable def casimirRep (hx : GLRelations x) (κ : ℂ) : BraidGroup m →* (Module.End ℂ V)ˣ :=
  (casimirBraided hx).monodromyRep κ

/-- The transport of the KZ equation with residues `Ω` along the half-turn of the points `j`, `j+1`. -/
noncomputable def halfTurnEnd {Ω : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (hΩ : General.FourT Ω) (κ : ℂ) (j : Fin m) :
    Module.End ℂ V := genFundOf hΩ κ j 1

/-- In finite dimension every subalgebra is closed, so it contains the transports if it contains the residues. -/
theorem genFundOf_mem_fin {A B : Type*} [Ring A] [Algebra ℂ A] [Module.Finite ℂ A] [Ring B] [Algebra ℂ B] [Module.Finite ℂ B]
    (S : Subalgebra ℂ (A × B)) {Ω : Fin (m + 1) → Fin (m + 1) → A} {Ω' : Fin (m + 1) → Fin (m + 1) → B} (hΩ : General.FourT Ω)
    (hΩ' : General.FourT Ω') (h : ∀ a b, a ≠ b → (Ω a b, Ω' a b) ∈ S) (κ : ℂ) (j : Fin m) :
    (genFundOf hΩ κ j 1, genFundOf hΩ' κ j 1) ∈ S :=
  genFundOf_mem (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S)) hΩ hΩ' h κ j

/-- The transports of two KZ equations with intertwined residues are intertwined. -/
theorem genFundOf_intertwine {Ω : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {Ω' : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W}
    (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω') {L : V →ₗ[ℂ] W} (h : ∀ a b, a ≠ b → L ∘ₗ Ω a b = Ω' a b ∘ₗ L) (κ : ℂ) (j : Fin m) :
    L ∘ₗ halfTurnEnd hΩ κ j = halfTurnEnd hΩ' κ j ∘ₗ L := by
  let S : Subalgebra ℂ (Module.End ℂ V × Module.End ℂ W) :=
    { carrier := {z | L ∘ₗ z.1 = z.2 ∘ₗ L}
      mul_mem' := fun {z w} hz hw => by
        change L ∘ₗ (z.1 ∘ₗ w.1) = (z.2 ∘ₗ w.2) ∘ₗ L
        rw [← LinearMap.comp_assoc, show L ∘ₗ z.1 = _ from hz, LinearMap.comp_assoc, show L ∘ₗ w.1 = _ from hw]; rfl
      add_mem' := fun {z w} hz hw => by
        change L ∘ₗ (z.1 + w.1) = (z.2 + w.2) ∘ₗ L
        rw [LinearMap.comp_add, LinearMap.add_comp]; exact congrArg₂ _ hz hw
      algebraMap_mem' := fun c => LinearMap.ext fun v => map_smul L c v }
  exact genFundOf_mem_fin S hΩ hΩ' h κ j

theorem casimirRep_intertwine (hx : GLRelations x) (hy : GLRelations y) {L : V →ₗ[ℂ] W}
    (h : ∀ a b, a ≠ b → L ∘ₗ x a b = y a b ∘ₗ L) (κ : ℂ) (j : Fin m) :
    L ∘ₗ (casimirRep hx κ (σ j) : Module.End ℂ V) = (casimirRep hy κ (σ j) : Module.End ℂ W) ∘ₗ L := by
  have hmul : ∀ {z z' : Module.End ℂ V} {w w' : Module.End ℂ W}, L ∘ₗ z = w ∘ₗ L → L ∘ₗ z' = w' ∘ₗ L →
      L ∘ₗ (z * z') = (w * w') ∘ₗ L := fun {z z' w w'} e e' => by
    change L ∘ₗ (z ∘ₗ z') = (w ∘ₗ w') ∘ₗ L
    rw [← LinearMap.comp_assoc, e, LinearMap.comp_assoc, e']; rfl
  have hne := (Fin.castSucc_lt_succ (i := j)).ne
  have hneg : L ∘ₗ (-x j.succ j.castSucc) = (-y j.succ j.castSucc) ∘ₗ L := by
    rw [LinearMap.comp_neg, h _ _ hne.symm, LinearMap.neg_comp]
  rw [casimirRep, casimirRep, BraidedResidues.monodromyRep_σ, BraidedResidues.monodromyRep_σ]
  refine hmul (hmul (hmul (exp_intertwine (h _ _ hne)) (exp_intertwine hneg)) (exp_intertwine (h _ _ hne)))
    (genFundOf_intertwine _ _ (fun a b hab => ?_) κ j)
  exact (LinearMap.comp_add _ _ _).trans ((congrArg₂ _ (hmul (h a b hab) (h b a hab.symm)) (hmul (h b a hab.symm) (h a b hab))).trans
    (LinearMap.add_comp _ _ _).symm)

end KZHolonomy
