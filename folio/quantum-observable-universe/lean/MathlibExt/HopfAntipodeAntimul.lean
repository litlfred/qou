import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Coalgebra.TensorProduct
import Mathlib.LinearAlgebra.TensorProduct.Associator

/-!
# MathlibExt.HopfAntipodeAntimul — the antipode of a Hopf algebra reverses products

`Mathlib.RingTheory.HopfAlgebra.Basic` lists, under its "TODO", that the antipode is an
anti-homomorphism, `S(ab) = S(b) S(a)`. This file proves it for Mathlib's `HopfAlgebra R A` over a
commutative semiring, by the convolution argument of Kassel, *Quantum Groups*, Thm III.3.4.

For a coalgebra `C`, the convolution of `f g : C →ₗ A` is `f ⋆ g = μ ∘ (f ⊗ g) ∘ Δ`. It is
associative (`conv_assoc`, from coassociativity) with unit `u = η ∘ ε` (`conv_unit_left/right`).
On `C = A ⊗ A`:

* `(S ∘ μ) ⋆ μ = u`, because `μ` is a coalgebra map (`Δ(ab) = Δ(a)Δ(b)`);
* `μ ⋆ (μ ∘ (S ⊗ S) ∘ flip) = u`, by two applications of the antipode axiom;

hence `S ∘ μ = μ ∘ (S ⊗ S) ∘ flip` (`antipode_mul`). Consumer:
`HeckeTemperleyLieb/BarrettWestburySpherical.lean` (the contragredient module needs it).

-- Ref: [kassel1995] Thm III.3.4.
-/

namespace MathlibExt.HopfAntipodeAntimul

open TensorProduct Coalgebra HopfAlgebra

variable {R : Type*} [CommSemiring R] {A : Type*} [Semiring A] [HopfAlgebra R A]

section Conv

variable {C : Type*} [AddCommMonoid C] [Module R C] [Coalgebra R C]

/-- Convolution `f ⋆ g = μ ∘ (f ⊗ g) ∘ Δ`. -/
noncomputable def conv (f g : C →ₗ[R] A) : C →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ TensorProduct.map f g ∘ₗ comul

/-- The convolution unit `η ∘ ε`. -/
noncomputable def convUnit : C →ₗ[R] A := Algebra.linearMap R A ∘ₗ counit

theorem conv_apply (f g : C →ₗ[R] A) (x : C) :
    conv f g x = LinearMap.mul' R A (TensorProduct.map f g (comul x)) := rfl

theorem conv_unit_left (f : C →ₗ[R] A) : conv convUnit f = f := by
  ext x
  have h := LinearMap.congr_fun (rTensor_counit_comp_comul (R := R) (A := C)) x
  simp only [LinearMap.coe_comp, Function.comp_apply, TensorProduct.mk_apply] at h
  have key : ∀ y : C ⊗[R] C, LinearMap.mul' R A (TensorProduct.map convUnit f y) =
      LinearMap.mul' R A (TensorProduct.map (Algebra.linearMap R A) f (counit.rTensor C y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [convUnit]
    | add y z hy hz => simp only [map_add, hy, hz]
  rw [conv_apply, key, h]
  simp

theorem conv_unit_right (f : C →ₗ[R] A) : conv f convUnit = f := by
  ext x
  have h := LinearMap.congr_fun (lTensor_counit_comp_comul (R := R) (A := C)) x
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.flip_apply,
    TensorProduct.mk_apply] at h
  have key : ∀ y : C ⊗[R] C, LinearMap.mul' R A (TensorProduct.map f convUnit y) =
      LinearMap.mul' R A (TensorProduct.map f (Algebra.linearMap R A) (counit.lTensor C y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [convUnit]
    | add y z hy hz => simp only [map_add, hy, hz]
  rw [conv_apply, key, h]
  simp

theorem conv_assoc (f g h : C →ₗ[R] A) : conv (conv f g) h = conv f (conv g h) := by
  ext x
  -- the two triple-product forms
  let Φ₁ : (C ⊗[R] C) ⊗[R] C →ₗ[R] A :=
    LinearMap.mul' R A ∘ₗ (LinearMap.mul' R A).rTensor A ∘ₗ TensorProduct.map (TensorProduct.map f g) h
  let Φ₂ : C ⊗[R] (C ⊗[R] C) →ₗ[R] A :=
    LinearMap.mul' R A ∘ₗ (LinearMap.mul' R A).lTensor A ∘ₗ TensorProduct.map f (TensorProduct.map g h)
  have h1 : ∀ y : C ⊗[R] C, LinearMap.mul' R A (TensorProduct.map (conv f g) h y) =
      Φ₁ (comul.rTensor C y) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [Φ₁, conv_apply]
    | add y z hy hz => simp only [map_add, hy, hz]
  have h2 : ∀ y : C ⊗[R] C, LinearMap.mul' R A (TensorProduct.map f (conv g h) y) =
      Φ₂ (comul.lTensor C y) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [Φ₂, conv_apply]
    | add y z hy hz => simp only [map_add, hy, hz]
  have h3 : ∀ z : C ⊗[R] (C ⊗[R] C), Φ₁ ((TensorProduct.assoc R C C C).symm z) = Φ₂ z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul c yz =>
      induction yz using TensorProduct.induction_on with
      | zero => simp
      | tmul d e => simp [Φ₁, Φ₂, mul_assoc]
      | add y z hy hz => simp only [tmul_add, map_add, hy, hz]
    | add y z hy hz => simp only [map_add, hy, hz]
  rw [conv_apply, conv_apply, h1, h2, ← coassoc_symm_apply, h3]

end Conv

/-- `μ : A ⊗ A → A` is a coalgebra map: `(μ ⊗ μ) ∘ Δ_{A⊗A} = Δ_A ∘ μ`. -/
theorem map_mul_comul (x : A ⊗[R] A) :
    TensorProduct.map (LinearMap.mul' R A) (LinearMap.mul' R A) (comul x) =
      comul (R := R) (LinearMap.mul' R A x) := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b =>
    rw [TensorProduct.comul_tmul, LinearMap.mul'_apply, Bialgebra.comul_mul]
    generalize comul (R := R) a = X
    generalize comul (R := R) b = Y
    induction X using TensorProduct.induction_on with
    | zero => simp
    | add X X' hX hX' => simp only [add_tmul, map_add, hX, hX', add_mul]
    | tmul a₁ a₂ =>
      induction Y using TensorProduct.induction_on with
      | zero => simp
      | add Y Y' hY hY' => simp only [tmul_add, map_add, hY, hY', mul_add]
      | tmul b₁ b₂ => simp

/-- `(S ∘ μ) ⋆ μ = η ∘ ε` on `A ⊗ A`. -/
theorem conv_antipode_mul_mul :
    conv (antipode R ∘ₗ LinearMap.mul' R A) (LinearMap.mul' R A) =
      (convUnit : A ⊗[R] A →ₗ[R] A) := by
  refine TensorProduct.ext' fun a b => ?_
  have key : ∀ y : (A ⊗[R] A) ⊗[R] (A ⊗[R] A),
      LinearMap.mul' R A (TensorProduct.map (antipode R ∘ₗ LinearMap.mul' R A)
        (LinearMap.mul' R A) y) =
      LinearMap.mul' R A ((antipode R).rTensor A
        (TensorProduct.map (LinearMap.mul' R A) (LinearMap.mul' R A) y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp
    | add y z hy hz => simp only [map_add, hy, hz]
  rw [conv_apply, key, map_mul_comul, LinearMap.mul'_apply, mul_antipode_rTensor_comul_apply]
  simp [convUnit, TensorProduct.counit_tmul, Bialgebra.counit_mul, mul_comm]

/-- The candidate `μ ∘ (S ⊗ S) ∘ flip`, i.e. `a ⊗ b ↦ S(b) S(a)`. -/
noncomputable def antiMul : A ⊗[R] A →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ TensorProduct.map (antipode R) (antipode R) ∘ₗ
    (TensorProduct.comm R A A).toLinearMap

/-- `μ ⋆ antiMul = η ∘ ε` on `A ⊗ A`. -/
theorem conv_mul_antiMul :
    conv (LinearMap.mul' R A) (antiMul (R := R) (A := A)) =
      (convUnit : A ⊗[R] A →ₗ[R] A) := by
  refine TensorProduct.ext' fun a b => ?_
  rw [conv_apply, TensorProduct.comul_tmul]
  -- Ψ(X, c) = Σ a₁ c S(a₂)
  let Ψ : A ⊗[R] A →ₗ[R] A →ₗ[R] A :=
    TensorProduct.lift (LinearMap.mk₂ R
      (fun a₁ a₂ => LinearMap.mulRight R (antipode R a₂) ∘ₗ LinearMap.mulLeft R a₁)
      (by intros; ext; simp [add_mul]) (by intros; ext; simp)
      (by intros; ext; simp [mul_add]) (by intros; ext; simp))
  have hΨ : ∀ (X Y : A ⊗[R] A),
      LinearMap.mul' R A (TensorProduct.map (LinearMap.mul' R A) antiMul
        (AlgebraTensorModule.tensorTensorTensorComm R R R R A A A A (X ⊗ₜ Y))) =
      Ψ X (LinearMap.mul' R A ((antipode R).lTensor A Y)) := by
    intro X Y
    induction X using TensorProduct.induction_on with
    | zero => simp
    | add X X' hX hX' => simp only [add_tmul, map_add, hX, hX', LinearMap.add_apply]
    | tmul a₁ a₂ =>
      induction Y using TensorProduct.induction_on with
      | zero => simp
      | add Y Y' hY hY' => simp only [tmul_add, map_add, hY, hY']
      | tmul b₁ b₂ => simp [Ψ, antiMul, mul_assoc]
  rw [hΨ, mul_antipode_lTensor_comul_apply]
  have hΨ1 : ∀ X : A ⊗[R] A, Ψ X (algebraMap R A (counit b)) =
      counit (R := R) b • LinearMap.mul' R A ((antipode R).lTensor A X) := by
    intro X
    induction X using TensorProduct.induction_on with
    | zero => simp
    | add X X' hX hX' => simp only [map_add, LinearMap.add_apply, hX, hX', smul_add]
    | tmul a₁ a₂ => simp [Ψ, Algebra.smul_def, Algebra.commutes, mul_assoc]
  rw [hΨ1, mul_antipode_lTensor_comul_apply]
  simp [convUnit, TensorProduct.counit_tmul, Algebra.smul_def, mul_comm]
  exact Algebra.commutes _ _

/-- **The antipode reverses products**: `S(ab) = S(b) S(a)`. -/
theorem antipode_mul (a b : A) : antipode R (a * b) = antipode R b * antipode R a := by
  have h : antipode R ∘ₗ LinearMap.mul' R A = (antiMul : A ⊗[R] A →ₗ[R] A) := by
    calc antipode R ∘ₗ LinearMap.mul' R A
        = conv (antipode R ∘ₗ LinearMap.mul' R A) convUnit := (conv_unit_right _).symm
      _ = conv (antipode R ∘ₗ LinearMap.mul' R A) (conv (LinearMap.mul' R A) antiMul) := by
          rw [conv_mul_antiMul]
      _ = conv (conv (antipode R ∘ₗ LinearMap.mul' R A) (LinearMap.mul' R A)) antiMul :=
          (conv_assoc _ _ _).symm
      _ = antiMul := by rw [conv_antipode_mul_mul, conv_unit_left]
  have := LinearMap.congr_fun h (a ⊗ₜ b)
  simpa [antiMul] using this

end MathlibExt.HopfAntipodeAntimul
