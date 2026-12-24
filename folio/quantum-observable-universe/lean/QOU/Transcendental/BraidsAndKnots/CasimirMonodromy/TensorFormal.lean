import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.JointCommute
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalReduction
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ScaledCoeffZero
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ScaledCasimir
import MathlibExt.AverageProjection
import MathlibExt.LiftedIntertwiner

/-!
# One operator over `ℂ⟦h⟧` for the strands and for the quantum Weyl group

Let `V = ℂ^{k+1}` and `q = e^{4πih} ∈ ℂ⟦h⟧`.

* **`tensor_formal`**: one automorphism of `V^{⊗(n+1)}⟦h⟧` carries the formal monodromy of the strands, for the KZ equation with the coupling `2h`, to the braidings
  `Ř_{j,j+1}`, and the formal monodromy of the Casimir connection of `𝔰𝔩_{k+1}` with the coupling `h` to Lusztig's operators.

*Proof.* There is an operator with nonzero determinant that does this (`tensor_formal_det`). To remove the denominator use `exists_lift` with the permutations of the
factors, the Tits lifts `S_j` and the residues `Ω_j`. The constant terms of the intertwiners carry these to fixed operators: for `S_j`, `Ω_j` by `formal_reduction`, and for the
exchange of two neighbours because it is the constant term of the monodromy. A subspace that all these operators keep is the image of a projection that commutes with `S_j`, `Ω_j`
(`exists_commuting_proj`). Its average over the permutations also commutes with the permutations (`AverageProjection.exists_commuting`). ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `tensor_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open GenericSolution PowerSeries SaturatedReduction

variable {k n : ℕ}

theorem tensor_formal {N : ℕ} (hN : ∀ {A : Type} [CommRing A] (q : Aˣ) (j : Fin k), (tensRev k q (n + 1)).E j ^ N = 0) :
    ∃ U : (Module.End ℂ⟦X⟧ ((Fin (n + 1) → Fin (k + 1)) → ℂ⟦X⟧))ˣ, ∀ j,
      (U : Module.End ℂ⟦X⟧ ((Fin (n + 1) → Fin (k + 1)) → ℂ⟦X⟧)) * expand (jointCoeff k n j) = braidWeyl qO k n N j * U := by
  have hmem : ∀ {K : Submodule ℂ (Tensor ℂ (k + 1) (n + 1))}, (∀ j : Fin n, ∀ v ∈ K, permHom ℂ (k + 1) (n + 1) (adjSwap j) v ∈ K) → ∀ π, ∀ v ∈ K, permHom ℂ (k + 1) (n + 1) π v ∈ K :=
    fun h => adjacent_induction (fun v hv => by rwa [map_one]) (fun π τ h1 h2 v hv => by rw [map_mul]; exact h1 _ (h2 v hv)) h
  obtain ⟨T, hT, hTA⟩ := tensor_formal_det (k := k) (n := n) hN
  obtain ⟨ρ, hE, hF, -⟩ := exists_qwt (vecX_relations (A := ℂ) (r := k) (n := n + 1))
  obtain ⟨b, hb⟩ := formal_reduction (vecX_relations (A := ℂ) (r := k) (n := n + 1)) ρ hE hF (tensRev k qO (n + 1)) (hN qO)
  refine exists_lift (k := ℂ) (π := constantCoeff (R := ℂ)) (h := X) (a := jointGens k n)
    (b := Sum.elim (fun j => mapEnd (constantCoeff (R := ℂ)) (braidWeyl qO k n N (Sum.inl j))) b)
    (fun c => ?_) (fun c hc => X_dvd_iff.2 hc) X_ne_zero constantCoeff_X (fun c hc => isUnit_iff_constantCoeff.2 (isUnit_iff_ne_zero.2 hc)) hT hTA
    (fun c hc j => ?_) (fun K hK => ?_) fun Y hY i => ?_
  · exact constantCoeff_C c
  · change _ * _ = _ * _
    rw [mapEnd_C_mul, expand_mul_C]
    exact congrArg expand (funext fun l => commute_jointCoeff (c := c) hc j l)
  · obtain ⟨e, h1, -, h2, h3⟩ := exists_commuting_proj ρ hE hF K (fun i => hK (Sum.inr i)) ∅ fun _ h => h.elim
    obtain ⟨c, h4, h5, h6, h7⟩ := AverageProjection.exists_commuting (Units.mk0 (Fintype.card (Equiv.Perm (Fin (n + 1))) : ℂ) (Nat.cast_ne_zero.2 Fintype.card_ne_zero)) rfl
      (permHom ℂ (k + 1) (n + 1)) (liftsAndResidues (vecX ℂ k (n + 1)))
        (fun π => commute_gens fun a b => by rw [permHom_apply]; exact permE_commute_tot π b a) K (hmem fun j => hK (Sum.inl j)) e h1 h2 h3
    refine ⟨c, ?_, h6, h7⟩
    rintro (j | i)
    · exact h5 _
    · exact h4 i
  · rcases i with j | i
    · have h1 := mapEnd_intertwine (constantCoeff (R := ℂ)) (hY (Sum.inl j))
      rw [← cf_zero (expand _), cf_expand] at h1
      have h2 : jointCoeff k n (Sum.inl j) 0 = permHom ℂ (k + 1) (n + 1) (adjSwap j) := scaledCoeff_zero (strandResidues ℂ (k + 1) n) 2 j
      rw [h2] at h1
      exact h1
    · exact hb Y (fun j => by
        rw [← scaledCoeff_casimir]; exact hY (Sum.inr j)) i

end KZHolonomy
