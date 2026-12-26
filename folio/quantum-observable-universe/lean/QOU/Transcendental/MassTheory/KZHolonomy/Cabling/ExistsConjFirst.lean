import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CableMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMap
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfCongr

/-!
# The first strands

Let the number `L + 1` of strands be a multiple of `k + 1`. For small `κ` the KZ monodromy of the
first `k + 1` strands, as part of the monodromy of all strands, is conjugate to the KZ monodromy of
`k + 1` strands: this is `exists_conj_cable` for blocks of `k + 1` strands, read on the first block,
together with naturality in the algebra (`map_kzBraidRepOf_σ`).

Archimedean step: T3 `exists_conj_first`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.HeckeTemperleyLieb General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.CableBraid

variable {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- **The monodromy of the first `k + 1` of `L + 1` strands.** The homomorphism `f : A → B` carries
the residues and the simple transpositions of `k + 1` strands to those of the first `k + 1` of the
`L + 1` strands. -/
theorem exists_conj_first {k L m : ℕ} (hL : L = len m k) (hk : k ≤ L)
    {P : Equiv.Perm (Fin (k + 1)) →* A} {Ω : Fin (k + 1) → Fin (k + 1) → A}
    {R : Equiv.Perm (Fin (L + 1)) →* B} {Θ : Fin (L + 1) → Fin (L + 1) → B}
    (hΩ : FourT Ω) (hP : Equivariant P Ω) (hΘ : FourT Θ) (hR : Equivariant R Θ) (f : A →A[ℂ] B)
    (hfΩ : ∀ a b, f (Ω a b) = Θ (a.castLE (by omega)) (b.castLE (by omega)))
    (hfP : ∀ j : Fin k, f (P (adjSwap j)) = R (adjSwap (j.castLE hk)))
    (κ : ℂ) (hD : NonResonant (κ • clusterSum (fun x : Fin (L + 1) => (x : ℕ) / (k + 1)) Θ)) :
    ∃ C : Bˣ, ∀ j : Fin k, (kzBraidRepOf hΘ κ hR (σ (j.castLE hk)) : B) =
      C * f (kzBraidRepOf hΩ κ hP (σ j) : A) * (C⁻¹ : Bˣ) := by
  subst hL
  let Θ' : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → B :=
    fun x y => Θ (finProdFinEquiv x) (finProdFinEquiv y)
  have hs : strands Θ' = Θ := by
    funext x y
    show Θ (finProdFinEquiv (finProdFinEquiv.symm x)) (finProdFinEquiv (finProdFinEquiv.symm y)) = _
    rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  have hr : strandRep (pairRep (m := m) (k := k) R) = R := strandRep_pairRep R
  have h4 : PairFourT Θ' := by
    have h0 : PairFourT Θ := ⟨hΘ.symm, hΘ.disj, hΘ.tri⟩
    exact h0.comp finProdFinEquiv.injective
  have hE : Equivariant (pairRep (m := m) (k := k) R) Θ' := ⟨fun π x y => by
    show R _ * Θ _ _ = Θ _ _ * R _
    have e (w) : finProdFinEquiv.permCongr π (finProdFinEquiv w) = finProdFinEquiv (π w) :=
      congrArg (fun w => finProdFinEquiv (π w)) (finProdFinEquiv.symm_apply_apply w)
    rw [hR.comm]
    exact congrArg₂ (fun u v => Θ u v * _) (e x) (e y)⟩
  have hc : clusterSum Prod.fst Θ' =
      clusterSum (fun x : Fin (len m k + 1) => (x : ℕ) / (k + 1)) Θ := by
    rw [← clusterSum_strands, hs]
    unfold clusterSum
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    refine if_congr (and_congr_left fun _ => ?_) rfl rfl
    rw [Fin.ext_iff]
    rfl
  obtain ⟨C, -, h⟩ := exists_conj_cable h4 hE κ (hc ▸ hD)
  refine ⟨C, fun j => ?_⟩
  have h1 := congrArg Units.val (h.1 0 j)
  rw [Units.val_mul, Units.val_mul] at h1
  have e0 (s : Fin (k + 1)) : (finProdFinEquiv ((0 : Fin (m + 1)), s) : Fin ((m + 1) * (k + 1))) =
      s.castLE (Nat.le_mul_of_pos_left _ m.succ_pos) := Fin.ext (by simp)
  have h3 (i : Fin k) : inBlock (0 : Fin (m + 1)) i = σ (i.castLE hk) := by
    rw [inBlock, gen, dif_pos (inBlock_lt 0 i)]
    congr 1
    exact Fin.ext (by simp)
  have h2 := map_kzBraidRepOf_σ f hΩ hP (innerRes_fourT h4 0) (innerRes_equivariant hE 0)
    (fun a b => (hfΩ a b).trans (by
      show _ = Θ _ _
      rw [e0, e0]))
    (fun i => (hfP i).trans (by
      show R _ = R _
      refine congrArg R ?_
      have h4 := braidPerm_inBlock (0 : Fin (m + 1)) i
      rw [h3 i, BraidedStrandAction.braidPerm_σ] at h4
      refine h4.trans (Equiv.ext fun x => ?_)
      exact (finProdFinEquiv.apply_symm_apply _).symm.trans
        (congrArg (fun y => finProdFinEquiv (finProdFinEquiv.symm (innerPermAt 0 (adjSwap i) y)))
          (finProdFinEquiv.apply_symm_apply x).symm))) κ j
  rw [h2]
  refine Eq.trans ?_ h1
  rw [h3 j]
  exact congrArg (fun θ : BraidGroup (len m k) →* Bˣ => ((θ (σ (j.castLE hk)) : Bˣ) : B))
    (kzBraidRepOf_congr (n := len m k) hr hs (strands_fourT h4) hΘ (strands_equivariant hE) hR
      κ).symm

end KZHolonomy.Cabling
