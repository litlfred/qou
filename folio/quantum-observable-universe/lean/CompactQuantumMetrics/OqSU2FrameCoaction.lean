import CompactQuantumMetrics.OqSU2HopfObject
import MathlibExt.BraidedComoduleFlip

set_option backward.isDefEq.respectTransparency false

/-!
# The coaction of the braided Hopf algebra on every comodule, and the Haar functional

Every right comodule `X` of `O_q(SU(2))` has the coaction `x ↦ x₀ ⊗ x₁`, a map of comodules from `X` to
`X ⊗ A` where `A` has the adjoint coaction (`rightCoaction`). With the braiding and the braided antipode it is
a left coaction `X ⟶ A ⊗ X`, natural in `X` (`frame`), coassociative and counital.

A normalised bi-invariant functional is a map of comodules `A ⟶ 𝟙`, invariant on both sides (`haarC`).
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s

/-- `b ⊗ a ↦ a₂ ⊗ b S(a₁) a₃`. -/
noncomputable def adMul : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ (TensorProduct.leftComm R A A A).toLinearMap ∘ₗ
    TensorProduct.map .id (adL s)

variable {s} in
theorem adMul_comul_corep {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s} (hC : Corep C) (i j : ι) :
    adMul s (Coalgebra.comul (R := R) (C i j)) = Coalgebra.comul (R := R) (C i j) := by
  have h : ∀ k, adMul s (C i k ⊗ₜ C k j) =
      ∑ a, ∑ b, C a b ⊗ₜ[R] ((C i k * aS s (C k a)) * C b j : SU2 s) := fun k => by
    change TensorProduct.map .id (LinearMap.mul' R A) ((TensorProduct.leftComm R A A A).toLinearMap
      (C i k ⊗ₜ[R] adL s (C k j))) = _
    rw [adL_corep hC]
    simp only [TensorProduct.tmul_sum, map_sum, mul_assoc]; rfl
  rw [comul_corep hC, map_sum]
  simp only [h]
  refine (sum_rot₃ fun a b k => C a b ⊗ₜ[R] ((C i k * aS s (C k a)) * C b j : SU2 s)).symm.trans ?_
  simp only [← TensorProduct.tmul_sum, ← Finset.sum_mul, mul_antipode_corep hC, ite_mul, _root_.one_mul, zero_mul,
    TensorProduct.tmul_ite, TensorProduct.tmul_zero, Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]

theorem adMul_comul (a : SU2 s) : adMul s (Coalgebra.comul (R := R) a) = Coalgebra.comul (R := R) a :=
  LinearMap.congr_fun (f := adMul s ∘ₗ Coalgebra.comul) (ext_corep' fun _ _ hC i j => adMul_comul_corep hC i j) a

theorem tensor_adL {V : Type*} [AddCommGroup V] [Module R V] (ρ : V →ₗ[R] V ⊗[R] A) (t : V ⊗[R] A) :
    TensorProduct.map .id (LinearMap.mul' R A) (TensorProduct.tensorTensorTensorComm R V A A A
      (TensorProduct.map ρ (adL s) t)) = (TensorProduct.assoc R V A A).symm (TensorProduct.map .id (adMul s)
        (TensorProduct.assoc R V A A (TensorProduct.map ρ .id t))) := by
  have h : TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ (TensorProduct.tensorTensorTensorComm R V A A A).toLinearMap =
      (TensorProduct.assoc R V A A).symm.toLinearMap ∘ₗ TensorProduct.map .id
        (TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ (TensorProduct.leftComm R A A A).toLinearMap) ∘ₗ
          (TensorProduct.assoc R V A (A ⊗[R] A)).toLinearMap := by
    refine TensorProduct.ext_fourfold' fun _ _ _ _ => rfl
  refine LinearMap.congr_fun (f := (TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R V A A A).toLinearMap) ∘ₗ TensorProduct.map ρ (adL s))
    (g := (TensorProduct.assoc R V A A).symm.toLinearMap ∘ₗ TensorProduct.map .id (adMul s) ∘ₗ
      (TensorProduct.assoc R V A A).toLinearMap ∘ₗ TensorProduct.map ρ .id) (TensorProduct.ext' fun v a => ?_) t
  rw [h]
  change (TensorProduct.assoc R V A A).symm (TensorProduct.map .id _ (TensorProduct.assoc R V A (A ⊗[R] A)
    (ρ v ⊗ₜ[R] adL s a))) = (TensorProduct.assoc R V A A).symm (TensorProduct.map .id (adMul s)
      (TensorProduct.assoc R V A A (ρ v ⊗ₜ[R] a)))
  refine congrArg _ ?_
  generalize ρ v = x
  exact LinearMap.congr_fun (f := TensorProduct.map .id (TensorProduct.map .id (LinearMap.mul' R A) ∘ₗ
      (TensorProduct.leftComm R A A A).toLinearMap) ∘ₗ (TensorProduct.assoc R V A (A ⊗[R] A)).toLinearMap ∘ₗ
        (TensorProduct.mk R (V ⊗[R] A) (A ⊗[R] A)).flip (adL s a))
    (g := TensorProduct.map .id (adMul s) ∘ₗ (TensorProduct.assoc R V A A).toLinearMap ∘ₗ
      (TensorProduct.mk R (V ⊗[R] A) A).flip a) (TensorProduct.ext' fun _ _ => rfl) x

theorem right_colinear {V : Type*} [AddCommGroup V] [Module R V] (X : Coaction R A V) (x : V) :
    TensorProduct.map .id (LinearMap.mul' R A) (TensorProduct.tensorTensorTensorComm R V A A A
      (TensorProduct.map X.ρ (adL s) (X.ρ x))) = TensorProduct.map X.ρ .id (X.ρ x) := by
  rw [tensor_adL, LinearEquiv.symm_apply_eq, X.coassoc]
  exact LinearMap.congr_fun (f := TensorProduct.map .id (adMul s) ∘ₗ TensorProduct.map .id Coalgebra.comul)
    (g := TensorProduct.map .id Coalgebra.comul) (TensorProduct.ext' fun v a =>
      congrArg (v ⊗ₜ[R] ·) (adMul_comul s a)) (X.ρ x)

/-- The coaction of a comodule, as a map of comodules `X ⟶ X ⊗ A`. -/
noncomputable def rightCoaction (X : Cat s) : X ⟶ X ⊗ aObj s :=
  Comod.homMk X.coaction.ρ (LinearMap.ext fun x => right_colinear s X.coaction x)

theorem rightCoaction_naturality {X Y : Cat s} (f : X ⟶ Y) :
    f ≫ rightCoaction s Y = rightCoaction s X ≫ f ▷ aObj s := Comod.Hom.ext (Comod.hom_comm f)

theorem rightCoaction_coassoc (X : Cat s) : rightCoaction s X ≫ rightCoaction s X ▷ aObj s ≫ (α_ _ _ _).hom =
    rightCoaction s X ≫ X ◁ ComonObj.comul (X := aObj s) := Comod.Hom.ext (LinearMap.ext fun x =>
  (assoc_lin s X (aObj s) (aObj s) _).trans (X.coaction.coassoc x))

theorem rightCoaction_counit (X : Cat s) : rightCoaction s X ≫ X ◁ ComonObj.counit (X := aObj s) = (ρ_ X).inv :=
  Comod.Hom.ext (LinearMap.ext fun x => (LinearEquiv.eq_symm_apply (TensorProduct.rid R X.carrier)).2
    (X.coaction.rid_counit x))

/-- **The frame coaction** `δ_X : X ⟶ A ⊗ X`, natural in `X`. -/
noncomputable def frame : 𝟭 (Cat s) ⟶ tensorLeft (aObj s) where
  app X := MathlibExt.BraidedComodule.flipCoaction (rightCoaction s X)
  naturality X Y f := by
    change f ≫ MathlibExt.BraidedComodule.flipCoaction _ = MathlibExt.BraidedComodule.flipCoaction _ ≫ aObj s ◁ f
    simp only [MathlibExt.BraidedComodule.flipCoaction, reassoc_of% rightCoaction_naturality s f, Category.assoc,
      BraidedCategory.braiding_naturality_left_assoc, whisker_exchange]

variable {s} {h : OqSU2 R (s ^ 2) →ₗ[R] R}

theorem haar_colinear (hh : IsHaar s h) (a : SU2 s) :
    h a ⊗ₜ[R] (1 : SU2 s) = TensorProduct.map (h : A →ₗ[R] R) .id (adL s a) := by
  have h1 : TensorProduct.lid R A (TensorProduct.map (h : A →ₗ[R] R) .id (adL s a)) = h a • (1 : SU2 s) :=
    haar_ad hh a
  rw [← LinearEquiv.eq_symm_apply, TensorProduct.lid_symm_apply] at h1
  rw [h1, TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]

/-- The Haar functional, as a map of comodules. -/
noncomputable def haarC (hh : IsHaar s h) : aObj s ⟶ 𝟙_ (Cat s) :=
  Comod.homMk (h : A →ₗ[R] R) (LinearMap.ext fun a => haar_colinear hh a)

theorem haar_left_law (hh : IsHaar s h) (a : SU2 s) :
    TensorProduct.rid R A (TensorProduct.map .id (h : A →ₗ[R] R) (Coalgebra.comul (R := R) a)) = h a • (1 : SU2 s) := by
  refine LinearMap.congr_fun (f := (TensorProduct.rid R A).toLinearMap ∘ₗ TensorProduct.map .id (h : A →ₗ[R] R) ∘ₗ
    Coalgebra.comul) (g := LinearMap.toSpanSingleton R A 1 ∘ₗ (h : A →ₗ[R] R)) (ext_corep' fun n C hC i j => ?_) a
  change (TensorProduct.rid R A).toLinearMap (TensorProduct.map .id (h : A →ₗ[R] R)
    (Coalgebra.comul (R := R) (C i j))) = h (C i j) • (1 : SU2 s)
  rw [comul_corep hC, map_sum, map_sum]
  exact hh.left n C hC i j

theorem lid_corep {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s} (hC : Corep C) (f : A →ₗ[R] R) (i j : ι) :
    TensorProduct.lid R A (TensorProduct.map f .id (Coalgebra.comul (R := R) (C i j))) = ∑ k, f (C i k) • C k j := by
  change (TensorProduct.lid R A).toLinearMap (TensorProduct.map f .id (Coalgebra.comul (R := R) (C i j))) = _
  rw [comul_corep hC, map_sum, map_sum]; rfl

theorem haar_right_law (hh : IsHaar s h) (a : SU2 s) :
    TensorProduct.lid R A (TensorProduct.map (h : A →ₗ[R] R) .id (Coalgebra.comul (R := R) a)) = h a • (1 : SU2 s) := by
  refine LinearMap.congr_fun (f := (TensorProduct.lid R A).toLinearMap ∘ₗ TensorProduct.map (h : A →ₗ[R] R) .id ∘ₗ
    Coalgebra.comul) (g := LinearMap.toSpanSingleton R A 1 ∘ₗ (h : A →ₗ[R] R)) (ext_corep' fun n C hC i j => ?_) a
  exact (lid_corep hC h i j).trans (hh.right n C hC i j)

theorem haarC_left (hh : IsHaar s h) : ComonObj.comul (X := aObj s) ≫ aObj s ◁ haarC hh ≫ (ρ_ (aObj s)).hom =
    haarC hh ≫ MonObj.one (X := aObj s) := Comod.Hom.ext (LinearMap.ext fun a => haar_left_law hh a)

theorem haarC_right (hh : IsHaar s h) : ComonObj.comul (X := aObj s) ≫ haarC hh ▷ aObj s ≫ (λ_ (aObj s)).hom =
    haarC hh ≫ MonObj.one (X := aObj s) := Comod.Hom.ext (LinearMap.ext fun a => haar_right_law hh a)

theorem haarC_antipode (hh : IsHaar s h) : HopfObj.antipode (X := aObj s) ≫ haarC hh = haarC hh :=
  Comod.Hom.ext (LinearMap.ext fun a => haar_bS hh a)

theorem haarC_one (hh : IsHaar s h) : MonObj.one (X := aObj s) ≫ haarC hh = 𝟙 _ :=
  Comod.Hom.ext (LinearMap.ext_ring (by
    change h ((1 : R) • (1 : OqSU2 R (s ^ 2))) = 1
    rw [one_smul, hh.one]))

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
