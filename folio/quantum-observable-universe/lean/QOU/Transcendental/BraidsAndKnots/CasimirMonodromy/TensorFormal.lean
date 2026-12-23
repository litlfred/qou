import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorFormalDet
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalReduction
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteFormal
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

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `tensor_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open GenericSolution PowerSeries SaturatedReduction

variable {k n : ℕ}

/-- What holds for the exchanges of neighbours, and for products, holds for every permutation. -/
theorem perm_induction {p : Equiv.Perm (Fin (n + 1)) → Prop} (h1 : p 1) (hm : ∀ π τ, p π → p τ → p (π * τ)) (h : ∀ j : Fin n, p (adjSwap j)) (π : Equiv.Perm (Fin (n + 1))) :
    p π :=
  Submonoid.closure_induction (s := Set.range fun j : Fin n => Equiv.swap j.castSucc j.succ) (motive := fun π _ => p π)
    (fun _ hx => by obtain ⟨j, rfl⟩ := hx; exact h j) h1 (fun π τ _ _ => hm π τ)
    (Equiv.Perm.mclosure_swap_castSucc_succ n ▸ Submonoid.mem_top π)

theorem permHom_mem {K : Submodule ℂ (Tensor ℂ (k + 1) (n + 1))} (h : ∀ j : Fin n, ∀ v ∈ K, permHom ℂ (k + 1) (n + 1) (adjSwap j) v ∈ K) :
    ∀ π, ∀ v ∈ K, permHom ℂ (k + 1) (n + 1) π v ∈ K :=
  perm_induction (fun v hv => by rwa [map_one]) (fun π τ h1 h2 v hv => by rw [map_mul]; exact h1 _ (h2 v hv)) h

/-- The exchanges of neighbours, the Tits lifts and the residues. -/
noncomputable def jointGens (k n : ℕ) : Fin n ⊕ (Fin k ⊕ Fin k) → Module.End ℂ ((Fin (n + 1) → Fin (k + 1)) → ℂ) :=
  Sum.elim (fun j => permHom ℂ (k + 1) (n + 1) (adjSwap j)) (liftsAndResidues (vecX ℂ k (n + 1)))

theorem commute_gens {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (k + 1) → Fin (k + 1) → Module.End ℂ V} {L : Module.End ℂ V}
    (h : ∀ a b, Commute L (x a b)) (i : Fin k ⊕ Fin k) : Commute L (liftsAndResidues x i) := by
  rcases i with j | j
  · exact LinearMap.ext fun v => titsEnd_intertwine (fun v => LinearMap.congr_fun (h _ _).eq v) (fun v => LinearMap.congr_fun (h _ _).eq v) v
  · exact ((h _ _).mul_right (h _ _)).add_right ((h _ _).mul_right (h _ _))

theorem perm_commute_gens (π : Equiv.Perm (Fin (n + 1))) (i : Fin k ⊕ Fin k) :
    Commute (permHom ℂ (k + 1) (n + 1) π) (liftsAndResidues (vecX ℂ k (n + 1)) i) :=
  commute_gens (fun a b => by rw [permHom_apply]; exact permE_commute_tot π b a) i

theorem commute_jointCoeff {c : Module.End ℂ ((Fin (n + 1) → Fin (k + 1)) → ℂ)} (hc : ∀ i, Commute c (jointGens k n i)) (j : Fin n ⊕ Fin k) (l : ℕ) :
    Commute c (jointCoeff k n j l) := by
  rcases j with j | j
  · have hp : ∀ π, Commute c (permHom ℂ (k + 1) (n + 1) π) :=
      perm_induction (by rw [map_one]; exact Commute.one_right c) (fun π τ h1 h2 => by rw [map_mul]; exact h1.mul_right h2) fun j => hc (Sum.inl j)
    exact (BraidedResidues.commute_coeff (strandResidues ℂ (k + 1) n) j (hp _) (fun a b _ => (hp _).sub_right (Algebra.commute_algebraMap_right _ _)) l).smul_right _
  · rw [show jointCoeff k n (Sum.inr j) = casimirCoeff (vecX_relations (A := ℂ) (r := k) (n := n + 1)) j from scaledCoeff_casimir _ j]
    exact coeff_of_commute _ (fun i => hc (Sum.inr i)) j l

/-- The raising operators are nilpotent with one exponent for all rings. -/
theorem exists_pow_tensRev (k n : ℕ) : ∃ N, ∀ {A : Type} [CommRing A] (q : Aˣ) (j : Fin k), (tensRev k q n).E j ^ N = 0 := by
  obtain ⟨ht, hht⟩ := (finType_cartanA k).exists_ht
  obtain ⟨N, hN⟩ := exists_pow_E_weights (a := cartanA k) hht (tensRev k (1 : ℤˣ) n).S
  exact ⟨N, fun q j => hN (tensRev k q n) (congrArg (Finset.image _) (tens_S q (1 : ℤˣ) n)) j⟩

theorem tensor_formal {N : ℕ} (hN : ∀ {A : Type} [CommRing A] (q : Aˣ) (j : Fin k), (tensRev k q (n + 1)).E j ^ N = 0) :
    ∃ U : (Module.End ℂ⟦X⟧ ((Fin (n + 1) → Fin (k + 1)) → ℂ⟦X⟧))ˣ, ∀ j,
      (U : Module.End ℂ⟦X⟧ ((Fin (n + 1) → Fin (k + 1)) → ℂ⟦X⟧)) * expand (jointCoeff k n j) = braidWeyl qO k n N j * U := by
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
  · obtain ⟨e, h1, h2, h3⟩ := exists_commuting_proj ρ hE hF K fun i => hK (Sum.inr i)
    obtain ⟨c, h4, h5, h6, h7⟩ := AverageProjection.exists_commuting (Units.mk0 (Fintype.card (Equiv.Perm (Fin (n + 1))) : ℂ) (Nat.cast_ne_zero.2 Fintype.card_ne_zero)) rfl
      (permHom ℂ (k + 1) (n + 1)) (liftsAndResidues (vecX ℂ k (n + 1))) perm_commute_gens K (permHom_mem fun j => hK (Sum.inl j)) e h1 h2 h3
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
