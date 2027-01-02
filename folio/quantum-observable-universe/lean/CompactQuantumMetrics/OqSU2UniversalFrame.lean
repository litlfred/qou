import CompactQuantumMetrics.OqSU2TimeSymmetricHaar
import CompactQuantumMetrics.OqSU2ModularNakayama
import MathlibExt.UniversalFrame

set_option backward.isDefEq.respectTransparency false

/-!
# The frame of the comodules of `O_q(SU(2))` is universal

`A = O_q(SU(2))`, `q = s²`, over any commutative ring, with the braided product and the adjoint coaction.

* `bS_injective`, `bS_surjective`: the braided antipode is bijective.
* `rightUniversal`: every natural family `X ⊗ B ⟶ X ⊗ D` of maps of comodules is given by one map `A ⊗ B ⟶ D`; it is
  read off on the regular comodule, and every comodule is embedded in a sum of copies of it by its coaction.
* `frame_universal`: the frame `X ⟶ A ⊗ X` is universal.
* `rightCoaction_tensor`, `frame_tensor`: the coaction of `X ⊗ Y` is the braided product of the two coactions.

Reference: S. Majid, *Foundations of quantum group theory*, chapter 9 [majid1995]; V. Lyubashenko, *Modular
transformations for tensor categories*, J. Pure Appl. Algebra 98 (1995) [lyubashenko1995].
-/

set_option autoImplicit false

open TensorProduct Coproduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s
local notation "r" => rF s
local notation "S" => aS s

/-! ### The braided antipode is bijective -/

section Coefficients

variable {s} {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s}

theorem ups_mul_ups' (hC : Corep C) (i j : ι) : ∑ z, ups C i z * ups' C z j = if i = j then 1 else 0 := by
  let f : (ι → ι → R) → (ι → R) →ₗ[R] (ι → R) := fun M =>
    LinearMap.pi fun i => ∑ j, M i j • (LinearMap.proj j : (ι → R) →ₗ[R] R)
  have hf : ∀ (M : ι → ι → R) v i, f M v i = ∑ j, M i j * v j := fun M v i => by simp [f]
  have hs : ∀ (M N : ι → ι → R) i j, f M (f N (Pi.single j 1)) i = ∑ z, M i z * N z j := fun M N i j => by
    simp [hf, Pi.single_apply]
  have h : f (ups' C) ∘ₗ f (ups C) = .id := LinearMap.pi_ext' fun j => LinearMap.ext_ring <| funext fun i => by
    change f (ups' C) (f (ups C) (Pi.single j 1)) i = (Pi.single j 1 : ι → R) i
    rw [hs, ups'_mul_ups hC, Pi.single_apply]
  have h1 := LinearMap.congr_fun ((LinearMap.comp_eq_id_comm R (ι → R)).1 h) (Pi.single j 1)
  rw [← hs]
  exact (congrFun h1 i).trans (Pi.single_apply _ _ _)

/-- The braided antipode, inverted on matrix coefficients. -/
theorem aS_eq_sum_bS (hC : Corep C) (p q : ι) : S (C p q) =
    ∑ l, ∑ i, ∑ j, (ups' C l q * r (S (S (C p i))) (C j l)) • bS s (C i j) := by
  have h1 : ∀ l, ∑ i, ∑ j, r (S (S (C p i))) (C j l) • bS s (C i j) = ∑ y, ups C y l • S (C p y) := fun l => by
    have h2 : ∀ i j, bS s (C i j) = ∑ x, ∑ y, ∑ z, ∑ m,
        (r (S (S (C y z))) (C z m) * r (S (C i x)) (C m j)) • S (C x y) := fun i j => by
      refine (bS_corep hC i j).trans ?_
      refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => ?_
      rw [← Finset.sum_smul]
      exact congrArg (· • _) (r_mul_left hC _ _ z j)
    have h3 : ∀ m x, ∑ i, ∑ j, r (S (S (C p i))) (C j l) * r (S (C i x)) (C m j) = if p = x ∧ m = l then 1 else 0 := by
      intro m x
      have h4 : ∑ i, r (S (C i x) * S (S (C p i))) (C m l) = if p = x ∧ m = l then 1 else 0 := by
        have := congrArg (fun f => r f (C m l)) (antipode_mul_antipode₂ hC p x)
        simp only [map_sum, LinearMap.sum_apply] at this
        exact this.trans (r_ite_left hC _ _ _)
      rw [← h4]
      refine Finset.sum_congr rfl fun i _ => ((r_mul_left hC _ _ m l).trans ?_).symm
      exact Finset.sum_congr rfl fun j _ => mul_comm _ _
    calc _ = ∑ x, ∑ y, ∑ z, ∑ m, (r (S (S (C y z))) (C z m) *
          ∑ i, ∑ j, r (S (S (C p i))) (C j l) * r (S (C i x)) (C m j)) • S (C x y) := by
          simp only [h2, Finset.smul_sum, smul_smul, Finset.mul_sum, Finset.sum_smul]
          simp only [← Fintype.sum_prod_type']
          exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2.1, x.2.2.2.2.1, x.2.2.2.2.2, x.1, x.2.1),
            fun x => (x.2.2.2.2.1, x.2.2.2.2.2, x.1, x.2.1, x.2.2.1, x.2.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _
            fun x => congrArg (· • _) (mul_left_comm _ _ _)
      _ = _ := by
          simp only [h3, mul_ite, _root_.mul_one, mul_zero, ite_smul, zero_smul, ite_and, ups, Finset.sum_smul]
          simp; rfl
  calc S (C p q) = ∑ y, (∑ l, ups C y l * ups' C l q) • S (C p y) := by simp [ups_mul_ups' hC]
    _ = ∑ l, ups' C l q • ∑ y, ups C y l • S (C p y) := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => congrArg (· • _) (mul_comm _ _)
    _ = _ := by simp only [← h1, Finset.smul_sum, smul_smul]

end Coefficients

/-- The square of the antipode scales the generators. -/
theorem aS_aS (x : A) : S (S x) = antipodeSqAlgEquiv (R := R) (s ^ 2) x := by
  let f : A →ₐ[R] A := AlgHom.ofLinearMap (S ∘ₗ S) (by
    change antipode (s ^ 2) (antipode (s ^ 2) 1) = 1
    rw [antipode_one, antipode_one]) fun x y => by
      change antipode (s ^ 2) (antipode (s ^ 2) (x * y)) = _
      rw [antipode_mul, antipode_mul]; rfl
  have : f = (antipodeSqAlgEquiv (R := R) (s ^ 2) : OqSU2 R (s ^ 2) →ₐ[R] OqSU2 R (s ^ 2)) := by
    refine OqSU2.algHom_ext ?_ ?_ ?_ ?_
    · change antipode (s ^ 2) (antipode (s ^ 2) (α (s ^ 2))) = antipodeSqAlgEquiv (R := R) (s ^ 2) (α (s ^ 2)); simp
    · change antipode (s ^ 2) (antipode (s ^ 2) (β (s ^ 2))) = antipodeSqAlgEquiv (R := R) (s ^ 2) (β (s ^ 2))
      simp [smul_smul, sq]
    · change antipode (s ^ 2) (antipode (s ^ 2) (γ (s ^ 2))) = antipodeSqAlgEquiv (R := R) (s ^ 2) (γ (s ^ 2))
      simp [smul_smul, sq]
    · change antipode (s ^ 2) (antipode (s ^ 2) (δ (s ^ 2))) = antipodeSqAlgEquiv (R := R) (s ^ 2) (δ (s ^ 2)); simp
  exact DFunLike.congr_fun this x

theorem aS_injective : Function.Injective (S : A →ₗ[R] A) := fun x y h =>
  (antipodeSqAlgEquiv (R := R) (s ^ 2)).injective (by rw [← aS_aS, ← aS_aS, h])

theorem aS_surjective : Function.Surjective (S : A →ₗ[R] A) := fun x =>
  ⟨S ((antipodeSqAlgEquiv (R := R) (s ^ 2)).symm x), by rw [aS_aS, AlgEquiv.apply_symm_apply]⟩

theorem bS_surjective : Function.Surjective (bS s : A →ₗ[R] A) := by
  refine LinearMap.range_eq_top.1 (top_le_iff.1 fun y _ => ?_)
  obtain ⟨x, rfl⟩ := aS_surjective s y
  refine Submodule.span_induction (p := fun x _ => S x ∈ LinearMap.range (bS s)) ?_ (by simp)
    (fun a b _ _ ha hb => by rw [map_add]; exact add_mem ha hb)
    (fun c a _ ha => by rw [map_smul]; exact Submodule.smul_mem _ _ ha) (mem_span_words (p := s ^ 2) x)
  rintro _ ⟨t, rfl⟩
  change S (tpow (fund (s ^ 2)) _ _ _ : OqSU2 R (s ^ 2)) ∈ _
  rw [aS_eq_sum_bS (isCorep_tpow _)]
  exact Submodule.sum_mem _ fun _ _ => Submodule.sum_mem _ fun _ _ => Submodule.sum_mem _ fun _ _ =>
    Submodule.smul_mem _ _ ⟨_, rfl⟩

/-- **The braided antipode is injective.** With the antipode undone it preserves the span of the words of each
length, a finite module, and it is surjective there. -/
theorem bS_injective : Function.Injective (bS s : A →ₗ[R] A) := by
  let E : A ≃ₗ[R] A := LinearEquiv.ofBijective S ⟨aS_injective s, aS_surjective s⟩
  let f : A →ₗ[R] A := E.symm.toLinearMap ∘ₗ bS s
  let W : ℕ → Submodule R A := fun n => Submodule.span R
    (Set.range fun x : (Fin n → Fin 2) × (Fin n → Fin 2) => (tpow (fund (s ^ 2)) n x.1 x.2 : OqSU2 R (s ^ 2)))
  have hE : ∀ x, E.symm (S x) = x := fun x => E.symm_apply_apply x
  have hle : ∀ n, W n ≤ (W n).map f := fun n => by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨⟨v, w⟩, rfl⟩
    have h := congrArg E.symm (aS_eq_sum_bS (s := s) (isCorep_tpow n) v w)
    rw [hE] at h
    change _ ∈ (W n).map f
    dsimp only
    rw [h]
    simp only [map_sum, map_smul]
    exact Submodule.sum_mem _ fun _ _ => Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ =>
      Submodule.smul_mem _ _ ⟨_, Submodule.subset_span ⟨(i, j), rfl⟩, rfl⟩
  have hge : ∀ n, (W n).map f ≤ W n := fun n => by
    refine Submodule.map_le_iff_le_comap.2 (Submodule.span_le.2 ?_)
    rintro _ ⟨⟨v, w⟩, rfl⟩
    change E.symm (bS s (tpow (fund (s ^ 2)) n v w : OqSU2 R (s ^ 2))) ∈ W n
    rw [bS_corep (isCorep_tpow n)]
    simp only [map_sum, map_smul]
    refine Submodule.sum_mem _ fun x _ => Submodule.sum_mem _ fun y _ => Submodule.sum_mem _ fun _ _ =>
      Submodule.smul_mem _ _ ?_
    have : E.symm (antipode (s ^ 2) (tpow (fund (s ^ 2)) n x y : OqSU2 R (s ^ 2))) =
      (tpow (fund (s ^ 2)) n x y : OqSU2 R (s ^ 2)) := hE _
    rw [this]
    exact Submodule.subset_span ⟨(x, y), rfl⟩
  have hinj : ∀ t : Finset ℕ, ∀ x ∈ t.sup W, f x = 0 → x = 0 := fun t x hx h0 => by
    have hfin : Module.Finite R (t.sup W : Submodule R A) := by
      rw [Module.Finite.iff_fg]
      exact Submodule.fg_finset_sup _ _ fun n _ => Submodule.fg_span (Set.finite_range _)
    have hmap : (t.sup W).map f = t.sup W := by
      rw [Finset.sup_eq_iSup, Submodule.map_iSup]
      refine iSup_congr fun n => ?_
      rw [Submodule.map_iSup]
      exact iSup_congr fun _ => le_antisymm (hge n) (hle n)
    let g : (t.sup W : Submodule R A) →ₗ[R] (t.sup W : Submodule R A) :=
      f.restrict fun y hy => hmap ▸ Submodule.mem_map_of_mem hy
    have hg : Function.Surjective g := fun y => by
      obtain ⟨z, hz, h⟩ := (hmap.symm ▸ y.2 : (y : A) ∈ (t.sup W).map f)
      exact ⟨⟨z, hz⟩, Subtype.ext h⟩
    have := OrzechProperty.injective_of_surjective_endomorphism g hg
    exact congrArg Subtype.val (this (a₁ := ⟨x, hx⟩) (a₂ := 0) (Subtype.ext (by simpa [g] using h0)))
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  have hx' : x ∈ ⨆ n, W n := by
    have := mem_span_words (p := s ^ 2) x
    refine (Submodule.span_le.2 ?_ : Submodule.span R (Set.range (word (s ^ 2 : Rˣ))) ≤ ⨆ n, W n) this
    rintro _ ⟨⟨n, v, w⟩, rfl⟩
    exact Submodule.mem_iSup_of_mem n (Submodule.subset_span ⟨(v, w), rfl⟩)
  obtain ⟨t, ht⟩ := Submodule.mem_iSup_iff_exists_finset.1 hx'
  refine hinj t x (by rwa [Finset.sup_eq_iSup]) ?_
  change E.symm (bS s x) = 0
  rw [hx, map_zero]

/-! ### The right coaction is universal -/

/-- `O_q(SU(2))` with its coproduct, as a comodule. -/
noncomputable def regObj : Cat s := ⟨A, {
  ρ := Coalgebra.comul
  coassoc := Coalgebra.coassoc_apply
  rid_counit := fun a => by
    have := Coalgebra.lTensor_counit_comul (R := R) a
    change TensorProduct.rid R A (LinearMap.lTensor A Coalgebra.counit (Coalgebra.comul (R := R) a)) = a
    rw [this]; simp }⟩

variable {s}

theorem assoc_symm_comul {V : Type*} [AddCommGroup V] [Module R V] (t : V ⊗[R] A) :
    TensorProduct.assoc R (V ⊗[R] A) A A (TensorProduct.map ((TensorProduct.assoc R V A A).symm.toLinearMap ∘ₗ
      TensorProduct.map .id Coalgebra.comul) .id ((TensorProduct.assoc R V A A).symm
        (TensorProduct.map .id Coalgebra.comul t))) = TensorProduct.map .id Coalgebra.comul
          ((TensorProduct.assoc R V A A).symm (TensorProduct.map .id Coalgebra.comul t)) := by
  induction t with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v a =>
    have h : ∀ x : A ⊗[R] A, TensorProduct.assoc R (V ⊗[R] A) A A (TensorProduct.map
        ((TensorProduct.assoc R V A A).symm.toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul) .id
        ((TensorProduct.assoc R V A A).symm (v ⊗ₜ x))) = (TensorProduct.assoc R V A (A ⊗[R] A)).symm
          (v ⊗ₜ TensorProduct.assoc R A A A (TensorProduct.map Coalgebra.comul .id x)) := fun x => by
      induction x with
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul x y =>
        simp only [TensorProduct.assoc_symm_tmul, TensorProduct.map_tmul, LinearMap.comp_apply, LinearMap.id_apply,
          LinearEquiv.coe_coe]
        generalize Coalgebra.comul (R := R) x = z
        induction z with
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, TensorProduct.add_tmul, ha, hb]
        | tmul => rfl
    have h' : ∀ x : A ⊗[R] A, TensorProduct.map .id Coalgebra.comul ((TensorProduct.assoc R V A A).symm (v ⊗ₜ x)) =
        (TensorProduct.assoc R V A (A ⊗[R] A)).symm (v ⊗ₜ TensorProduct.map .id Coalgebra.comul x) := fun x => by
      induction x with
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul => rfl
    rw [TensorProduct.map_tmul, LinearMap.id_apply, h, h']
    exact congrArg (fun x => (TensorProduct.assoc R V A (A ⊗[R] A)).symm (v ⊗ₜ x)) (Coalgebra.coassoc_apply a)

/-- `X ⊗ O_q(SU(2))`, with the coaction on the second factor only. -/
noncomputable def freeObj (X : Cat s) : Cat s := ⟨X.carrier ⊗[R] A, {
  ρ := (TensorProduct.assoc R X.carrier A A).symm.toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul
  coassoc := assoc_symm_comul
  rid_counit := LinearMap.congr_fun (f := (TensorProduct.rid R _).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit ∘ₗ
      (TensorProduct.assoc R X.carrier A A).symm.toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul) (g := .id)
    (TensorProduct.ext' fun v a => by
      have h : ∀ x : A ⊗[R] A, TensorProduct.rid R _ (TensorProduct.map .id (Coalgebra.counit (R := R))
          ((TensorProduct.assoc R X.carrier A A).symm (v ⊗ₜ x))) =
            v ⊗ₜ TensorProduct.rid R _ (TensorProduct.map .id (Coalgebra.counit (R := R)) x) := fun x => by
        induction x with
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul x y => simp
      exact (h _).trans (congrArg (v ⊗ₜ[R] ·) ((regObj s).coaction.rid_counit a))) }⟩

/-- `a ↦ x ⊗ a`. -/
noncomputable def freeIn (X : Cat s) (x : X.carrier) : regObj s ⟶ freeObj X :=
  Comod.homMk (TensorProduct.mk R X.carrier A x) (LinearMap.ext fun a : SU2 s => by
    change (TensorProduct.assoc R X.carrier A A).symm (x ⊗ₜ Coalgebra.comul (R := R) a) =
      TensorProduct.map (TensorProduct.mk R X.carrier A x) .id (Coalgebra.comul (R := R) a)
    generalize Coalgebra.comul (R := R) a = z
    induction z with
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul => rfl)

/-- The coaction, as a map `X ⟶ X ⊗ O_q(SU(2))`. -/
noncomputable def freeCo (X : Cat s) : X ⟶ freeObj X :=
  Comod.homMk X.coaction.ρ (LinearMap.ext fun x => by
    change (TensorProduct.assoc R X.carrier A A).symm (TensorProduct.map .id Coalgebra.comul (X.coaction.ρ x)) =
      TensorProduct.map X.coaction.ρ .id (X.coaction.ρ x)
    rw [← X.coaction.coassoc, LinearEquiv.symm_apply_apply])

section Family

variable {B D : Cat s} (φ : ∀ X : Cat s, X ⊗ B ⟶ X ⊗ D)

/-- The map of a natural family: `a ⊗ b ↦ (ε ⊗ 1) φ(a ⊗ b)`. -/
noncomputable def famL : A ⊗[R] B.carrier →ₗ[R] D.carrier :=
  (TensorProduct.lid R D.carrier).toLinearMap ∘ₗ
    TensorProduct.map (Coalgebra.counit : SU2 s →ₗ[R] R) .id ∘ₗ (φ (regObj s)).lin

/-- A natural family is determined by its value on `O_q(SU(2))`. -/
theorem fam_eq (hφ : ∀ {X Y : Cat s} (f : X ⟶ Y), f ▷ B ≫ φ Y = φ X ≫ f ▷ D) (X : Cat s) (x : X.carrier)
    (b : B.carrier) : (φ X).lin (x ⊗ₜ b) = TensorProduct.map .id (famL φ)
      (TensorProduct.assoc R X.carrier A B.carrier (X.coaction.ρ x ⊗ₜ b)) := by
  let e : (X.carrier ⊗[R] A) ⊗[R] D.carrier →ₗ[R] X.carrier ⊗[R] D.carrier :=
    TensorProduct.map ((TensorProduct.rid R X.carrier).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit) .id
  have h1 : ∀ (y : X.carrier) (a : A), (φ (freeObj X)).lin ((y ⊗ₜ[R] a) ⊗ₜ b) =
      TensorProduct.map (TensorProduct.mk R X.carrier A y) .id ((φ (regObj s)).lin (a ⊗ₜ b)) := fun y a =>
    congrArg (fun f => Comod.Hom.lin f (a ⊗ₜ[R] b)) (hφ (freeIn X y))
  have h2 : ∀ (y : X.carrier) (z : A ⊗[R] D.carrier), e (TensorProduct.map (TensorProduct.mk R X.carrier A y) .id z) =
      y ⊗ₜ TensorProduct.lid R D.carrier (TensorProduct.map (Coalgebra.counit (R := R)) .id z) := fun y z => by
    induction z with
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul a d => simp [e, TensorProduct.smul_tmul]
  have h3 : ∀ t : X.carrier ⊗[R] A, e ((φ (freeObj X)).lin (t ⊗ₜ b)) =
      TensorProduct.map .id (famL φ) (TensorProduct.assoc R X.carrier A B.carrier (t ⊗ₜ b)) := fun t => by
    induction t with
    | add u v hu hv => rw [TensorProduct.add_tmul, map_add, map_add, map_add, map_add, hu, hv]
    | tmul y a => rw [h1, h2, TensorProduct.assoc_tmul, TensorProduct.map_tmul]; rfl
  have h4 : (φ (freeObj X)).lin (X.coaction.ρ x ⊗ₜ b) = TensorProduct.map X.coaction.ρ .id ((φ X).lin (x ⊗ₜ b)) :=
    congrArg (fun f => Comod.Hom.lin f (x ⊗ₜ[R] b)) (hφ (freeCo X))
  have h5 : ∀ z : X.carrier ⊗[R] D.carrier, e (TensorProduct.map X.coaction.ρ .id z) = z := fun z => by
    induction z with
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | tmul y d => exact congrArg (· ⊗ₜ[R] d) (X.coaction.rid_counit y)
  rw [← h3, h4]
  exact (h5 _).symm

/-- `(a ⊗ d) ⊗ h ↦ d ⊗ S(c) h`-type contraction: `(a ⊗ d) ⊗ h ↦ d ⊗ S(a) h`. -/
noncomputable def contr (V : Type u) [AddCommGroup V] [Module R V] : (A ⊗[R] V) ⊗[R] A →ₗ[R] V ⊗[R] A :=
  TensorProduct.map .id (LinearMap.mul' R A ∘ₗ TensorProduct.map S .id) ∘ₗ
    (TensorProduct.assoc R V A A).toLinearMap ∘ₗ TensorProduct.map (TensorProduct.comm R A V).toLinearMap .id

/-- The coaction of a tensor product. -/
noncomputable def tco {V W : Type u} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (ρ : V →ₗ[R] V ⊗[R] A) (ρ' : W →ₗ[R] W ⊗[R] A) : V ⊗[R] W →ₗ[R] (V ⊗[R] W) ⊗[R] A :=
  TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ (TensorProduct.tensorTensorTensorComm R V A W A).toLinearMap ∘ₗ
    TensorProduct.map ρ ρ'

theorem tco_tmul {V W : Type u} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (ρ : V →ₗ[R] V ⊗[R] A) (ρ' : W →ₗ[R] W ⊗[R] A) (v : V) (w : W) {κ : Type*} [Fintype κ] (f : κ → V)
    (g : κ → SU2 s) (h : ρ v = ∑ k, f k ⊗ₜ g k) :
    tco ρ ρ' (v ⊗ₜ w) = ∑ k, TensorProduct.map (TensorProduct.mk R V W (f k)) (LinearMap.mulLeft R (g k)) (ρ' w) := by
  change TensorProduct.map .id (LinearMap.mul' R A) (TensorProduct.tensorTensorTensorComm R V A W A (ρ v ⊗ₜ ρ' w)) = _
  rw [h, TensorProduct.sum_tmul, map_sum, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  generalize ρ' w = z
  induction z with
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
  | tmul => rfl

theorem contr_map {V : Type u} [AddCommGroup V] [Module R V] (a c : SU2 s) (z : V ⊗[R] A) :
    contr V (TensorProduct.map (TensorProduct.mk R A V a) (LinearMap.mulLeft R c) z) =
      TensorProduct.map .id (LinearMap.mulLeft R (S a * c)) z := by
  induction z with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v h => simp [contr]

variable {φ}

theorem famL_colinear (hφ : ∀ {X Y : Cat s} (f : X ⟶ Y), f ▷ B ≫ φ Y = φ X ≫ f ▷ D) (a : SU2 s) (b : B.carrier) :
    D.coaction.ρ (famL φ (a ⊗ₜ b)) = TensorProduct.map (famL φ) .id (tco (adL s) B.coaction.ρ (a ⊗ₜ b)) := by
  refine LinearMap.congr_fun (f := D.coaction.ρ ∘ₗ famL φ ∘ₗ (TensorProduct.mk R A B.carrier).flip b)
    (g := TensorProduct.map (famL φ) .id ∘ₗ tco (adL s) B.coaction.ρ ∘ₗ (TensorProduct.mk R A B.carrier).flip b)
    (ext_corep' fun n C hC i j => ?_) a
  change D.coaction.ρ (famL φ (C i j ⊗ₜ b)) = TensorProduct.map (famL φ) .id (tco (adL s) B.coaction.ρ (C i j ⊗ₜ b))
  have h1 : ∀ (k l) (x : B.carrier), (φ (regObj s)).lin (C k l ⊗ₜ x) = ∑ m, C k m ⊗ₜ[R] famL φ (C m l ⊗ₜ x) :=
    fun k l x => by
      refine (fam_eq φ hφ (regObj s) (C k l) x).trans ?_
      change TensorProduct.map .id (famL φ) (TensorProduct.assoc R A A B.carrier
        (Coalgebra.comul (R := R) (C k l) ⊗ₜ x)) = _
      rw [comul_corep hC, TensorProduct.sum_tmul, map_sum, map_sum]; rfl
  have h2 : tco Coalgebra.comul D.coaction.ρ ((φ (regObj s)).lin (C i j ⊗ₜ b)) =
      TensorProduct.map (φ (regObj s)).lin .id (tco Coalgebra.comul B.coaction.ρ (C i j ⊗ₜ b)) :=
    LinearMap.congr_fun (Comod.hom_comm (φ (regObj s))) (C i j ⊗ₜ[R] b)
  have h3 := congrArg (contr D.carrier) h2
  rw [h1, map_sum, map_sum] at h3
  simp only [tco_tmul _ _ _ _ _ _ (comul_corep hC _ _), map_sum, contr_map] at h3
  have h4 : ∀ (k m) (z : B.carrier ⊗[R] A), contr D.carrier (TensorProduct.map (φ (regObj s)).lin .id
      (TensorProduct.map (TensorProduct.mk R A B.carrier (C i k)) (LinearMap.mulLeft R m) z)) =
      ∑ l, TensorProduct.map (famL φ) .id (TensorProduct.map (TensorProduct.mk R A B.carrier (C l k))
        (LinearMap.mulLeft R (S (C i l) * m)) z) := fun k m z => by
    induction z with
    | add a b ha hb => simp only [map_add, ha, hb, Finset.sum_add_distrib]
    | tmul x h =>
      change contr D.carrier ((φ (regObj s)).lin (C i k ⊗ₜ x) ⊗ₜ (m * h)) = _
      rw [h1, TensorProduct.sum_tmul, map_sum]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp [contr]
  have h5 : adL s (C i j) = ∑ p : (Fin n → Fin 2) × (Fin n → Fin 2),
      C p.1 p.2 ⊗ₜ[R] (S (C i p.1) * C p.2 j : SU2 s) := by
    rw [adL_corep hC, Fintype.sum_prod_type]
  rw [tco_tmul _ _ _ _ _ _ h5, map_sum, Fintype.sum_prod_type, Finset.sum_comm]
  refine Eq.trans ?_ (h3.trans (Finset.sum_congr rfl fun k _ => h4 _ _ _))
  have h6 : ∀ (m) (z : D.carrier ⊗[R] A), ∑ k, TensorProduct.map .id (LinearMap.mulLeft R (S (C i k) * C k m)) z =
      if i = m then z else 0 := fun m z => by
    induction z with
    | add a b ha hb => simp only [map_add, Finset.sum_add_distrib, ha, hb]; split_ifs <;> simp
    | tmul x h =>
      simp only [TensorProduct.map_tmul, LinearMap.id_apply, LinearMap.mulLeft_apply]
      rw [← TensorProduct.tmul_sum, ← Finset.sum_mul, antipode_mul_corep hC]
      split_ifs <;> simp
  simp only [h6, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

end Family

theorem right_lin {B D : Cat s} (k : aObj s ⊗ B ⟶ D) (X : Cat s) (x : X.carrier) (b : B.carrier) :
    (rightCoaction s X ▷ B ≫ (α_ X (aObj s) B).hom ≫ X ◁ k).lin (x ⊗ₜ[R] b) =
      TensorProduct.map (LinearMap.id : X.carrier →ₗ[R] X.carrier) k.lin
        (TensorProduct.assoc R X.carrier A B.carrier (X.coaction.ρ x ⊗ₜ[R] b)) :=
  congrArg (TensorProduct.map (LinearMap.id : X.carrier →ₗ[R] X.carrier) k.lin)
    (assoc_lin s X (aObj s) B (X.coaction.ρ x ⊗ₜ[R] b))

/-- A map through which the family factors on `O_q(SU(2))` is `famL`. -/
theorem famL_unique {B D : Cat s} {φ : ∀ X : Cat s, X ⊗ B ⟶ X ⊗ D} (k : aObj s ⊗ B ⟶ D)
    (hk : rightCoaction s (regObj s) ▷ B ≫ (α_ (regObj s) (aObj s) B).hom ≫ regObj s ◁ k = φ (regObj s))
    (a : SU2 s) (b : B.carrier) : k.lin (a ⊗ₜ[R] b) = famL φ (a ⊗ₜ[R] b) := by
  have h := right_lin k (regObj s) a b
  rw [hk] at h
  change k.lin (a ⊗ₜ[R] b) = TensorProduct.lid R D.carrier (TensorProduct.map (Coalgebra.counit : SU2 s →ₗ[R] R) .id
    ((φ (regObj s)).lin (a ⊗ₜ[R] b)))
  have h1 : ∀ t : A ⊗[R] A, TensorProduct.lid R D.carrier (TensorProduct.map (Coalgebra.counit : SU2 s →ₗ[R] R) .id
      (TensorProduct.map .id k.lin (TensorProduct.assoc R A A B.carrier (t ⊗ₜ[R] b)))) =
        k.lin (TensorProduct.lid R A (TensorProduct.map (Coalgebra.counit : SU2 s →ₗ[R] R) .id t) ⊗ₜ[R] b) := fun t => by
    induction t with
    | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
    | tmul x y =>
      change Coalgebra.counit (R := R) x • k.lin (y ⊗ₜ[R] b) = k.lin ((Coalgebra.counit (R := R) x • y) ⊗ₜ[R] b)
      rw [← map_smul, TensorProduct.smul_tmul']
  have h2 : TensorProduct.lid R A (TensorProduct.map (Coalgebra.counit : SU2 s →ₗ[R] R) .id
      (Coalgebra.comul (R := R) a)) = a := by
    change TensorProduct.lid R A (LinearMap.rTensor A Coalgebra.counit (Coalgebra.comul (R := R) a)) = a
    rw [Coalgebra.rTensor_counit_comul]; simp
  have h3 := h1 (Coalgebra.comul (R := R) a)
  rw [h2] at h3
  rw [h]
  exact h3.symm

/-- **The right coaction of the comodules of `O_q(SU(2))` is universal.** -/
theorem rightUniversal (s : Rˣ) : MathlibExt.UniversalFrame.RightUniversal (rightCoaction s) := by
  intro B D φ hφ
  let g : aObj s ⊗ B ⟶ D := Comod.homMk (famL φ) (TensorProduct.ext' fun a b => famL_colinear hφ a b)
  refine ⟨g, fun X => Comod.Hom.ext (TensorProduct.ext' fun x b => ?_), fun g' hg' =>
    Comod.Hom.ext (TensorProduct.ext' fun a b => ?_)⟩
  · exact (right_lin g X x b).trans (fam_eq φ hφ X x b).symm
  · exact famL_unique g' (hg' (regObj s)) a b

/-- The braided antipode, as an automorphism of `A`. -/
noncomputable def antIso (s : Rˣ) : aObj s ≅ aObj s :=
  Comod.isoMk (LinearEquiv.ofBijective (bS s) ⟨bS_injective s, bS_surjective s⟩) (antC s).covariant

/-- The frame of the comodules of `O_q(SU(2))`. -/
noncomputable def frameU (s : Rˣ) : MathlibExt.UniversalFrame.Frame (aObj s) where
  app := (frame s).app
  nat f := (frame s).naturality f

/-- **The frame of the comodules of `O_q(SU(2))` is universal**: `O_q(SU(2))` with its adjoint coaction is
determined by the braided category of its comodules. -/
theorem frame_universal (s : Rˣ) : MathlibExt.UniversalFrame.Universal (frameU s) :=
  MathlibExt.UniversalFrame.RightUniversal.flip (rightUniversal s) (antIso s) fun _ => rfl

/-! ### The frame is multiplicative for the braided product -/

/-- Families that are natural in two comodules agree if they agree on `O_q(SU(2)) ⊗ O_q(SU(2))`. -/
theorem two_reg {D : Cat s} (F G : ∀ X Y : Cat s, X ⊗ Y ⟶ (X ⊗ Y) ⊗ D)
    (hF : ∀ {X X' Y Y' : Cat s} (f : X ⟶ X') (g : Y ⟶ Y'), (f ⊗ₘ g) ≫ F X' Y' = F X Y ≫ (f ⊗ₘ g) ▷ D)
    (hG : ∀ {X X' Y Y' : Cat s} (f : X ⟶ X') (g : Y ⟶ Y'), (f ⊗ₘ g) ≫ G X' Y' = G X Y ≫ (f ⊗ₘ g) ▷ D)
    (h : F (regObj s) (regObj s) = G (regObj s) (regObj s)) (X Y : Cat s) : F X Y = G X Y := by
  have h1 : F (freeObj X) (freeObj Y) = G (freeObj X) (freeObj Y) := by
    have e : ∀ (m : X.carrier) (a : SU2 s) (n : Y.carrier) (b : SU2 s), (F (freeObj X) (freeObj Y)).lin
        ((m ⊗ₜ[R] a) ⊗ₜ[R] (n ⊗ₜ[R] b)) = (G (freeObj X) (freeObj Y)).lin ((m ⊗ₜ[R] a) ⊗ₜ[R] (n ⊗ₜ[R] b)) :=
      fun m a n b => LinearMap.congr_fun (congrArg Comod.Hom.lin ((hF (freeIn X m) (freeIn Y n)).trans
        ((congrArg (· ≫ _) h).trans (hG (freeIn X m) (freeIn Y n)).symm))) (a ⊗ₜ[R] b)
    exact Comod.Hom.ext (TensorProduct.ext_fourfold' e)
  have h2 : F X Y ≫ (freeCo X ⊗ₘ freeCo Y) ▷ D = G X Y ≫ (freeCo X ⊗ₘ freeCo Y) ▷ D := by
    rw [← hF, ← hG, h1]
  let eX : X.carrier ⊗[R] A →ₗ[R] X.carrier :=
    (TensorProduct.rid R X.carrier).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit
  let eY : Y.carrier ⊗[R] A →ₗ[R] Y.carrier :=
    (TensorProduct.rid R Y.carrier).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit
  have h3 : ∀ z : (X.carrier ⊗[R] Y.carrier) ⊗[R] D.carrier, TensorProduct.map (TensorProduct.map eX eY) .id
      (TensorProduct.map (TensorProduct.map X.coaction.ρ Y.coaction.ρ) .id z) = z := fun z => by
    induction z with
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | tmul w d =>
      refine congrArg (· ⊗ₜ[R] d) ?_
      induction w with
      | add a b ha hb => rw [map_add, map_add, ha, hb]
      | tmul x y => exact congrArg₂ (· ⊗ₜ[R] ·) (X.coaction.rid_counit x) (Y.coaction.rid_counit y)
  refine Comod.Hom.ext (LinearMap.ext fun z => ?_)
  rw [← h3 ((F X Y).lin z), ← h3 ((G X Y).lin z)]
  exact congrArg (TensorProduct.map (TensorProduct.map eX eY) .id) (LinearMap.congr_fun (congrArg Comod.Hom.lin h2) z)

section Coefficients

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem sum_pairs {ι κ M : Type*} [Fintype ι] [Fintype κ] [AddCommMonoid M] (f : ι → κ → ι → κ → M) :
    ∑ c, ∑ m, ∑ p, ∑ n, f c m p n = ∑ p, ∑ n, ∑ c, ∑ m, f c m p n := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
    fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

/-- The ordinary product is the braided product after the crossing of the frame. -/
theorem cross_bmul (hC : Corep C) (hD : Corep D) (a j : ι) (e l : κ) :
    ∑ c, ∑ d, ∑ b, r (S (C a c) * C d j) (D e b) • mulL s (C c d ⊗ₜ D b l) = (C a j * D e l : SU2 s) := by
  have h1 : ∀ p n, ∑ c, ∑ m, r (S (C a c)) (D e m) * r (C c p) (D m n) = if a = p ∧ e = n then 1 else 0 := by
    intro p n
    refine Eq.trans ?_ (r_ite_left hD (a = p) e n)
    rw [← antipode_mul_corep hC, map_sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun c _ => (r_mul_left hD _ _ _ _).symm
  calc _ = ∑ c, ∑ m, r (S (C a c)) (D e m) • ∑ d, ∑ b, r (C d j) (D m b) • mulL s (C c d ⊗ₜ D b l) := by
        have h2 : ∀ c d b, r (S (C a c) * C d j) (D e b) = ∑ m, r (S (C a c)) (D e m) * r (C d j) (D m b) :=
          fun c d b => r_mul_left hD _ _ _ _
        simp only [h2, Finset.sum_smul, Finset.smul_sum, smul_smul]
        exact Finset.sum_congr rfl fun c _ => (Finset.sum_congr rfl fun d _ => Finset.sum_comm).trans Finset.sum_comm
    _ = ∑ c, ∑ m, r (S (C a c)) (D e m) • ∑ p, ∑ n, r (C c p) (D m n) • (C p j * D n l : SU2 s) :=
        Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun m _ => congrArg _ (bmul_corep hC hD c j m l)
    _ = ∑ p, ∑ n, (∑ c, ∑ m, r (S (C a c)) (D e m) * r (C c p) (D m n)) • (C p j * D n l : SU2 s) := by
        simp only [Finset.smul_sum, smul_smul, Finset.sum_smul]
        exact sum_pairs _
    _ = _ := by simp [h1, ite_and, ite_smul]

end Coefficients

/-- The middle exchange followed by the braided product. -/
theorem mid_lin {X Y : Cat s} (x : X.carrier) (a : SU2 s) (y : Y.carrier) (b : SU2 s) {κ : Type*} [Fintype κ]
    (y' : κ → Y.carrier) (a' : κ → SU2 s) (h : (β_ (aObj s) Y).hom.lin (a ⊗ₜ[R] y) = ∑ k, y' k ⊗ₜ[R] a' k) :
    (tensorμ X (aObj s) Y (aObj s) ≫ (X ⊗ Y) ◁ MonObj.mul (X := aObj s)).lin ((x ⊗ₜ[R] a) ⊗ₜ[R] (y ⊗ₜ[R] b)) =
      ∑ k, (x ⊗ₜ[R] y' k) ⊗ₜ[R] mulL s (a' k ⊗ₜ[R] b) := by
  have h1 : (α_ X (aObj s) (Y ⊗ aObj s)).hom.lin ((x ⊗ₜ[R] a) ⊗ₜ[R] (y ⊗ₜ[R] b)) =
      x ⊗ₜ[R] (a ⊗ₜ[R] (y ⊗ₜ[R] b)) := assoc_lin s _ _ _ _
  have h2 : (α_ (aObj s) Y (aObj s)).inv.lin (a ⊗ₜ[R] (y ⊗ₜ[R] b)) = (a ⊗ₜ[R] y) ⊗ₜ[R] b := assoc_inv_lin s _ _ _ _
  have h3 : ∀ t : (Y.carrier ⊗[R] A) ⊗[R] A, (α_ Y (aObj s) (aObj s)).hom.lin t =
      TensorProduct.assoc R Y.carrier A A t := assoc_lin s Y (aObj s) (aObj s)
  have h4 : ∀ t : X.carrier ⊗[R] (Y.carrier ⊗[R] (A ⊗[R] A)), (α_ X Y (aObj s ⊗ aObj s)).inv.lin t =
      (TensorProduct.assoc R X.carrier Y.carrier (A ⊗[R] A)).symm t := assoc_inv_lin s X Y (aObj s ⊗ aObj s)
  change TensorProduct.map (.id : X.carrier ⊗[R] Y.carrier →ₗ[R] _) (mulL s) ((α_ X Y (aObj s ⊗ aObj s)).inv.lin
    (TensorProduct.map .id (α_ Y (aObj s) (aObj s)).hom.lin (TensorProduct.map .id
      (TensorProduct.map (β_ (aObj s) Y).hom.lin .id) (TensorProduct.map .id (α_ (aObj s) Y (aObj s)).inv.lin
        ((α_ X (aObj s) (Y ⊗ aObj s)).hom.lin ((x ⊗ₜ[R] a) ⊗ₜ[R] (y ⊗ₜ[R] b))))))) = _
  rw [h1, h4]
  change TensorProduct.map (.id : X.carrier ⊗[R] Y.carrier →ₗ[R] _) (mulL s)
    ((TensorProduct.assoc R X.carrier Y.carrier (A ⊗[R] A)).symm (x ⊗ₜ[R] (α_ Y (aObj s) (aObj s)).hom.lin
      (TensorProduct.map (β_ (aObj s) Y).hom.lin .id ((α_ (aObj s) Y (aObj s)).inv.lin (a ⊗ₜ[R] (y ⊗ₜ[R] b)))))) = _
  rw [h2, h3]
  change TensorProduct.map (.id : X.carrier ⊗[R] Y.carrier →ₗ[R] _) (mulL s)
    ((TensorProduct.assoc R X.carrier Y.carrier (A ⊗[R] A)).symm (x ⊗ₜ[R] (TensorProduct.assoc R Y.carrier A A)
      ((β_ (aObj s) Y).hom.lin (a ⊗ₜ[R] y) ⊗ₜ[R] b))) = _
  rw [h, TensorProduct.sum_tmul, map_sum, TensorProduct.tmul_sum, map_sum, map_sum]
  rfl

theorem braid_reg {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → SU2 s}
    {D : κ → κ → SU2 s} (hC : Corep C) (hD : Corep D) (a j : ι) (k e : κ) :
    (β_ (aObj s) (regObj s)).hom.lin (C a j ⊗ₜ[R] D k e) =
      ∑ p : (ι × ι) × κ, D k p.2 ⊗ₜ[R] (r (S (C a p.1.1) * C p.1.2 j) (D p.2 e) • C p.1.1 p.1.2) := by
  change TensorProduct.comm R _ _ (TensorProduct.rid R _ (TensorProduct.map .id (TensorProduct.lift (rF s))
    (TensorProduct.tensorTensorTensorComm R _ _ _ _ (adL s (C a j) ⊗ₜ[R] Coalgebra.comul (R := R) (D k e))))) = _
  have h : adL s (C a j) = ∑ p : ι × ι, C p.1 p.2 ⊗ₜ[R] (S (C a p.1) * C p.2 j : SU2 s) := by
    rw [adL_corep hC, Fintype.sum_prod_type]
  rw [h, comul_corep hD]
  refine (braid_sum_sum (rF s) _ _ _ _).trans ?_
  simp only [TensorProduct.tmul_smul, Fintype.sum_prod_type]

/-- **The right coaction is multiplicative for the braided product.** -/
theorem rightCoaction_tensor (X Y : Cat s) : rightCoaction s (X ⊗ Y) =
    (rightCoaction s X ⊗ₘ rightCoaction s Y) ≫ tensorμ X (aObj s) Y (aObj s) ≫
      (X ⊗ Y) ◁ MonObj.mul (X := aObj s) := by
  refine two_reg (D := aObj s) (fun X Y => rightCoaction s (X ⊗ Y)) (fun X Y => (rightCoaction s X ⊗ₘ
    rightCoaction s Y) ≫ tensorμ X (aObj s) Y (aObj s) ≫ (X ⊗ Y) ◁ MonObj.mul (X := aObj s))
    (fun f g => rightCoaction_naturality s _) (fun {X X' Y Y'} f g => ?_) ?_ X Y
  · have h := tensorμ_natural f (𝟙 (aObj s)) g (𝟙 (aObj s))
    rw [id_tensorHom_id, tensorHom_id, tensorHom_id, tensorHom_id] at h
    simp only [Category.assoc]
    rw [whisker_exchange, ← reassoc_of% h, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc,
      rightCoaction_naturality, rightCoaction_naturality]
  · refine Comod.Hom.ext (TensorProduct.ext' fun x y => ?_)
    refine LinearMap.congr_fun (f := (rightCoaction s (regObj s ⊗ regObj s)).lin ∘ₗ (TensorProduct.mk R A A).flip y)
      (g := ((rightCoaction s (regObj s) ⊗ₘ rightCoaction s (regObj s)) ≫ tensorμ (regObj s) (aObj s) (regObj s)
        (aObj s) ≫ (regObj s ⊗ regObj s) ◁ MonObj.mul (X := aObj s)).lin ∘ₗ (TensorProduct.mk R A A).flip y)
      (ext_corep' fun n C hC i j => ?_) x
    refine LinearMap.congr_fun (f := (rightCoaction s (regObj s ⊗ regObj s)).lin ∘ₗ TensorProduct.mk R A A (C i j))
      (g := ((rightCoaction s (regObj s) ⊗ₘ rightCoaction s (regObj s)) ≫ tensorμ (regObj s) (aObj s) (regObj s)
        (aObj s) ≫ (regObj s ⊗ regObj s) ◁ MonObj.mul (X := aObj s)).lin ∘ₗ TensorProduct.mk R A A (C i j))
      (ext_corep' fun m D hD k l => ?_) y
    have hL : (rightCoaction s (regObj s ⊗ regObj s)).lin (C i j ⊗ₜ[R] D k l) =
        ∑ a, ∑ b, (C i a ⊗ₜ[R] D k b) ⊗ₜ[R] (C a j * D b l : SU2 s) := by
      change TensorProduct.map .id (LinearMap.mul' R A) (TensorProduct.tensorTensorTensorComm R A A A A
        (Coalgebra.comul (R := R) (C i j) ⊗ₜ[R] Coalgebra.comul (R := R) (D k l))) = _
      rw [comul_corep hC, comul_corep hD, TensorProduct.sum_tmul, map_sum, map_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [TensorProduct.tmul_sum, map_sum, map_sum]; rfl
    refine hL.trans ?_
    let Δ' : SU2 s →ₗ[R] SU2 s ⊗[R] SU2 s := Coalgebra.comul
    have hC' : Δ' (C i j) = _ := comul_corep hC i j
    have hD' : Δ' (D k l) = _ := comul_corep hD k l
    change _ = (tensorμ (regObj s) (aObj s) (regObj s) (aObj s) ≫ (regObj s ⊗ regObj s) ◁
      MonObj.mul (X := aObj s)).lin (Δ' (C i j) ⊗ₜ[R] Δ' (D k l))
    rw [hC', hD', TensorProduct.sum_tmul, map_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [TensorProduct.tmul_sum, map_sum]
    have hR : ∀ e, (tensorμ (regObj s) (aObj s) (regObj s) (aObj s) ≫ (regObj s ⊗ regObj s) ◁
        MonObj.mul (X := aObj s)).lin ((C i a ⊗ₜ[R] C a j) ⊗ₜ[R] (D k e ⊗ₜ[R] D e l)) = ∑ b, ∑ c, ∑ d,
          (C i a ⊗ₜ[R] D k b) ⊗ₜ[R] (r (S (C a c) * C d j) (D b e) • mulL s (C c d ⊗ₜ[R] D e l)) := fun e => by
      refine (mid_lin (X := regObj s) (Y := regObj s) _ _ _ _ _ _ (braid_reg hC hD a j k e)).trans ?_
      rw [Fintype.sum_prod_type, Finset.sum_comm]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
      rw [← TensorProduct.smul_tmul', map_smul]
    refine Eq.trans ?_ (Finset.sum_congr rfl fun e _ => (hR e).symm)
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp only [← TensorProduct.tmul_sum]
    rw [← cross_bmul hC hD a j b l]
    refine Eq.trans ?_ (TensorProduct.tmul_sum _ _ _)
    exact congrArg ((C i a ⊗ₜ[R] D k b) ⊗ₜ[R] ·)
      ((Finset.sum_congr rfl fun c _ => Finset.sum_comm).trans Finset.sum_comm)

/-- **The frame is multiplicative**: the braided product of `O_q(SU(2))` is the product its frame determines. -/
theorem frame_tensor (X Y : Cat s) : (frameU s).app (X ⊗ Y) = ((frameU s).app X ⊗ₘ (frameU s).app Y) ≫
    tensorμ (aObj s) X (aObj s) Y ≫ MonObj.mul (X := aObj s) ▷ (X ⊗ Y) :=
  MathlibExt.UniversalFrame.flip_tensor (δ := frameU s) (ρ := rightCoaction s) (fun _ => rfl) rightCoaction_tensor X Y

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
