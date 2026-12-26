import BraidKnotOctonion.BMWVectorStrands
import Mathlib.Algebra.Algebra.Equiv
import Mathlib.Algebra.Ring.Action.ConjAct

/-!
# Transfer of relations to the `R`-matrix

`IsVectorFamily.transfer`: let `Θ, E` satisfy the relations of the BMW algebra of a vector family on
`M + 2` strands, with `e_0 e_2 ⋯ e_{2(n+1)}` torsion free, `2(n+1) < M`. Then every polynomial
relation between the generators of the first `n + 2` strands holds for the `R`-matrix on
`(L^N)^{⊗(n+2)}`. The parameter `s` comes from an ordered ring `K`, for example `K = ℝ`, `L = ℂ`.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

universe u

/-- Conjugation by a unit. -/
lemma exists_conj_algHom {L B : Type*} [CommRing L] [Ring B] [Algebra L B] (C : Bˣ) :
    ∃ c : B →ₐ[L] B, ∀ a, c a = C * a * (C⁻¹ : Bˣ) :=
  ⟨AlgHom.ofLinearMap (LinearMap.mulLeft L (C : B) ∘ₗ LinearMap.mulRight L ((C⁻¹ : Bˣ) : B))
    (by simp) (fun a b => by simp [mul_assoc]), fun a => (mul_assoc _ _ _).symm⟩

variable {K L : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing L]
  [Algebra K L] {N : ℕ} {ε : ℤˣ} {d : Kˣ → Fin (N + 1) → Kˣ} {d' : Lˣ → Fin (N + 1) → Lˣ}

/-- **Relations hold for the `R`-matrix.** -/
theorem IsVectorFamily.transfer {κ : Type*} [Fintype κ] (l : Module.Basis κ K L)
    (h : IsVectorFamily ε d) (h' : IsVectorFamily ε d') (s : Kˣ) {s' : Lˣ}
    (hs : s' = Units.map (algebraMap K L).toMonoidHom s)
    (hd : ∀ i, d' s' i = Units.map (algebraMap K L).toMonoidHom (d s i)) {n M : ℕ}
    (hn : n + 1 ≤ M + 1) (hM : 2 * (n + 1) < M) {A B : Type*} [Ring A] [Algebra L A] [Ring B]
    [Algebra L B] {t e : Fin (n + 1) → A} {Θ E : Fin (M + 1) → B}
    (H : IsBMWRep (M + 1) ((s' ^ 2 : Lˣ).1 - ((s' ^ 2)⁻¹ : Lˣ).1) (rUnit ε (N + 1) s').1
      ((rUnit ε (N + 1) s')⁻¹ : Lˣ).1 (capT (d' s') (cupT (d' s'))) Θ E)
    (hE : ∀ c : L, c • cups E (n + 1) = 0 → c = 0) (G : A →ₐ[L] B)
    (ht : ∀ j, G (t j) = Θ (j.castLE hn)) (he : ∀ j, G (e j) = E (j.castLE hn))
    {x : FreeAlgebra L (Fin (n + 1) ⊕ Fin (n + 1))} (hx : FreeAlgebra.lift L (Sum.elim t e) x = 0) :
    vecRep (s' ^ 2 : Lˣ).1 ((s' ^ 2)⁻¹ : Lˣ).1 (d' s') n x = 0 := by
  let ι : FreeAlgebra L (Fin (n + 1) ⊕ Fin (n + 1)) →ₐ[L]
      BMW (M + 1) ((s' ^ 2 : Lˣ).1 - ((s' ^ 2)⁻¹ : Lˣ).1) (rUnit ε (N + 1) s').1
        ((rUnit ε (N + 1) s')⁻¹ : Lˣ).1 (capT (d' s') (cupT (d' s'))) :=
    FreeAlgebra.lift L (Sum.elim (fun j => BMW.T (j.castLE hn)) fun j => BMW.E (j.castLE hn))
  have ιt (j) : ι (FreeAlgebra.ι L (Sum.inl j)) = BMW.T (j.castLE hn) :=
    FreeAlgebra.lift_ι_apply _ _
  have ιe (j) : ι (FreeAlgebra.ι L (Sum.inr j)) = BMW.E (j.castLE hn) :=
    FreeAlgebra.lift_ι_apply _ _
  -- the image of `ι` lies on the first strands
  have hmem : ι x ∈ tower L BMW.T BMW.E (n + 1) := by
    clear hx
    induction x using FreeAlgebra.induction with
    | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
    | grade1 i =>
      rcases i with j | j
      · rw [ιt]; exact Algebra.subset_adjoin ⟨_, j.isLt, .inl rfl⟩
      · rw [ιe]; exact Algebra.subset_adjoin ⟨_, j.isLt, .inr rfl⟩
    | mul a b ha hb => rw [map_mul]; exact mul_mem ha hb
    | add a b ha hb => rw [map_add]; exact add_mem ha hb
  have hbig : (BMW.lift H).comp ι = G.comp (FreeAlgebra.lift L (Sum.elim t e)) := by
    refine FreeAlgebra.hom_ext (funext fun i => ?_)
    rcases i with j | j
    · change BMW.lift H (ι (FreeAlgebra.ι L _)) = G (FreeAlgebra.lift L _ (FreeAlgebra.ι L _))
      rw [ιt, BMW.lift_T, FreeAlgebra.lift_ι_apply]
      exact (ht j).symm
    · change BMW.lift H (ι (FreeAlgebra.ι L _)) = G (FreeAlgebra.lift L _ (FreeAlgebra.ι L _))
      rw [ιe, BMW.lift_E, FreeAlgebra.lift_ι_apply]
      exact (he j).symm
  have ker := h.ker l h' s hs hd hM (BMW.lift H) (fun c hc => by
    simp only [BMW.lift_E] at hc
    exact hE c hc) hmem ((DFunLike.congr_fun hbig x).trans ((congrArg G hx).trans (map_zero G)))
  -- back to `n + 2` strands
  obtain ⟨F, hF, hFs, -⟩ := exists_incl_perm (K := L) (N := N) (Nat.le_of_succ_le_succ hn)
  have hback : F.comp (vecRep (s' ^ 2 : Lˣ).1 ((s' ^ 2)⁻¹ : Lˣ).1 (d' s') n) =
      (tensorRep (h'.bmw s') M).comp ι := by
    refine FreeAlgebra.hom_ext (funext fun i => ?_)
    rcases i with j | j
    · change F (vecRep _ _ _ n (FreeAlgebra.ι L _)) = tensorRep _ M (ι (FreeAlgebra.ι L _))
      rw [vecRep_t, ιt, tensorRep_T]
      exact hFs _ j (Nat.lt_succ_iff.1 j.isLt)
    · change F (vecRep _ _ _ n (FreeAlgebra.ι L _)) = tensorRep _ M (ι (FreeAlgebra.ι L _))
      rw [vecRep_e, ιe, tensorRep_E]
      exact hFs _ j (Nat.lt_succ_iff.1 j.isLt)
  exact hF (((DFunLike.congr_fun hback x).trans ker).trans (map_zero F).symm)

end QOU.KohnoBCD.BMWTensor
