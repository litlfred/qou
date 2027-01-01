import MathlibExt.DualQuasiBialgebra.OfBialgebra
import MathlibExt.GeneratedByStrands
import MathlibExt.HopfGenerators
import Mathlib.CategoryTheory.Simple

/-!
# Sectors of comodules from corepresentations

`H` is a bialgebra over a commutative ring `K`. A corepresentation `T` of `H` on a finite set gives an object
`T.obj` of the category `Comod (ofBialgebra K H)`.

* `Corep.isoOfEntries`, `Corep.mulIso`, `Corep.oneIso`: corepresentations with the same entries are isomorphic, and the
  product of entries is the tensor product.
* `Comod.instHasBinaryBiproducts`: the category has direct sums of two objects.
* `generated_of_finite`: over a field, if `H` is a Hopf algebra with a normalised integral and the entries of
  a family of corepresentations in the sector `Generated S` span `H`, every finite-dimensional comodule is
  in that sector.
* `isSimpleStable_of_simple`, `exists_eq_smul_id_of_simple`: a simple object has no stable submodules, and
  if the endomorphisms of the family split, each of its endomorphisms is a scalar.
-/

set_option autoImplicit false

open TensorProduct Coalgebra CategoryTheory MonoidalCategory
open DualQuasiBialgebra MathlibExt.ForceOfAStrand

universe u w

namespace MathlibExt.HopfIntegral

section Ring

variable {K : Type u} {H : Type w} [CommRing K] [Ring H] [Bialgebra K H]

/-- A homomorphism of coactions is a morphism of comodules. -/
def homMk {X Y : Comod (ofBialgebra K H)} (f : X.carrier →ₗ[K] Y.carrier) (hf : IsHom X.coaction Y.coaction f) : X ⟶ Y :=
  ⟨f, fun v => (hf v).symm⟩

theorem isHom_lin {X Y : Comod (ofBialgebra K H)} (f : X ⟶ Y) : IsHom X.coaction Y.coaction f.lin :=
  fun v => (f.covariant v).symm

/-- A bijective homomorphism of coactions is an isomorphism. -/
noncomputable def isoMk' {X Y : Comod (ofBialgebra K H)} (e : X.carrier ≃ₗ[K] Y.carrier)
    (h : IsHom X.coaction Y.coaction e.toLinearMap) : X ≅ Y := Comod.isoMk e fun v => (h v).symm

namespace Corep

variable {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- The object of a corepresentation. -/
noncomputable def obj (T : Corep K H ι) : Comod (ofBialgebra K H) := ⟨ι → K, T.coaction⟩

/-- A coaction on the functions on `ι` with the entries of `T` on the standard basis is the one of `T`. -/
noncomputable def isoOfBasis (T : Corep K H ι) (A : Coaction K H (ι → K))
    (h : ∀ j, A.ρ (Pi.single j 1) = ∑ i, Pi.single i 1 ⊗ₜ T.t i j) : (⟨ι → K, A⟩ : Comod (ofBialgebra K H)) ≅ T.obj :=
  isoMk' (X := ⟨ι → K, A⟩) (.refl K _) fun v => (LinearMap.congr_fun (LinearMap.rTensor_id H (ι → K)) (A.ρ v)).trans
    (LinearMap.congr_fun (f := A.ρ) (g := T.ρ) ((Pi.basisFun K ι).ext fun j => by
      rw [Pi.basisFun_apply, h, ρ_single]) v)

/-- Corepresentations with the same entries are isomorphic. -/
noncomputable def isoOfEntries (T : Corep K H ι) (T' : Corep K H κ) (e : ι ≃ κ)
    (h : ∀ i j, T'.t (e i) (e j) = T.t i j) : T.obj ≅ T'.obj :=
  isoMk' (LinearEquiv.funCongrLeft K K e.symm) <| by
    refine LinearMap.congr_fun (f := LinearMap.rTensor H _ ∘ₗ T.ρ) (g := T'.ρ ∘ₗ _) ((Pi.basisFun K ι).ext fun j => ?_)
    have h1 : ∀ i, (LinearEquiv.funCongrLeft K K e.symm).toLinearMap (Pi.single i 1) = Pi.single (e i) 1 := fun i => by
      funext k
      simp [LinearMap.funLeft_apply, Pi.single_apply, Equiv.symm_apply_eq]
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Pi.basisFun_apply, h1, ρ_single, ρ_single, map_sum, ← e.sum_comp]
    exact Finset.sum_congr rfl fun i _ => by rw [LinearMap.rTensor_tmul, h1, h]

/-- The product of two corepresentations of a bialgebra. -/
noncomputable def mul (T : Corep K H ι) (T' : Corep K H κ) : Corep K H (ι × κ) where
  t i j := T.t i.1 j.1 * T'.t i.2 j.2
  comul_t i j := by
    rw [Bialgebra.comul_mul, T.comul_t, T'.comul_t, Finset.sum_mul_sum, Fintype.sum_prod_type]
    simp only [Algebra.TensorProduct.tmul_mul_tmul]
  counit_t i j := by
    rw [Bialgebra.counit_mul, T.counit_t, T'.counit_t]
    simp only [Prod.ext_iff]
    split_ifs <;> simp_all

theorem isHom_mul (T : Corep K H ι) (T' : Corep K H κ) : IsHom (tens (ofBialgebra K H) T.coaction T'.coaction)
    (T.mul T').coaction ((Pi.basisFun K ι).tensorProduct (Pi.basisFun K κ)).equivFun.toLinearMap := by
  set b := (Pi.basisFun K ι).tensorProduct (Pi.basisFun K κ) with hb
  have h2 : ∀ j, b j = Pi.single j.1 1 ⊗ₜ Pi.single j.2 1 := fun j => by
    rw [hb, Module.Basis.tensorProduct_apply', Pi.basisFun_apply, Pi.basisFun_apply]
  have h1 : ∀ i k, b.equivFun.toLinearMap (Pi.single i 1 ⊗ₜ Pi.single k 1) = Pi.single (i, k) 1 := fun i k => by
    rw [← h2 (i, k)]
    funext x
    exact (b.equivFun_self (i, k) x).trans (by simp [Pi.single_apply, eq_comm])
  refine LinearMap.congr_fun (f := b.equivFun.toLinearMap.rTensor H ∘ₗ (tens (ofBialgebra K H) T.coaction T'.coaction).ρ)
    (g := (T.mul T').ρ ∘ₗ b.equivFun.toLinearMap) (b.ext fun j => ?_)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, h2, h1, ρ_single]
  change LinearMap.rTensor H _ (TensorProduct.map .id (LinearMap.mul' K H)
    (TensorProduct.tensorTensorTensorComm K _ _ _ _ (T.ρ (Pi.single j.1 1) ⊗ₜ T'.ρ (Pi.single j.2 1)))) = _
  rw [ρ_single, ρ_single, Fintype.sum_prod_type]
  simp only [sum_tmul, tmul_sum, map_sum, TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.map_tmul,
    LinearMap.mul'_apply, LinearMap.id_apply, LinearMap.rTensor_tmul, h1]
  try rw [Finset.sum_comm]
  rfl

/-- The product of entries is the tensor product of comodules. -/
noncomputable def mulIso (T : Corep K H ι) (T' : Corep K H κ) : T.obj ⊗ T'.obj ≅ (T.mul T').obj :=
  isoMk' (((Pi.basisFun K ι).tensorProduct (Pi.basisFun K κ)).equivFun) (isHom_mul T T')

/-- A corepresentation on one point with entry `1` is the unit. -/
noncomputable def oneIso [Unique ι] (T : Corep K H ι) (h : ∀ i j, T.t i j = 1) : 𝟙_ (Comod (ofBialgebra K H)) ≅ T.obj :=
  isoMk' (LinearEquiv.funUnique ι K K).symm <| by
    have h1 : (LinearEquiv.funUnique ι K K).symm.toLinearMap 1 = Pi.single default 1 := by
      funext i; rw [Subsingleton.elim i default]; simp
    refine LinearMap.congr_fun (f := LinearMap.rTensor H _ ∘ₗ (𝟙_ (Comod (ofBialgebra K H))).coaction.ρ) (g := T.ρ ∘ₗ _)
      (LinearMap.ext_ring ?_)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, ρ_single, Fintype.sum_unique, h]
    change LinearMap.rTensor H _ ((1 : K) ⊗ₜ[K] (1 : H)) = _
    rw [LinearMap.rTensor_tmul]
    exact congrArg (· ⊗ₜ[K] _) h1

/-- The image of a corepresentation under a homomorphism of bialgebras. -/
noncomputable def map {H' : Type*} [Ring H'] [Bialgebra K H'] (f : H →ₐc[K] H') (T : Corep K H ι) : Corep K H' ι where
  t i j := f (T.t i j)
  comul_t i j := by
    have h1 := LinearMap.congr_fun (CoalgHomClass.map_comp_comul f) (T.t i j)
    refine h1.symm.trans ?_
    rw [LinearMap.comp_apply, T.comul_t, map_sum]; rfl
  counit_t i j := (CoalgHomClass.counit_comp_apply f _).trans (T.counit_t i j)

end Corep

section Factors

variable {H' : Type*} [Ring H'] [Bialgebra K H']

variable (K H H') in
/-- The first factor of a product of bialgebras. -/
noncomputable def inLeft : H →ₐc[K] H ⊗[K] H' :=
  .ofAlgHom Algebra.TensorProduct.includeLeft (AlgHom.ext fun a => by simp) (AlgHom.ext fun a => by
    change TensorProduct.map (Algebra.TensorProduct.includeLeft (R := K) (S := K) (A := H) (B := H')).toLinearMap
      (Algebra.TensorProduct.includeLeft (R := K) (S := K) (A := H) (B := H')).toLinearMap (comul (R := K) a) =
        comul (R := K) (a ⊗ₜ[K] (1 : H'))
    rw [TensorProduct.comul_tmul, Bialgebra.comul_one]
    generalize comul (R := K) a = t
    induction t with
    | add a b ha hb => simp only [map_add, add_tmul, ha, hb]
    | tmul x y => rfl)

variable (K H H') in
/-- The second factor of a product of bialgebras. -/
noncomputable def inRight : H' →ₐc[K] H ⊗[K] H' :=
  .ofAlgHom Algebra.TensorProduct.includeRight (AlgHom.ext fun a => by simp) (AlgHom.ext fun a => by
    change TensorProduct.map (Algebra.TensorProduct.includeRight (R := K) (A := H) (B := H')).toLinearMap
      (Algebra.TensorProduct.includeRight (R := K) (A := H) (B := H')).toLinearMap (comul (R := K) a) =
        comul (R := K) ((1 : H) ⊗ₜ[K] a)
    rw [TensorProduct.comul_tmul, Bialgebra.comul_one]
    generalize comul (R := K) a = t
    induction t with
    | add a b ha hb => simp only [map_add, tmul_add, ha, hb]
    | tmul x y => rfl)

@[simp] theorem inLeft_apply (a : H) : inLeft K H H' a = a ⊗ₜ 1 := rfl
@[simp] theorem inRight_apply (a : H') : inRight K H H' a = 1 ⊗ₜ a := rfl

/-- A product of corepresentations of two bialgebras is a tensor product of comodules of the product. -/
noncomputable def Corep.tmulIso {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] (T : Corep K H ι)
    (T' : Corep K H' κ) : (T.tmul T').obj ≅ (T.map (inLeft K H H')).obj ⊗ (T'.map (inRight K H H')).obj :=
  Corep.isoOfEntries _ _ (Equiv.refl _) (fun i j => by
    change (T.t i.1 j.1 ⊗ₜ[K] (1 : H')) * ((1 : H) ⊗ₜ[K] T'.t i.2 j.2) = T.t i.1 j.1 ⊗ₜ T'.t i.2 j.2
    rw [Algebra.TensorProduct.tmul_mul_tmul, _root_.mul_one, _root_.one_mul]) ≪≫ (Corep.mulIso _ _).symm

end Factors

/-! ### Direct sums -/

section Biproduct

variable {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- A map that carries a coaction to `ρ` carries its coassociativity to `ρ`. -/
theorem coassoc_of_map {U M : Type*} [AddCommGroup U] [Module K U] [AddCommGroup M] [Module K M] {ρ : M →ₗ[K] M ⊗[K] H}
    (C : Coaction K H U) (i : U →ₗ[K] M) (hi : ∀ u, ρ (i u) = i.rTensor H (C.ρ u)) (u : U) :
    TensorProduct.assoc K _ H H (TensorProduct.map ρ .id (ρ (i u))) = TensorProduct.map .id comul (ρ (i u)) := by
  have h1 : (TensorProduct.assoc K _ H H).toLinearMap ∘ₗ TensorProduct.map ρ .id ∘ₗ i.rTensor H =
      i.rTensor (H ⊗[K] H) ∘ₗ (TensorProduct.assoc K _ H H).toLinearMap ∘ₗ TensorProduct.map C.ρ .id :=
    TensorProduct.ext' fun x a => by
      simp only [LinearMap.comp_apply, LinearMap.rTensor_tmul, map_tmul, LinearMap.id_apply, hi, LinearEquiv.coe_coe]
      generalize C.ρ x = t
      induction t with
      | add a b ha hb => simp only [map_add, add_tmul, ha, hb]
      | tmul x c => simp
  have h2 : TensorProduct.map .id comul ∘ₗ i.rTensor H =
      i.rTensor (H ⊗[K] H) ∘ₗ TensorProduct.map .id (comul (R := K) (A := H)) := TensorProduct.ext' fun x a => by simp
  rw [hi]
  exact (LinearMap.congr_fun h1 (C.ρ u)).trans ((congrArg (i.rTensor _) (C.coassoc u)).trans
    (LinearMap.congr_fun h2 (C.ρ u)).symm)

theorem counit_of_map {U M : Type*} [AddCommGroup U] [Module K U] [AddCommGroup M] [Module K M]
    (C : Coaction K H U) (i : U →ₗ[K] M) (u : U) :
    TensorProduct.rid K _ (TensorProduct.map .id counit (i.rTensor H (C.ρ u))) = i u := by
  have h1 : (TensorProduct.rid K _).toLinearMap ∘ₗ TensorProduct.map .id counit ∘ₗ i.rTensor H =
      i ∘ₗ (TensorProduct.rid K _).toLinearMap ∘ₗ TensorProduct.map .id (counit (R := K) (A := H)) :=
    TensorProduct.ext' fun x a => by simp
  exact (LinearMap.congr_fun h1 (C.ρ u)).trans (congrArg i (C.rid_counit u))

/-- The direct sum of two coactions. -/
noncomputable def prodCoaction (A : Coaction K H V) (B : Coaction K H W) : Coaction K H (V × W) where
  ρ := ((LinearMap.inl K V W).rTensor H ∘ₗ A.ρ).coprod ((LinearMap.inr K V W).rTensor H ∘ₗ B.ρ)
  coassoc x := by
    set ρ := ((LinearMap.inl K V W).rTensor H ∘ₗ A.ρ).coprod ((LinearMap.inr K V W).rTensor H ∘ₗ B.ρ) with hρ
    have hl := coassoc_of_map (ρ := ρ) A (LinearMap.inl K V W) (fun u => by simp [hρ]) x.1
    have hr := coassoc_of_map (ρ := ρ) B (LinearMap.inr K V W) (fun u => by simp [hρ]) x.2
    have hx : x = LinearMap.inl K V W x.1 + LinearMap.inr K V W x.2 := by simp
    rw [hx]
    simp only [map_add]
    exact congrArg₂ (· + ·) hl hr
  rid_counit x := by
    rw [LinearMap.coprod_apply, map_add, map_add, LinearMap.comp_apply, LinearMap.comp_apply, counit_of_map, counit_of_map]
    simp

theorem prodCoaction_ρ (A : Coaction K H V) (B : Coaction K H W) (x : V × W) : (prodCoaction A B).ρ x =
    (LinearMap.inl K V W).rTensor H (A.ρ x.1) + (LinearMap.inr K V W).rTensor H (B.ρ x.2) := rfl

theorem isHom_inl (A : Coaction K H V) (B : Coaction K H W) : IsHom A (prodCoaction A B) (LinearMap.inl K V W) :=
  fun v => by simp [prodCoaction_ρ]

theorem isHom_inr (A : Coaction K H V) (B : Coaction K H W) : IsHom B (prodCoaction A B) (LinearMap.inr K V W) :=
  fun v => by simp [prodCoaction_ρ]

theorem isHom_fst (A : Coaction K H V) (B : Coaction K H W) : IsHom (prodCoaction A B) A (LinearMap.fst K V W) := fun x => by
  rw [prodCoaction_ρ, map_add, ← LinearMap.rTensor_comp_apply, ← LinearMap.rTensor_comp_apply]
  simp

theorem isHom_snd (A : Coaction K H V) (B : Coaction K H W) : IsHom (prodCoaction A B) B (LinearMap.snd K V W) := fun x => by
  rw [prodCoaction_ρ, map_add, ← LinearMap.rTensor_comp_apply, ← LinearMap.rTensor_comp_apply]
  simp

/-- The direct sum of two comodules. -/
noncomputable def bicone (X Y : Comod (ofBialgebra K H)) : Limits.BinaryBicone X Y where
  pt := ⟨X.carrier × Y.carrier, prodCoaction X.coaction Y.coaction⟩
  fst := homMk (LinearMap.fst K _ _) (isHom_fst _ _)
  snd := homMk (LinearMap.snd K _ _) (isHom_snd _ _)
  inl := homMk (LinearMap.inl K _ _) (isHom_inl _ _)
  inr := homMk (LinearMap.inr K _ _) (isHom_inr _ _)
  inl_fst := Comod.hom_ext fun _ => rfl
  inl_snd := Comod.hom_ext fun _ => rfl
  inr_fst := Comod.hom_ext fun _ => rfl
  inr_snd := Comod.hom_ext fun _ => rfl

instance instHasBinaryBiproducts : Limits.HasBinaryBiproducts (Comod (ofBialgebra K H)) where
  has_binary_biproduct X Y := Limits.HasBinaryBiproduct.mk ⟨bicone X Y, Limits.isBinaryBilimitOfTotal _
    (Comod.hom_ext fun x => show ((x.1, 0) + (0, x.2) : X.carrier × Y.carrier) = x from Prod.ext (add_zero x.1) (zero_add x.2))⟩

end Biproduct

end Ring

/-! ### Sectors -/

section Sector

variable {C : Type*} [Category C] [MonoidalCategory C] [Preadditive C] {S : C → Prop}

theorem generated_of_iso {X Y : C} (h : Generated S Y) (i : X ≅ Y) : Generated S X :=
  .summand h h i.hom i.inv 0 0 (by simp)

/-- The sector of `S` contains what a larger class of its objects generates. -/
theorem generated_trans {S' : C → Prop} (hS : ∀ X, S' X → Generated S X) {X : C} (h : Generated S' X) : Generated S X := by
  induction h with
  | vacuum => exact .vacuum
  | gen h => exact hS _ h
  | tensor _ _ h h' => exact .tensor h h'
  | summand _ _ i p j r e h h' => exact .summand h h' i p j r e

/-- A summand of a finite sum of objects of a sector is in the sector. -/
theorem generated_of_sum [Limits.HasBinaryBiproducts C] {X : C} {m : ℕ} (A : Fin m → C) (hA : ∀ j, Generated S (A j))
    (i : ∀ j, X ⟶ A j) (r : ∀ j, A j ⟶ X) (h : ∑ j, i j ≫ r j = 𝟙 X) : Generated S X := by
  have h1 : ∃ (D : C) (_ : Generated S D) (a : X ⟶ D) (b : D ⟶ X), a ≫ b = ∑ j, i j ≫ r j := by
    clear h
    induction m with
    | zero => exact ⟨𝟙_ C, .vacuum, 0, 0, by simp⟩
    | succ m ih =>
      obtain ⟨D, hD, a, b, h⟩ := ih (fun j => A j.succ) (fun j => hA _) (fun j => i j.succ) fun j => r j.succ
      refine ⟨A 0 ⊞ D, .summand (hA 0) hD Limits.biprod.fst Limits.biprod.inl Limits.biprod.snd Limits.biprod.inr
        Limits.biprod.total, Limits.biprod.lift (i 0) a, Limits.biprod.desc (r 0) b, ?_⟩
      rw [Limits.biprod.lift_desc, h, Fin.sum_univ_succ]
  obtain ⟨D, hD, a, b, h1⟩ := h1
  exact .summand hD hD a b 0 0 (by rw [h1, h]; simp)

end Sector

section IsField

variable {K : Type u} {H : Type w} [CommRing K] [Ring H] [HopfAlgebra K H] {h : H →ₗ[K] K} {Λ : Type*} {ι : Λ → Type}
  [∀ a, Fintype (ι a)] [∀ a, DecidableEq (ι a)] (T : ∀ a, Corep K H (ι a))

theorem sum_lin {X Y : Comod (ofBialgebra K H)} {σ : Type*} (s : Finset σ) (f : σ → (X ⟶ Y)) :
    (∑ j ∈ s, f j).lin = ∑ j ∈ s, (f j).lin :=
  map_sum (⟨⟨fun f => f.lin, rfl⟩, fun _ _ => rfl⟩ : (X ⟶ Y) →+ (X.carrier →ₗ[K] Y.carrier)) _ _

/-- **Every finite-dimensional comodule is in the sector** that contains a family whose entries span. -/
theorem generated_of_finite (hK : IsField K) (hh : IsIntegral h)
    (hT : Submodule.span K {x | ∃ a i j, x = (T a).t i j} = ⊤) {S : Comod (ofBialgebra K H) → Prop}
    (hS : ∀ a, Generated S (T a).obj) (X : Comod (ofBialgebra K H)) [Module.Finite K X.carrier] : Generated S X := by
  obtain ⟨m, a, i, r, hi, hr, h1⟩ := exists_sum_comp_eq_id T hK hh hT X.coaction
  refine generated_of_sum (fun j => (T (a j)).obj) (fun j => hS _) (fun j => homMk (i j) (hi j))
    (fun j => homMk (r j) (hr j)) (Comod.Hom.ext ?_)
  rw [sum_lin]
  exact h1

/-- The coaction on a stable submodule. -/
noncomputable def subCoaction [hfree : Module.Free K H] {V : Type*} [AddCommGroup V] [Module K V] (A : Coaction K H V) {W : Submodule K V}
    (hW : Stable A W) (p : V →ₗ[K] W) (hp : ∀ w : W, p w = w) : Coaction K H W where
  ρ := p.rTensor H ∘ₗ A.ρ ∘ₗ W.subtype
  coassoc w := by
    have hw : (W.subtype ∘ₗ p).rTensor H (A.ρ w) = A.ρ w :=
      map_ρ_eq hW (fun v hv => congrArg Subtype.val (hp ⟨v, hv⟩)) w.2
    have h1 : (TensorProduct.assoc K _ H H).toLinearMap ∘ₗ TensorProduct.map (p.rTensor H ∘ₗ A.ρ ∘ₗ W.subtype) .id ∘ₗ p.rTensor H =
        p.rTensor (H ⊗[K] H) ∘ₗ (TensorProduct.assoc K _ H H).toLinearMap ∘ₗ TensorProduct.map A.ρ .id ∘ₗ
          (W.subtype ∘ₗ p).rTensor H := TensorProduct.ext' fun x a => by
      simp only [LinearMap.comp_apply, LinearMap.rTensor_tmul, map_tmul, LinearMap.id_apply, LinearEquiv.coe_coe]
      generalize A.ρ _ = t
      induction t with
      | add a b ha hb => simp only [map_add, add_tmul, ha, hb]
      | tmul x c => simp
    have h2 : TensorProduct.map .id comul ∘ₗ p.rTensor H =
        p.rTensor (H ⊗[K] H) ∘ₗ TensorProduct.map .id (comul (R := K) (A := H)) := TensorProduct.ext' fun x a => by simp
    refine (LinearMap.congr_fun h1 (A.ρ w)).trans (Eq.trans ?_ (LinearMap.congr_fun h2 (A.ρ w)).symm)
    simp only [LinearMap.comp_apply] at hw ⊢
    rw [hw]
    exact congrArg (p.rTensor _) (A.coassoc w)
  rid_counit w := by
    have h1 : (TensorProduct.rid K _).toLinearMap ∘ₗ TensorProduct.map .id counit ∘ₗ p.rTensor H =
        p ∘ₗ (TensorProduct.rid K _).toLinearMap ∘ₗ TensorProduct.map .id (counit (R := K) (A := H)) :=
      TensorProduct.ext' fun x a => by simp
    exact (LinearMap.congr_fun h1 (A.ρ w)).trans ((congrArg p (A.rid_counit w)).trans (hp w))

/-- **A simple object has no stable submodules.** -/
theorem isSimpleStable_of_simple (hK : IsField K) (X : Comod (ofBialgebra K H)) [Simple X] :
    IsSimpleStable X.coaction ⊤ := by
  have hf := free_of_isField hK H
  have hs := isSemisimpleModule_of_isField hK X.carrier
  refine ⟨fun _ _ _ => trivial, fun h0 => ?_, fun W _ hW => ?_⟩
  · refine id_nonzero X (Comod.hom_ext fun x => ?_)
    exact (Submodule.mem_bot K).1 (h0 ▸ Submodule.mem_top)
  · obtain ⟨W', hc⟩ := exists_isCompl W
    let p := W.projectionOnto W' hc
    have hp : ∀ w : W, p w = w := Submodule.projectionOnto_apply_left hc
    let Y : Comod (ofBialgebra K H) := ⟨W, subCoaction X.coaction hW p hp⟩
    let i : Y ⟶ X := homMk W.subtype fun w => by
      have h1 := map_ρ_eq hW (P := W.subtype ∘ₗ p) (fun v hv => congrArg Subtype.val (hp ⟨v, hv⟩)) w.2
      rw [LinearMap.rTensor_comp] at h1
      exact h1
    have hi : Mono i := ⟨fun f g hfg => Comod.hom_ext fun x =>
      Subtype.ext (LinearMap.congr_fun (congrArg Comod.Hom.lin hfg) x)⟩
    refine or_iff_not_imp_left.2 fun hW0 => ?_
    have h0 : i ≠ 0 := fun h0 => hW0 ((Submodule.eq_bot_iff W).2 fun w hw =>
      LinearMap.congr_fun (congrArg Comod.Hom.lin h0) (⟨w, hw⟩ : W))
    have h1 := isIso_of_mono_of_nonzero h0
    refine top_le_iff.1 fun x _ => ?_
    have h2 : i.lin ((inv i).lin x) = x := LinearMap.congr_fun (congrArg Comod.Hom.lin (IsIso.inv_hom_id i)) x
    exact h2 ▸ ((inv i).lin x).2

/-- **Every endomorphism of a simple object is a scalar.** -/
theorem exists_eq_smul_id_of_simple (hK : IsField K) (hh : IsIntegral h)
    (hT : Submodule.span K {x | ∃ a i j, x = (T a).t i j} = ⊤) (hz : ∀ a, Splits (T a))
    {X : Comod (ofBialgebra K H)} (_ : Simple X) (f : X ⟶ X) : ∃ c : K, f = c • 𝟙 X := by
  obtain ⟨c, hc⟩ := exists_eq_smul_id T hK hh hT hz (isSimpleStable_of_simple hK X) (isHom_lin f)
  exact ⟨c, Comod.Hom.ext hc⟩

/-! ### Two Hopf algebras and a group -/

variable {H' : Type*} [Ring H'] [HopfAlgebra K H'] {h' : H' →ₗ[K] K} {Λ' : Type*} {κ : Λ' → Type} [∀ a, Fintype (κ a)]
  [∀ a, DecidableEq (κ a)] (T' : ∀ a, Corep K H' (κ a))

variable (K H H') in
/-- The object of a charge `g`. -/
noncomputable def chargeObj {G : Type*} [Group G] (g : G) : Comod (ofBialgebra K ((H ⊗[K] H') ⊗[K] MonoidAlgebra K G)) :=
  ((Corep.groupLike K g).map (inRight K (H ⊗[K] H') (MonoidAlgebra K G))).obj

variable (K H H') in
/-- The first factor in the product with a group algebra. -/
noncomputable def inFirst (G : Type*) [Group G] : H →ₐc[K] (H ⊗[K] H') ⊗[K] MonoidAlgebra K G :=
  (inLeft K (H ⊗[K] H') (MonoidAlgebra K G)).comp (inLeft K H H')

variable (K H H') in
/-- The second factor in the product with a group algebra. -/
noncomputable def inSecond (G : Type*) [Group G] : H' →ₐc[K] (H ⊗[K] H') ⊗[K] MonoidAlgebra K G :=
  (inLeft K (H ⊗[K] H') (MonoidAlgebra K G)).comp (inRight K H H')

/-- The products of two families and the charges are in every sector that contains the factors. -/
theorem generated_chargeFamily {G : Type*} [Group G] {S : Comod (ofBialgebra K ((H ⊗[K] H') ⊗[K] MonoidAlgebra K G)) → Prop}
    (hS : ∀ a, Generated S ((T a).map (inFirst K H H' G)).obj) (hS' : ∀ a, Generated S ((T' a).map (inSecond K H H' G)).obj)
    (hg : ∀ g : G, Generated S (chargeObj K H H' g)) (a : (Λ × Λ') × G) : Generated S (chargeFamily T T' G a).obj := by
  refine generated_of_iso (.tensor (.tensor (hS a.1.1) (hS' a.1.2)) (hg a.2)) (Corep.tmulIso _ _ ≪≫ whiskerRightIso ?_ _)
  refine (Corep.mulIso _ _ ≪≫ Corep.isoOfEntries _ _ (Equiv.refl _) fun i j => ?_).symm
  change (((T a.1.1).t i.1 j.1 ⊗ₜ[K] (T' a.1.2).t i.2 j.2) ⊗ₜ[K] (1 : MonoidAlgebra K G)) =
    (((T a.1.1).t i.1 j.1 ⊗ₜ[K] (1 : H')) ⊗ₜ[K] (1 : MonoidAlgebra K G)) * (((1 : H) ⊗ₜ[K] (T' a.1.2).t i.2 j.2) ⊗ₜ[K] 1)
  simp only [Algebra.TensorProduct.tmul_mul_tmul, _root_.mul_one, _root_.one_mul]

/-- Generation for the product of two Hopf algebras and a group algebra. -/
theorem generated_of_finite_product (hK : IsField K) (hh : IsIntegral h) (hh' : IsIntegral h')
    (hT : Submodule.span K {x | ∃ a i j, x = (T a).t i j} = ⊤) (hT' : Submodule.span K {x | ∃ a i j, x = (T' a).t i j} = ⊤)
    {G : Type*} [Group G] {S : Comod (ofBialgebra K ((H ⊗[K] H') ⊗[K] MonoidAlgebra K G)) → Prop}
    (hS : ∀ a, Generated S ((T a).map (inFirst K H H' G)).obj) (hS' : ∀ a, Generated S ((T' a).map (inSecond K H H' G)).obj)
    (hg : ∀ g : G, Generated S (chargeObj K H H' g)) (X : Comod (ofBialgebra K ((H ⊗[K] H') ⊗[K] MonoidAlgebra K G)))
    [Module.Finite K X.carrier] : Generated S X :=
  generated_of_finite (chargeFamily T T' G) hK ((hh.prod hh').prod (isIntegral_monoidAlgebra (R := K) G))
    (span_chargeFamily T T' hT hT' G) (generated_chargeFamily T T' hS hS' hg) X

/-- Endomorphisms of simple objects for the product of two Hopf algebras and a group algebra. -/
theorem exists_eq_smul_id_of_simple_product (hK : IsField K) (hh : IsIntegral h) (hh' : IsIntegral h')
    (hT : Submodule.span K {x | ∃ a i j, x = (T a).t i j} = ⊤) (hT' : Submodule.span K {x | ∃ a i j, x = (T' a).t i j} = ⊤)
    (hz : ∀ a, Splits (T a)) (hz' : ∀ a, Splits (T' a)) {G : Type*} [Group G]
    {X : Comod (ofBialgebra K ((H ⊗[K] H') ⊗[K] MonoidAlgebra K G))} (hX : Simple X) (f : X ⟶ X) : ∃ c : K, f = c • 𝟙 X := by
  obtain ⟨c, hc⟩ := exists_eq_smul_id_product T T' hK hh hh' hT hT' hz hz' G (isSimpleStable_of_simple hK X) (isHom_lin f)
  exact ⟨c, Comod.Hom.ext hc⟩

end IsField

end MathlibExt.HopfIntegral
