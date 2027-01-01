import MathlibExt.DualQuasiBialgebra.BraidedHopfObject
import MathlibExt.UniversalFrame
import Mathlib.RingTheory.OrzechProperty

/-!
# The frame of the comodules is universal

Let `H` be a Hopf algebra over a commutative ring with a crossing, and `A` the braided Hopf algebra on `H` with the adjoint
coaction.

* `injective_of_corep`: a linear map that carries the span of the coefficients of every corepresentation onto itself is
  injective. Each of these spans is finite, and a surjective endomorphism of a finite module is injective.
* `antipode_bijective`, `bS_bijective`: so the antipode and the braided antipode are bijective.
* `rightUniversal`: every natural family `X ⊗ B ⟶ X ⊗ D` factors through the coaction `X ⟶ X ⊗ A` by exactly one map
  `A ⊗ B ⟶ D`. It is found on `H` itself with its coproduct as coaction; no coend, completion or integral is used.
* `frame_universal`: the frame `X ⟶ A ⊗ X` is universal.
* `frame_comul`, `frame_counit`, `frame_tensor`: the frame is a coaction, and is multiplicative for the braided product.

The proofs are those of `CompactQuantumMetrics.OqSU2UniversalFrame` for degree two.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct DualQuasiBialgebra DualQuasiBialgebra.CharacterBalancing CategoryTheory MonoidalCategory

namespace HopfTransmutation

universe u
variable {R H : Type u} [CommRing R] [Ring H] [HopfAlgebra R H] (s : Crossing R H)

local notation "r" => Crossing.r s
local notation "S" => HopfAlgebra.antipode R (A := H)
local notation "adH" => ad (R := R) (H := H)

/-! ### The braided antipode is bijective -/

section Finite

variable {s : Crossing R H}

/-- The span of the coefficients of an array. -/
def coeffs {ι : Type*} (C : ι → ι → H) : Submodule R H := Submodule.span R (Set.range fun p : ι × ι => C p.1 p.2)

theorem mem_coeffs {ι : Type*} (C : ι → ι → H) (i j : ι) : C i j ∈ coeffs (R := R) C :=
  Submodule.subset_span ⟨(i, j), rfl⟩

/-- A linear map that carries the span of the coefficients of every corepresentation onto itself is surjective. -/
theorem surjective_of_corep (hH : CoefficientsSpan R H) (f : H →ₗ[R] H)
    (h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j, C i j ∈ (coeffs (R := R) C).map f) :
    Function.Surjective f := by
  refine LinearMap.range_eq_top.1 (top_le_iff.1 fun x _ => ?_)
  refine (Submodule.span_le.2 ?_ : Submodule.span R _ ≤ LinearMap.range f) (hH x)
  rintro _ ⟨n, C, hC, i, j, rfl⟩
  obtain ⟨y, _, hy⟩ := h n C hC i j
  exact ⟨y, hy⟩

/-- A linear map that carries the span of the coefficients of every corepresentation onto itself is injective. -/
theorem injective_of_corep (hH : CoefficientsSpan R H) (f : H →ₗ[R] H)
    (h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j, C i j ∈ (coeffs (R := R) C).map f)
    (h' : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j, f (C i j) ∈ coeffs (R := R) C) :
    Function.Injective f := by
  let J := Σ n : ℕ, {C : Fin n → Fin n → H // Corep (R := R) C}
  let W : J → Submodule R H := fun c => coeffs (R := R) c.2.1
  have hmap : ∀ c, (W c).map f = W c := fun c => le_antisymm
    (Submodule.map_le_iff_le_comap.2 (Submodule.span_le.2 (by rintro _ ⟨p, rfl⟩; exact h' _ _ c.2.2 p.1 p.2)))
    (Submodule.span_le.2 (by rintro _ ⟨p, rfl⟩; exact h _ _ c.2.2 p.1 p.2))
  refine (injective_iff_map_eq_zero _).2 fun x h0 => ?_
  have hx : x ∈ ⨆ c, W c := by
    refine (Submodule.span_le.2 ?_ : Submodule.span R _ ≤ ⨆ c, W c) (hH x)
    rintro _ ⟨n, C, hC, i, j, rfl⟩
    exact Submodule.mem_iSup_of_mem (⟨n, C, hC⟩ : J) (mem_coeffs C i j)
  obtain ⟨t, ht⟩ := Submodule.mem_iSup_iff_exists_finset.1 hx
  have hfin : Module.Finite R (⨆ c ∈ t, W c : Submodule R H) := by
    rw [Module.Finite.iff_fg]
    exact Submodule.fg_biSup t _ fun c _ => Submodule.fg_span (Set.finite_range _)
  have hm : (⨆ c ∈ t, W c).map f = ⨆ c ∈ t, W c := by simp only [Submodule.map_iSup, hmap]
  let g : (⨆ c ∈ t, W c : Submodule R H) →ₗ[R] (⨆ c ∈ t, W c : Submodule R H) :=
    f.restrict fun y hy => hm ▸ Submodule.mem_map_of_mem hy
  have hg : Function.Surjective g := fun y => by
    obtain ⟨z, hz, h⟩ := (hm.symm ▸ y.2 : (y : H) ∈ (⨆ c ∈ t, W c).map f)
    exact ⟨⟨z, hz⟩, Subtype.ext h⟩
  have := OrzechProperty.injective_of_surjective_endomorphism g hg
  exact congrArg Subtype.val (this (a₁ := ⟨x, ht⟩) (a₂ := 0) (Subtype.ext (by simpa [g] using h0)))

end Finite

section Coefficients

variable {s} {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H}

theorem ups_mul_ups' (hC : Corep (R := R) C) (i j : ι) : ∑ z, ups s.u C i z * ups' s.u C z j = if i = j then 1 else 0 := by
  let f : (ι → ι → R) → (ι → R) →ₗ[R] (ι → R) := fun M =>
    LinearMap.pi fun i => ∑ j, M i j • (LinearMap.proj j : (ι → R) →ₗ[R] R)
  have hf : ∀ (M : ι → ι → R) v i, f M v i = ∑ j, M i j * v j := fun M v i => by simp [f]
  have hs : ∀ (M N : ι → ι → R) i j, f M (f N (Pi.single j 1)) i = ∑ z, M i z * N z j := fun M N i j => by
    simp [hf, Pi.single_apply]
  have h : f (ups' s.u C) ∘ₗ f (ups s.u C) = .id := LinearMap.pi_ext' fun j => LinearMap.ext_ring <| funext fun i => by
    change f (ups' s.u C) (f (ups s.u C) (Pi.single j 1)) i = (Pi.single j 1 : ι → R) i
    rw [hs, ups'_mul_ups (s := s) hC, Pi.single_apply]
  have h1 := LinearMap.congr_fun ((LinearMap.comp_eq_id_comm R (ι → R)).1 h) (Pi.single j 1)
  rw [← hs]
  exact (congrFun h1 i).trans (Pi.single_apply _ _ _)

/-- The braided antipode, inverted on matrix coefficients. -/
theorem aS_eq_sum_bS (hC : Corep (R := R) C) (p q : ι) : S (C p q) =
    ∑ l, ∑ i, ∑ j, (ups' s.u C l q * r (S (S (C p i))) (C j l)) • bS s (C i j) := by
  have h1 : ∀ l, ∑ i, ∑ j, r (S (S (C p i))) (C j l) • bS s (C i j) = ∑ y, ups s.u C y l • S (C p y) := fun l => by
    have h2 : ∀ i j, bS s (C i j) = ∑ x, ∑ y, ∑ z, ∑ m,
        (r (S (S (C y z))) (C z m) * r (S (C i x)) (C m j)) • S (C x y) := fun i j => by
      refine (bS_corep (s := s) hC i j).trans ?_
      refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => ?_
      rw [← Finset.sum_smul]
      exact congrArg (· • _) (r_mul_left (s := s) hC _ _ z j)
    have h3 : ∀ m x, ∑ i, ∑ j, r (S (S (C p i))) (C j l) * r (S (C i x)) (C m j) = if p = x ∧ m = l then 1 else 0 := by
      intro m x
      have h4 : ∑ i, r (S (C i x) * S (S (C p i))) (C m l) = if p = x ∧ m = l then 1 else 0 := by
        have := congrArg (fun f => r f (C m l)) (antipode_mul_antipode₂ hC p x)
        simp only [map_sum, LinearMap.sum_apply] at this
        exact this.trans (r_ite_left (s := s) hC _ _ _)
      rw [← h4]
      refine Finset.sum_congr rfl fun i _ => ((r_mul_left (s := s) hC _ _ m l).trans ?_).symm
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
  calc S (C p q) = ∑ y, (∑ l, ups s.u C y l * ups' s.u C l q) • S (C p y) := by simp [ups_mul_ups' (s := s) hC]
    _ = ∑ l, ups' s.u C l q • ∑ y, ups s.u C y l • S (C p y) := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => congrArg (· • _) (mul_comm _ _)
    _ = _ := by simp only [← h1, Finset.smul_sum, smul_smul]

/-- `S²(C_kc) = Σ υ(C_ki) υ'(C_xc) C_ix`. -/
theorem antipode_sq_corep (hC : Corep (R := R) C) (k c : ι) :
    S (S (C k c)) = ∑ i, ∑ x, (ups s.u C k i * ups' s.u C x c) • C i x := by
  calc S (S (C k c)) = ∑ j, (∑ i, ups s.u C k i * ups' s.u C i j) • S (S (C j c)) := by
        simp [ups_mul_ups' (s := s) hC]
    _ = ∑ i, ups s.u C k i • ∑ j, ups' s.u C i j • S (S (C j c)) := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]; exact Finset.sum_comm
    _ = _ := by simp only [← ups'_comm (s := s) hC, Finset.smul_sum, smul_smul]

/-- `C_iy = Σ υ(C_cy) υ'(C_ij) S²(C_jc)`. -/
theorem corep_eq_antipode_sq (hC : Corep (R := R) C) (i y : ι) :
    C i y = ∑ c, ∑ j, (ups s.u C c y * ups' s.u C i j) • S (S (C j c)) := by
  calc C i y = ∑ x, (∑ c, ups' s.u C x c * ups s.u C c y) • C i x := by simp [ups'_mul_ups (s := s) hC]
    _ = ∑ c, ups s.u C c y • ∑ x, ups' s.u C x c • C i x := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => congrArg (· • _) (mul_comm _ _)
    _ = _ := by simp only [ups'_comm (s := s) hC, Finset.smul_sum, smul_smul]

end Coefficients

include s in
/-- **The antipode is bijective.** -/
theorem antipode_bijective : Function.Bijective (S : H →ₗ[R] H) := by
  have h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j,
      C i j ∈ (coeffs (R := R) C).map (S ∘ₗ S) := fun n C hC i j => by
    rw [corep_eq_antipode_sq (s := s) hC i j]
    exact Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ =>
      Submodule.smul_mem _ _ ⟨_, mem_coeffs C b a, rfl⟩
  have hi := injective_of_corep s.span (S ∘ₗ S) h fun n C hC i j => by
    change S (S (C i j)) ∈ _
    rw [antipode_sq_corep (s := s) hC i j]
    exact Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _ (mem_coeffs C a b)
  have hs := surjective_of_corep s.span (S ∘ₗ S) h
  exact ⟨Function.Injective.of_comp (f := S) (g := S) hi, Function.Surjective.of_comp (f := S) (g := S) hs⟩

/-- **The braided antipode is bijective.** With the antipode undone it preserves the span of the coefficients of each
corepresentation. -/
theorem bS_bijective : Function.Bijective (bS s : H →ₗ[R] H) := by
  let E : H ≃ₗ[R] H := LinearEquiv.ofBijective S (antipode_bijective s)
  have hE : ∀ x, E.symm (S x) = x := fun x => E.symm_apply_apply x
  have h : ∀ (n : ℕ) (C : Fin n → Fin n → H), Corep (R := R) C → ∀ i j,
      C i j ∈ (coeffs (R := R) C).map (E.symm.toLinearMap ∘ₗ bS s) := fun n C hC p q => by
    have h := congrArg E.symm (aS_eq_sum_bS (s := s) hC p q)
    rw [hE] at h
    rw [h]
    simp only [map_sum, map_smul]
    exact Submodule.sum_mem _ fun _ _ => Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ =>
      Submodule.smul_mem _ _ ⟨_, mem_coeffs C i j, rfl⟩
  have hi := injective_of_corep s.span _ h fun n C hC i j => by
    change E.symm (bS s (C i j)) ∈ _
    rw [bS_corep (s := s) hC]
    simp only [map_sum, map_smul, hE]
    exact Submodule.sum_mem _ fun x _ => Submodule.sum_mem _ fun y _ => Submodule.sum_mem _ fun _ _ =>
      Submodule.smul_mem _ _ (mem_coeffs C x y)
  have hs := surjective_of_corep s.span _ h
  have e : (bS s : H → H) = E ∘ (E.symm.toLinearMap ∘ₗ bS s) := funext fun x => (E.apply_symm_apply _).symm
  rw [e]
  exact E.bijective.comp ⟨hi, hs⟩

/-! ### The right coaction is universal -/

/-- `H` with its coproduct, as a comodule. -/
noncomputable def regObj : Comod (ofBialgebra R H) := ⟨H, {
  ρ := Coalgebra.comul
  coassoc := Coalgebra.coassoc_apply
  rid_counit := fun a => by
    have := Coalgebra.lTensor_counit_comul (R := R) a
    change TensorProduct.rid R H (LinearMap.lTensor H Coalgebra.counit (Coalgebra.comul (R := R) a)) = a
    rw [this]; simp }⟩

local notation "regH" => regObj (R := R) (H := H)

variable {s}

theorem assoc_symm_comul {V : Type*} [AddCommGroup V] [Module R V] (t : V ⊗[R] H) :
    TensorProduct.assoc R (V ⊗[R] H) H H (TensorProduct.map ((TensorProduct.assoc R V H H).symm.toLinearMap ∘ₗ
      TensorProduct.map .id Coalgebra.comul) .id ((TensorProduct.assoc R V H H).symm
        (TensorProduct.map .id Coalgebra.comul t))) = TensorProduct.map .id Coalgebra.comul
          ((TensorProduct.assoc R V H H).symm (TensorProduct.map .id Coalgebra.comul t)) := by
  induction t with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v a =>
    have h : ∀ x : H ⊗[R] H, TensorProduct.assoc R (V ⊗[R] H) H H (TensorProduct.map
        ((TensorProduct.assoc R V H H).symm.toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul) .id
        ((TensorProduct.assoc R V H H).symm (v ⊗ₜ x))) = (TensorProduct.assoc R V H (H ⊗[R] H)).symm
          (v ⊗ₜ TensorProduct.assoc R H H H (TensorProduct.map Coalgebra.comul .id x)) := fun x => by
      induction x with
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul x y =>
        simp only [TensorProduct.assoc_symm_tmul, TensorProduct.map_tmul, LinearMap.comp_apply, LinearMap.id_apply,
          LinearEquiv.coe_coe]
        generalize Coalgebra.comul (R := R) x = z
        induction z with
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, TensorProduct.add_tmul, ha, hb]
        | tmul => rfl
    have h' : ∀ x : H ⊗[R] H, TensorProduct.map .id Coalgebra.comul ((TensorProduct.assoc R V H H).symm (v ⊗ₜ x)) =
        (TensorProduct.assoc R V H (H ⊗[R] H)).symm (v ⊗ₜ TensorProduct.map .id Coalgebra.comul x) := fun x => by
      induction x with
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul => rfl
    rw [TensorProduct.map_tmul, LinearMap.id_apply, h, h']
    exact congrArg (fun x => (TensorProduct.assoc R V H (H ⊗[R] H)).symm (v ⊗ₜ x)) (Coalgebra.coassoc_apply a)

/-- `X ⊗ H`, with the coaction on the second factor only. -/
noncomputable def freeObj (X : Comod (ofBialgebra R H)) : Comod (ofBialgebra R H) := ⟨X.carrier ⊗[R] H, {
  ρ := (TensorProduct.assoc R X.carrier H H).symm.toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul
  coassoc := assoc_symm_comul
  rid_counit := LinearMap.congr_fun (f := (TensorProduct.rid R _).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit ∘ₗ
      (TensorProduct.assoc R X.carrier H H).symm.toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.comul) (g := .id)
    (TensorProduct.ext' fun v a => by
      have h : ∀ x : H ⊗[R] H, TensorProduct.rid R _ (TensorProduct.map .id (Coalgebra.counit (R := R))
          ((TensorProduct.assoc R X.carrier H H).symm (v ⊗ₜ x))) =
            v ⊗ₜ TensorProduct.rid R _ (TensorProduct.map .id (Coalgebra.counit (R := R)) x) := fun x => by
        induction x with
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
        | tmul x y => simp
      exact (h _).trans (congrArg (v ⊗ₜ[R] ·) ((regH).coaction.rid_counit a))) }⟩

/-- `a ↦ x ⊗ a`. -/
noncomputable def freeIn (X : Comod (ofBialgebra R H)) (x : X.carrier) : regH ⟶ freeObj X :=
  Comod.homMk (TensorProduct.mk R X.carrier H x) (LinearMap.ext fun a : H => by
    change (TensorProduct.assoc R X.carrier H H).symm (x ⊗ₜ Coalgebra.comul (R := R) a) =
      TensorProduct.map (TensorProduct.mk R X.carrier H x) .id (Coalgebra.comul (R := R) a)
    generalize Coalgebra.comul (R := R) a = z
    induction z with
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul => rfl)

/-- The coaction, as a map `X ⟶ X ⊗ H`. -/
noncomputable def freeCo (X : Comod (ofBialgebra R H)) : X ⟶ freeObj X :=
  Comod.homMk X.coaction.ρ (LinearMap.ext fun x => by
    change (TensorProduct.assoc R X.carrier H H).symm (TensorProduct.map .id Coalgebra.comul (X.coaction.ρ x)) =
      TensorProduct.map X.coaction.ρ .id (X.coaction.ρ x)
    rw [← X.coaction.coassoc, LinearEquiv.symm_apply_apply])

section Family

variable {B D : Comod (ofBialgebra R H)} (φ : ∀ X : Comod (ofBialgebra R H), X ⊗ B ⟶ X ⊗ D)

/-- The map of a natural family: `a ⊗ b ↦ (ε ⊗ 1) φ(a ⊗ b)`. -/
noncomputable def famL : H ⊗[R] B.carrier →ₗ[R] D.carrier :=
  (TensorProduct.lid R D.carrier).toLinearMap ∘ₗ
    TensorProduct.map (Coalgebra.counit : H →ₗ[R] R) .id ∘ₗ (φ (regH)).lin

/-- A natural family is determined by its value on `H`. -/
theorem fam_eq (hφ : ∀ {X Y : Comod (ofBialgebra R H)} (f : X ⟶ Y), f ▷ B ≫ φ Y = φ X ≫ f ▷ D) (X : Comod (ofBialgebra R H)) (x : X.carrier)
    (b : B.carrier) : (φ X).lin (x ⊗ₜ b) = TensorProduct.map .id (famL φ)
      (TensorProduct.assoc R X.carrier H B.carrier (X.coaction.ρ x ⊗ₜ b)) := by
  let e : (X.carrier ⊗[R] H) ⊗[R] D.carrier →ₗ[R] X.carrier ⊗[R] D.carrier :=
    TensorProduct.map ((TensorProduct.rid R X.carrier).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit) .id
  have h1 : ∀ (y : X.carrier) (a : H), (φ (freeObj X)).lin ((y ⊗ₜ[R] a) ⊗ₜ b) =
      TensorProduct.map (TensorProduct.mk R X.carrier H y) .id ((φ (regH)).lin (a ⊗ₜ b)) := fun y a =>
    congrArg (fun f => Comod.Hom.lin f (a ⊗ₜ[R] b)) (hφ (freeIn X y))
  have h2 : ∀ (y : X.carrier) (z : H ⊗[R] D.carrier), e (TensorProduct.map (TensorProduct.mk R X.carrier H y) .id z) =
      y ⊗ₜ TensorProduct.lid R D.carrier (TensorProduct.map (Coalgebra.counit (R := R)) .id z) := fun y z => by
    induction z with
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul a d => simp [e, TensorProduct.smul_tmul]
  have h3 : ∀ t : X.carrier ⊗[R] H, e ((φ (freeObj X)).lin (t ⊗ₜ b)) =
      TensorProduct.map .id (famL φ) (TensorProduct.assoc R X.carrier H B.carrier (t ⊗ₜ b)) := fun t => by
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
noncomputable def contr (V : Type u) [AddCommGroup V] [Module R V] : (H ⊗[R] V) ⊗[R] H →ₗ[R] V ⊗[R] H :=
  TensorProduct.map .id (LinearMap.mul' R H ∘ₗ TensorProduct.map S .id) ∘ₗ
    (TensorProduct.assoc R V H H).toLinearMap ∘ₗ TensorProduct.map (TensorProduct.comm R H V).toLinearMap .id

/-- The coaction of a tensor product. -/
noncomputable def tco {V W : Type u} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (ρ : V →ₗ[R] V ⊗[R] H) (ρ' : W →ₗ[R] W ⊗[R] H) : V ⊗[R] W →ₗ[R] (V ⊗[R] W) ⊗[R] H :=
  TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ (TensorProduct.tensorTensorTensorComm R V H W H).toLinearMap ∘ₗ
    TensorProduct.map ρ ρ'

theorem tco_tmul {V W : Type u} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (ρ : V →ₗ[R] V ⊗[R] H) (ρ' : W →ₗ[R] W ⊗[R] H) (v : V) (w : W) {κ : Type*} [Fintype κ] (f : κ → V)
    (g : κ → H) (h : ρ v = ∑ k, f k ⊗ₜ g k) :
    tco ρ ρ' (v ⊗ₜ w) = ∑ k, TensorProduct.map (TensorProduct.mk R V W (f k)) (LinearMap.mulLeft R (g k)) (ρ' w) := by
  change TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R V H W H (ρ v ⊗ₜ ρ' w)) = _
  rw [h, TensorProduct.sum_tmul, map_sum, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  generalize ρ' w = z
  induction z with
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
  | tmul => rfl

theorem contr_map {V : Type u} [AddCommGroup V] [Module R V] (a c : H) (z : V ⊗[R] H) :
    contr V (TensorProduct.map (TensorProduct.mk R H V a) (LinearMap.mulLeft R c) z) =
      TensorProduct.map .id (LinearMap.mulLeft R (S a * c)) z := by
  induction z with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v h => simp [contr]

variable {φ}

include s in
theorem famL_colinear (hφ : ∀ {X Y : Comod (ofBialgebra R H)} (f : X ⟶ Y), f ▷ B ≫ φ Y = φ X ≫ f ▷ D) (a : H) (b : B.carrier) :
    D.coaction.ρ (famL φ (a ⊗ₜ b)) = TensorProduct.map (famL φ) .id (tco (adH) B.coaction.ρ (a ⊗ₜ b)) := by
  refine LinearMap.congr_fun (f := D.coaction.ρ ∘ₗ famL φ ∘ₗ (TensorProduct.mk R H B.carrier).flip b)
    (g := TensorProduct.map (famL φ) .id ∘ₗ tco (adH) B.coaction.ρ ∘ₗ (TensorProduct.mk R H B.carrier).flip b)
    (ext_corep s.span fun n C hC i j => ?_) a
  change D.coaction.ρ (famL φ (C i j ⊗ₜ b)) = TensorProduct.map (famL φ) .id (tco (adH) B.coaction.ρ (C i j ⊗ₜ b))
  have h1 : ∀ (k l) (x : B.carrier), (φ (regH)).lin (C k l ⊗ₜ x) = ∑ m, C k m ⊗ₜ[R] famL φ (C m l ⊗ₜ x) :=
    fun k l x => by
      refine (fam_eq φ hφ (regH) (C k l) x).trans ?_
      change TensorProduct.map .id (famL φ) (TensorProduct.assoc R H H B.carrier
        (Coalgebra.comul (R := R) (C k l) ⊗ₜ x)) = _
      rw [comul_corep hC, TensorProduct.sum_tmul, map_sum, map_sum]; rfl
  have h2 : tco Coalgebra.comul D.coaction.ρ ((φ (regH)).lin (C i j ⊗ₜ b)) =
      TensorProduct.map (φ (regH)).lin .id (tco Coalgebra.comul B.coaction.ρ (C i j ⊗ₜ b)) :=
    LinearMap.congr_fun (Comod.hom_comm (φ (regH))) (C i j ⊗ₜ[R] b)
  have h3 := congrArg (contr D.carrier) h2
  rw [h1, map_sum, map_sum] at h3
  simp only [tco_tmul _ _ _ _ _ _ (comul_corep hC _ _), map_sum, contr_map] at h3
  have h4 : ∀ (k m) (z : B.carrier ⊗[R] H), contr (H := H) D.carrier (TensorProduct.map (φ (regH)).lin .id
      (TensorProduct.map (TensorProduct.mk R H B.carrier (C i k)) (LinearMap.mulLeft R m) z)) =
      ∑ l, TensorProduct.map (famL φ) .id (TensorProduct.map (TensorProduct.mk R H B.carrier (C l k))
        (LinearMap.mulLeft R (S (C i l) * m)) z) := fun k m z => by
    induction z with
    | add a b ha hb => simp only [map_add, ha, hb, Finset.sum_add_distrib]
    | tmul x h =>
      change contr (H := H) D.carrier ((φ (regH)).lin (C i k ⊗ₜ x) ⊗ₜ (m * h)) = _
      rw [h1, TensorProduct.sum_tmul, map_sum]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp [contr]
  have h5 : adH (C i j) = ∑ p : Fin n × Fin n,
      C p.1 p.2 ⊗ₜ[R] (S (C i p.1) * C p.2 j : H) := by
    rw [ad_corep hC, Fintype.sum_prod_type]
  rw [tco_tmul _ _ _ _ _ _ h5, map_sum, Fintype.sum_prod_type, Finset.sum_comm]
  refine Eq.trans ?_ (h3.trans (Finset.sum_congr rfl fun k _ => h4 _ _ _))
  have h6 : ∀ (m) (z : D.carrier ⊗[R] H), ∑ k, TensorProduct.map .id (LinearMap.mulLeft R (S (C i k) * C k m)) z =
      if i = m then z else 0 := fun m z => by
    induction z with
    | add a b ha hb => simp only [map_add, Finset.sum_add_distrib, ha, hb]; split_ifs <;> simp
    | tmul x h =>
      simp only [TensorProduct.map_tmul, LinearMap.id_apply, LinearMap.mulLeft_apply]
      rw [← TensorProduct.tmul_sum, ← Finset.sum_mul, antipode_mul_corep hC]
      split_ifs <;> simp
  simp only [h6, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

end Family

theorem right_lin {B D : Comod (ofBialgebra R H)} (k : aObj s ⊗ B ⟶ D) (X : Comod (ofBialgebra R H)) (x : X.carrier) (b : B.carrier) :
    (rightCoaction s X ▷ B ≫ (α_ X (aObj s) B).hom ≫ X ◁ k).lin (x ⊗ₜ[R] b) =
      TensorProduct.map (LinearMap.id : X.carrier →ₗ[R] X.carrier) k.lin
        (TensorProduct.assoc R X.carrier H B.carrier (X.coaction.ρ x ⊗ₜ[R] b)) :=
  congrArg (TensorProduct.map (LinearMap.id : X.carrier →ₗ[R] X.carrier) k.lin)
    (assoc_lin X (aObj s) B (X.coaction.ρ x ⊗ₜ[R] b))

/-- A map through which the family factors on `H` is `famL`. -/
theorem famL_unique {B D : Comod (ofBialgebra R H)} {φ : ∀ X : Comod (ofBialgebra R H), X ⊗ B ⟶ X ⊗ D} (k : aObj s ⊗ B ⟶ D)
    (hk : rightCoaction s (regH) ▷ B ≫ (α_ (regH) (aObj s) B).hom ≫ regH ◁ k = φ (regH))
    (a : H) (b : B.carrier) : k.lin (a ⊗ₜ[R] b) = famL φ (a ⊗ₜ[R] b) := by
  have h := right_lin k (regH) a b
  rw [hk] at h
  change k.lin (a ⊗ₜ[R] b) = TensorProduct.lid R D.carrier (TensorProduct.map (Coalgebra.counit : H →ₗ[R] R) .id
    ((φ (regH)).lin (a ⊗ₜ[R] b)))
  have h1 : ∀ t : H ⊗[R] H, TensorProduct.lid R D.carrier (TensorProduct.map (Coalgebra.counit : H →ₗ[R] R) .id
      (TensorProduct.map .id k.lin (TensorProduct.assoc R H H B.carrier (t ⊗ₜ[R] b)))) =
        k.lin (TensorProduct.lid R H (TensorProduct.map (Coalgebra.counit : H →ₗ[R] R) .id t) ⊗ₜ[R] b) := fun t => by
    induction t with
    | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
    | tmul x y =>
      change Coalgebra.counit (R := R) x • k.lin (y ⊗ₜ[R] b) = k.lin ((Coalgebra.counit (R := R) x • y) ⊗ₜ[R] b)
      rw [← map_smul, TensorProduct.smul_tmul']
  have h2 : TensorProduct.lid R H (TensorProduct.map (Coalgebra.counit : H →ₗ[R] R) .id
      (Coalgebra.comul (R := R) a)) = a := by
    change TensorProduct.lid R H (LinearMap.rTensor H Coalgebra.counit (Coalgebra.comul (R := R) a)) = a
    rw [Coalgebra.rTensor_counit_comul]; simp
  have h3 := h1 (Coalgebra.comul (R := R) a)
  rw [h2] at h3
  rw [h]
  exact h3.symm

/-- **The right coaction of the comodules of `H` is universal.** -/
theorem rightUniversal (s : Crossing R H) : MathlibExt.UniversalFrame.RightUniversal (rightCoaction s) := by
  intro B D φ hφ
  let g : aObj s ⊗ B ⟶ D := Comod.homMk (famL (H := H) φ) (TensorProduct.ext' fun a b => famL_colinear (H := H) (s := s) hφ a b)
  refine ⟨g, fun X => Comod.Hom.ext (TensorProduct.ext' fun x b => ?_), fun g' hg' =>
    Comod.Hom.ext (TensorProduct.ext' fun a b => ?_)⟩
  · exact (right_lin g X x b).trans (fam_eq (H := H) φ hφ X x b).symm
  · exact famL_unique g' (hg' (regH)) a b

/-- The braided antipode, as an automorphism of `A`. -/
noncomputable def antIso (s : Crossing R H) : aObj s ≅ aObj s :=
  Comod.isoMk (LinearEquiv.ofBijective (bS s) (bS_bijective s)) (antC s).covariant

/-- The frame of the comodules of `H`. -/
noncomputable def frameU (s : Crossing R H) : MathlibExt.UniversalFrame.Frame (aObj s) where
  app := (frame s).app
  nat f := (frame s).naturality f

/-- **The frame of the comodules of `H` is universal**: `H` with its adjoint coaction is
determined by the braided category of its comodules. -/
theorem frame_universal (s : Crossing R H) : MathlibExt.UniversalFrame.Universal (frameU s) :=
  MathlibExt.UniversalFrame.RightUniversal.flip (rightUniversal s) (antIso s) fun _ => rfl

/-! ### The frame is multiplicative for the braided product -/

/-- Families that are natural in two comodules agree if they agree on `H ⊗ H`. -/
theorem two_reg {D : Comod (ofBialgebra R H)} (F G : ∀ X Y : Comod (ofBialgebra R H), X ⊗ Y ⟶ (X ⊗ Y) ⊗ D)
    (hF : ∀ {X X' Y Y' : Comod (ofBialgebra R H)} (f : X ⟶ X') (g : Y ⟶ Y'), (f ⊗ₘ g) ≫ F X' Y' = F X Y ≫ (f ⊗ₘ g) ▷ D)
    (hG : ∀ {X X' Y Y' : Comod (ofBialgebra R H)} (f : X ⟶ X') (g : Y ⟶ Y'), (f ⊗ₘ g) ≫ G X' Y' = G X Y ≫ (f ⊗ₘ g) ▷ D)
    (h : F (regH) (regH) = G (regH) (regH)) (X Y : Comod (ofBialgebra R H)) : F X Y = G X Y := by
  have h1 : F (freeObj X) (freeObj Y) = G (freeObj X) (freeObj Y) := by
    have e : ∀ (m : X.carrier) (a : H) (n : Y.carrier) (b : H), (F (freeObj X) (freeObj Y)).lin
        ((m ⊗ₜ[R] a) ⊗ₜ[R] (n ⊗ₜ[R] b)) = (G (freeObj X) (freeObj Y)).lin ((m ⊗ₜ[R] a) ⊗ₜ[R] (n ⊗ₜ[R] b)) :=
      fun m a n b => LinearMap.congr_fun (congrArg Comod.Hom.lin ((hF (freeIn X m) (freeIn Y n)).trans
        ((congrArg (· ≫ _) h).trans (hG (freeIn X m) (freeIn Y n)).symm))) (a ⊗ₜ[R] b)
    exact Comod.Hom.ext (TensorProduct.ext_fourfold' e)
  have h2 : F X Y ≫ (freeCo X ⊗ₘ freeCo Y) ▷ D = G X Y ≫ (freeCo X ⊗ₘ freeCo Y) ▷ D := by
    rw [← hF, ← hG, h1]
  let eX : X.carrier ⊗[R] H →ₗ[R] X.carrier :=
    (TensorProduct.rid R X.carrier).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit
  let eY : Y.carrier ⊗[R] H →ₗ[R] Y.carrier :=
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

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H} {D : κ → κ → H}

theorem sum_pairs {ι κ M : Type*} [Fintype ι] [Fintype κ] [AddCommMonoid M] (f : ι → κ → ι → κ → M) :
    ∑ c, ∑ m, ∑ p, ∑ n, f c m p n = ∑ p, ∑ n, ∑ c, ∑ m, f c m p n := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1), fun x => (x.2.2.1, x.2.2.2, x.1, x.2.1),
    fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

/-- The ordinary product is the braided product after the crossing of the frame. -/
theorem cross_bmul (hC : Corep (R := R) C) (hD : Corep (R := R) D) (a j : ι) (e l : κ) :
    ∑ c, ∑ d, ∑ b, r (S (C a c) * C d j) (D e b) • bmul s (C c d ⊗ₜ D b l) = (C a j * D e l : H) := by
  have h1 : ∀ p n, ∑ c, ∑ m, r (S (C a c)) (D e m) * r (C c p) (D m n) = if a = p ∧ e = n then 1 else 0 := by
    intro p n
    refine Eq.trans ?_ (r_ite_left (s := s) hD (a = p) e n)
    rw [← antipode_mul_corep hC, map_sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun c _ => (r_mul_left (s := s) hD _ _ _ _).symm
  calc _ = ∑ c, ∑ m, r (S (C a c)) (D e m) • ∑ d, ∑ b, r (C d j) (D m b) • bmul s (C c d ⊗ₜ D b l) := by
        have h2 : ∀ c d b, r (S (C a c) * C d j) (D e b) = ∑ m, r (S (C a c)) (D e m) * r (C d j) (D m b) :=
          fun c d b => r_mul_left (s := s) hD _ _ _ _
        simp only [h2, Finset.sum_smul, Finset.smul_sum, smul_smul]
        exact Finset.sum_congr rfl fun c _ => (Finset.sum_congr rfl fun d _ => Finset.sum_comm).trans Finset.sum_comm
    _ = ∑ c, ∑ m, r (S (C a c)) (D e m) • ∑ p, ∑ n, r (C c p) (D m n) • (C p j * D n l : H) :=
        Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun m _ => congrArg _ (bmul_corep (s := s) hC hD c j m l)
    _ = ∑ p, ∑ n, (∑ c, ∑ m, r (S (C a c)) (D e m) * r (C c p) (D m n)) • (C p j * D n l : H) := by
        simp only [Finset.smul_sum, smul_smul, Finset.sum_smul]
        exact sum_pairs _
    _ = _ := by simp [h1, ite_and, ite_smul]

end Coefficients

/-- The middle exchange followed by the braided product. -/
theorem mid_lin {X Y : Comod (ofBialgebra R H)} (x : X.carrier) (a : H) (y : Y.carrier) (b : H) {κ : Type*} [Fintype κ]
    (y' : κ → Y.carrier) (a' : κ → H) (h : (β_ (aObj s) Y).hom.lin (a ⊗ₜ[R] y) = ∑ k, y' k ⊗ₜ[R] a' k) :
    (tensorμ X (aObj s) Y (aObj s) ≫ (X ⊗ Y) ◁ MonObj.mul (X := aObj s)).lin ((x ⊗ₜ[R] a) ⊗ₜ[R] (y ⊗ₜ[R] b)) =
      ∑ k, (x ⊗ₜ[R] y' k) ⊗ₜ[R] bmul s (a' k ⊗ₜ[R] b) := by
  have h1 : (α_ X (aObj s) (Y ⊗ aObj s)).hom.lin ((x ⊗ₜ[R] a) ⊗ₜ[R] (y ⊗ₜ[R] b)) =
      x ⊗ₜ[R] (a ⊗ₜ[R] (y ⊗ₜ[R] b)) := assoc_lin _ _ _ _
  have h2 : (α_ (aObj s) Y (aObj s)).inv.lin (a ⊗ₜ[R] (y ⊗ₜ[R] b)) = (a ⊗ₜ[R] y) ⊗ₜ[R] b := assoc_inv_lin _ _ _ _
  have h3 : ∀ t : (Y.carrier ⊗[R] H) ⊗[R] H, (α_ Y (aObj s) (aObj s)).hom.lin t =
      TensorProduct.assoc R Y.carrier H H t := assoc_lin Y (aObj s) (aObj s)
  have h4 : ∀ t : X.carrier ⊗[R] (Y.carrier ⊗[R] (H ⊗[R] H)), (α_ X Y (aObj s ⊗ aObj s)).inv.lin t =
      (TensorProduct.assoc R X.carrier Y.carrier (H ⊗[R] H)).symm t := assoc_inv_lin X Y (aObj s ⊗ aObj s)
  change TensorProduct.map (.id : X.carrier ⊗[R] Y.carrier →ₗ[R] _) (bmul s) ((α_ X Y (aObj s ⊗ aObj s)).inv.lin
    (TensorProduct.map .id (α_ Y (aObj s) (aObj s)).hom.lin (TensorProduct.map .id
      (TensorProduct.map (β_ (aObj s) Y).hom.lin .id) (TensorProduct.map .id (α_ (aObj s) Y (aObj s)).inv.lin
        ((α_ X (aObj s) (Y ⊗ aObj s)).hom.lin ((x ⊗ₜ[R] a) ⊗ₜ[R] (y ⊗ₜ[R] b))))))) = _
  rw [h1, h4]
  change TensorProduct.map (.id : X.carrier ⊗[R] Y.carrier →ₗ[R] _) (bmul s)
    ((TensorProduct.assoc R X.carrier Y.carrier (H ⊗[R] H)).symm (x ⊗ₜ[R] (α_ Y (aObj s) (aObj s)).hom.lin
      (TensorProduct.map (β_ (aObj s) Y).hom.lin .id ((α_ (aObj s) Y (aObj s)).inv.lin (a ⊗ₜ[R] (y ⊗ₜ[R] b)))))) = _
  rw [h2, h3]
  change TensorProduct.map (.id : X.carrier ⊗[R] Y.carrier →ₗ[R] _) (bmul s)
    ((TensorProduct.assoc R X.carrier Y.carrier (H ⊗[R] H)).symm (x ⊗ₜ[R] (TensorProduct.assoc R Y.carrier H H)
      ((β_ (aObj s) Y).hom.lin (a ⊗ₜ[R] y) ⊗ₜ[R] b))) = _
  rw [h, TensorProduct.sum_tmul, map_sum, TensorProduct.tmul_sum, map_sum, map_sum]
  rfl

theorem braid_sum_sum {ι κ M N : Type*} [Fintype ι] [Fintype κ] [AddCommGroup M] [Module R M] [AddCommGroup N]
    [Module R N] (f : H →ₗ[R] H →ₗ[R] R) (x : ι → M) (a : ι → H) (y : κ → N) (b : κ → H) :
    TensorProduct.comm R M N (TensorProduct.rid R _ (TensorProduct.map .id (TensorProduct.lift f)
      (TensorProduct.tensorTensorTensorComm R M H N H ((∑ k, x k ⊗ₜ[R] a k) ⊗ₜ[R] ∑ l, y l ⊗ₜ[R] b l)))) =
      ∑ k, ∑ l, f (a k) (b l) • (y l ⊗ₜ[R] x k) := by
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
  refine Finset.sum_comm.trans (Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_)
  simp

theorem braid_reg {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H}
    {D : κ → κ → H} (hC : Corep (R := R) C) (hD : Corep (R := R) D) (a j : ι) (k e : κ) :
    (β_ (aObj s) (regH)).hom.lin (C a j ⊗ₜ[R] D k e) =
      ∑ p : (ι × ι) × κ, D k p.2 ⊗ₜ[R] (r (S (C a p.1.1) * C p.1.2 j) (D p.2 e) • C p.1.1 p.1.2) := by
  change TensorProduct.comm R _ _ (TensorProduct.rid R _ (TensorProduct.map .id s.u.1.lin
    (TensorProduct.tensorTensorTensorComm R _ _ _ _ (adH (C a j) ⊗ₜ[R] Coalgebra.comul (R := R) (D k e))))) = _
  have h : adH (C a j) = ∑ p : ι × ι, C p.1 p.2 ⊗ₜ[R] (S (C a p.1) * C p.2 j : H) := by
    rw [ad_corep hC, Fintype.sum_prod_type]
  rw [← lift_r, h, comul_corep hD]
  refine (braid_sum_sum (r) _ _ _ _).trans ?_
  simp only [TensorProduct.tmul_smul, Fintype.sum_prod_type]

/-- **The right coaction is multiplicative for the braided product.** -/
theorem rightCoaction_tensor (X Y : Comod (ofBialgebra R H)) : rightCoaction s (X ⊗ Y) =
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
    refine LinearMap.congr_fun (f := (rightCoaction s (regH ⊗ regH)).lin ∘ₗ (TensorProduct.mk R H H).flip y)
      (g := ((rightCoaction s (regH) ⊗ₘ rightCoaction s (regH)) ≫ tensorμ (regH) (aObj s) (regH)
        (aObj s) ≫ (regH ⊗ regH) ◁ MonObj.mul (X := aObj s)).lin ∘ₗ (TensorProduct.mk R H H).flip y)
      (ext_corep s.span fun n C hC i j => ?_) x
    refine LinearMap.congr_fun (f := (rightCoaction s (regH ⊗ regH)).lin ∘ₗ TensorProduct.mk R H H (C i j))
      (g := ((rightCoaction s (regH) ⊗ₘ rightCoaction s (regH)) ≫ tensorμ (regH) (aObj s) (regH)
        (aObj s) ≫ (regH ⊗ regH) ◁ MonObj.mul (X := aObj s)).lin ∘ₗ TensorProduct.mk R H H (C i j))
      (ext_corep s.span fun m D hD k l => ?_) y
    have hL : (rightCoaction s (regH ⊗ regH)).lin (C i j ⊗ₜ[R] D k l) =
        ∑ a, ∑ b, (C i a ⊗ₜ[R] D k b) ⊗ₜ[R] (C a j * D b l : H) := by
      change TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R H H H H
        (Coalgebra.comul (R := R) (C i j) ⊗ₜ[R] Coalgebra.comul (R := R) (D k l))) = _
      rw [comul_corep hC, comul_corep hD, TensorProduct.sum_tmul, map_sum, map_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [TensorProduct.tmul_sum, map_sum, map_sum]; rfl
    refine hL.trans ?_
    let Δ' : H →ₗ[R] H ⊗[R] H := Coalgebra.comul
    have hC' : Δ' (C i j) = _ := comul_corep hC i j
    have hD' : Δ' (D k l) = _ := comul_corep hD k l
    change _ = (tensorμ (regH) (aObj s) (regH) (aObj s) ≫ (regH ⊗ regH) ◁
      MonObj.mul (X := aObj s)).lin (Δ' (C i j) ⊗ₜ[R] Δ' (D k l))
    rw [hC', hD', TensorProduct.sum_tmul, map_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [TensorProduct.tmul_sum, map_sum]
    have hR : ∀ e, (tensorμ (regH) (aObj s) (regH) (aObj s) ≫ (regH ⊗ regH) ◁
        MonObj.mul (X := aObj s)).lin ((C i a ⊗ₜ[R] C a j) ⊗ₜ[R] (D k e ⊗ₜ[R] D e l)) = ∑ b, ∑ c, ∑ d,
          (C i a ⊗ₜ[R] D k b) ⊗ₜ[R] (r (S (C a c) * C d j) (D b e) • bmul s (C c d ⊗ₜ[R] D e l)) := fun e => by
      refine (mid_lin (X := regH) (Y := regH) _ _ _ _ _ _ (braid_reg (s := s) hC hD a j k e)).trans ?_
      rw [Fintype.sum_prod_type, Finset.sum_comm]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
      rw [← TensorProduct.smul_tmul', map_smul]
    refine Eq.trans ?_ (Finset.sum_congr rfl fun e _ => (hR e).symm)
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp only [← TensorProduct.tmul_sum]
    rw [← cross_bmul (s := s) hC hD a j b l]
    refine Eq.trans ?_ (TensorProduct.tmul_sum _ _ _)
    exact congrArg ((C i a ⊗ₜ[R] D k b) ⊗ₜ[R] ·)
      ((Finset.sum_congr rfl fun c _ => Finset.sum_comm).trans Finset.sum_comm)

/-- **The frame is multiplicative**: the braided product of `H` is the product its frame determines. -/
theorem frame_tensor (X Y : Comod (ofBialgebra R H)) : (frameU s).app (X ⊗ Y) = ((frameU s).app X ⊗ₘ (frameU s).app Y) ≫
    tensorμ (aObj s) X (aObj s) Y ≫ MonObj.mul (X := aObj s) ▷ (X ⊗ Y) :=
  MathlibExt.UniversalFrame.flip_tensor (δ := frameU s) (ρ := rightCoaction s) (fun _ => rfl) rightCoaction_tensor X Y

/-- Looking twice is recorded by the coproduct. -/
theorem frame_comul (s : Crossing R H) (X : Comod (ofBialgebra R H)) :
    (frameU s).app X ≫ aObj s ◁ (frameU s).app X =
      (frameU s).app X ≫ ComonObj.comul (X := aObj s) ▷ X ≫ (α_ (aObj s) (aObj s) X).hom :=
  MathlibExt.BraidedComodule.flipCoaction_coassoc _ (rightCoaction_coassoc s X)

/-- Not looking is recorded by the counit. -/
theorem frame_counit (s : Crossing R H) (X : Comod (ofBialgebra R H)) :
    (frameU s).app X ≫ ComonObj.counit (X := aObj s) ▷ X ≫ (λ_ X).hom = 𝟙 X :=
  MathlibExt.BraidedComodule.flipCoaction_counit _ (rightCoaction_counit s X)

end HopfTransmutation
