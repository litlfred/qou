import MathlibExt.DualQuasiBialgebra.BraidedAntipode
import MathlibExt.BraidedComoduleFlip
import Mathlib.CategoryTheory.Monoidal.Hopf_

/-!
# The braided Hopf algebra as an object, and its coaction on every comodule

Let `H` be a Hopf algebra with a crossing. With the adjoint coaction, the braided product, its own coproduct and the
braided antipode, `H` is a Hopf object of the braided category of its right comodules (`hopfObj`).

Every right comodule `X` has the coaction `x ↦ x₀ ⊗ x₁`, a map of comodules `X ⟶ X ⊗ A` where `A` is `H` with the adjoint
coaction (`rightCoaction`). With the braiding and the braided antipode it is a left coaction `X ⟶ A ⊗ X`, natural in `X`
(`frame`).

The proofs are those of `CompactQuantumMetrics.OqSU2HopfObject` and `CompactQuantumMetrics.OqSU2FrameCoaction` for degree
two.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9 [majid1995].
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

/-- The braiding of the comodules. -/
noncomputable instance braidedComod [s : Crossing R H] : BraidedCategory (Comod (ofBialgebra R H)) :=
  Comod.braided (quasitriangular s)

theorem sum_hopf₁ {α β γ δ₁ ε M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε]
    (F : α → β → γ → δ₁ → ε → M) :
    ∑ k, ∑ a, ∑ b, ∑ c, ∑ d, F k a b c d =
      ∑ a, ∑ b, ∑ d, ∑ c, ∑ k, F k a b c d := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.1, x.2.2.1, x.2.2.2.2, x.2.2.2.1, x.1),
    fun x => (x.2.2.2.2, x.1, x.2.1, x.2.2.2.1, x.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

section Coefficients

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H}

theorem comul_corep (hC : Corep (R := R) C) (i j : ι) :
    Coalgebra.comul (R := R) (C i j) = ∑ p, C i p ⊗ₜ[R] C p j := hC.coprod_eq i j

theorem counit_corep (hC : Corep (R := R) C) (i j : ι) :
    Coalgebra.counit (R := R) (C i j) = if i = j then 1 else 0 := hC.counit_eq i j

include s in
theorem comul_ad (hC : Corep (R := R) C) (i j c d : ι) : Coalgebra.comul (R := R) (S (C i c) * C d j : H) =
    ∑ a, ∑ b, (S (C a c) * C d b : H) ⊗ₜ[R] (S (C i a) * C b j : H) :=
  (comul_corep (isCorep_mul (isCorep_antipode s.isAntipode hC) hC) (c, d) (i, j)).trans (Fintype.sum_prod_type _)

include s in
theorem counit_ad (hC : Corep (R := R) C) (i j c d : ι) : Coalgebra.counit (R := R) (S (C i c) * C d j : H) =
    if (c, d) = (i, j) then 1 else 0 :=
  counit_corep (isCorep_mul (isCorep_antipode s.isAntipode hC) hC) (c, d) (i, j)

theorem antipode_mul_corep (hC : Corep (R := R) C) (i j : ι) : ∑ a, (S (C i a) * C a j : H) = if i = j then 1 else 0 :=
  hC.antipode_mul i j
theorem mul_antipode_corep (hC : Corep (R := R) C) (i j : ι) : ∑ a, (C i a * S (C a j) : H) = if i = j then 1 else 0 :=
  hC.mul_antipode i j

include s in
theorem ad_coassoc (hC : Corep (R := R) C) (i j : ι) :
    TensorProduct.assoc R H H H (TensorProduct.map (adH) .id (adH (C i j))) =
      TensorProduct.map .id Coalgebra.comul (adH (C i j)) := by
  have h1 : (TensorProduct.assoc R H H H).toLinearMap (TensorProduct.map (adH) .id (adH (C i j))) =
      ∑ a, ∑ b, ∑ c, ∑ d, C c d ⊗ₜ[R] ((S (C a c) * C d b : H) ⊗ₜ[R] (S (C i a) * C b j : H)) := by
    simp only [ad_corep hC, map_sum, TensorProduct.map_tmul, TensorProduct.sum_tmul]; rfl
  refine h1.trans ((sum_swap₂₂ _).trans ?_)
  simp only [ad_corep hC, map_sum, TensorProduct.map_tmul, comul_ad s hC, TensorProduct.tmul_sum]; rfl

include s in
theorem ad_counit (hC : Corep (R := R) C) (i j : ι) :
    TensorProduct.rid R H (TensorProduct.map .id Coalgebra.counit (adH (C i j))) = C i j := by
  have h1 : (TensorProduct.rid R H).toLinearMap (TensorProduct.map .id Coalgebra.counit (adH (C i j))) =
      ∑ a, ∑ b, (if (a, b) = (i, j) then (1 : R) else 0) • C a b := by
    simp only [← counit_ad s hC, ad_corep hC, map_sum, TensorProduct.map_tmul]; rfl
  refine h1.trans ?_
  simp [ite_and]

theorem counit_ad_corep (hC : Corep (R := R) C) (i j : ι) : Coalgebra.counit (R := R) (C i j) ⊗ₜ[R] (1 : H) =
    TensorProduct.map Coalgebra.counit .id (adH (C i j)) := by
  simp only [ad_corep hC, map_sum, TensorProduct.map_tmul, counit_corep hC, LinearMap.id_apply,
    TensorProduct.ite_tmul, Finset.sum_ite_eq, Finset.mem_univ, ite_true,
    ← TensorProduct.tmul_sum, antipode_mul_corep hC]
  split_ifs <;> simp

theorem comul_ad_corep (hC : Corep (R := R) C) (i j : ι) : ad₂ (R := R) (H := H) (Coalgebra.comul (R := R) (C i j)) =
    TensorProduct.map Coalgebra.comul .id (adH (C i j)) := by
  have h : ∀ k, ad₂ (R := R) (H := H) (C i k ⊗ₜ C k j) = ∑ a, ∑ b, ∑ c, ∑ d,
      (C a b ⊗ₜ[R] C c d) ⊗ₜ[R] (S (C i a) * (C b k * S (C k c)) * C d j : H) := fun k => by
    refine (ad₂_corep hC hC i k k j).trans ?_
    simp only [mul_assoc]
  rw [comul_corep hC, ad_corep hC]
  simp only [map_sum, TensorProduct.map_tmul, comul_corep hC, LinearMap.id_apply, TensorProduct.sum_tmul, h]
  rw [sum_hopf₁]
  simp only [← TensorProduct.tmul_sum, ← Finset.sum_mul, ← Finset.mul_sum, mul_antipode_corep hC, mul_ite, ite_mul,
    _root_.mul_one, mul_zero, zero_mul, TensorProduct.tmul_ite, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_comm

end Coefficients

/-- The adjoint coaction `a ↦ a₂ ⊗ S(a₁) a₃`. -/
noncomputable def adC : Coaction R H H where
  ρ := adH
  coassoc := LinearMap.congr_fun (f := (TensorProduct.assoc R H H H).toLinearMap ∘ₗ
    TensorProduct.map (adH) .id ∘ₗ adH) (g := TensorProduct.map .id Coalgebra.comul ∘ₗ adH)
    (ext_corep s.span fun _ _ hC i j => ad_coassoc s hC i j)
  rid_counit := LinearMap.congr_fun (f := (TensorProduct.rid R H).toLinearMap ∘ₗ
    TensorProduct.map .id Coalgebra.counit ∘ₗ adH) (g := .id) (ext_corep s.span fun _ _ hC i j => ad_counit s hC i j)

/-- `O_q(SU(2))` with its adjoint coaction, as a comodule. -/
noncomputable def aObj : Comod (ofBialgebra R H) := ⟨H, adC s⟩

/-- The braided product, as a map of comodules. -/
noncomputable def mulC : aObj s ⊗ aObj s ⟶ aObj s :=
  Comod.homMk (bmul s : H ⊗[R] H →ₗ[R] H) (LinearMap.ext fun t => ad_bmul (s := s) t)

/-- The unit, as a map of comodules. -/
noncomputable def oneC : 𝟙_ (Comod (ofBialgebra R H)) ⟶ aObj s :=
  Comod.homMk (LinearMap.toSpanSingleton R H 1) (LinearMap.ext_ring (by
    change adH ((1 : R) • (1 : H)) = ((1 : R) • (1 : H)) ⊗ₜ[R] (1 : H)
    rw [one_smul, ad_one]))

/-- The counit, as a map of comodules. -/
noncomputable def epsC : aObj s ⟶ 𝟙_ (Comod (ofBialgebra R H)) :=
  Comod.homMk (Coalgebra.counit : H →ₗ[R] R) (ext_corep s.span fun _ _ hC i j => counit_ad_corep hC i j)

/-- The coproduct, as a map of comodules. -/
noncomputable def comulC : aObj s ⟶ aObj s ⊗ aObj s :=
  Comod.homMk (Coalgebra.comul : H →ₗ[R] H ⊗[R] H) (ext_corep s.span fun _ _ hC i j => comul_ad_corep hC i j)

/-- The braided antipode, as a map of comodules. -/
noncomputable def antC : aObj s ⟶ aObj s :=
  Comod.homMk (bS s : H →ₗ[R] H) (LinearMap.ext fun t => ad_bS (s := s) t)

/-! ### The Hopf object -/

/-- The associator is the one of modules. -/
theorem assoc_lin (X Y Z : Comod (ofBialgebra R H)) (t : (X.carrier ⊗[R] Y.carrier) ⊗[R] Z.carrier) :
    (α_ X Y Z).hom.lin t = TensorProduct.assoc R X.carrier Y.carrier Z.carrier t :=
  Comod.assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction t

theorem assoc_inv_lin (X Y Z : Comod (ofBialgebra R H)) (t : X.carrier ⊗[R] (Y.carrier ⊗[R] Z.carrier)) :
    (α_ X Y Z).inv.lin t = (TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t := by
  have h := congrArg (fun f => Comod.Hom.lin f ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t))
    (α_ X Y Z).hom_inv_id
  change (α_ X Y Z).inv.lin ((α_ X Y Z).hom.lin _) = _ at h
  rw [assoc_lin, LinearEquiv.apply_symm_apply] at h
  exact h

theorem braid_lin (t : H ⊗[R] H) : (β_ (aObj s) (aObj s)).hom.lin t = adBraid s t := rfl

theorem map_id₃ {M N N' N'' P : Type*} [AddCommMonoid M] [AddCommMonoid N] [AddCommMonoid N'] [AddCommMonoid N'']
    [AddCommMonoid P] [Module R M] [Module R N] [Module R N'] [Module R N''] [Module R P] (f : N'' →ₗ[R] P)
    (g : N' →ₗ[R] N'') (h : N →ₗ[R] N') (x : M ⊗[R] N) : TensorProduct.map .id f (TensorProduct.map .id g
      (TensorProduct.map .id h x)) = TensorProduct.map .id (f ∘ₗ g ∘ₗ h) x :=
  LinearMap.congr_fun (f := TensorProduct.map .id f ∘ₗ TensorProduct.map .id g ∘ₗ TensorProduct.map .id h)
    (g := TensorProduct.map .id (f ∘ₗ g ∘ₗ h)) (TensorProduct.ext' fun _ _ => rfl) x

noncomputable instance : MonObj (aObj s) where
  one := oneC s
  mul := mulC s
  one_mul := Comod.Hom.ext (TensorProduct.ext' fun a b => by
    change bmul s (((a • (1 : H)) : H) ⊗ₜ (b : H)) = a • (b : H)
    rw [← TensorProduct.smul_tmul', map_smul, one_bmul])
  mul_one := Comod.Hom.ext (TensorProduct.ext' fun b a => by
    change bmul s ((b : H) ⊗ₜ ((a • (1 : H)) : H)) = a • (b : H)
    rw [TensorProduct.tmul_smul, map_smul, bmul_one])
  mul_assoc := Comod.Hom.ext (LinearMap.ext fun t => by
    change bmul s (TensorProduct.map (bmul s) .id t) = bmul s (TensorProduct.map .id (bmul s) ((α_ (aObj s) (aObj s) (aObj s)).hom.lin t))
    rw [assoc_lin]
    refine LinearMap.congr_fun (f := (bmul s : H ⊗[R] H →ₗ[R] H) ∘ₗ TensorProduct.map (bmul s : H ⊗[R] H →ₗ[R] H) .id)
      (g := (bmul s : H ⊗[R] H →ₗ[R] H) ∘ₗ TensorProduct.map .id (bmul s : H ⊗[R] H →ₗ[R] H) ∘ₗ
        (TensorProduct.assoc R H H H).toLinearMap) (TensorProduct.ext_threefold fun a b c => ?_) t
    exact bmul_assoc a b c)

theorem counit_law₁ (a : H) : TensorProduct.map Coalgebra.counit .id (Coalgebra.comul (R := R) a) =
    (1 : R) ⊗ₜ[R] a := Coalgebra.rTensor_counit_comul a
theorem counit_law₂ (a : H) : TensorProduct.map .id Coalgebra.counit (Coalgebra.comul (R := R) a) =
    a ⊗ₜ[R] (1 : R) := Coalgebra.lTensor_counit_comul a
theorem coassoc_law (a : H) : TensorProduct.map .id Coalgebra.comul (Coalgebra.comul (R := R) a) =
    TensorProduct.assoc R H H H (TensorProduct.map Coalgebra.comul .id (Coalgebra.comul (R := R) a)) :=
  (Coalgebra.coassoc_apply a).symm
theorem counit_bmul' (a b : H) : Coalgebra.counit (R := R) (bmul s (a ⊗ₜ b)) =
    Coalgebra.counit (R := R) a * Coalgebra.counit (R := R) b := (counit_bmul (s := s) _).trans rfl

noncomputable instance : ComonObj (aObj s) where
  counit := epsC s
  comul := comulC s
  counit_comul := Comod.Hom.ext (LinearMap.ext fun a => counit_law₁ (H := H) a)
  comul_counit := Comod.Hom.ext (LinearMap.ext fun a => counit_law₂ (H := H) a)
  comul_assoc := Comod.Hom.ext (LinearMap.ext fun a =>
    (coassoc_law (H := H) a).trans (assoc_lin (aObj s) (aObj s) (aObj s) _).symm)

theorem tensorμ_lin (t : (H ⊗[R] H) ⊗[R] (H ⊗[R] H)) :
    TensorProduct.map (bmul s) (bmul s) ((tensorμ (aObj s) (aObj s) (aObj s) (aObj s)).lin t) = bmul₂ s t := by
  have h1 : (α_ (aObj s) (aObj s) (aObj s)).hom.lin = (TensorProduct.assoc R H H H).toLinearMap :=
    LinearMap.ext (assoc_lin _ _ _)
  have h2 : (α_ (aObj s) (aObj s) (aObj s)).inv.lin = (TensorProduct.assoc R H H H).symm.toLinearMap :=
    LinearMap.ext (assoc_inv_lin _ _ _)
  change TensorProduct.map (bmul s) (bmul s) ((α_ (aObj s) (aObj s) (aObj s ⊗ aObj s)).inv.lin
    (TensorProduct.map .id (α_ (aObj s) (aObj s) (aObj s)).hom.lin (TensorProduct.map .id
      (TensorProduct.map (adBraid s) .id) (TensorProduct.map .id (α_ (aObj s) (aObj s) (aObj s)).inv.lin
        ((α_ (aObj s) (aObj s) (aObj s ⊗ aObj s)).hom.lin t))))) = _
  rw [assoc_lin, assoc_inv_lin, h1, h2]
  refine congrArg (fun x => TensorProduct.map (bmul s) (bmul s) ((TensorProduct.assoc R H H (H ⊗[R] H)).symm x)) ?_
  exact map_id₃ _ _ _ _

theorem antipode_law_left' {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H} (hC : Corep (R := R) C) (i j : ι)
    (f : H →ₗ[R] H) (h : ∑ k, bmul s (f (C i k) ⊗ₜ C k j) = if i = j then 1 else 0) :
    bmul s (TensorProduct.map f .id (Coalgebra.comul (R := R) (C i j))) =
      Coalgebra.counit (R := R) (C i j) • (1 : H) := by
  rw [comul_corep hC, counit_corep hC, map_sum, map_sum, ite_smul, one_smul, zero_smul, ← h]; rfl

theorem antipode_law_right' {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H} (hC : Corep (R := R) C) (i j : ι)
    (f : H →ₗ[R] H) (h : ∑ k, bmul s (C i k ⊗ₜ f (C k j)) = if i = j then 1 else 0) :
    bmul s (TensorProduct.map .id f (Coalgebra.comul (R := R) (C i j))) =
      Coalgebra.counit (R := R) (C i j) • (1 : H) := by
  rw [comul_corep hC, counit_corep hC, map_sum, map_sum, ite_smul, one_smul, zero_smul, ← h]; rfl

/-- **The braided Hopf algebra of `O_q(SU(2))`, as a Hopf object of its category of comodules.** -/
noncomputable instance hopfObj : HopfObj (aObj s) where
  mul_comul := Comod.Hom.ext (LinearMap.ext fun t => (coprod_bmul (s := s) t).trans (tensorμ_lin s _).symm)
  one_comul := Comod.Hom.ext (LinearMap.ext_ring (by
    change Coalgebra.comul (R := R) ((1 : R) • (1 : H)) = ((1 : R) • (1 : H)) ⊗ₜ[R] ((1 : R) • (1 : H))
    rw [one_smul]; exact Bialgebra.comul_one (A := H)))
  mul_counit := Comod.Hom.ext (TensorProduct.ext' fun a b => counit_bmul' s a b)
  one_counit := Comod.Hom.ext (LinearMap.ext_ring (by
    change Coalgebra.counit (R := R) ((1 : R) • (1 : H)) = 1
    rw [one_smul]; exact Bialgebra.counit_one (A := H)))
  antipode := antC s
  antipode_left := Comod.Hom.ext (ext_corep s.span fun _ _ hC i j =>
    antipode_law_left' s hC i j (bS s) (bmul_antipode_left (s := s) hC i j))
  antipode_right := Comod.Hom.ext (ext_corep s.span fun _ _ hC i j =>
    antipode_law_right' s hC i j (bS s) (bmul_antipode_right (s := s) hC i j))

/-- `b ⊗ a ↦ a₂ ⊗ b S(a₁) a₃`. -/
noncomputable def adMul : H ⊗[R] H →ₗ[R] H ⊗[R] H :=
  TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ (TensorProduct.leftComm R H H H).toLinearMap ∘ₗ
    TensorProduct.map .id (adH)

theorem adMul_comul_corep {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H} (hC : Corep (R := R) C) (i j : ι) :
    adMul (R := R) (H := H) (Coalgebra.comul (R := R) (C i j)) = Coalgebra.comul (R := R) (C i j) := by
  have h : ∀ k, adMul (R := R) (H := H) (C i k ⊗ₜ C k j) =
      ∑ a, ∑ b, C a b ⊗ₜ[R] ((C i k * S (C k a)) * C b j : H) := fun k => by
    change TensorProduct.map .id (LinearMap.mul' R H) ((TensorProduct.leftComm R H H H).toLinearMap
      (C i k ⊗ₜ[R] adH (C k j))) = _
    rw [ad_corep hC]
    simp only [TensorProduct.tmul_sum, map_sum, mul_assoc]; rfl
  rw [comul_corep hC, map_sum]
  simp only [h]
  refine (sum_rot₃ fun a b k => C a b ⊗ₜ[R] ((C i k * S (C k a)) * C b j : H)).symm.trans ?_
  simp only [← TensorProduct.tmul_sum, ← Finset.sum_mul, mul_antipode_corep hC, ite_mul, _root_.one_mul, zero_mul,
    TensorProduct.tmul_ite, Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_eq,
    Finset.mem_univ, ite_true]

include s in
theorem adMul_comul (a : H) : adMul (R := R) (H := H) (Coalgebra.comul (R := R) a) = Coalgebra.comul (R := R) a :=
  LinearMap.congr_fun (f := adMul (R := R) (H := H) ∘ₗ Coalgebra.comul) (ext_corep s.span fun _ _ hC i j => adMul_comul_corep hC i j) a

theorem tensor_adL {V : Type*} [AddCommGroup V] [Module R V] (ρ : V →ₗ[R] V ⊗[R] H) (t : V ⊗[R] H) :
    TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R V H H H
      (TensorProduct.map ρ (adH) t)) = (TensorProduct.assoc R V H H).symm (TensorProduct.map .id (adMul (R := R) (H := H))
        (TensorProduct.assoc R V H H (TensorProduct.map ρ .id t))) := by
  have h : TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ (TensorProduct.tensorTensorTensorComm R V H H H).toLinearMap =
      (TensorProduct.assoc R V H H).symm.toLinearMap ∘ₗ TensorProduct.map .id
        (TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ (TensorProduct.leftComm R H H H).toLinearMap) ∘ₗ
          (TensorProduct.assoc R V H (H ⊗[R] H)).toLinearMap := by
    refine TensorProduct.ext_fourfold' fun _ _ _ _ => rfl
  refine LinearMap.congr_fun (f := (TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R V H H H).toLinearMap) ∘ₗ TensorProduct.map ρ (adH))
    (g := (TensorProduct.assoc R V H H).symm.toLinearMap ∘ₗ TensorProduct.map .id (adMul (R := R) (H := H)) ∘ₗ
      (TensorProduct.assoc R V H H).toLinearMap ∘ₗ TensorProduct.map ρ .id) (TensorProduct.ext' fun v a => ?_) t
  rw [h]
  change (TensorProduct.assoc R V H H).symm (TensorProduct.map .id _ (TensorProduct.assoc R V H (H ⊗[R] H)
    (ρ v ⊗ₜ[R] adH a))) = (TensorProduct.assoc R V H H).symm (TensorProduct.map .id (adMul (R := R) (H := H))
      (TensorProduct.assoc R V H H (ρ v ⊗ₜ[R] a)))
  refine congrArg _ ?_
  generalize ρ v = x
  exact LinearMap.congr_fun (f := TensorProduct.map .id (TensorProduct.map .id (LinearMap.mul' R H) ∘ₗ
      (TensorProduct.leftComm R H H H).toLinearMap) ∘ₗ (TensorProduct.assoc R V H (H ⊗[R] H)).toLinearMap ∘ₗ
        (TensorProduct.mk R (V ⊗[R] H) (H ⊗[R] H)).flip (adH a))
    (g := TensorProduct.map .id (adMul (R := R) (H := H)) ∘ₗ (TensorProduct.assoc R V H H).toLinearMap ∘ₗ
      (TensorProduct.mk R (V ⊗[R] H) H).flip a) (TensorProduct.ext' fun _ _ => rfl) x

include s in
theorem right_colinear {V : Type*} [AddCommGroup V] [Module R V] (X : Coaction R H V) (x : V) :
    TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R V H H H
      (TensorProduct.map X.ρ (adH) (X.ρ x))) = TensorProduct.map X.ρ .id (X.ρ x) := by
  rw [tensor_adL, LinearEquiv.symm_apply_eq, X.coassoc]
  exact LinearMap.congr_fun (f := TensorProduct.map .id (adMul (R := R) (H := H)) ∘ₗ TensorProduct.map .id Coalgebra.comul)
    (g := TensorProduct.map .id Coalgebra.comul) (TensorProduct.ext' fun v a =>
      congrArg (v ⊗ₜ[R] ·) (adMul_comul s a)) (X.ρ x)

/-- The coaction of a comodule, as a map of comodules `X ⟶ X ⊗ A`. -/
noncomputable def rightCoaction (X : Comod (ofBialgebra R H)) : X ⟶ X ⊗ aObj s :=
  Comod.homMk X.coaction.ρ (LinearMap.ext fun x => right_colinear s X.coaction x)

theorem rightCoaction_naturality {X Y : Comod (ofBialgebra R H)} (f : X ⟶ Y) :
    f ≫ rightCoaction s Y = rightCoaction s X ≫ f ▷ aObj s := Comod.Hom.ext (Comod.hom_comm f)

theorem rightCoaction_coassoc (X : Comod (ofBialgebra R H)) : rightCoaction s X ≫ rightCoaction s X ▷ aObj s ≫ (α_ _ _ _).hom =
    rightCoaction s X ≫ X ◁ ComonObj.comul (X := aObj s) := Comod.Hom.ext (LinearMap.ext fun x =>
  (assoc_lin X (aObj s) (aObj s) _).trans (X.coaction.coassoc x))

theorem rightCoaction_counit (X : Comod (ofBialgebra R H)) : rightCoaction s X ≫ X ◁ ComonObj.counit (X := aObj s) = (ρ_ X).inv :=
  Comod.Hom.ext (LinearMap.ext fun x => (LinearEquiv.eq_symm_apply (TensorProduct.rid R X.carrier)).2
    (X.coaction.rid_counit x))

/-- **The frame coaction** `δ_X : X ⟶ H ⊗ X`, natural in `X`. -/
noncomputable def frame : 𝟭 (Comod (ofBialgebra R H)) ⟶ tensorLeft (aObj s) where
  app X := MathlibExt.BraidedComodule.flipCoaction (rightCoaction s X)
  naturality X Y f := by
    change f ≫ MathlibExt.BraidedComodule.flipCoaction _ = MathlibExt.BraidedComodule.flipCoaction _ ≫ aObj s ◁ f
    simp only [MathlibExt.BraidedComodule.flipCoaction, reassoc_of% rightCoaction_naturality s f, Category.assoc,
      BraidedCategory.braiding_naturality_left_assoc, whisker_exchange]

end HopfTransmutation
