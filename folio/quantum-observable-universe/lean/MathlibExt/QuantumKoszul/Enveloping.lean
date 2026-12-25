import MathlibExt.HopfAntipodeAntimul
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# The enveloping algebra of a Hopf algebra is free along `a ↦ a₁ ⊗ S (a₂)`

Let `A` be a Hopf algebra over a commutative ring `R`, with antipode `S`, and let `δ : A → A ⊗ Aᵐᵒᵖ` be
`δ a = ∑ a₁ ⊗ S (a₂)` (`envDelta`), a homomorphism of algebras.

* `galoisRight : A ⊗ A ≃ A ⊗ Aᵐᵒᵖ`, `a ⊗ y ↦ (1 ⊗ y) δ (a)`. So `A ⊗ Aᵐᵒᵖ` is free as a right `A`-module along `δ`
  when `A` is free over `R` (`rightCoords`).
* `galoisLeft : A ⊗ A ≃ A ⊗ Aᵐᵒᵖ`, `a ⊗ x ↦ δ (a) (x ⊗ 1)`, when `S` has an inverse `T` with
  `∑ T (a₂) a₁ = ε (a) = ∑ a₂ T (a₁)`. So `A ⊗ Aᵐᵒᵖ` is free as a left `A`-module along `δ` (`leftCoords`).
-/

set_option autoImplicit false

open TensorProduct MulOpposite Coalgebra HopfAlgebra

noncomputable section

namespace MathlibExt.QuantumKoszul

variable {R A : Type*} [CommRing R] [Ring A] [HopfAlgebra R A]

/-- Coassociativity, under a linear map. -/
theorem sum_coassoc {M : Type*} [AddCommMonoid M] [Module R M] (F : A ⊗[R] (A ⊗[R] A) →ₗ[R] M) {a : A}
    (r : Repr R a) : ∑ i ∈ r.index, F (TensorProduct.assoc R A A A (comul (R := R) (r.left i) ⊗ₜ r.right i)) =
      ∑ i ∈ r.index, F (r.left i ⊗ₜ comul (R := R) (r.right i)) := by
  have h := congrArg F (coassoc_apply (R := R) a)
  rw [← r.eq] at h
  simpa only [map_sum, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul] using h

variable (R A) in
/-- The antipode as a homomorphism of algebras to the opposite algebra. -/
def antipodeOp : A →ₐ[R] Aᵐᵒᵖ :=
  AlgHom.ofLinearMap ((opLinearEquiv R).toLinearMap ∘ₗ antipode R)
    (congrArg op antipode_one) fun x y => (congrArg op (HopfAntipodeAntimul.antipode_mul x y)).trans (op_mul _ _)

theorem antipodeOp_apply (a : A) : antipodeOp R A a = op (antipode R a) := rfl

variable (R A) in
/-- `δ a = ∑ a₁ ⊗ S (a₂)`. -/
def envDelta : A →ₐ[R] A ⊗[R] Aᵐᵒᵖ :=
  (Algebra.TensorProduct.map (AlgHom.id R A) (antipodeOp R A)).comp (Bialgebra.comulAlgHom R A)

theorem envDelta_eq {a : A} (r : Repr R a) :
    envDelta R A a = ∑ i ∈ r.index, r.left i ⊗ₜ[R] op (antipode R (r.right i)) := by
  change Algebra.TensorProduct.map (AlgHom.id R A) (antipodeOp R A) (comul (R := R) a) = _
  rw [← r.eq, map_sum]
  rfl

/-- The linear map `x ⊗ (y ⊗ z) ↦ x ⊗ f (y ⊗ z)`. -/
theorem sum_right_counit {a : A} (r : Repr R a) (f : A ⊗[R] A →ₗ[R] A) (hf : ∀ x, f (comul (R := R) x) =
    algebraMap R A (counit (R := R) x)) :
    ∑ i ∈ r.index, r.left i ⊗ₜ[R] f (comul (R := R) (r.right i)) = a ⊗ₜ[R] (1 : A) := by
  have h := congrArg (LinearMap.lTensor A (Algebra.linearMap R A)) (sum_tmul_counit_eq r)
  rw [map_sum] at h
  simpa only [LinearMap.lTensor_tmul, Algebra.linearMap_apply, map_one, hf] using h

theorem sum_left_counit {a : A} (r : Repr R a) (f : A ⊗[R] A →ₗ[R] A) (hf : ∀ x, f (comul (R := R) x) =
    algebraMap R A (counit (R := R) x)) :
    ∑ i ∈ r.index, f (comul (R := R) (r.left i)) ⊗ₜ[R] r.right i = (1 : A) ⊗ₜ[R] a := by
  have h := congrArg (LinearMap.rTensor A (Algebra.linearMap R A)) (sum_counit_tmul_eq r)
  rw [map_sum] at h
  simpa only [LinearMap.rTensor_tmul, Algebra.linearMap_apply, map_one, hf] using h

/-! ### Freeness on the right -/

theorem comul_mul_antipode {a : A} (r : Repr R a) :
    ∑ i ∈ r.index, comul (R := R) (r.left i) * ((1 : A) ⊗ₜ[R] antipode R (r.right i)) = a ⊗ₜ[R] (1 : A) := by
  let f : A ⊗[R] A →ₗ[R] A := LinearMap.mul' R A ∘ₗ LinearMap.lTensor A (antipode R)
  have h := sum_coassoc (LinearMap.lTensor A f) r
  simp only [LinearMap.lTensor_tmul] at h
  rw [sum_right_counit r f mul_antipode_lTensor_comul_apply] at h
  rw [← h]
  refine Finset.sum_congr rfl fun i _ => ?_
  generalize comul (R := R) (r.left i) = t
  induction t with
  | zero => simp only [zero_mul, zero_tmul, map_zero]
  | tmul x y => rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one]; rfl
  | add s t hs ht => rw [add_mul, hs, ht, add_tmul, map_add, map_add]

theorem op_mul_envDelta {a : A} (r : Repr R a) :
    ∑ i ∈ r.index, ((1 : A) ⊗ₜ[R] op (r.right i)) * envDelta R A (r.left i) = a ⊗ₜ[R] (1 : Aᵐᵒᵖ) := by
  let f : A ⊗[R] A →ₗ[R] A := LinearMap.mul' R A ∘ₗ LinearMap.rTensor A (antipode R)
  have h := sum_coassoc (LinearMap.lTensor A ((opLinearEquiv R).toLinearMap ∘ₗ f)) r
  simp only [LinearMap.lTensor_tmul] at h
  have h2 := congrArg (LinearMap.lTensor A (opLinearEquiv R (M := A)).toLinearMap)
    (sum_right_counit r f mul_antipode_rTensor_comul_apply)
  rw [map_sum] at h2
  refine Eq.trans (Eq.trans (Finset.sum_congr rfl fun i _ => ?_) h) h2
  change _ * Algebra.TensorProduct.map (AlgHom.id R A) (antipodeOp R A) (comul (R := R) (r.left i)) = _
  generalize comul (R := R) (r.left i) = t
  induction t with
  | zero => simp only [mul_zero, zero_tmul, map_zero]
  | tmul x y =>
    rw [Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, antipodeOp_apply, ← op_mul]
    rfl
  | add s t hs ht => rw [map_add, mul_add, hs, ht, add_tmul, map_add, map_add]

/-- `a ⊗ y ↦ (1 ⊗ y) δ (a)`. -/
def galoisRightFun : A ⊗[R] A →ₗ[R] A ⊗[R] Aᵐᵒᵖ :=
  TensorProduct.lift ((LinearMap.mul R (A ⊗[R] Aᵐᵒᵖ)).flip.compl₁₂ (envDelta R A).toLinearMap
    (Algebra.TensorProduct.includeRight.toLinearMap ∘ₗ (opLinearEquiv R).toLinearMap))

theorem galoisRightFun_tmul (a y : A) :
    galoisRightFun (R := R) (a ⊗ₜ y) = ((1 : A) ⊗ₜ[R] op y) * envDelta R A a := rfl

/-- `x ⊗ y ↦ ∑ x₁ ⊗ x₂ y`. -/
def galoisRightInv : A ⊗[R] Aᵐᵒᵖ →ₗ[R] A ⊗[R] A :=
  TensorProduct.lift ((LinearMap.mul R (A ⊗[R] A)).compl₁₂ (comul (R := R))
    (Algebra.TensorProduct.includeRight.toLinearMap ∘ₗ (opLinearEquiv R (M := A)).symm.toLinearMap))

theorem galoisRightInv_tmul (x y : A) :
    galoisRightInv (R := R) (x ⊗ₜ op y) = comul (R := R) x * ((1 : A) ⊗ₜ[R] y) := rfl

theorem galoisRight_left_inv (t : A ⊗[R] A) : galoisRightInv (galoisRightFun t) = t := by
  induction t with
  | zero => rw [map_zero, map_zero]
  | tmul a y =>
    have r := Repr.arbitrary R a
    rw [galoisRightFun_tmul, envDelta_eq r, Finset.mul_sum, map_sum]
    have : ∀ i ∈ r.index, galoisRightInv (((1 : A) ⊗ₜ[R] op y) * (r.left i ⊗ₜ[R] op (antipode R (r.right i)))) =
        comul (R := R) (r.left i) * ((1 : A) ⊗ₜ[R] antipode R (r.right i)) * ((1 : A) ⊗ₜ[R] y) := fun i _ => by
      rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, ← op_mul, galoisRightInv_tmul, mul_assoc,
        Algebra.TensorProduct.tmul_mul_tmul, one_mul]
    rw [Finset.sum_congr rfl this, ← Finset.sum_mul, comul_mul_antipode, Algebra.TensorProduct.tmul_mul_tmul, mul_one,
      one_mul]
  | add s t hs ht => rw [map_add, map_add, hs, ht]

theorem galoisRight_right_inv (t : A ⊗[R] Aᵐᵒᵖ) : galoisRightFun (galoisRightInv t) = t := by
  induction t with
  | zero => rw [map_zero, map_zero]
  | tmul x y =>
    obtain ⟨y, rfl⟩ := op_surjective y
    have r := Repr.arbitrary R x
    rw [galoisRightInv_tmul, ← r.eq, Finset.sum_mul, map_sum]
    have : ∀ i ∈ r.index, galoisRightFun (r.left i ⊗ₜ[R] r.right i * ((1 : A) ⊗ₜ[R] y)) =
        ((1 : A) ⊗ₜ[R] op y) * (((1 : A) ⊗ₜ[R] op (r.right i)) * envDelta R A (r.left i)) := fun i _ => by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, galoisRightFun_tmul, ← mul_assoc,
        Algebra.TensorProduct.tmul_mul_tmul, one_mul, op_mul]
    rw [Finset.sum_congr rfl this, ← Finset.mul_sum, op_mul_envDelta, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
      mul_one]
  | add s t hs ht => rw [map_add, map_add, hs, ht]

variable (R A) in
/-- **`A ⊗ Aᵐᵒᵖ` is free as a right module along `δ`**: `a ⊗ y ↦ (1 ⊗ y) δ (a)` is bijective. -/
def galoisRight : A ⊗[R] A ≃ₗ[R] A ⊗[R] Aᵐᵒᵖ :=
  LinearEquiv.ofLinear galoisRightFun galoisRightInv (LinearMap.ext galoisRight_right_inv)
    (LinearMap.ext galoisRight_left_inv)

theorem galoisRight_tmul (a y : A) : galoisRight R A (a ⊗ₜ y) = ((1 : A) ⊗ₜ[R] op y) * envDelta R A a := rfl

theorem galoisRight_mul (t : A ⊗[R] A) (x : A) :
    galoisRight R A (t * (x ⊗ₜ[R] (1 : A))) = galoisRight R A t * envDelta R A x := by
  induction t with
  | zero => rw [zero_mul, map_zero, zero_mul]
  | tmul a y => rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, galoisRight_tmul, galoisRight_tmul, map_mul, mul_assoc]
  | add s t hs ht => rw [add_mul, map_add, map_add, hs, ht, add_mul]

/-! ### Freeness on the left -/

section Left

variable (T : A →ₗ[R] A)

/-- `a ⊗ x ↦ δ (a) (x ⊗ 1)`. -/
def galoisLeftFun : A ⊗[R] A →ₗ[R] A ⊗[R] Aᵐᵒᵖ :=
  TensorProduct.lift ((LinearMap.mul R (A ⊗[R] Aᵐᵒᵖ)).compl₁₂ (envDelta R A).toLinearMap
    Algebra.TensorProduct.includeLeft.toLinearMap)

theorem galoisLeftFun_tmul (a x : A) :
    galoisLeftFun (R := R) (a ⊗ₜ x) = envDelta R A a * (x ⊗ₜ[R] (1 : Aᵐᵒᵖ)) := rfl

/-- `a ↦ ∑ a₂ ⊗ T (a₁)`. -/
def twistComul : A →ₗ[R] A ⊗[R] A :=
  LinearMap.lTensor A T ∘ₗ (TensorProduct.comm R A A).toLinearMap ∘ₗ comul

theorem twistComul_eq {a : A} (r : Repr R a) :
    twistComul T a = ∑ i ∈ r.index, r.right i ⊗ₜ[R] T (r.left i) := by
  change LinearMap.lTensor A T (TensorProduct.comm R A A (comul (R := R) a)) = _
  rw [← r.eq, map_sum, map_sum]
  rfl

/-- `x ⊗ y ↦ ∑ s₂ ⊗ T (s₁) x` with `s = T y`. -/
def galoisLeftInv : A ⊗[R] Aᵐᵒᵖ →ₗ[R] A ⊗[R] A :=
  TensorProduct.lift ((LinearMap.mul R (A ⊗[R] A)).flip.compl₁₂ Algebra.TensorProduct.includeRight.toLinearMap
    (twistComul T ∘ₗ T ∘ₗ (opLinearEquiv R (M := A)).symm.toLinearMap))

theorem galoisLeftInv_tmul (x y : A) :
    galoisLeftInv T (x ⊗ₜ op y) = twistComul T (T y) * ((1 : A) ⊗ₜ[R] x) := rfl

variable {T}

theorem envDelta_mul_T (hT : ∀ x, LinearMap.mul' R A (twistComul T x) = algebraMap R A (counit (R := R) x)) {a : A}
    (r : Repr R a) : ∑ i ∈ r.index, envDelta R A (r.right i) * (T (r.left i) ⊗ₜ[R] (1 : Aᵐᵒᵖ)) =
      (1 : A) ⊗ₜ[R] op (antipode R a) := by
  let f : A ⊗[R] A →ₗ[R] A := LinearMap.mul' R A ∘ₗ LinearMap.lTensor A T ∘ₗ (TensorProduct.comm R A A).toLinearMap
  let S' : A →ₗ[R] Aᵐᵒᵖ := (antipodeOp R A).toLinearMap
  have h := sum_coassoc (TensorProduct.map f S' ∘ₗ (TensorProduct.assoc R A A A).symm.toLinearMap) r
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, TensorProduct.map_tmul] at h
  have h2 := congrArg (LinearMap.lTensor A S') (sum_left_counit r f hT)
  rw [map_sum] at h2
  refine Eq.trans (Eq.trans (Finset.sum_congr rfl fun i _ => ?_) h.symm) h2
  change Algebra.TensorProduct.map (AlgHom.id R A) (antipodeOp R A) (comul (R := R) (r.right i)) * _ = _
  generalize comul (R := R) (r.right i) = t
  induction t with
  | zero => simp only [zero_mul, tmul_zero, map_zero]
  | tmul x y =>
    rw [Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    rfl
  | add s t hs ht => rw [map_add, add_mul, hs, ht, tmul_add, map_add, map_add]

theorem twistComul_mul (hT : ∀ x, LinearMap.mul' R A (LinearMap.rTensor A T (TensorProduct.comm R A A
    (comul (R := R) x))) = algebraMap R A (counit (R := R) x)) {a : A} (r : Repr R a) :
    ∑ i ∈ r.index, twistComul T (r.right i) * ((1 : A) ⊗ₜ[R] r.left i) = a ⊗ₜ[R] (1 : A) := by
  let f : A ⊗[R] A →ₗ[R] A := LinearMap.mul' R A ∘ₗ LinearMap.rTensor A T ∘ₗ (TensorProduct.comm R A A).toLinearMap
  have h := sum_coassoc ((TensorProduct.comm R A A).toLinearMap ∘ₗ LinearMap.rTensor A f ∘ₗ
    (TensorProduct.assoc R A A A).symm.toLinearMap) r
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, LinearMap.rTensor_tmul] at h
  have h2 := congrArg (TensorProduct.comm R A A) (sum_left_counit r f hT)
  rw [map_sum] at h2
  refine Eq.trans (Eq.trans (Finset.sum_congr rfl fun i _ => ?_) h.symm) h2
  change LinearMap.lTensor A T (TensorProduct.comm R A A (comul (R := R) (r.right i))) * _ = _
  generalize comul (R := R) (r.right i) = t
  induction t with
  | zero => simp only [zero_mul, tmul_zero, map_zero]
  | tmul x y =>
    rw [TensorProduct.comm_tmul, LinearMap.lTensor_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    rfl
  | add s t hs ht => rw [map_add, map_add, add_mul, hs, ht, tmul_add, map_add, map_add, map_add]

/-- An inverse of the antipode that is an antipode for the opposite coproduct. -/
structure IsCoAntipode (T : A →ₗ[R] A) : Prop where
  left_inv : ∀ x, T (antipode R x) = x
  right_inv : ∀ x, antipode R (T x) = x
  mul₁ : ∀ x, LinearMap.mul' R A (twistComul T x) = algebraMap R A (counit (R := R) x)
  mul₂ : ∀ x, LinearMap.mul' R A (LinearMap.rTensor A T (TensorProduct.comm R A A (comul (R := R) x))) =
    algebraMap R A (counit (R := R) x)

theorem galoisLeft_left_inv (hT : IsCoAntipode T) (t : A ⊗[R] A) : galoisLeftInv T (galoisLeftFun t) = t := by
  induction t with
  | zero => rw [map_zero, map_zero]
  | tmul a x =>
    have r := Repr.arbitrary R a
    rw [galoisLeftFun_tmul, envDelta_eq r, Finset.sum_mul, map_sum]
    have : ∀ i ∈ r.index, galoisLeftInv T ((r.left i ⊗ₜ[R] op (antipode R (r.right i))) * (x ⊗ₜ[R] (1 : Aᵐᵒᵖ))) =
        twistComul T (r.right i) * ((1 : A) ⊗ₜ[R] r.left i) * ((1 : A) ⊗ₜ[R] x) := fun i _ => by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, galoisLeftInv_tmul, hT.left_inv, mul_assoc,
        Algebra.TensorProduct.tmul_mul_tmul, one_mul]
    rw [Finset.sum_congr rfl this, ← Finset.sum_mul, twistComul_mul hT.mul₂, Algebra.TensorProduct.tmul_mul_tmul,
      mul_one, one_mul]
  | add s t hs ht => rw [map_add, map_add, hs, ht]

theorem galoisLeft_right_inv (hT : IsCoAntipode T) (t : A ⊗[R] Aᵐᵒᵖ) :
    galoisLeftFun (galoisLeftInv T t) = t := by
  induction t with
  | zero => rw [map_zero, map_zero]
  | tmul x y =>
    obtain ⟨y, rfl⟩ := op_surjective y
    have r := Repr.arbitrary R (T y)
    rw [galoisLeftInv_tmul, twistComul_eq T r, Finset.sum_mul, map_sum]
    have : ∀ i ∈ r.index, galoisLeftFun ((r.right i ⊗ₜ[R] T (r.left i)) * ((1 : A) ⊗ₜ[R] x)) =
        envDelta R A (r.right i) * (T (r.left i) ⊗ₜ[R] (1 : Aᵐᵒᵖ)) * (x ⊗ₜ[R] (1 : Aᵐᵒᵖ)) := fun i _ => by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, galoisLeftFun_tmul, mul_assoc,
        Algebra.TensorProduct.tmul_mul_tmul, one_mul]
    rw [Finset.sum_congr rfl this, ← Finset.sum_mul, envDelta_mul_T hT.mul₁, hT.right_inv,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  | add s t hs ht => rw [map_add, map_add, hs, ht]

/-- **`A ⊗ Aᵐᵒᵖ` is free as a left module along `δ`**: `a ⊗ x ↦ δ (a) (x ⊗ 1)` is bijective. -/
def galoisLeft (hT : IsCoAntipode T) : A ⊗[R] A ≃ₗ[R] A ⊗[R] Aᵐᵒᵖ :=
  LinearEquiv.ofLinear galoisLeftFun (galoisLeftInv T) (LinearMap.ext (galoisLeft_right_inv hT))
    (LinearMap.ext (galoisLeft_left_inv hT))

theorem galoisLeft_tmul (hT : IsCoAntipode T) (a x : A) :
    galoisLeft hT (a ⊗ₜ x) = envDelta R A a * (x ⊗ₜ[R] (1 : Aᵐᵒᵖ)) := rfl

theorem galoisLeft_mul (hT : IsCoAntipode T) (t : A ⊗[R] A) (x : A) :
    galoisLeft hT ((x ⊗ₜ[R] (1 : A)) * t) = envDelta R A x * galoisLeft hT t := by
  induction t with
  | zero => rw [mul_zero, map_zero, mul_zero]
  | tmul a y => rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, galoisLeft_tmul, galoisLeft_tmul, map_mul, mul_assoc]
  | add s t hs ht => rw [mul_add, map_add, map_add, hs, ht, mul_add]

end Left

/-! ### Coordinates -/

section Coords

variable {ι : Type*} [DecidableEq ι] (bas : Module.Basis ι R A)

/-- The coordinates of `A ⊗ A` in a basis of the second factor. -/
def coords : A ⊗[R] A ≃ₗ[R] (ι →₀ A) :=
  (TensorProduct.congr (LinearEquiv.refl R A) bas.repr).trans (TensorProduct.finsuppScalarRight R A ι)

theorem coords_tmul (a y : A) (i : ι) : coords bas (a ⊗ₜ y) i = bas.repr y i • a :=
  TensorProduct.finsuppScalarRight_apply_tmul_apply a (bas.repr y) i

theorem coords_mul (t : A ⊗[R] A) (x : A) (i : ι) : coords bas (t * (x ⊗ₜ[R] (1 : A))) i = coords bas t i * x := by
  induction t with
  | zero => rw [zero_mul, map_zero, Finsupp.zero_apply, zero_mul]
  | tmul a y => rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, coords_tmul, coords_tmul, smul_mul_assoc]
  | add s t hs ht => rw [add_mul, map_add, map_add, Finsupp.add_apply, Finsupp.add_apply, hs, ht, add_mul]

theorem mul_coords (t : A ⊗[R] A) (x : A) (i : ι) : coords bas ((x ⊗ₜ[R] (1 : A)) * t) i = x * coords bas t i := by
  induction t with
  | zero => rw [mul_zero, map_zero, Finsupp.zero_apply, mul_zero]
  | tmul a y => rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, coords_tmul, coords_tmul, mul_smul_comm]
  | add s t hs ht => rw [mul_add, map_add, map_add, Finsupp.add_apply, Finsupp.add_apply, hs, ht, mul_add]

/-- Coordinates of `A ⊗ Aᵐᵒᵖ` as a free right module along `δ`. -/
def rightCoords : A ⊗[R] Aᵐᵒᵖ ≃+ (ι →₀ A) := ((galoisRight R A).symm.trans (coords bas)).toAddEquiv

theorem rightCoords_mul (e : A ⊗[R] Aᵐᵒᵖ) (x : A) (i : ι) :
    rightCoords bas (e * envDelta R A x) i = rightCoords bas e i * x := by
  obtain ⟨t, rfl⟩ := (galoisRight R A).surjective e
  change coords bas ((galoisRight R A).symm _) i = coords bas ((galoisRight R A).symm _) i * x
  rw [← galoisRight_mul, LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply, coords_mul]

/-- Coordinates of `A ⊗ Aᵐᵒᵖ` as a free left module along `δ`. -/
def leftCoords {T : A →ₗ[R] A} (hT : IsCoAntipode T) : A ⊗[R] Aᵐᵒᵖ ≃+ (ι →₀ A) :=
  ((galoisLeft hT).symm.trans (coords bas)).toAddEquiv

theorem leftCoords_mul {T : A →ₗ[R] A} (hT : IsCoAntipode T) (e : A ⊗[R] Aᵐᵒᵖ) (x : A) (i : ι) :
    leftCoords bas hT (envDelta R A x * e) i = x * leftCoords bas hT e i := by
  obtain ⟨t, rfl⟩ := (galoisLeft hT).surjective e
  change coords bas ((galoisLeft hT).symm _) i = x * coords bas ((galoisLeft hT).symm _) i
  rw [← galoisLeft_mul, LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply, mul_coords]

end Coords

end MathlibExt.QuantumKoszul
