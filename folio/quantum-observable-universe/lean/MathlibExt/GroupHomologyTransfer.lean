import Mathlib.RepresentationTheory.Homological.GroupHomology.Shapiro
import MathlibExt.GroupHomologyDirectedUnion

/-!
# The transfer in group homology

Let `S` be a subgroup of finite index in a group `G`, and let `A` be a representation of `G` over
a commutative ring `k`.  This file constructs the transfer `H_n(G; A) → H_n(S; A)` and proves that
corestriction after transfer is multiplication by the index of `S`.

On coinvariants the transfer `V_G → V_S` sends the class of `v` to the sum of the classes of
`g⁻¹ v` over the cosets `g S`.  Followed by the projection `V_S → V_G` it is multiplication by the
index.  Both maps are natural in `V`, so they apply to `A ⊗ P` for the bar resolution `P` of `G`.
Restricted to `S`, that resolution still computes the homology of `S`: the obvious map from the
bar resolution of `S` is a comparison map of projective resolutions, so it is a homotopy
equivalence.

* `groupHomology.transfer`: the transfer.
* `groupHomology.corestrict_transfer`: `cor (tr x) = [G : S] x`.
* `groupHomology.corestrict_surjective`: corestriction is surjective when the index is invertible
  in `k`, for example over `ℚ`.
* `groupHomology.card_smul_eq_zero`, `groupHomology.subsingleton_of_isUnit_card`: the order of a
  finite group kills its homology in positive degrees, which vanishes when the order is invertible.
-/

open CategoryTheory Rep Representation Finsupp MonoidalCategory

namespace groupHomology

universe u

variable {k G : Type u} [CommRing k] [Group G]

noncomputable section

attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

section Coinvariants

variable (S : Subgroup G)

/-- The restriction of a representation of `G` to a subgroup `S`. -/
abbrev resSub (V : Rep k G) : Rep k S := (Rep.res S.subtype V)

/-- The class in `V_S` of `g⁻¹ v`, which depends only on the coset `g S`. -/
def cosetTranslate (V : Rep k G) (q : G ⧸ S) :
    V →ₗ[k] (resSub S V).ρ.Coinvariants :=
  Quotient.liftOn' q (fun g => Coinvariants.mk (resSub S V).ρ ∘ₗ V.ρ g⁻¹)
    fun g h hgh => LinearMap.ext fun v => by
      have h1 := Coinvariants.mk_self_apply (resSub S V).ρ
        ⟨g⁻¹ * h, QuotientGroup.leftRel_apply.1 hgh⟩ (V.ρ h⁻¹ v)
      refine Eq.trans ?_ h1
      refine congrArg (Coinvariants.mk (resSub S V).ρ) ?_
      change V.ρ g⁻¹ v = V.ρ (g⁻¹ * h) (V.ρ h⁻¹ v)
      rw [← Module.End.mul_apply, ← map_mul, mul_assoc, mul_inv_cancel, mul_one]

theorem cosetTranslate_mk (V : Rep k G) (g : G) (v : V) :
    cosetTranslate S V (g : G ⧸ S) v =
      Coinvariants.mk (resSub S V).ρ (V.ρ g⁻¹ v) := rfl

theorem cosetTranslate_ρ (V : Rep k G) (g : G) (q : G ⧸ S) (v : V) :
    cosetTranslate S V q (V.ρ g v) = cosetTranslate S V (g⁻¹ • q) v := by
  induction q using QuotientGroup.induction_on with
  | H h =>
    rw [← QuotientGroup.mk_mul_of_mem h (one_mem S), mul_one]
    change Coinvariants.mk _ (V.ρ h⁻¹ (V.ρ g v)) = Coinvariants.mk _ (V.ρ (g⁻¹ * h)⁻¹ v)
    rw [← Module.End.mul_apply, ← map_mul, mul_inv_rev, inv_inv]

variable (k)

/-- The transfer on coinvariants, `V_G → V_S`, sending the class of `v` to the sum of the classes
of `g⁻¹ v` over the cosets `g S`. -/
def coinvariantsTransfer [S.FiniteIndex] :
    coinvariantsFunctor k G ⟶ Rep.resFunctor S.subtype ⋙ coinvariantsFunctor k S where
  app V := ModuleCat.ofHom <| Coinvariants.lift V.ρ (∑ q : G ⧸ S, cosetTranslate S V q) fun g =>
    LinearMap.ext fun v => by
      simp only [LinearMap.comp_apply, LinearMap.sum_apply]
      exact Fintype.sum_equiv (MulAction.toPerm (α := G) (β := G ⧸ S) g⁻¹) _ _ fun q =>
        cosetTranslate_ρ S V g q v
  naturality V W f := by
    refine coinvariantsFunctor_hom_ext <| ModuleCat.hom_ext <| LinearMap.ext fun v => ?_
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply]
    change (∑ q : G ⧸ S, cosetTranslate S W q) (f.hom v) =
      ((coinvariantsFunctor k S).map ((Rep.resFunctor S.subtype).map f)).hom
        ((∑ q : G ⧸ S, cosetTranslate S V q) v)
    simp only [LinearMap.sum_apply, map_sum]
    refine Finset.sum_congr rfl fun q _ => ?_
    induction q using QuotientGroup.induction_on with
    | H g => exact congrArg (Coinvariants.mk _) (hom_comm_apply f g⁻¹ v).symm

theorem mk_comp_resSub (V : Rep k G) (s : S) :
    Coinvariants.mk V.ρ ∘ₗ (resSub S V).ρ s = Coinvariants.mk V.ρ :=
  LinearMap.ext fun v => by
    change Coinvariants.mk V.ρ (V.ρ (s : G) v) = Coinvariants.mk V.ρ v
    exact Coinvariants.mk_self_apply V.ρ (s : G) v

/-- The projection `V_S → V_G`, on one representation. -/
def projLinear (V : Rep k G) : (resSub S V).ρ.Coinvariants →ₗ[k] V.ρ.Coinvariants := by
  refine Coinvariants.lift (resSub S V).ρ ?_ ?_
  · exact Coinvariants.mk V.ρ
  · exact mk_comp_resSub k S V

/-- The projection `V_S → V_G`. -/
def coinvariantsProj : Rep.resFunctor S.subtype ⋙ coinvariantsFunctor k S ⟶
    coinvariantsFunctor k G where
  app V := ModuleCat.ofHom (projLinear k S V)
  naturality _ _ _ :=
    coinvariantsFunctor_hom_ext <| ModuleCat.hom_ext <| LinearMap.ext fun _ => rfl

theorem coinvariantsTransfer_proj [S.FiniteIndex] (V : Rep k G)
    (x : (coinvariantsFunctor k G).obj V) :
    (coinvariantsProj k S).app V ((coinvariantsTransfer k S).app V x) = S.index • x := by
  induction x using Coinvariants.induction_on with
  | h v =>
    change projLinear k S V ((∑ q : G ⧸ S, cosetTranslate S V q) v) = _
    rw [LinearMap.sum_apply, map_sum]
    refine (Finset.sum_congr rfl fun q _ => (?_ : _ = Coinvariants.mk V.ρ v)).trans ?_
    · induction q using QuotientGroup.induction_on with
      | H g => exact Coinvariants.mk_self_apply V.ρ g⁻¹ v
    · rw [Finset.sum_const, Finset.card_univ, Subgroup.index_eq_card, Nat.card_eq_fintype_card]

end Coinvariants


section Bar

variable (k) [DecidableEq G] (S : Subgroup G)

/-- The map of free modules underlying `barMap`. -/
def barMapX (n : ℕ) : Rep.free k S (Fin n → S) ⟶ resSub S (Rep.free k G (Fin n → G)) :=
  Rep.freeLift k S _ fun x => single (fun i => (x i : G)) (.single 1 1)

theorem barMapX_single (n : ℕ) (x : Fin n → S) (s : S) (r : k) :
    (barMapX k S n).hom (single x (.single s r)) = single (fun i => (x i : G)) (.single (s : G) r) := by
  have h : (barMapX k S n).hom (single x (.single s r)) =
      r • (resSub S (Rep.free k G (Fin n → G))).ρ s
        (single (fun i => (x i : G)) (.single 1 1)) :=
    Representation.freeLift_single_single (resSub S (Rep.free k G (Fin n → G))).ρ x s r
      fun x : Fin n → S => (single (fun i => (x i : G)) (MonoidAlgebra.single 1 1) :
        (Fin n → G) →₀ MonoidAlgebra k G)
  rw [h]
  change r • (Representation.free k G (Fin n → G)) (s : G) (single _ (.single 1 1)) = _
  simp

theorem barMapX_d (n : ℕ) : barMapX k S (n + 1) ≫ (Rep.resFunctor S.subtype).map
    (barComplex.d k G n) = barComplex.d k S n ≫ barMapX k S n := by
  refine Rep.free_ext _ _ _ _ _ fun x => ?_
  change (barComplex.d k G n).hom ((barMapX k S (n + 1)).hom (single x (.single 1 1))) =
    (barMapX k S n).hom ((barComplex.d k S n).hom (single x (.single 1 1)))
  rw [barMapX_single, barComplex.d_single, map_add, map_sum, barMapX_single, OneMemClass.coe_one,
    barComplex.d_single]
  refine congrArg _ (Finset.sum_congr rfl fun j _ => ?_)
  rw [barMapX_single]
  exact congrArg (single · (MonoidAlgebra.single (1 : G) ((-1 : k) ^ ((j : ℕ) + 1))))
    (Fin.comp_contractNth (· * ·) (· * ·) (f := S.subtype) (fun _ _ => rfl) j x).symm

/-- The bar resolution of `S` maps to that of `G`, over `S`. -/
def barMap : barComplex k S ⟶ ((Rep.resFunctor S.subtype).mapHomologicalComplex _).obj
    (barComplex k G) where
  f n := barMapX k S n
  comm' i j h := by
    obtain rfl : j + 1 = i := h
    rw [barComplex.d_def]
    refine Eq.trans ?_ (barMapX_d k S j)
    exact congrArg (fun φ => barMapX k S (j + 1) ≫ (Rep.resFunctor S.subtype).map φ)
      (barComplex.d_def (k := k) (G := G) (n := j))

set_option backward.isDefEq.respectTransparency false in
theorem diagonalSuccIsoFree_inv_hom_single_single (m : ℕ) (f : Fin m → G) (g : G) (r : k) :
    (diagonalSuccIsoFree k G m).inv.hom (single f (.single g r)) =
      MonoidAlgebra.single (g • Fin.partialProd f) r := by
  simp only [diagonalSuccIsoFree, diagonalSuccIsoTensorTrivial, Iso.trans_inv, Rep.hom_comp,
    Representation.IntertwiningMap.comp_apply]
  have h : (Hom.hom (leftRegularTensorTrivialIsoFree k G (Fin m → G)).inv)
      (single f (.single g r)) = .single g 1 ⊗ₜ[k] .single f r :=
    Representation.leftRegularTensorTrivialIsoFree_symm_apply_single_single f g r
  rw [h]
  simp only [mkIso_inv, Representation.linearizeOfMulActionIso, Representation.Equiv.mk_symm,
    LinearEquiv.refl_symm, ConcreteCategory.hom_ofHom, Action.tensorObj_V, Action.trivial_V,
    Functor.mapIso_inv, tensor_V, tensor_ρ, Iso.symm_inv, Functor.Monoidal.μIso_hom, μ_hom,
    MonoidalCategory.tensorIso_inv, Representation.linearizeTrivialIso, hom_tensorHom,
    Representation.IntertwiningMap.tensor_apply, Representation.Equiv.coe_toIntertwiningMap,
    Representation.Equiv.mk_apply, LinearEquiv.refl_apply]
  have key₁ := Representation.linearizeMap_single (k := k)
    (Action.diagonalSuccIsoTensorTrivial G m).inv (g, f) ((1 : k) * r)
  have key₂ := Representation.LinearizeMonoidal.μ_apply_single_single (k := k)
    (X := Action.leftRegular G) (Y := Action.trivial G (Fin m → G)) g f 1 r
  exact ((congrArg (fun z => (Representation.linearizeMap
    (Action.diagonalSuccIsoTensorTrivial G m).inv) z) key₂).trans key₁).trans
    ((congrArg (MonoidAlgebra.single _) (one_mul r)).trans
      (congrArg (MonoidAlgebra.single · r) (Action.diagonalSuccIsoTensorTrivial_inv_hom_apply g f)))

theorem barResolution_π_single (x : Fin 0 → G) :
    ((barResolution k G).π.f 0).hom (single x (.single 1 1)) = (1 : k) := by
  change ((standardComplex.εToSingle₀ k G).f 0).hom
    ((diagonalSuccIsoFree k G 0).inv.hom (single x (.single 1 1))) = _
  rw [diagonalSuccIsoFree_inv_hom_single_single]
  change (standardComplex.ε k G).hom _ = _
  change Finsupp.linearCombination k (fun _ => (1 : k)) (MonoidAlgebra.single _ 1).coeff = _
  simp

theorem barMap_π : barMap k S ≫ ((Rep.resFunctor S.subtype).mapProjectiveResolution
    (barResolution k G)).π = (barResolution k S).π := by
  refine HomologicalComplex.to_single_hom_ext ?_
  refine Rep.free_ext _ _ _ _ _ fun x => ?_
  refine Eq.trans ?_ (barResolution_π_single k x).symm
  change ((barResolution k G).π.f 0).hom ((barMapX k S 0).hom (single x (.single 1 1))) = _
  rw [barMapX_single]
  exact barResolution_π_single k _

end Bar

section Transfer

variable (S : Subgroup G) [DecidableEq G] (A : Rep k G)

/-- The bar resolution of `G`, restricted to `S`, as a projective resolution over `S`. -/
abbrev resBar : ProjectiveResolution ((Rep.res S.subtype (Rep.trivial k G k))) :=
  (Rep.resFunctor S.subtype).mapProjectiveResolution (barResolution k G)

/-- `barMap` is homotopic to the comparison equivalence of projective resolutions. -/
def barMapHomotopy : Homotopy (barMap k S)
    (ProjectiveResolution.homotopyEquiv (barResolution k S) (resBar (k := k) S)).hom :=
  ProjectiveResolution.liftHomotopy (𝟙 (Rep.trivial k S k)) (P := barResolution k S)
    (Q := resBar (k := k) S) _ _
    ((barMap_π k S).trans (by simp; rfl))
    ((ProjectiveResolution.homotopyEquiv_hom_π _ _).trans (by simp))

/-- The map `((Res A) ⊗ bar S)_S → ((Res A) ⊗ Res (bar G))_S` induced by `barMap`. -/
def compareChains : (barComplex k S).coinvariantsTensorObj (resSub S A) ⟶
    (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A) :=
  (((coinvariantsTensor k S).obj (resSub S A)).mapHomologicalComplex _).map (barMap k S)

instance isIso_compareChains (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap (compareChains S A) n) := by
  have h := ((coinvariantsTensor k S).obj (resSub S A)).mapHomotopy (barMapHomotopy S)
  refine (congrArg (fun f => IsIso f) (h.homologyMap_eq n)).mpr ?_
  exact inferInstanceAs (IsIso ((((coinvariantsTensor k S).obj (resSub S A)).mapHomotopyEquiv
    (ProjectiveResolution.homotopyEquiv (barResolution k S) (resBar (k := k) S))).toHomologyIso
      n).hom)

/-- The transfer on chains, `(A ⊗ bar G)_G → (Res A ⊗ Res (bar G))_S`. -/
def transferChains [S.FiniteIndex] : (barComplex k G).coinvariantsTensorObj A ⟶
    (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A) where
  f n := (coinvariantsTransfer k S).app (A ⊗ (barComplex k G).X n)
  comm' i j _ := ((coinvariantsTransfer k S).naturality (A ◁ (barComplex k G).d i j)).symm

/-- The projection on chains, `(Res A ⊗ Res (bar G))_S → (A ⊗ bar G)_G`. -/
def projChains : (resBar (k := k) S).complex.coinvariantsTensorObj (resSub S A) ⟶
    (barComplex k G).coinvariantsTensorObj A where
  f n := (coinvariantsProj k S).app (A ⊗ (barComplex k G).X n)
  comm' i j _ := ((coinvariantsProj k S).naturality (A ◁ (barComplex k G).d i j)).symm

theorem transferChains_projChains [S.FiniteIndex] :
    transferChains S A ≫ projChains S A = S.index • 𝟙 _ := by
  ext n : 1
  exact ModuleCat.hom_ext <| LinearMap.ext fun x => coinvariantsTransfer_proj k S _ x

theorem inhomogeneousChainsIso_single {H : Type u} [Group H] [DecidableEq H] (B : Rep k H) (n : ℕ)
    (x : Fin n → H) (b : B) :
    ((inhomogeneousChainsIso B).hom.f n).hom (single x b) =
      coinvariantsTensorMk B (Rep.free k H (Fin n → H)) b (single x (.single 1 1)) :=
  finsuppToCoinvariantsTensorFree_single x b

theorem chainsMap_comp_iso :
    chainsMap S.subtype (𝟙 (resSub S A)) ≫ (inhomogeneousChainsIso A).hom =
      (inhomogeneousChainsIso (resSub S A)).hom ≫ compareChains S A ≫ projChains S A := by
  ext n : 1
  refine ModuleCat.hom_ext <| Finsupp.lhom_ext fun x a => ?_
  change ((inhomogeneousChainsIso A).hom.f n).hom
      (((chainsMap S.subtype (𝟙 (resSub S A))).f n).hom (single x a)) =
    ((projChains S A).f n).hom (((compareChains S A).f n).hom
      (((inhomogeneousChainsIso (resSub S A)).hom.f n).hom (single x a)))
  rw [inhomogeneousChainsIso_single]
  refine (congrArg _ (chainsMap_f_single S.subtype (𝟙 (resSub S A)) n x a)).trans ?_
  refine (inhomogeneousChainsIso_single A n _ _).trans ?_
  change _ = Coinvariants.mk _ (a ⊗ₜ[k] (barMapX k S n).hom (single x (.single 1 1)))
  rw [barMapX_single]
  rfl

/-- **The transfer** `H_n(G; A) → H_n(S; A)` for a subgroup `S` of finite index, for any
representation `A` of `G` over any commutative ring. -/
def transfer [S.FiniteIndex] (n : ℕ) :
    groupHomology A n →ₗ[k] groupHomology (resSub S A) n :=
  (HomologicalComplex.homologyMap ((inhomogeneousChainsIso A).hom ≫ transferChains S A) n ≫
    inv (HomologicalComplex.homologyMap (compareChains S A) n) ≫
      HomologicalComplex.homologyMap (inhomogeneousChainsIso (resSub S A)).inv n).hom

/-- **Corestriction after transfer is multiplication by the index.** -/
theorem corestrict_transfer [S.FiniteIndex] (n : ℕ) (x : groupHomology A n) :
    corestrict S.subtype A n (transfer S A n x) = S.index • x := by
  have h : (HomologicalComplex.homologyMap ((inhomogeneousChainsIso A).hom ≫ transferChains S A) n ≫
      inv (HomologicalComplex.homologyMap (compareChains S A) n) ≫
      HomologicalComplex.homologyMap (inhomogeneousChainsIso (resSub S A)).inv n) ≫
      HomologicalComplex.homologyMap (chainsMap S.subtype (𝟙 (resSub S A))) n = S.index • 𝟙 _ := by
    rw [← cancel_mono (HomologicalComplex.homologyMap (inhomogeneousChainsIso A).hom n)]
    simp only [Category.assoc, ← HomologicalComplex.homologyMap_comp, chainsMap_comp_iso,
      Iso.inv_hom_id_assoc]
    rw [HomologicalComplex.homologyMap_comp (compareChains S A), IsIso.inv_hom_id_assoc,
      ← HomologicalComplex.homologyMap_comp, Category.assoc, transferChains_projChains]
    simp only [Linear.comp_smul, Preadditive.nsmul_comp, Category.comp_id,
      Category.id_comp]
    exact (HomologicalComplex.homologyFunctor (ModuleCat k) (ComplexShape.down ℕ) n).map_nsmul
  exact congrArg (fun φ => φ.hom x) h

/-- If the index of `S` is invertible in `k`, then every class in the homology of `G` comes from
`S`. -/
theorem corestrict_surjective [S.FiniteIndex] (h : IsUnit (S.index : k)) (n : ℕ) :
    Function.Surjective (corestrict S.subtype A n) := by
  obtain ⟨u, hu⟩ := h
  intro x
  refine ⟨(↑u⁻¹ : k) • transfer S A n x, ?_⟩
  rw [map_smul, corestrict_transfer, ← Nat.cast_smul_eq_nsmul k, ← hu, smul_smul, Units.inv_mul,
    one_smul]

/-- The order of a finite group kills its homology in positive degrees. -/
theorem card_smul_eq_zero [Finite G] (n : ℕ) (x : groupHomology A (n + 1)) :
    Nat.card G • x = 0 := by
  have := ModuleCat.subsingleton_of_isZero
    (isZero_groupHomology_succ_of_subsingleton (resSub (⊥ : Subgroup G) A) n)
  rw [← Subgroup.index_bot, ← corestrict_transfer, Subsingleton.elim (transfer _ _ _ _) 0, map_zero]

/-- The homology of a finite group vanishes in positive degrees when its order is invertible. -/
theorem subsingleton_of_isUnit_card [Finite G] (h : IsUnit (Nat.card G : k)) (n : ℕ) :
    Subsingleton (groupHomology A (n + 1)) := by
  obtain ⟨u, hu⟩ := h
  refine subsingleton_of_forall_eq 0 fun x => ?_
  rw [← one_smul k x, ← Units.inv_mul u, mul_smul, hu, Nat.cast_smul_eq_nsmul,
    card_smul_eq_zero, smul_zero]

end Transfer

end

end groupHomology
