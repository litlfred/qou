import Mathlib.LinearAlgebra.Isomorphisms
import MathlibExt.GroupHomologyTransfer

/-!
# Homology of a group from a normal subgroup of finite index

Let `S` be a normal subgroup of finite index in `G`, and let `A` be a representation of `G` over a
commutative ring `k`.  The group `G` acts on `H_n(S; A)` by conjugation.  This file proves that
transfer after corestriction is the sum of the conjugates over `G ⧸ S`, and deduces that
`H_n(G; A)` is the module of coinvariants of `H_n(S; A)` when the index is invertible in `k`.

* `groupHomology.conjugate`: the action of `g : G` on `H_n(S; A)`.
* `groupHomology.corestrict_conjugate`: corestriction is invariant under conjugation.
* `groupHomology.map_conj`: conjugation by an element of `G` acts trivially on `H_n(G; A)`.
* `groupHomology.transfer_corestrict`: `tr (cor y) = ∑ g⁻¹ y`, over representatives of `G ⧸ S`.
* `groupHomology.ker_corestrict`, `groupHomology.conjCoinvariantsEquiv`: the coinvariants.
-/

open CategoryTheory Rep Representation Finsupp MonoidalCategory

namespace groupHomology

universe u

variable {k G : Type u} [CommRing k] [Group G]

noncomputable section

section Translate

variable (k) (S : Subgroup G) [S.Normal]

/-- The action of `g : G` on `V_S`, sending the class of `v` to the class of `g v`. -/
def translateLinear (g : G) (V : Rep k G) :
    (resSub S V).ρ.Coinvariants →ₗ[k] (resSub S V).ρ.Coinvariants := by
  refine Coinvariants.lift (resSub S V).ρ ?_ ?_
  · exact Coinvariants.mk (resSub S V).ρ ∘ₗ V.ρ g
  · intro s
    refine LinearMap.ext fun v => ?_
    change Coinvariants.mk (resSub S V).ρ (V.ρ g (V.ρ (s : G) v)) =
      Coinvariants.mk (resSub S V).ρ (V.ρ g v)
    have h := Coinvariants.mk_self_apply (resSub S V).ρ (MulAut.conjNormal g s) (V.ρ g v)
    refine Eq.trans (congrArg _ ?_) h
    change V.ρ g (V.ρ (s : G) v) = V.ρ ((MulAut.conjNormal g s : S) : G) (V.ρ g v)
    rw [MulAut.conjNormal_apply, ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul,
      ← map_mul, inv_mul_cancel_right]

/-- The action of `g : G` on `V_S` is natural in `V`. -/
def translate (g : G) : Rep.resFunctor S.subtype ⋙ coinvariantsFunctor k S ⟶
    Rep.resFunctor S.subtype ⋙ coinvariantsFunctor k S where
  app V := ModuleCat.ofHom (translateLinear k S g V)
  naturality _ _ f := coinvariantsFunctor_hom_ext <| ModuleCat.hom_ext <| LinearMap.ext fun v =>
    congrArg (Coinvariants.mk _) (hom_comm_apply f g v).symm

end Translate

section Bar

variable (k) [DecidableEq G] (S : Subgroup G) [S.Normal] (g : G)

/-- The map of free modules underlying `barConj`. -/
def barConjX (n : ℕ) : Rep.free k S (Fin n → S) ⟶ resSub S (Rep.free k G (Fin n → G)) :=
  Rep.freeLift k S _ fun x => single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (.single g⁻¹ 1)

theorem barConjX_single (n : ℕ) (x : Fin n → S) (s : S) (r : k) :
    (barConjX k S g n).hom (single x (.single s r)) =
      single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (.single ((s : G) * g⁻¹) r) := by
  have h : (barConjX k S g n).hom (single x (.single s r)) =
      r • (resSub S (Rep.free k G (Fin n → G))).ρ s
        (single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (.single g⁻¹ 1)) :=
    Representation.freeLift_single_single (resSub S (Rep.free k G (Fin n → G))).ρ x s r
      fun x : Fin n → S =>
        (single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (MonoidAlgebra.single g⁻¹ 1) :
          (Fin n → G) →₀ MonoidAlgebra k G)
  rw [h]
  change r • (Representation.free k G (Fin n → G)) (s : G) (single _ (.single g⁻¹ 1)) = _
  simp

theorem barConjX_d (n : ℕ) : barConjX k S g (n + 1) ≫ (Rep.resFunctor S.subtype).map
    (barComplex.d k G n) = barComplex.d k S n ≫ barConjX k S g n := by
  refine Rep.free_ext _ _ _ _ _ fun x => ?_
  change (barComplex.d k G n).hom ((barConjX k S g (n + 1)).hom (single x (.single 1 1))) =
    (barConjX k S g n).hom ((barComplex.d k S n).hom (single x (.single 1 1)))
  rw [barConjX_single, barComplex.d_single, map_add, map_sum, barConjX_single]
  have hs : (single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (.single ((1 : S) * g⁻¹ : G) 1) :
      (Fin (n + 1) → G) →₀ MonoidAlgebra k G) = (Rep.free k G (Fin (n + 1) → G)).ρ g⁻¹
        (single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (.single 1 1)) := by
    change _ = (Representation.free k G (Fin (n + 1) → G)) g⁻¹ _
    simp
  rw [hs]
  refine (hom_comm_apply (barComplex.d k G n) g⁻¹ _).trans ?_
  rw [barComplex.d_single, map_add, map_sum]
  refine congrArg₂ (· + ·) ?_ (Finset.sum_congr rfl fun j _ => ?_)
  · change (Representation.free k G (Fin n → G)) g⁻¹ _ = _
    simp [MulAut.conjNormal_apply, mul_assoc]
  · rw [barConjX_single]
    change (Representation.free k G (Fin n → G)) g⁻¹ _ = _
    rw [Representation.free_single_single, mul_one, OneMemClass.coe_one, one_mul]
    exact congrArg (single · _) (Fin.comp_contractNth (· * ·) (· * ·)
      (f := fun s : S => ((MulAut.conjNormal g s : S) : G)) (fun _ _ => by simp) j x).symm

/-- The chain map `(x; s) ↦ (g x g⁻¹; s g⁻¹)` from the bar resolution of `S` to that of `G`. -/
def barConj : barComplex k S ⟶ ((Rep.resFunctor S.subtype).mapHomologicalComplex _).obj
    (barComplex k G) where
  f n := barConjX k S g n
  comm' i j h := by
    obtain rfl : j + 1 = i := h
    rw [barComplex.d_def]
    refine Eq.trans ?_ (barConjX_d k S g j)
    exact congrArg (fun φ => barConjX k S g (j + 1) ≫ (Rep.resFunctor S.subtype).map φ)
      (barComplex.d_def (k := k) (G := G) (n := j))

theorem barConj_π : barConj k S g ≫ (resBar (k := k) S).π = (barResolution k S).π := by
  refine HomologicalComplex.to_single_hom_ext ?_
  refine Rep.free_ext _ _ _ _ _ fun x => ?_
  refine Eq.trans ?_ (barResolution_π_single k x).symm
  change ((barResolution k G).π.f 0).hom ((barConjX k S g 0).hom (single x (.single 1 1))) = _
  rw [barConjX_single]
  refine Eq.trans (congrArg ((barResolution k G).π.f 0).hom ?_)
    ((hom_comm_apply ((barResolution k G).π.f 0) g⁻¹
      (single (fun i => ((MulAut.conjNormal g (x i) : S) : G)) (.single 1 1))).trans
      (barResolution_π_single k _))
  change _ = (Representation.free k G (Fin 0 → G)) g⁻¹ _
  simp

end Bar

section Conjugate

variable (S : Subgroup G) [S.Normal] (A : Rep k G)

/-- The map `A → A`, `a ↦ g a`, as a map from `Res A` to its twist by conjugation. -/
def conjHom (g : G) : resSub S A ⟶
    (Rep.res (MulAut.conjNormal g : MulAut S).toMonoidHom (resSub S A)) :=
  Rep.ofHom ⟨A.ρ g, fun s => by
    refine LinearMap.ext fun a => ?_
    change A.ρ g (A.ρ (s : G) a) = A.ρ ((MulAut.conjNormal g s : S) : G) (A.ρ g a)
    rw [MulAut.conjNormal_apply, ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul,
      ← map_mul, inv_mul_cancel_right]⟩

/-- The action of `g : G` on `H_n(S; A)`, induced by `s ↦ g s g⁻¹` and `a ↦ g a`. -/
def conjugate (g : G) (n : ℕ) :
    groupHomology (resSub S A) n →ₗ[k] groupHomology (resSub S A) n :=
  (groupHomology.map (MulAut.conjNormal g : MulAut S).toMonoidHom (conjHom S A g) n).hom

variable [DecidableEq G]

/-- The action of `g` on the chains `(Res A ⊗ Res (bar G))_S`. -/
def translateChains (g : G) : (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A) ⟶
    (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A) where
  f n := (translate k S g).app (A ⊗ (barComplex k G).X n)
  comm' i j _ := ((translate k S g).naturality (A ◁ (barComplex k G).d i j)).symm

theorem translateChains_projChains (g : G) :
    translateChains S A g ≫ projChains S A = projChains S A := by
  ext n : 1
  exact coinvariantsFunctor_hom_ext <| ModuleCat.hom_ext <| LinearMap.ext fun v =>
    Coinvariants.mk_self_apply (A ⊗ (barComplex k G).X n).ρ g v

theorem projChains_transferChains [S.FiniteIndex] (r : G ⧸ S → G)
    (hr : ∀ q, (r q : G ⧸ S) = q) :
    letI := S.fintypeQuotientOfFiniteIndex
    projChains S A ≫ transferChains S A = ∑ q, translateChains S A (r q)⁻¹ := by
  let _ := S.fintypeQuotientOfFiniteIndex
  ext n : 1
  refine Eq.trans ?_ (map_sum (HomologicalComplex.Hom.fAddMonoidHom
    (C₁ := (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A))
    (C₂ := (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A)) n)
    (fun q => translateChains S A (r q)⁻¹) Finset.univ).symm
  refine coinvariantsFunctor_hom_ext <| ModuleCat.hom_ext <| LinearMap.ext fun v => ?_
  change (∑ q : G ⧸ S, cosetTranslate S (A ⊗ (barComplex k G).X n) q) v =
    (∑ q : G ⧸ S, (translate k S (r q)⁻¹).app (A ⊗ (barComplex k G).X n)).hom
      (Coinvariants.mk _ v)
  rw [ModuleCat.hom_sum]
  refine (LinearMap.sum_apply _ _ _).trans (Eq.trans ?_ (LinearMap.sum_apply _ _ _).symm)
  refine Finset.sum_congr rfl fun q _ => ?_
  exact congrArg (fun q => cosetTranslate S (A ⊗ (barComplex k G).X n) q v) (hr q).symm

/-- Conjugation on `H_n(S; A)` is translation on the chains of the bar resolution of `G`. -/
theorem homologyMap_conj (g : G) (n : ℕ) :
    HomologicalComplex.homologyMap
        (chainsMap (MulAut.conjNormal g : MulAut S).toMonoidHom (conjHom S A g)) n ≫
      HomologicalComplex.homologyMap ((inhomogeneousChainsIso (resSub S A)).hom ≫
        compareChains S A) n =
    HomologicalComplex.homologyMap ((inhomogeneousChainsIso (resSub S A)).hom ≫
        compareChains S A) n ≫ HomologicalComplex.homologyMap (translateChains S A g) n := by
  have hh : Homotopy (barConj k S g) (barMap k S) :=
    ProjectiveResolution.liftHomotopy (𝟙 (Rep.trivial k S k)) (P := barResolution k S)
      (Q := resBar (k := k) S) _ _ ((barConj_π k S g).trans (by simp; rfl))
      ((barMap_π k S).trans (by simp; rfl))
  have h1 := (((coinvariantsTensor k S).obj (resSub S A)).mapHomotopy hh).homologyMap_eq n
  have h2 : chainsMap (MulAut.conjNormal g : MulAut S).toMonoidHom (conjHom S A g) ≫
      (inhomogeneousChainsIso (resSub S A)).hom ≫ compareChains S A =
      (inhomogeneousChainsIso (resSub S A)).hom ≫
        (((coinvariantsTensor k S).obj (resSub S A)).mapHomologicalComplex _).map
          (barConj k S g) ≫ translateChains S A g := by
    ext n : 1
    refine ModuleCat.hom_ext <| Finsupp.lhom_ext fun x a => ?_
    change ((compareChains S A).f n).hom (((inhomogeneousChainsIso (resSub S A)).hom.f n).hom
        (((chainsMap (MulAut.conjNormal g : MulAut S).toMonoidHom (conjHom S A g)).f n).hom
          (single x a))) =
      ((translateChains S A g).f n).hom
        ((((coinvariantsTensor k S).obj (resSub S A)).map (barConjX k S g n)).hom
          (((inhomogeneousChainsIso (resSub S A)).hom.f n).hom (single x a)))
    rw [inhomogeneousChainsIso_single]
    refine (congrArg (fun z => ((compareChains S A).f n).hom
      (((inhomogeneousChainsIso (resSub S A)).hom.f n).hom z))
      (chainsMap_f_single (MulAut.conjNormal g : MulAut S).toMonoidHom (conjHom S A g) n x
        a)).trans ?_
    refine (congrArg _ (inhomogeneousChainsIso_single (resSub S A) n _ _)).trans ?_
    change Coinvariants.mk _ (A.ρ g a ⊗ₜ[k] (barMapX k S n).hom (single _ (.single 1 1))) =
      Coinvariants.mk _ (A.ρ g a ⊗ₜ[k] (Representation.free k G (Fin n → G)) g
        ((barConjX k S g n).hom (single x (.single 1 1))))
    rw [barMapX_single, barConjX_single, Representation.free_single_single]
    simp only [OneMemClass.coe_one, one_mul, mul_inv_cancel]
    rfl
  have h3 : HomologicalComplex.homologyMap
      ((((coinvariantsTensor k S).obj (resSub S A)).mapHomologicalComplex _).map
        (barConj k S g) ≫ translateChains S A g) n =
      HomologicalComplex.homologyMap (compareChains S A) n ≫
        HomologicalComplex.homologyMap (translateChains S A g) n :=
    (HomologicalComplex.homologyMap_comp _ _ n).trans (congrArg (· ≫ _) h1)
  rw [← HomologicalComplex.homologyMap_comp, h2, HomologicalComplex.homologyMap_comp, h3,
    HomologicalComplex.homologyMap_comp, Category.assoc]

omit [S.Normal] in
instance isIso_isoCompare (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap ((inhomogeneousChainsIso (resSub S A)).hom ≫
      compareChains S A) n) := by
  rw [HomologicalComplex.homologyMap_comp]
  infer_instance

omit [S.Normal] in
/-- Corestriction, computed on the chains of the bar resolution of `G`. -/
theorem homologyMap_chainsMap_subtype (n : ℕ) :
    HomologicalComplex.homologyMap (chainsMap S.subtype (𝟙 (resSub S A))) n =
      HomologicalComplex.homologyMap ((inhomogeneousChainsIso (resSub S A)).hom ≫
        compareChains S A) n ≫
      HomologicalComplex.homologyMap (projChains S A ≫ (inhomogeneousChainsIso A).inv) n := by
  rw [← HomologicalComplex.homologyMap_comp, Category.assoc,
    ← Category.assoc (compareChains S A), ← Category.assoc, ← chainsMap_comp_iso, Category.assoc,
    Iso.hom_inv_id, Category.comp_id]

/-- **Corestriction is invariant under conjugation.** -/
theorem corestrict_conjugate (g : G) (n : ℕ) (y : groupHomology (resSub S A) n) :
    corestrict S.subtype A n (conjugate S A g n y) = corestrict S.subtype A n y := by
  have h : HomologicalComplex.homologyMap
        (chainsMap (MulAut.conjNormal g : MulAut S).toMonoidHom (conjHom S A g)) n ≫
      HomologicalComplex.homologyMap (chainsMap S.subtype (𝟙 (resSub S A))) n =
      HomologicalComplex.homologyMap (chainsMap S.subtype (𝟙 (resSub S A))) n := by
    rw [homologyMap_chainsMap_subtype, ← Category.assoc, homologyMap_conj, Category.assoc,
      ← HomologicalComplex.homologyMap_comp, ← Category.assoc, translateChains_projChains]
  exact congrArg (fun φ => φ.hom y) h

omit [DecidableEq G] in
/-- The map `A → A`, `a ↦ g a`, as a map from `A` to its twist by conjugation by `g`. -/
def conjSelfHom (g : G) : A ⟶ (Rep.res (MulAut.conj g).toMonoidHom A) :=
  Rep.ofHom ⟨A.ρ g, fun s => by
    refine LinearMap.ext fun a => ?_
    change A.ρ g (A.ρ s a) = A.ρ (g * s * g⁻¹) (A.ρ g a)
    rw [← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul, inv_mul_cancel_right]⟩

/-- **Conjugation acts trivially on the homology of a group.**  The map of `H_n(G; A)` induced by
`s ↦ g s g⁻¹` and `a ↦ g a` is the identity. -/
theorem map_conj (g : G) (n : ℕ) (x : groupHomology A n) :
    (groupHomology.map (MulAut.conj g).toMonoidHom (conjSelfHom A g) n).hom x = x := by
  obtain ⟨y, rfl⟩ := corestrict_surjective (⊤ : Subgroup G) A (by simp) n x
  refine Eq.trans ?_ (corestrict_conjugate ⊤ A g n y)
  exact (congrArg (fun φ => φ.hom y) (groupHomology.map_comp (A := resSub ⊤ A) (B := A) (C := A)
      (⊤ : Subgroup G).subtype (MulAut.conj g).toMonoidHom (𝟙 _) (conjSelfHom A g) n)).symm.trans
    (congrArg (fun φ => φ.hom y) (groupHomology.map_comp (A := resSub ⊤ A) (B := resSub ⊤ A)
      (C := A) (MulAut.conjNormal g : MulAut (⊤ : Subgroup G)).toMonoidHom
      (⊤ : Subgroup G).subtype (conjHom ⊤ A g) (𝟙 _) n))

/-- **Transfer after corestriction is the sum of the conjugates**, over any system `r` of
representatives of the cosets of `S`. -/
theorem transfer_corestrict [S.FiniteIndex] (r : G ⧸ S → G) (hr : ∀ q, (r q : G ⧸ S) = q) (n : ℕ)
    (y : groupHomology (resSub S A) n) :
    letI := S.fintypeQuotientOfFiniteIndex
    transfer S A n (corestrict S.subtype A n y) = ∑ q, conjugate S A (r q)⁻¹ n y := by
  let _ := S.fintypeQuotientOfFiniteIndex
  have h : HomologicalComplex.homologyMap (chainsMap S.subtype (𝟙 (resSub S A))) n ≫
      HomologicalComplex.homologyMap ((inhomogeneousChainsIso A).hom ≫ transferChains S A) n ≫
      inv (HomologicalComplex.homologyMap (compareChains S A) n) ≫
      HomologicalComplex.homologyMap (inhomogeneousChainsIso (resSub S A)).inv n =
      ∑ q, HomologicalComplex.homologyMap
        (chainsMap (MulAut.conjNormal (r q)⁻¹ : MulAut S).toMonoidHom (conjHom S A (r q)⁻¹)) n := by
    have e : (inv (HomologicalComplex.homologyMap (compareChains S A) n) ≫
        HomologicalComplex.homologyMap (inhomogeneousChainsIso (resSub S A)).inv n) =
        inv (HomologicalComplex.homologyMap ((inhomogeneousChainsIso (resSub S A)).hom ≫
          compareChains S A) n) := by
      rw [← cancel_epi (HomologicalComplex.homologyMap ((inhomogeneousChainsIso (resSub S A)).hom ≫
          compareChains S A) n), IsIso.hom_inv_id, HomologicalComplex.homologyMap_comp,
        Category.assoc, IsIso.hom_inv_id_assoc, ← HomologicalComplex.homologyMap_comp,
        Iso.hom_inv_id, HomologicalComplex.homologyMap_id]
    rw [e, ← Category.assoc, IsIso.comp_inv_eq, Preadditive.sum_comp]
    simp only [homologyMap_conj]
    rw [← Preadditive.comp_sum, homologyMap_chainsMap_subtype, Category.assoc,
      ← HomologicalComplex.homologyMap_comp, Category.assoc, Iso.inv_hom_id_assoc,
      projChains_transferChains S A r hr]
    exact congrArg (_ ≫ ·) (map_sum (HomologicalComplex.homologyFunctor (ModuleCat k)
      (ComplexShape.down ℕ) n).mapAddHom _ _)
  refine (congrArg (fun φ => φ.hom y) h).trans ?_
  rw [ModuleCat.hom_sum]
  exact LinearMap.sum_apply _ _ _

/-- The submodule of `H_n(S; A)` spanned by the differences `g y - y`. -/
def conjDifferences (n : ℕ) : Submodule k (groupHomology (resSub S A) n) :=
  Submodule.span k {z | ∃ (g : G) (y : groupHomology (resSub S A) n), z = conjugate S A g n y - y}

/-- If the index is invertible, the kernel of corestriction is spanned by the differences
`g y - y`. -/
theorem ker_corestrict [S.FiniteIndex] (h : IsUnit (S.index : k)) (n : ℕ) :
    LinearMap.ker (corestrict S.subtype A n) = conjDifferences S A n := by
  let _ := S.fintypeQuotientOfFiniteIndex
  obtain ⟨u, hu⟩ := h
  refine le_antisymm (fun y hy => ?_) (Submodule.span_le.2 ?_)
  · have ht := transfer_corestrict S A Quotient.out (fun q => q.out_eq) n y
    rw [LinearMap.mem_ker.1 hy, map_zero] at ht
    have hs : (∑ q : G ⧸ S, (conjugate S A (Quotient.out q)⁻¹ n y - y)) = -((u : k) • y) := by
      rw [Finset.sum_sub_distrib, ← ht, zero_sub, Finset.sum_const, Finset.card_univ, hu,
        Nat.cast_smul_eq_nsmul, Subgroup.index_eq_card, Nat.card_eq_fintype_card]
    have hm : (u : k) • y ∈ conjDifferences S A n := by
      rw [← neg_neg ((u : k) • y), ← hs]
      exact neg_mem (Submodule.sum_mem _ fun q _ => Submodule.subset_span ⟨_, _, rfl⟩)
    simpa [smul_smul] using Submodule.smul_mem _ (↑u⁻¹ : k) hm
  · rintro _ ⟨g, y, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, corestrict_conjugate, sub_self]

/-- **`H_n(G; A)` is the module of coinvariants of `H_n(S; A)`** under conjugation by `G`, for a
normal subgroup `S` whose finite index is invertible in `k`. -/
def conjCoinvariantsEquiv [S.FiniteIndex] (h : IsUnit (S.index : k)) (n : ℕ) :
    (groupHomology (resSub S A) n ⧸ conjDifferences S A n) ≃ₗ[k] groupHomology A n :=
  (Submodule.quotEquivOfEq _ _ (ker_corestrict S A h n).symm).trans
    ((corestrict S.subtype A n).quotKerEquivOfSurjective (corestrict_surjective S A h n))

end Conjugate

end

end groupHomology
