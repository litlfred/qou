import CompactQuantumMetrics.OqSU2Comodules
import Mathlib.CategoryTheory.Monoidal.Hopf_

set_option backward.isDefEq.respectTransparency false

/-!
# The braided Hopf algebra as an object of the category of comodules

`O_q(SU(2))` with the adjoint coaction, the braided product, its own coproduct and the braided antipode is a Hopf
object of the balanced braided category of its right comodules (`hopfObj`). A bi-invariant normalised
functional is a map to the unit object, invariant on both sides.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9
[majid1995].
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s

/-- The right comodules of `O_q(SU(2))`, `q = s²`. -/
abbrev Cat := Comod (ofBialgebra R (SU2 s))

noncomputable instance : BraidedCategory (Cat s) := Comod.braided (quasitriangular s)
noncomputable instance : MathlibExt.BalancedCategory (Cat s) := Comod.balanced (balancing s)

theorem sum_hopf₁ {α β γ δ₁ ε M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε]
    (F : α → β → γ → δ₁ → ε → M) :
    ∑ k, ∑ a, ∑ b, ∑ c, ∑ d, F k a b c d =
      ∑ a, ∑ b, ∑ d, ∑ c, ∑ k, F k a b c d := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.1, x.2.2.1, x.2.2.2.2, x.2.2.2.1, x.1),
    fun x => (x.2.2.2.2, x.1, x.2.1, x.2.2.2.1, x.2.2.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

/-- The adjoint coaction, as a linear map. -/
noncomputable def adL : A →ₗ[R] A ⊗[R] A := ad s

/-- The coaction of the tensor square, as a linear map. -/
noncomputable def adL₂ : A ⊗[R] A →ₗ[R] (A ⊗[R] A) ⊗[R] A := ad₂ s

section Coefficients

variable {s} {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s}

theorem comul_ad (hC : Corep C) (i j c d : ι) : Coalgebra.comul (R := R) (aS s (C i c) * C d j : SU2 s) =
    ∑ a, ∑ b, (aS s (C a c) * C d b : SU2 s) ⊗ₜ[R] (aS s (C i a) * C b j : SU2 s) :=
  (comul_corep (isCorep_mul (isCorep_antipode hC) hC) (c, d) (i, j)).trans (Fintype.sum_prod_type _)

theorem counit_ad (hC : Corep C) (i j c d : ι) : Coalgebra.counit (R := R) (aS s (C i c) * C d j : SU2 s) =
    if (c, d) = (i, j) then 1 else 0 :=
  counit_corep (isCorep_mul (isCorep_antipode hC) hC) (c, d) (i, j)

theorem antipode_mul_corep (hC : Corep C) (i j : ι) : ∑ a, (aS s (C i a) * C a j : SU2 s) = if i = j then 1 else 0 :=
  hC.antipode_mul i j
theorem mul_antipode_corep (hC : Corep C) (i j : ι) : ∑ a, (C i a * aS s (C a j) : SU2 s) = if i = j then 1 else 0 :=
  hC.mul_antipode i j

theorem adL_corep (hC : Corep C) (i j : ι) : adL s (C i j) =
    ∑ a, ∑ b, C a b ⊗ₜ[R] ((aS s (C i a) * C b j : SU2 s)) := ad_corep hC i j

theorem adL_coassoc (hC : Corep C) (i j : ι) :
    TensorProduct.assoc R A A A (TensorProduct.map (adL s) .id (adL s (C i j))) =
      TensorProduct.map .id Coalgebra.comul (adL s (C i j)) := by
  have h1 : (TensorProduct.assoc R A A A).toLinearMap (TensorProduct.map (adL s) .id (adL s (C i j))) =
      ∑ a, ∑ b, ∑ c, ∑ d, C c d ⊗ₜ[R] ((aS s (C a c) * C d b : SU2 s) ⊗ₜ[R] (aS s (C i a) * C b j : SU2 s)) := by
    simp only [adL_corep hC, map_sum, TensorProduct.map_tmul, TensorProduct.sum_tmul]; rfl
  refine h1.trans ((sum_swap₂₂ _).trans ?_)
  simp only [adL_corep hC, map_sum, TensorProduct.map_tmul, comul_ad hC, TensorProduct.tmul_sum]; rfl

theorem adL_counit (hC : Corep C) (i j : ι) :
    TensorProduct.rid R A (TensorProduct.map .id Coalgebra.counit (adL s (C i j))) = C i j := by
  have h1 : (TensorProduct.rid R A).toLinearMap (TensorProduct.map .id Coalgebra.counit (adL s (C i j))) =
      ∑ a, ∑ b, (if (a, b) = (i, j) then (1 : R) else 0) • C a b := by
    simp only [← counit_ad hC, adL_corep hC, map_sum, TensorProduct.map_tmul]; rfl
  refine h1.trans ?_
  simp [ite_and]

theorem counit_adL (hC : Corep C) (i j : ι) : Coalgebra.counit (R := R) (C i j) ⊗ₜ[R] (1 : SU2 s) =
    TensorProduct.map Coalgebra.counit .id (adL s (C i j)) := by
  simp only [adL_corep hC, map_sum, TensorProduct.map_tmul, counit_corep hC, LinearMap.id_apply,
    TensorProduct.ite_tmul, Finset.sum_ite_eq, Finset.mem_univ, if_true, TensorProduct.zero_tmul,
    ← TensorProduct.tmul_sum, antipode_mul_corep hC]
  split_ifs <;> simp

theorem comul_adL (hC : Corep C) (i j : ι) : adL₂ s (Coalgebra.comul (R := R) (C i j)) =
    TensorProduct.map Coalgebra.comul .id (adL s (C i j)) := by
  have h : ∀ k, adL₂ s (C i k ⊗ₜ C k j) = ∑ a, ∑ b, ∑ c, ∑ d,
      (C a b ⊗ₜ[R] C c d) ⊗ₜ[R] (aS s (C i a) * (C b k * aS s (C k c)) * C d j : SU2 s) := fun k => by
    refine (ad₂_corep hC hC i k k j).trans ?_
    simp only [mul_assoc]; rfl
  rw [comul_corep hC, adL_corep hC]
  simp only [map_sum, TensorProduct.map_tmul, comul_corep hC, LinearMap.id_apply, TensorProduct.sum_tmul, h]
  rw [sum_hopf₁]
  simp only [← TensorProduct.tmul_sum, ← Finset.sum_mul, ← Finset.mul_sum, mul_antipode_corep hC, mul_ite, ite_mul,
    _root_.mul_one, mul_zero, zero_mul, TensorProduct.tmul_ite, TensorProduct.tmul_zero, Finset.sum_ite_irrel,
    Finset.sum_const_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_comm

end Coefficients

variable {s} in
theorem ext_corep' {N : Type*} [AddCommMonoid N] [Module R N] {f g : A →ₗ[R] N}
    (h : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → SU2 s), Corep C → ∀ i j, f (C i j) = g (C i j)) : f = g :=
  ext_corep h

/-- The adjoint coaction `a ↦ a₂ ⊗ S(a₁) a₃`. -/
noncomputable def adC : Coaction R A A where
  ρ := adL s
  coassoc := LinearMap.congr_fun (f := (TensorProduct.assoc R A A A).toLinearMap ∘ₗ
    TensorProduct.map (adL s) .id ∘ₗ adL s) (g := TensorProduct.map .id Coalgebra.comul ∘ₗ adL s)
    (ext_corep' fun n C hC i j => adL_coassoc hC i j)
  rid_counit := LinearMap.congr_fun (f := (TensorProduct.rid R A).toLinearMap ∘ₗ
    TensorProduct.map .id Coalgebra.counit ∘ₗ adL s) (g := .id) (ext_corep' fun n C hC i j => adL_counit hC i j)

/-- `O_q(SU(2))` with its adjoint coaction, as a comodule. -/
noncomputable def aObj : Cat s := ⟨SU2 s, adC s⟩

/-- The braided product, as a map of comodules. -/
noncomputable def mulC : aObj s ⊗ aObj s ⟶ aObj s :=
  Comod.homMk (bmul s : A ⊗[R] A →ₗ[R] A) (LinearMap.ext fun t => ad_bmul t)

/-- The unit, as a map of comodules. -/
noncomputable def oneC : 𝟙_ (Cat s) ⟶ aObj s :=
  Comod.homMk (LinearMap.toSpanSingleton R A 1) (LinearMap.ext_ring (by
    change ad s ((1 : R) • (1 : OqSU2 R (s ^ 2))) = ((1 : R) • (1 : OqSU2 R (s ^ 2))) ⊗ₜ[R] (1 : OqSU2 R (s ^ 2))
    rw [one_smul, ad_one]))

/-- The counit, as a map of comodules. -/
noncomputable def epsC : aObj s ⟶ 𝟙_ (Cat s) :=
  Comod.homMk (Coalgebra.counit : A →ₗ[R] R) (ext_corep' fun n C hC i j => counit_adL hC i j)

/-- The coproduct, as a map of comodules. -/
noncomputable def comulC : aObj s ⟶ aObj s ⊗ aObj s :=
  Comod.homMk (Coalgebra.comul : A →ₗ[R] A ⊗[R] A) (ext_corep' fun n C hC i j => comul_adL hC i j)

/-- The braided antipode, as a map of comodules. -/
noncomputable def antC : aObj s ⟶ aObj s :=
  Comod.homMk (bS s : A →ₗ[R] A) (LinearMap.ext fun t => ad_bS t)

/-! ### The Hopf object -/

/-- The associator is the one of modules. -/
theorem assoc_lin (X Y Z : Cat s) (t : (X.carrier ⊗[R] Y.carrier) ⊗[R] Z.carrier) :
    (α_ X Y Z).hom.lin t = TensorProduct.assoc R X.carrier Y.carrier Z.carrier t :=
  Comod.assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction t

theorem assoc_inv_lin (X Y Z : Cat s) (t : X.carrier ⊗[R] (Y.carrier ⊗[R] Z.carrier)) :
    (α_ X Y Z).inv.lin t = (TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t := by
  have h := congrArg (fun f => Comod.Hom.lin f ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t))
    (α_ X Y Z).hom_inv_id
  change (α_ X Y Z).inv.lin ((α_ X Y Z).hom.lin _) = _ at h
  rw [assoc_lin, LinearEquiv.apply_symm_apply] at h
  exact h

/-- The adjoint braiding, as a linear map. -/
noncomputable def braidL : A ⊗[R] A →ₗ[R] A ⊗[R] A := adBraid s

theorem braid_lin (t : A ⊗[R] A) : (β_ (aObj s) (aObj s)).hom.lin t = braidL s t := rfl

/-- The braided product, as a linear map. -/
noncomputable def mulL : A ⊗[R] A →ₗ[R] A := bmul s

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
    change bmul s (((a • (1 : OqSU2 R (s ^ 2))) : OqSU2 R (s ^ 2)) ⊗ₜ (b : OqSU2 R (s ^ 2))) = a • (b : OqSU2 R (s ^ 2))
    rw [← TensorProduct.smul_tmul', map_smul, one_bmul])
  mul_one := Comod.Hom.ext (TensorProduct.ext' fun b a => by
    change bmul s ((b : OqSU2 R (s ^ 2)) ⊗ₜ ((a • (1 : OqSU2 R (s ^ 2))) : OqSU2 R (s ^ 2))) = a • (b : OqSU2 R (s ^ 2))
    rw [TensorProduct.tmul_smul, map_smul, bmul_one])
  mul_assoc := Comod.Hom.ext (LinearMap.ext fun t => by
    change bmul s (TensorProduct.map (bmul s) .id t) = bmul s (TensorProduct.map .id (bmul s) ((α_ (aObj s) (aObj s) (aObj s)).hom.lin t))
    rw [assoc_lin]
    refine LinearMap.congr_fun (f := (bmul s : A ⊗[R] A →ₗ[R] A) ∘ₗ TensorProduct.map (bmul s : A ⊗[R] A →ₗ[R] A) .id)
      (g := (bmul s : A ⊗[R] A →ₗ[R] A) ∘ₗ TensorProduct.map .id (bmul s : A ⊗[R] A →ₗ[R] A) ∘ₗ
        (TensorProduct.assoc R A A A).toLinearMap) (TensorProduct.ext_threefold fun a b c => ?_) t
    exact bmul_assoc a b c)

theorem counit_law₁ (a : SU2 s) : TensorProduct.map Coalgebra.counit .id (Coalgebra.comul (R := R) a) =
    (1 : R) ⊗ₜ[R] a := Coalgebra.rTensor_counit_comul a
theorem counit_law₂ (a : SU2 s) : TensorProduct.map .id Coalgebra.counit (Coalgebra.comul (R := R) a) =
    a ⊗ₜ[R] (1 : R) := Coalgebra.lTensor_counit_comul a
theorem coassoc_law (a : SU2 s) : TensorProduct.map .id Coalgebra.comul (Coalgebra.comul (R := R) a) =
    TensorProduct.assoc R A A A (TensorProduct.map Coalgebra.comul .id (Coalgebra.comul (R := R) a)) :=
  (Coalgebra.coassoc_apply a).symm
theorem counit_bmul' (a b : SU2 s) : Coalgebra.counit (R := R) (mulL s (a ⊗ₜ b)) =
    Coalgebra.counit (R := R) a * Coalgebra.counit (R := R) b := (counit_bmul _).trans rfl

noncomputable instance : ComonObj (aObj s) where
  counit := epsC s
  comul := comulC s
  counit_comul := Comod.Hom.ext (LinearMap.ext fun a => counit_law₁ s a)
  comul_counit := Comod.Hom.ext (LinearMap.ext fun a => counit_law₂ s a)
  comul_assoc := Comod.Hom.ext (LinearMap.ext fun a =>
    (coassoc_law s a).trans (assoc_lin s (aObj s) (aObj s) (aObj s) _).symm)

theorem tensorμ_lin (t : (A ⊗[R] A) ⊗[R] (A ⊗[R] A)) :
    TensorProduct.map (mulL s) (mulL s) ((tensorμ (aObj s) (aObj s) (aObj s) (aObj s)).lin t) = bmul₂ s t := by
  have h1 : (α_ (aObj s) (aObj s) (aObj s)).hom.lin = (TensorProduct.assoc R A A A).toLinearMap :=
    LinearMap.ext (assoc_lin s _ _ _)
  have h2 : (α_ (aObj s) (aObj s) (aObj s)).inv.lin = (TensorProduct.assoc R A A A).symm.toLinearMap :=
    LinearMap.ext (assoc_inv_lin s _ _ _)
  change TensorProduct.map (mulL s) (mulL s) ((α_ (aObj s) (aObj s) (aObj s ⊗ aObj s)).inv.lin
    (TensorProduct.map .id (α_ (aObj s) (aObj s) (aObj s)).hom.lin (TensorProduct.map .id
      (TensorProduct.map (braidL s) .id) (TensorProduct.map .id (α_ (aObj s) (aObj s) (aObj s)).inv.lin
        ((α_ (aObj s) (aObj s) (aObj s ⊗ aObj s)).hom.lin t))))) = _
  rw [assoc_lin, assoc_inv_lin, h1, h2]
  refine congrArg (fun x => TensorProduct.map (mulL s) (mulL s) ((TensorProduct.assoc R A A (A ⊗[R] A)).symm x)) ?_
  exact map_id₃ _ _ _ _

theorem antipode_law_left' {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s} (hC : Corep C) (i j : ι)
    (f : A →ₗ[R] A) (h : ∑ k, mulL s (f (C i k) ⊗ₜ C k j) = if i = j then 1 else 0) :
    mulL s (TensorProduct.map f .id (Coalgebra.comul (R := R) (C i j))) =
      Coalgebra.counit (R := R) (C i j) • (1 : SU2 s) := by
  rw [comul_corep hC, counit_corep hC, map_sum, map_sum, ite_smul, one_smul, zero_smul, ← h]; rfl

theorem antipode_law_right' {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s} (hC : Corep C) (i j : ι)
    (f : A →ₗ[R] A) (h : ∑ k, mulL s (C i k ⊗ₜ f (C k j)) = if i = j then 1 else 0) :
    mulL s (TensorProduct.map .id f (Coalgebra.comul (R := R) (C i j))) =
      Coalgebra.counit (R := R) (C i j) • (1 : SU2 s) := by
  rw [comul_corep hC, counit_corep hC, map_sum, map_sum, ite_smul, one_smul, zero_smul, ← h]; rfl

/-- **The braided Hopf algebra of `O_q(SU(2))`, as a Hopf object of its category of comodules.** -/
noncomputable instance hopfObj : HopfObj (aObj s) where
  mul_comul := Comod.Hom.ext (LinearMap.ext fun t => (coprod_bmul t).trans (tensorμ_lin s _).symm)
  one_comul := Comod.Hom.ext (LinearMap.ext_ring (by
    change Coalgebra.comul (R := R) ((1 : R) • (1 : SU2 s)) = ((1 : R) • (1 : SU2 s)) ⊗ₜ[R] ((1 : R) • (1 : SU2 s))
    rw [one_smul, Bialgebra.comul_one]; rfl))
  mul_counit := Comod.Hom.ext (TensorProduct.ext' fun a b => counit_bmul' s a b)
  one_counit := Comod.Hom.ext (LinearMap.ext_ring (by
    change Coalgebra.counit (R := R) ((1 : R) • (1 : SU2 s)) = 1
    rw [one_smul, Bialgebra.counit_one]))
  antipode := antC s
  antipode_left := Comod.Hom.ext (ext_corep' fun n C hC i j =>
    antipode_law_left' s hC i j (bS s) (bmul_antipode_left hC i j))
  antipode_right := Comod.Hom.ext (ext_corep' fun n C hC i j =>
    antipode_law_right' s hC i j (bS s) (bmul_antipode_right hC i j))

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
