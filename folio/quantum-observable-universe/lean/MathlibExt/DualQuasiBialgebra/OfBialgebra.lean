import MathlibExt.DualQuasiBialgebra.ComoduleCategory
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor

/-!
# The comodules of a bialgebra

A bialgebra `H` over a commutative ring `R` is a dual quasi-bialgebra with trivial 3-cocycle
(`DualQuasiBialgebra.ofBialgebra`), so its right comodules form a monoidal category. The associator is the
one of modules.

* `Quasitriangular.ofBialgebra`: a convolution-invertible form `r` on `H` with `r(a b, c) = r(a, c₁) r(b, c₂)`,
  `r(a, b c) = r(a₁, c) r(a₂, b)` and `b₁ a₁ r(a₂, b₂) = r(a₁, b₁) a₂ b₂` makes this category braided.
* `Comod.forget`: the category of comodules is `R`-linear, and the underlying module is a faithful, linear,
  monoidal functor.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section Bialgebra

variable {R H : Type*} [CommRing R] [Ring H] [Bialgebra R H]

theorem map_mul_comm (x y : H ⊗[R] H) : TensorProduct.map (LinearMap.mul' R H) (LinearMap.mul' R H)
    (TensorProduct.tensorTensorTensorComm R H H H H (x ⊗ₜ y)) = x * y := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb, add_mul]
  | tmul a a' =>
    induction y using TensorProduct.induction_on with
    | zero => simp
    | add a b ha hb => simp only [TensorProduct.tmul_add, map_add, ha, hb, mul_add]
    | tmul b b' => simp

variable (R H) in
/-- The product of a bialgebra, as a map of coalgebras. -/
noncomputable def mulHom : H ⊗[R] H →ₗc[R] H where
  toLinearMap := LinearMap.mul' R H
  counit_comp := TensorProduct.ext' fun a b => by
    change counit (R := R) (a * b) = counit (R := R) (a ⊗ₜ[R] b)
    rw [Bialgebra.counit_mul, TensorProduct.counit_tmul, smul_eq_mul, mul_comm]
  map_comp_comul := TensorProduct.ext' fun a b => by
    change TensorProduct.map (LinearMap.mul' R H) (LinearMap.mul' R H) (comul (R := R) (a ⊗ₜ[R] b)) =
      comul (R := R) (a * b)
    rw [Bialgebra.comul_mul, TensorProduct.comul_tmul]
    exact map_mul_comm _ _

@[simp] theorem mulHom_tmul (a b : H) : mulHom R H (a ⊗ₜ b) = a * b := rfl

variable (R H) in
/-- A bialgebra, as a dual quasi-bialgebra with trivial 3-cocycle. -/
noncomputable def ofBialgebra : DualQuasiBialgebra R H where
  mul := mulHom R H
  one := 1
  counit_one := Bialgebra.counit_one
  comul_one := Bialgebra.comul_one
  one_mul := _root_.one_mul
  mul_one := _root_.mul_one
  φ := 1
  quasi_assoc t := by
    change mulHom R H (right₃ _ (actR 1 t)) = mulHom R H (left₃ _ (actL 1 t))
    rw [actR_one, actL_one]
    refine LinearMap.congr_fun (f := LinearMap.mul' R H ∘ₗ (right₃ (mulHom R H)).toLinearMap)
      (g := LinearMap.mul' R H ∘ₗ (left₃ (mulHom R H)).toLinearMap)
      (TensorProduct.ext_threefold' fun a b c => ?_) t
    exact (mul_assoc a b c).symm
  cocycle := by simp only [map_one, _root_.mul_one]
  φ_one a b := by
    change counit (R := R) (a ⊗ₜ[R] ((1 : H) ⊗ₜ[R] b)) = _
    simp [TensorProduct.counit_tmul, mul_comm]

variable (R H) in
/-- `(a ⊗ a') ⊗ ((b ⊗ b') ⊗ (c ⊗ c')) ↦ (a ⊗ (b ⊗ c)) ⊗ (a' ⊗ (b' ⊗ c'))`, the order of the legs in the
comultiplication of `H ⊗ (H ⊗ H)`. -/
noncomputable def legs₃ : (H ⊗[R] H) ⊗[R] ((H ⊗[R] H) ⊗[R] (H ⊗[R] H)) →ₗ[R]
    (H ⊗[R] (H ⊗[R] H)) ⊗[R] (H ⊗[R] (H ⊗[R] H)) :=
  (TensorProduct.tensorTensorTensorComm R H H (H ⊗[R] H) (H ⊗[R] H)).toLinearMap ∘ₗ
    TensorProduct.map .id (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap

theorem comul₃ (a b c : H) : comul (R := R) (a ⊗ₜ[R] (b ⊗ₜ[R] c)) =
    legs₃ R H (comul a ⊗ₜ (comul b ⊗ₜ comul c)) := by
  rw [TensorProduct.comul_tmul, TensorProduct.comul_tmul]; rfl

theorem comm_mk (u v : H ⊗[R] H →ₗ[R] R) (p q : H) (z : H ⊗[R] H) :
    TensorProduct.map u v (TensorProduct.tensorTensorTensorComm R H H H H ((p ⊗ₜ q) ⊗ₜ z)) =
      TensorProduct.map (u ∘ₗ TensorProduct.mk R H H p) (v ∘ₗ TensorProduct.mk R H H q) z :=
  LinearMap.congr_fun (f := TensorProduct.map u v ∘ₗ
    (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ TensorProduct.mk R _ _ (p ⊗ₜ q))
    (g := TensorProduct.map (u ∘ₗ TensorProduct.mk R H H p) (v ∘ₗ TensorProduct.mk R H H q))
    (TensorProduct.ext' fun _ _ => rfl) z

theorem comm_mk' (u v : H ⊗[R] H →ₗ[R] R) (p q : H) (z : H ⊗[R] H) :
    TensorProduct.map u v (TensorProduct.tensorTensorTensorComm R H H H H (z ⊗ₜ (p ⊗ₜ q))) =
      TensorProduct.map (u ∘ₗ (TensorProduct.mk R H H).flip p) (v ∘ₗ (TensorProduct.mk R H H).flip q) z :=
  LinearMap.congr_fun (f := TensorProduct.map u v ∘ₗ
    (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ (TensorProduct.mk R _ _).flip (p ⊗ₜ q))
    (g := TensorProduct.map (u ∘ₗ (TensorProduct.mk R H H).flip p) (v ∘ₗ (TensorProduct.mk R H H).flip q))
    (TensorProduct.ext' fun _ _ => rfl) z

theorem conv_left (u : H ⊗[R] H →ₗ[R] R) (a b c : H) :
    TensorProduct.lid R R (TensorProduct.map (u ∘ₗ (pairAC R H).toLinearMap)
        (u ∘ₗ (dropL R H (H ⊗[R] H)).toLinearMap) (comul (R := R) (a ⊗ₜ[R] (b ⊗ₜ[R] c)))) =
      TensorProduct.lid R R (TensorProduct.map
        (u ∘ₗ TensorProduct.mk R H H a) (u ∘ₗ TensorProduct.mk R H H b) (comul c)) := by
  have h : TensorProduct.map (u ∘ₗ (pairAC R H).toLinearMap) (u ∘ₗ (dropL R H (H ⊗[R] H)).toLinearMap) ∘ₗ
      legs₃ R H = TensorProduct.map u u ∘ₗ (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map ((TensorProduct.rid R H).toLinearMap ∘ₗ TensorProduct.map .id counit)
          ((TensorProduct.lid R H).toLinearMap ∘ₗ TensorProduct.map counit .id)) .id ∘ₗ
        (TensorProduct.assoc R (H ⊗[R] H) (H ⊗[R] H) (H ⊗[R] H)).symm.toLinearMap := by
    ext a a' b b' c c'
    change u (pairAC R H (a ⊗ₜ (b ⊗ₜ c))) ⊗ₜ[R] u (dropL R H (H ⊗[R] H) (a' ⊗ₜ (b' ⊗ₜ c'))) =
      u ((counit (R := R) a' • a) ⊗ₜ c) ⊗ₜ[R] u ((counit (R := R) b • b') ⊗ₜ c')
    rw [pairAC_tmul, dropL_tmul, ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul', map_smul, map_smul,
      map_smul, map_smul, TensorProduct.smul_tmul_smul, TensorProduct.smul_tmul_smul, mul_comm]
  rw [comul₃]
  refine congrArg _ ((LinearMap.congr_fun h _).trans ?_)
  have h1 : TensorProduct.rid R H (TensorProduct.map .id counit (comul (R := R) a)) = a :=
    (congrArg _ (Coalgebra.lTensor_counit_comul (R := R) a)).trans (by simp)
  have h2 : TensorProduct.lid R H (TensorProduct.map counit .id (comul (R := R) b)) = b :=
    (congrArg _ (Coalgebra.rTensor_counit_comul (R := R) b)).trans (by simp)
  refine Eq.trans ?_ (comm_mk u u a b (comul c))
  change TensorProduct.map u u (TensorProduct.tensorTensorTensorComm R H H H H
    ((TensorProduct.rid R H (TensorProduct.map .id counit (comul (R := R) a)) ⊗ₜ
      TensorProduct.lid R H (TensorProduct.map counit .id (comul (R := R) b))) ⊗ₜ comul c)) = _
  rw [h1, h2]

theorem conv_right (u : H ⊗[R] H →ₗ[R] R) (a b c : H) :
    TensorProduct.lid R R (TensorProduct.map (u ∘ₗ (pairAC R H).toLinearMap)
        (u ∘ₗ (init₃ R H H).toLinearMap) (comul (R := R) (a ⊗ₜ[R] (b ⊗ₜ[R] c)))) =
      TensorProduct.lid R R (TensorProduct.map
        (u ∘ₗ (TensorProduct.mk R H H).flip c) (u ∘ₗ (TensorProduct.mk R H H).flip b) (comul a)) := by
  have h : TensorProduct.map (u ∘ₗ (pairAC R H).toLinearMap) (u ∘ₗ (init₃ R H H).toLinearMap) ∘ₗ
      legs₃ R H = TensorProduct.map u u ∘ₗ (TensorProduct.tensorTensorTensorComm R H H H H).toLinearMap ∘ₗ
        TensorProduct.map .id ((TensorProduct.comm R H H).toLinearMap ∘ₗ
          TensorProduct.map ((TensorProduct.lid R H).toLinearMap ∘ₗ TensorProduct.map counit .id)
          ((TensorProduct.rid R H).toLinearMap ∘ₗ TensorProduct.map .id counit)) := by
    ext a a' b b' c c'
    change u (pairAC R H (a ⊗ₜ (b ⊗ₜ c))) ⊗ₜ[R] u (a' ⊗ₜ (counit (R := R) c' • b')) =
      u (a ⊗ₜ (counit (R := R) c' • c)) ⊗ₜ[R] u (a' ⊗ₜ (counit (R := R) b • b'))
    rw [pairAC_tmul, TensorProduct.tmul_smul, TensorProduct.tmul_smul, TensorProduct.tmul_smul, map_smul, map_smul,
      map_smul, map_smul, TensorProduct.smul_tmul_smul, TensorProduct.smul_tmul_smul, mul_comm]
  rw [comul₃]
  refine congrArg _ ((LinearMap.congr_fun h _).trans ?_)
  have h1 : TensorProduct.rid R H (TensorProduct.map .id counit (comul (R := R) c)) = c :=
    (congrArg _ (Coalgebra.lTensor_counit_comul (R := R) c)).trans (by simp)
  have h2 : TensorProduct.lid R H (TensorProduct.map counit .id (comul (R := R) b)) = b :=
    (congrArg _ (Coalgebra.rTensor_counit_comul (R := R) b)).trans (by simp)
  refine Eq.trans ?_ (comm_mk' u u c b (comul a))
  change TensorProduct.map u u (TensorProduct.tensorTensorTensorComm R H H H H
    (comul a ⊗ₜ (TensorProduct.rid R H (TensorProduct.map .id counit (comul (R := R) c)) ⊗ₜ
      TensorProduct.lid R H (TensorProduct.map counit .id (comul (R := R) b))))) = _
  rw [h1, h2]

/-- **A coquasitriangular bialgebra** gives a dual quasitriangular structure. -/
noncomputable def Quasitriangular.ofBialgebra (r : (Functional R (H ⊗[R] H))ˣ)
    (h_left : ∀ a b c, r.1 ((a * b) ⊗ₜ c) = TensorProduct.lid R R (TensorProduct.map
      (r.1.lin ∘ₗ TensorProduct.mk R H H a) (r.1.lin ∘ₗ TensorProduct.mk R H H b) (comul c)))
    (h_right : ∀ a b c, r.1 (a ⊗ₜ (b * c)) = TensorProduct.lid R R (TensorProduct.map
      (r.1.lin ∘ₗ (TensorProduct.mk R H H).flip c) (r.1.lin ∘ₗ (TensorProduct.mk R H H).flip b) (comul a)))
    (h_comm : ∀ t, mulHom R H (swap R H H (actR r.1 t)) = mulHom R H (actL r.1 t)) :
    Quasitriangular (DualQuasiBialgebra.ofBialgebra R H) where
  r := r
  hexagon_left := by
    change pullUnits (left₃ (mulHom R H)) r = pullUnits _ 1 * _ * (pullUnits _ 1)⁻¹ * _ * 1
    simp only [map_one, _root_.one_mul, inv_one, _root_.mul_one]
    refine Units.ext (Convolution.ext (LinearMap.congr_fun (TensorProduct.ext_threefold' fun a b c => ?_)))
    refine (h_left a b c).trans ?_
    exact ((functional_mul_apply _ _ _).trans (conv_left r.1.lin a b c)).symm
  hexagon_right := by
    change pullUnits (right₃ (mulHom R H)) r = (pullUnits _ 1)⁻¹ * _ * pullUnits _ 1 * _ * 1⁻¹
    simp only [map_one, _root_.one_mul, inv_one, _root_.mul_one]
    refine Units.ext (Convolution.ext (LinearMap.congr_fun (TensorProduct.ext_threefold' fun a b c => ?_)))
    refine (h_right a b c).trans ?_
    exact ((functional_mul_apply _ _ _).trans (conv_right r.1.lin a b c)).symm
  quasi_comm := h_comm

end Bialgebra

namespace Comod

universe u w
variable {R : Type u} {H : Type w} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]
  {Q : DualQuasiBialgebra R H}

/-! ### The linear structure and the underlying module -/

theorem lin_injective (X Y : Comod Q) : Function.Injective (Hom.lin : (X ⟶ Y) → (X.carrier →ₗ[R] Y.carrier)) :=
  fun _ _ h => Hom.ext h

theorem covariant_iff {X Y : Comod Q} (f : X.carrier →ₗ[R] Y.carrier) :
    X.coaction.Covariant Y.coaction f (CoalgHom.id R H) ↔
      Y.coaction.ρ ∘ₗ f = TensorProduct.map f .id ∘ₗ X.coaction.ρ :=
  ⟨fun h => LinearMap.ext h, fun h v => LinearMap.congr_fun h v⟩

/-- A map of comodules from an equation of linear maps. -/
def homMk {X Y : Comod Q} (f : X.carrier →ₗ[R] Y.carrier)
    (h : Y.coaction.ρ ∘ₗ f = TensorProduct.map f .id ∘ₗ X.coaction.ρ) : X ⟶ Y := ⟨f, (covariant_iff f).2 h⟩

@[simp] theorem homMk_lin {X Y : Comod Q} (f : X.carrier →ₗ[R] Y.carrier)
    (h : Y.coaction.ρ ∘ₗ f = TensorProduct.map f .id ∘ₗ X.coaction.ρ) : (homMk f h).lin = f := rfl

theorem hom_comm {X Y : Comod Q} (f : X ⟶ Y) :
    Y.coaction.ρ ∘ₗ f.lin = TensorProduct.map f.lin .id ∘ₗ X.coaction.ρ := (covariant_iff _).1 f.covariant

section Linear

variable (X Y : Comod Q)

instance : Zero (X ⟶ Y) := ⟨homMk 0 (by rw [TensorProduct.map_zero_left, LinearMap.comp_zero, LinearMap.zero_comp])⟩
instance : Add (X ⟶ Y) := ⟨fun f g => homMk (f.lin + g.lin) (by
  rw [TensorProduct.map_add_left, LinearMap.comp_add, LinearMap.add_comp, hom_comm, hom_comm])⟩
instance : SMul R (X ⟶ Y) := ⟨fun c f => homMk (c • f.lin) (by
  rw [TensorProduct.map_smul_left, LinearMap.comp_smul, LinearMap.smul_comp, hom_comm])⟩
instance : Neg (X ⟶ Y) := ⟨fun f => (-1 : R) • f⟩
instance : Sub (X ⟶ Y) := ⟨fun f g => f + -g⟩
instance : SMul ℕ (X ⟶ Y) := ⟨fun n f => (n : R) • f⟩
instance : SMul ℤ (X ⟶ Y) := ⟨fun n f => (n : R) • f⟩

@[simp] theorem zero_lin : (0 : X ⟶ Y).lin = 0 := rfl
variable {X Y}
@[simp] theorem add_lin (f g : X ⟶ Y) : (f + g).lin = f.lin + g.lin := rfl
@[simp] theorem smul_lin (c : R) (f : X ⟶ Y) : (c • f).lin = c • f.lin := rfl
@[simp] theorem neg_lin (f : X ⟶ Y) : (-f).lin = -f.lin := neg_one_smul R f.lin
@[simp] theorem sub_lin (f g : X ⟶ Y) : (f - g).lin = f.lin - g.lin := by
  change f.lin + (-g).lin = _; rw [neg_lin, sub_eq_add_neg]
variable (X Y)

instance : AddCommGroup (X ⟶ Y) :=
  Function.Injective.addCommGroup (M₁ := (X ⟶ Y)) (fun f : X ⟶ Y => Hom.lin f) (lin_injective X Y) rfl
    (fun _ _ => rfl) neg_lin sub_lin
    (fun f n => (Nat.cast_smul_eq_nsmul R n (Hom.lin f))) (fun f n => (Int.cast_smul_eq_zsmul R n (Hom.lin f)))

/-- The underlying linear map, as an additive map. -/
def linHom : (X ⟶ Y) →+ (X.carrier →ₗ[R] Y.carrier) where
  toFun f := Hom.lin f
  map_zero' := rfl
  map_add' _ _ := rfl

instance : Module R (X ⟶ Y) :=
  Function.Injective.module (M₂ := (X ⟶ Y)) R (linHom X Y) (lin_injective X Y) fun _ _ => rfl

end Linear

noncomputable instance : Preadditive (Comod Q) where
  homGroup X Y := inferInstance
  add_comp X Y Z f f' g := hom_ext fun x => map_add g.lin (f.lin x) (f'.lin x)
  comp_add X Y Z f g g' := hom_ext fun x => rfl

noncomputable instance : Linear R (Comod Q) where
  homModule X Y := inferInstanceAs (Module R (X ⟶ Y))
  smul_comp X Y Z r f g := hom_ext fun x => map_smul g.lin r (f.lin x)
  comp_smul X Y Z f r g := hom_ext fun x => rfl

variable (Q) in
/-- The underlying module. -/
noncomputable def forget : Comod Q ⥤ ModuleCat.{u} R where
  obj X := ModuleCat.of R X.carrier
  map f := ModuleCat.ofHom f.lin

instance : (forget Q).Faithful where
  map_injective h := Hom.ext (congrArg ModuleCat.Hom.hom h)

instance : (forget Q).Additive where
  map_add := ModuleCat.hom_ext rfl
instance : (forget Q).Linear R where
  map_smul _ _ := ModuleCat.hom_ext rfl

/-- The associator of the comodules of a bialgebra is the one of modules. -/
theorem assocEquiv_ofBialgebra {H : Type w} [Ring H] [Bialgebra R H] {V W U : Type*} [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] (A : Coaction R H V) (B : Coaction R H W)
    (K : Coaction R H U) (t : (V ⊗[R] W) ⊗[R] U) :
    assocEquiv (ofBialgebra R H) A B K t = TensorProduct.assoc R V W U t := Coaction.act_one _ _

/-- The underlying module of the comodules of a bialgebra is a monoidal functor. -/
noncomputable instance forgetMonoidal {H : Type w} [Ring H] [Bialgebra R H] :
    (forget (ofBialgebra R H)).Monoidal :=
  Functor.CoreMonoidal.toMonoidal
    { εIso := Iso.refl _
      μIso := fun X Y => Iso.refl _
      μIso_hom_natural_left := fun f X' => rfl
      μIso_hom_natural_right := fun X' f => rfl
      associativity := fun X Y Z => by
        ext1
        refine TensorProduct.ext_threefold fun x y z => ?_
        exact assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction ((x ⊗ₜ y) ⊗ₜ z)
      left_unitality := fun X => by
        ext1
        exact TensorProduct.ext' fun _ _ => rfl
      right_unitality := fun X => by
        ext1
        exact TensorProduct.ext' fun _ _ => rfl }

end Comod

end DualQuasiBialgebra
