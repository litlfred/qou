import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirTwist
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpIntertwine
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.MonodromySigma
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenFundOfMemFin
import MathlibExt.Intertwiner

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

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §2.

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

theorem casimirRep_intertwine (hx : GLRelations x) (hy : GLRelations y) {L : V →ₗ[ℂ] W}
    (h : ∀ a b, a ≠ b → L ∘ₗ x a b = y a b ∘ₗ L) (κ : ℂ) (j : Fin m) :
    L ∘ₗ (casimirRep hx κ (σ j) : Module.End ℂ V) = (casimirRep hy κ (σ j) : Module.End ℂ W) ∘ₗ L := by
  have hne := (Fin.castSucc_lt_succ (i := j)).ne
  have hneg : L ∘ₗ (-x j.succ j.castSucc) = (-y j.succ j.castSucc) ∘ₗ L := by
    rw [LinearMap.comp_neg, h _ _ hne.symm, LinearMap.neg_comp]
  rw [casimirRep, casimirRep, BraidedResidues.monodromyRep_σ, BraidedResidues.monodromyRep_σ]
  refine LinearMap.comp_mul_of (LinearMap.comp_mul_of (LinearMap.comp_mul_of (exp_intertwine (h _ _ hne)) (exp_intertwine hneg)) (exp_intertwine (h _ _ hne)))
    (genFundOf_mem_fin (LinearMap.intertwined L) (casimirBraided hx).fourT (casimirBraided hy).fourT (fun a b hab => ?_) κ j)
  exact (LinearMap.comp_add _ _ _).trans ((congrArg₂ _ (LinearMap.comp_mul_of (h a b hab) (h b a hab.symm)) (LinearMap.comp_mul_of (h b a hab.symm) (h a b hab))).trans
    (LinearMap.add_comp _ _ _).symm)

end KZHolonomy
