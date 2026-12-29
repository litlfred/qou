/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.DualNumber
import Mathlib.RingTheory.HopfAlgebra.Basic
import MathlibExt.AffineGroupPoints
import QOU.LiftingDescent.TangentAlgebraSplitting

/-!
# The tangent algebra of a commutative Hopf algebra is a Hopf algebra

For a commutative `R`-algebra `A`, algebra maps `T(A) → B` out of the tangent algebra
`T(A) = Sym_A(Ω[A⁄R])` are the same as algebra maps `A → B[ε]` into the dual numbers
(`tangentLift`, `tangent_hom_ext`). If `A = 𝒪(G)`, this says that `T(A)` represents the tangent
group `TG(B) = G(B[ε])`. The Hopf structure of `A` therefore transports to `T(A)`: each axiom for
`T(A)` is the same axiom for `A` with values in dual numbers.

## References
- [demazuregabriel1980] the tangent group of an affine group scheme
- [leitner2026] lifting-and-descent/jet-prolongation
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.LiftingDescent

section Lift

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
variable {B B' B'' : Type*} [CommRing B] [Algebra R B] [CommRing B'] [Algebra R B']
  [CommRing B''] [Algebra R B'']

/-- The map on dual numbers induced by an algebra map. -/
def dualMap (f : B →ₐ[R] B') : DualNumber B →ₐ[R] DualNumber B' :=
  AlgHom.ofLinearMap
    { toFun := fun x => TrivSqZeroExt.inl (f x.fst) + TrivSqZeroExt.inr (f x.snd)
      map_add' := fun x y => by ext <;> simp
      map_smul' := fun r x => by ext <;> simp }
    (by ext <;> simp) (fun x y => by ext <;> simp [mul_comm])

@[simp] lemma dualMap_fst (f : B →ₐ[R] B') (x : DualNumber B) :
    (dualMap f x).fst = f x.fst := by simp [dualMap]

@[simp] lemma dualMap_snd (f : B →ₐ[R] B') (x : DualNumber B) :
    (dualMap f x).snd = f x.snd := by simp [dualMap]

lemma dualMap_comp (g : B' →ₐ[R] B'') (f : B →ₐ[R] B') :
    dualMap (g.comp f) = (dualMap g).comp (dualMap f) := by
  ext x <;> simp

/-- The algebra map `A → B[ε]` with parts an algebra map `φ` and a derivation `d` along `φ`. -/
def dualPoint (φ : A →ₐ[R] B) (d : A →ₗ[R] B)
    (hd : ∀ x y, d (x * y) = φ x * d y + φ y * d x) : A →ₐ[R] DualNumber B :=
  AlgHom.ofLinearMap
    { toFun := fun a => TrivSqZeroExt.inl (φ a) + TrivSqZeroExt.inr (d a)
      map_add' := fun x y => by ext <;> simp
      map_smul' := fun r x => by ext <;> simp }
    (by
      have h1 : d 1 = 0 := by simpa using hd 1 1
      ext <;> simp [h1])
    (fun x y => by
      ext
      · simp
      · simp [hd, mul_comm])

@[simp] lemma dualPoint_fst (φ : A →ₐ[R] B) (d : A →ₗ[R] B) (hd) (a : A) :
    (dualPoint φ d hd a).fst = φ a := by simp [dualPoint]

@[simp] lemma dualPoint_snd (φ : A →ₐ[R] B) (d : A →ₗ[R] B) (hd) (a : A) :
    (dualPoint φ d hd a).snd = d a := by simp [dualPoint]

variable (R A) in
/-- The universal point `A → T(A)[ε]`, `a ↦ a + ε · da`. -/
noncomputable def universalPoint : A →ₐ[R] DualNumber (tangentAlgebra R A) :=
  dualPoint (tangentSection R A)
    (((SymmetricAlgebra.ι A (Ω[A⁄R])).restrictScalars R).comp
      (KaehlerDifferential.D R A : A →ₗ[R] Ω[A⁄R]))
    (fun x y => by
      simp only [LinearMap.comp_apply, LinearMap.coe_restrictScalars, Derivation.coeFn_coe,
        Derivation.leibniz, map_add, map_smul]
      rw [Algebra.smul_def, Algebra.smul_def]
      rfl)

@[simp] lemma universalPoint_fst (a : A) :
    (universalPoint R A a).fst = algebraMap A (tangentAlgebra R A) a :=
  dualPoint_fst _ _ _ a

@[simp] lemma universalPoint_snd (a : A) :
    (universalPoint R A a).snd =
      SymmetricAlgebra.ι A (Ω[A⁄R]) (KaehlerDifferential.D R A a) :=
  dualPoint_snd _ _ _ a

/-- Two algebra maps out of `T(A)` that agree on the universal point are equal. -/
theorem tangent_hom_ext {f g : tangentAlgebra R A →ₐ[R] B}
    (h : (dualMap f).comp (universalPoint R A) = (dualMap g).comp (universalPoint R A)) :
    f = g := by
  have h0 : ∀ a, f (algebraMap A _ a) = g (algebraMap A _ a) := fun a => by
    simpa using congrArg TrivSqZeroExt.fst (DFunLike.congr_fun h a)
  have h1 : ∀ a, f (SymmetricAlgebra.ι A _ (KaehlerDifferential.D R A a)) =
      g (SymmetricAlgebra.ι A _ (KaehlerDifferential.D R A a)) := fun a => by
    simpa using congrArg TrivSqZeroExt.snd (DFunLike.congr_fun h a)
  have hι : ∀ ω : Ω[A⁄R], f (SymmetricAlgebra.ι A _ ω) = g (SymmetricAlgebra.ι A _ ω) := by
    intro ω
    have hω : ω ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
      rw [KaehlerDifferential.span_range_derivation]; trivial
    induction hω using Submodule.span_induction with
    | mem x hx => obtain ⟨a, rfl⟩ := hx; exact h1 a
    | zero => simp
    | add x y _ _ hx hy => simp [hx, hy]
    | smul a x _ hx => rw [map_smul, Algebra.smul_def, map_mul, map_mul, h0, hx]
  refine AlgHom.ext fun x => ?_
  induction x using SymmetricAlgebra.induction with
  | algebraMap a => exact h0 a
  | ι ω => exact hι ω
  | mul x y hx hy => rw [map_mul, map_mul, hx, hy]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

/-- The algebra map `T(A) → B` attached to an algebra map `A → B[ε]`. -/
noncomputable def tangentLift (F : A →ₐ[R] DualNumber B) : tangentAlgebra R A →ₐ[R] B := by
  let φ : A →ₐ[R] B := (TrivSqZeroExt.fstHom R B B).comp F
  letI : Algebra A B := φ.toRingHom.toAlgebra
  haveI : IsScalarTower R A B := IsScalarTower.of_algebraMap_eq fun r => (φ.commutes r).symm
  let d : Derivation R A B := Derivation.mk'
    { toFun := fun a => (F a).snd
      map_add' := fun x y => by simp
      map_smul' := fun r x => by simp }
    (fun x y => by
      change (F (x * y)).snd = φ x * (F y).snd + φ y * (F x).snd
      simp [φ, mul_comm])
  exact (SymmetricAlgebra.lift d.liftKaehlerDifferential).restrictScalars R

/-- `tangentLift F` recovers `F` on the universal point. -/
theorem dualMap_tangentLift (F : A →ₐ[R] DualNumber B) :
    (dualMap (tangentLift F)).comp (universalPoint R A) = F := by
  ext a
  · simp only [AlgHom.comp_apply, dualMap_fst, universalPoint_fst]
    letI : Algebra A B := ((TrivSqZeroExt.fstHom R B B).comp F).toRingHom.toAlgebra
    exact (SymmetricAlgebra.lift _).commutes a
  · simp only [AlgHom.comp_apply, dualMap_snd, universalPoint_snd]
    letI : Algebra A B := ((TrivSqZeroExt.fstHom R B B).comp F).toRingHom.toAlgebra
    refine (SymmetricAlgebra.lift_ι_apply _ _).trans ?_
    exact Derivation.liftKaehlerDifferential_comp_D _ a

/-- The point of `B[ε]` attached to an algebra map `T(A) → B`. -/
noncomputable def tangentPoint (f : tangentAlgebra R A →ₐ[R] B) : A →ₐ[R] DualNumber B :=
  (dualMap f).comp (universalPoint R A)

lemma tangentPoint_lift (F : A →ₐ[R] DualNumber B) : tangentPoint (tangentLift F) = F :=
  dualMap_tangentLift F

lemma tangentPoint_comp (g : B →ₐ[R] B') (f : tangentAlgebra R A →ₐ[R] B) :
    tangentPoint (g.comp f) = (dualMap g).comp (tangentPoint f) := by
  rw [tangentPoint, dualMap_comp]; rfl

/-- The point of `B[ε]` attached to an algebra map `T → B` and a point `δ` of `T[ε]`. -/
def pointOf {T : Type*} [CommRing T] [Algebra R T] (δ : A →ₐ[R] DualNumber T) (f : T →ₐ[R] B) :
    A →ₐ[R] DualNumber B := (dualMap f).comp δ

lemma pointOf_comp {T : Type*} [CommRing T] [Algebra R T] (δ : A →ₐ[R] DualNumber T)
    (g : B →ₐ[R] B') (f : T →ₐ[R] B) :
    pointOf δ (g.comp f) = (dualMap g).comp (pointOf δ f) := by
  rw [pointOf, dualMap_comp]; rfl

end Lift

section Hopf

open Algebra.TensorProduct MathlibExt.AffineGroupPoints

variable {R A : Type*} [CommRing R] [CommRing A] [HopfAlgebra R A]
variable {B B' : Type*} [CommRing B] [Algebra R B] [CommRing B'] [Algebra R B']

lemma comp_mulHom (φ : B →ₐ[R] B') (f g : A →ₐ[R] B) :
    φ.comp (mulHom f g) = mulHom (φ.comp f) (φ.comp g) :=
  Pts.map_mulHom φ f g

lemma comp_oneHom (φ : B →ₐ[R] B') :
    φ.comp (oneHom (R := R) (H := A)) = oneHom (R := R) (H := A) := by
  ext a; simp [oneHom_apply]

lemma mulHom_dual_assoc (f g h : A →ₐ[R] DualNumber B) :
    mulHom (mulHom f g) h = mulHom f (mulHom g h) := mulHom_assoc f g h

/-! The Hopf axioms are proved for any algebra `T` with a point `δ : A → T[ε]`, so that no
construction of `T` is unfolded. -/

variable {T : Type*} [CommRing T] [Algebra R T] (δ : A →ₐ[R] DualNumber T)

variable (Δ : T →ₐ[R] T ⊗[R] T) (e : T →ₐ[R] R) (S : T →ₐ[R] T)
  (hΔ : pointOf δ Δ = mulHom (R := R) (H := A) (S := DualNumber (T ⊗[R] T))
    (pointOf δ includeLeft) (pointOf δ includeRight))
  (he : pointOf δ e = oneHom) (hS : pointOf δ S = δ.comp antipodeAlgHom)

include hΔ in
theorem pointOf_mul (f g : T →ₐ[R] B) :
    pointOf δ ((productMap f g).comp Δ) = mulHom (pointOf δ f) (pointOf δ g) := by
  rw [pointOf_comp, hΔ, comp_mulHom, ← pointOf_comp, ← pointOf_comp, productMap_left,
    productMap_right]

include he in
theorem pointOf_one : pointOf δ ((Algebra.ofId R B).comp e) = oneHom := by
  rw [pointOf_comp, he, comp_oneHom]

include hS in
theorem pointOf_antipode (f : T →ₐ[R] B) :
    pointOf δ (f.comp S) = (pointOf δ f).comp antipodeAlgHom := by
  rw [pointOf_comp, hS]; rfl

include hΔ in
theorem coassoc_of_points
    (inj : ∀ f g : T →ₐ[R] T ⊗[R] (T ⊗[R] T),
      pointOf (B := T ⊗[R] (T ⊗[R] T)) δ f = pointOf (B := T ⊗[R] (T ⊗[R] T)) δ g → f = g) :
    (Algebra.TensorProduct.assoc R R R T T T).toAlgHom.comp
      ((Algebra.TensorProduct.map Δ (.id R T)).comp Δ) =
      (Algebra.TensorProduct.map (.id R T) Δ).comp Δ := by
  let a₁ : T →ₐ[R] T ⊗[R] (T ⊗[R] T) := includeLeft
  let a₂ : T →ₐ[R] T ⊗[R] (T ⊗[R] T) := includeRight.comp includeLeft
  let a₃ : T →ₐ[R] T ⊗[R] (T ⊗[R] T) := includeRight.comp includeRight
  have h1 : (Algebra.TensorProduct.assoc R R R T T T).toAlgHom.comp includeLeft =
      productMap a₁ a₂ := by
    ext x <;> simp [a₁, a₂, Algebra.TensorProduct.one_def]
  have h2 : (includeRight : T ⊗[R] T →ₐ[R] T ⊗[R] (T ⊗[R] T)) =
      productMap (S := T ⊗[R] (T ⊗[R] T)) a₂ a₃ := by
    ext x <;> simp [a₂, a₃]
  have hl : (Algebra.TensorProduct.assoc R R R T T T).toAlgHom.comp
      (Algebra.TensorProduct.map Δ (.id R T)) = productMap ((productMap a₁ a₂).comp Δ) a₃ := by
    rw [← h1]; ext x <;> simp [a₃, Algebra.TensorProduct.one_def]
  have hr : Algebra.TensorProduct.map (.id R T) Δ =
      productMap (S := T ⊗[R] (T ⊗[R] T)) a₁
        ((productMap (S := T ⊗[R] (T ⊗[R] T)) a₂ a₃).comp Δ) := by
    rw [← h2]; ext x <;> simp [a₁]
  refine inj _ _ ?_
  have hm := pointOf_mul (B := T ⊗[R] (T ⊗[R] T)) δ Δ hΔ
  rw [← AlgHom.comp_assoc, hl, hr, hm, hm, hm, hm]
  exact mulHom_dual_assoc _ _ _

include hΔ he in
theorem counit_left_of_points (inj : ∀ f g : T →ₐ[R] R ⊗[R] T, pointOf δ f = pointOf δ g → f = g) :
    (Algebra.TensorProduct.map e (.id R T)).comp Δ = (Algebra.TensorProduct.lid R T).symm := by
  have h : Algebra.TensorProduct.map e (.id R T) =
      productMap ((Algebra.ofId R (R ⊗[R] T)).comp e) includeRight := by
    ext x <;> simp [Algebra.ofId_apply, Algebra.TensorProduct.algebraMap_apply]
  refine inj _ _ ?_
  rw [h, pointOf_mul δ Δ hΔ, pointOf_one δ e he, oneHom_mul]
  congr 1

include hΔ he in
theorem counit_right_of_points (inj : ∀ f g : T →ₐ[R] T ⊗[R] R, pointOf δ f = pointOf δ g → f = g) :
    (Algebra.TensorProduct.map (.id R T) e).comp Δ = (Algebra.TensorProduct.rid R R T).symm := by
  have h : Algebra.TensorProduct.map (.id R T) e =
      productMap includeLeft ((Algebra.ofId R (T ⊗[R] R)).comp e) := by
    ext x
    · simp
    · change (1 : T) ⊗ₜ[R] e x = productMap (S := T ⊗[R] R) includeLeft
        ((Algebra.ofId R (T ⊗[R] R)).comp e) (1 ⊗ₜ[R] x)
      rw [productMap_apply_tmul, map_one, one_mul, AlgHom.comp_apply, Algebra.ofId_apply,
        Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_eq_smul_one, smul_tmul,
        smul_eq_mul, mul_one]
  refine inj _ _ ?_
  rw [h, pointOf_mul δ Δ hΔ, pointOf_one δ e he, mul_oneHom]
  congr 1

theorem mul_inv_points (f : A →ₐ[R] B) : mulHom f (f.comp antipodeAlgHom) = oneHom :=
  mul_inv_cancel (G := Pts R A B) f

include hΔ he hS in
theorem antipode_of_points (inj : ∀ f g : T →ₐ[R] T, pointOf δ f = pointOf δ g → f = g) :
    (productMap S (.id R T)).comp Δ = (Algebra.ofId R T).comp e ∧
      (productMap (.id R T) S).comp Δ = (Algebra.ofId R T).comp e := by
  have hid : pointOf δ S = (pointOf δ (.id R T)).comp antipodeAlgHom :=
    pointOf_antipode δ S hS (.id R T)
  constructor <;> refine inj _ _ ?_ <;> rw [pointOf_mul δ Δ hΔ, pointOf_one δ e he, hid]
  · exact inv_mul _
  · exact mul_inv_points _

variable (R A)

/-- Comultiplication on `T(A)`: the product of the two coordinate points. -/
noncomputable def tangentComul :
    tangentAlgebra R A →ₐ[R] tangentAlgebra R A ⊗[R] tangentAlgebra R A :=
  tangentLift (mulHom (R := R) (H := A)
    (S := DualNumber (tangentAlgebra R A ⊗[R] tangentAlgebra R A))
    (pointOf (universalPoint R A) includeLeft) (pointOf (universalPoint R A) includeRight))

/-- Counit on `T(A)`: the unit point. -/
noncomputable def tangentCounit : tangentAlgebra R A →ₐ[R] R :=
  tangentLift (oneHom (R := R) (H := A) (S := DualNumber R))

/-- Antipode on `T(A)`: the inverse of the universal point. -/
noncomputable def tangentAntipode : tangentAlgebra R A →ₐ[R] tangentAlgebra R A :=
  tangentLift ((universalPoint R A).comp antipodeAlgHom)

lemma pointOf_tangentComul : pointOf (universalPoint R A) (tangentComul R A) =
    mulHom (R := R) (H := A) (S := DualNumber (tangentAlgebra R A ⊗[R] tangentAlgebra R A))
      (pointOf (universalPoint R A) includeLeft) (pointOf (universalPoint R A) includeRight) :=
  dualMap_tangentLift _

lemma pointOf_tangentCounit : pointOf (universalPoint R A) (tangentCounit R A) =
    oneHom (R := R) (H := A) (S := DualNumber R) := dualMap_tangentLift _

lemma pointOf_tangentAntipode : pointOf (universalPoint R A) (tangentAntipode R A) =
    (universalPoint R A).comp antipodeAlgHom := dualMap_tangentLift _

/-- For a commutative Hopf algebra `A`, the tangent algebra `T(A)` is a bialgebra. -/
noncomputable def tangentBialgebra : Bialgebra R (tangentAlgebra R A) :=
  Bialgebra.ofAlgHom (tangentComul R A) (tangentCounit R A)
    (coassoc_of_points _ _ (pointOf_tangentComul R A) fun _ _ h => tangent_hom_ext h)
    (counit_left_of_points _ _ _ (pointOf_tangentComul R A) (pointOf_tangentCounit R A)
      fun _ _ h => tangent_hom_ext h)
    (counit_right_of_points _ _ _ (pointOf_tangentComul R A) (pointOf_tangentCounit R A)
      fun _ _ h => tangent_hom_ext h)

/-- For a commutative Hopf algebra `A`, the tangent algebra `T(A)` is a Hopf algebra. -/
noncomputable def tangentHopfAlgebra : HopfAlgebra R (tangentAlgebra R A) :=
  letI := tangentBialgebra R A
  have key := antipode_of_points (universalPoint R A) (tangentComul R A) (tangentCounit R A)
    (tangentAntipode R A) (pointOf_tangentComul R A) (pointOf_tangentCounit R A)
    (pointOf_tangentAntipode R A) fun _ _ h => tangent_hom_ext h
  { antipode := (tangentAntipode R A).toLinearMap
    mul_antipode_rTensor_comul := by
      refine LinearMap.ext fun x => ?_
      refine Eq.trans ?_ (DFunLike.congr_fun key.1 x)
      change LinearMap.mul' R _ ((tangentAntipode R A).toLinearMap.rTensor _ (tangentComul R A x))
        = productMap (tangentAntipode R A) (.id R _) (tangentComul R A x)
      generalize tangentComul R A x = y
      induction y using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp
      | add y z hy hz => simp only [map_add, hy, hz]
    mul_antipode_lTensor_comul := by
      refine LinearMap.ext fun x => ?_
      refine Eq.trans ?_ (DFunLike.congr_fun key.2 x)
      change LinearMap.mul' R _ ((tangentAntipode R A).toLinearMap.lTensor _ (tangentComul R A x))
        = productMap (.id R _) (tangentAntipode R A) (tangentComul R A x)
      generalize tangentComul R A x = y
      induction y using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp
      | add y z hy hz => simp only [map_add, hy, hz] }

/-! ### `ℓ` and `r` are Hopf maps -/

lemma fst_comp_pointOf (f : tangentAlgebra R A →ₐ[R] B) :
    (TrivSqZeroExt.fstHom R B B).comp (pointOf (universalPoint R A) f) =
      f.comp (tangentSection R A) := by
  ext a
  exact (dualMap_fst f _).trans (congrArg f (universalPoint_fst a))

lemma pointOf_tangentRetract_comp (g : A →ₐ[R] B) :
    pointOf (universalPoint R A) (g.comp (tangentRetract R A)) =
      (TrivSqZeroExt.inlAlgHom R B B).comp g := by
  ext a
  · refine (dualMap_fst _ _).trans ?_
    refine (congrArg _ (universalPoint_fst a)).trans ?_
    exact congrArg g (DFunLike.congr_fun (tangentRetract_comp_tangentSection R A) a)
  · refine (dualMap_snd _ _).trans ?_
    refine (congrArg _ (universalPoint_snd a)).trans ?_
    exact (congrArg g (tangentRetract_ι R A _)).trans (map_zero g)

lemma mulHom_include : mulHom (R := R) (H := A) (S := A ⊗[R] A) includeLeft includeRight =
    Bialgebra.comulAlgHom R A := by
  have h : productMap (R := R) (includeLeft : A →ₐ[R] A ⊗[R] A) includeRight = .id R _ := by
    ext <;> simp
  rw [mulHom, h, AlgHom.id_comp]

/-- `ℓ : A → T(A)` respects comultiplication, counit and antipode. -/
theorem tangentSection_hopf :
    (tangentComul R A).comp (tangentSection R A) =
        (Algebra.TensorProduct.map (tangentSection R A) (tangentSection R A)).comp
          (Bialgebra.comulAlgHom R A) ∧
      (tangentCounit R A).comp (tangentSection R A) = Bialgebra.counitAlgHom R A ∧
      (tangentAntipode R A).comp (tangentSection R A) =
        (tangentSection R A).comp antipodeAlgHom := by
  refine ⟨?_, ?_, ?_⟩
  · rw [← fst_comp_pointOf, pointOf_tangentComul]
    refine (comp_mulHom (R := R) (A := A)
      (B := DualNumber (tangentAlgebra R A ⊗[R] tangentAlgebra R A)) (TrivSqZeroExt.fstHom R _ _) _ _).trans ?_
    rw [fst_comp_pointOf, fst_comp_pointOf, ← mulHom_include]
    refine Eq.trans ?_ (comp_mulHom (R := R) (A := A) (B := A ⊗[R] A) _ _ _).symm
    congr 1 <;> ext a <;> simp
  · rw [← fst_comp_pointOf, pointOf_tangentCounit, comp_oneHom]
    ext a; simp [oneHom_apply]
  · rw [← fst_comp_pointOf, pointOf_tangentAntipode]
    ext a
    exact universalPoint_fst _

/-- `r : T(A) → A` respects comultiplication, counit and antipode. -/
theorem tangentRetract_hopf :
    (Bialgebra.comulAlgHom R A).comp (tangentRetract R A) =
        (Algebra.TensorProduct.map (tangentRetract R A) (tangentRetract R A)).comp
          (tangentComul R A) ∧
      (Bialgebra.counitAlgHom R A).comp (tangentRetract R A) = tangentCounit R A ∧
      (antipodeAlgHom (R := R)).comp (tangentRetract R A) =
        (tangentRetract R A).comp (tangentAntipode R A) := by
  have hmap : Algebra.TensorProduct.map (tangentRetract R A) (tangentRetract R A) =
      productMap (includeLeft.comp (tangentRetract R A))
        (includeRight.comp (tangentRetract R A)) := by
    refine Algebra.TensorProduct.ext' fun a b => ?_
    simp
  refine ⟨tangent_hom_ext ?_, tangent_hom_ext ?_, tangent_hom_ext ?_⟩
  · change pointOf _ _ = pointOf _ _
    rw [hmap, pointOf_mul _ _ (pointOf_tangentComul R A), pointOf_tangentRetract_comp,
      pointOf_tangentRetract_comp, pointOf_tangentRetract_comp, ← comp_mulHom, mulHom_include]
  · change pointOf _ _ = pointOf _ _
    rw [pointOf_tangentRetract_comp, pointOf_tangentCounit]
    ext a <;> simp [oneHom_apply, TrivSqZeroExt.algebraMap_eq_inl']
  · change pointOf _ _ = pointOf _ _
    have h := pointOf_tangentRetract_comp R A (.id R A)
    rw [AlgHom.id_comp] at h
    rw [pointOf_tangentRetract_comp, pointOf_antipode _ _ (pointOf_tangentAntipode R A), h]
    rfl

end Hopf

end QOU.LiftingDescent
