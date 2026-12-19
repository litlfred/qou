import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Subalgebra

/-!
# The convolution algebra of a coalgebra and its tangent Lie algebra

For a coalgebra `A` over a commutative ring `K`, the linear dual `A →ₗ[K] K` is an
associative `K`-algebra under convolution `x ⋆ y = μ ∘ (x ⊗ y) ∘ Δ`, with unit the
counit `ε` (Sweedler, *Hopf algebras*, §1.1; Abe, *Hopf algebras*, §2.1). We give
it as the type synonym `ConvDual K A`, so it carries a `Ring` and an `Algebra K`
instance, and hence, by Mathlib's commutator construction, a `LieAlgebra K`
instance.

For a bialgebra `A`, the tangent vectors at the counit, the functionals with
`x (a * b) = ε a * x b + x a * ε b`, form a Lie subalgebra `tangentLie K A`
(`tangentLie`). For the coordinate algebra `O(G)` of an affine group scheme this
is the Lie algebra of `G` (Waterhouse, *Introduction to affine group schemes*,
§12.2; Demazure–Gabriel II.4). Mathlib has the convolution product only for
monoid algebras, so it is built here.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace Coalgebra

open TensorProduct Coalgebra

variable (K A : Type*) [CommRing K]

/-- The linear dual of a coalgebra, with the convolution product. -/
def ConvDual [AddCommGroup A] [Module K A] : Type _ := A →ₗ[K] K

namespace ConvDual

section Coalg

variable {K A} [AddCommGroup A] [Module K A]

instance : AddCommGroup (ConvDual K A) := inferInstanceAs (AddCommGroup (A →ₗ[K] K))
instance : Module K (ConvDual K A) := inferInstanceAs (Module K (A →ₗ[K] K))
instance : FunLike (ConvDual K A) A K := inferInstanceAs (FunLike (A →ₗ[K] K) A K)
instance : LinearMapClass (ConvDual K A) K A K :=
  inferInstanceAs (LinearMapClass (A →ₗ[K] K) K A K)

/-- View a functional as an element of the convolution algebra. -/
def ofLinearMap (x : A →ₗ[K] K) : ConvDual K A := x
/-- The underlying functional. -/
def toLinearMap (x : ConvDual K A) : A →ₗ[K] K := x

@[ext] theorem ext {x y : ConvDual K A} (h : ∀ a, x a = y a) : x = y := LinearMap.ext h

@[simp] theorem toLinearMap_apply (x : ConvDual K A) (a : A) : toLinearMap x a = x a := rfl
theorem toLinearMap_add (x y : ConvDual K A) :
    toLinearMap (x + y) = toLinearMap x + toLinearMap y := rfl
theorem toLinearMap_smul (r : K) (x : ConvDual K A) : toLinearMap (r • x) = r • toLinearMap x :=
  rfl
theorem add_apply (x y : ConvDual K A) (a : A) : (x + y) a = x a + y a := rfl
theorem smul_apply (r : K) (x : ConvDual K A) (a : A) : (r • x) a = r * x a := rfl
theorem zero_apply (a : A) : (0 : ConvDual K A) a = 0 := rfl
theorem sub_apply (x y : ConvDual K A) (a : A) : (x - y) a = x a - y a := rfl

variable [Coalgebra K A]

/-- Convolution `x ⋆ y = μ ∘ (x ⊗ y) ∘ Δ`. -/
noncomputable def conv (x y : ConvDual K A) : ConvDual K A :=
  LinearMap.mul' K K ∘ₗ TensorProduct.map (toLinearMap x) (toLinearMap y) ∘ₗ comul

noncomputable instance : Mul (ConvDual K A) := ⟨conv⟩
noncomputable instance : One (ConvDual K A) := ⟨ofLinearMap counit⟩

theorem mul_apply (x y : ConvDual K A) (a : A) :
    (x * y) a = LinearMap.mul' K K (TensorProduct.map (toLinearMap x) (toLinearMap y) (comul a)) :=
  rfl

theorem one_apply (a : A) : (1 : ConvDual K A) a = counit a := rfl

theorem toLinearMap_one : toLinearMap (1 : ConvDual K A) = counit := rfl

theorem mul'_eq_lid : LinearMap.mul' K K = (TensorProduct.lid K K).toLinearMap := by
  ext; simp

theorem one_mul' (x : ConvDual K A) : 1 * x = x := by
  ext a
  rw [mul_apply, mul'_eq_lid]
  have h := congr_arg (fun t => TensorProduct.lid K K (LinearMap.lTensor K (toLinearMap x) t))
    (rTensor_counit_comul (R := K) a)
  simp only [LinearMap.lTensor_tmul, TensorProduct.lid_tmul, one_smul, toLinearMap_apply] at h
  rw [toLinearMap_one, ← LinearMap.lTensor_comp_rTensor, LinearMap.comp_apply]
  exact h

theorem mul_one' (x : ConvDual K A) : x * 1 = x := by
  ext a
  rw [mul_apply, mul'_eq_lid]
  have h := congr_arg (fun t => TensorProduct.lid K K (LinearMap.rTensor K (toLinearMap x) t))
    (lTensor_counit_comul (R := K) a)
  simp only [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, smul_eq_mul, mul_one,
    toLinearMap_apply] at h
  rw [toLinearMap_one, ← LinearMap.rTensor_comp_lTensor, LinearMap.comp_apply]
  exact h

theorem mul_assoc' (x y z : ConvDual K A) : x * y * z = x * (y * z) := by
  ext a
  simp only [mul_apply]
  have hc := coassoc_apply (R := K) a
  set f : (A ⊗[K] A) ⊗[K] A →ₗ[K] K :=
    LinearMap.mul' K K ∘ₗ TensorProduct.map (LinearMap.mul' K K ∘ₗ
      TensorProduct.map (toLinearMap x) (toLinearMap y)) (toLinearMap z) with hf
  set g : A ⊗[K] (A ⊗[K] A) →ₗ[K] K :=
    LinearMap.mul' K K ∘ₗ TensorProduct.map (toLinearMap x) (LinearMap.mul' K K ∘ₗ
      TensorProduct.map (toLinearMap y) (toLinearMap z)) with hg
  have hfg : f = g ∘ₗ (TensorProduct.assoc K A A A).toLinearMap := by
    apply TensorProduct.ext_threefold
    intro a b c
    simp [hf, hg, _root_.mul_assoc]
  have e1 : LinearMap.mul' K K (TensorProduct.map (toLinearMap (x * y)) (toLinearMap z) (comul a))
      = f (LinearMap.rTensor A comul (comul a)) := by
    rw [hf]
    induction comul (R := K) a using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul b c => simp [mul_apply]
  have e2 : LinearMap.mul' K K (TensorProduct.map (toLinearMap x) (toLinearMap (y * z)) (comul a))
      = g (LinearMap.lTensor A comul (comul a)) := by
    rw [hg]
    induction comul (R := K) a using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul b c => simp [mul_apply]
  rw [e1, e2, hfg, LinearMap.comp_apply, LinearEquiv.coe_coe, hc]

theorem left_distrib' (x y z : ConvDual K A) : x * (y + z) = x * y + x * z := by
  ext a
  rw [add_apply, mul_apply, mul_apply, mul_apply, toLinearMap_add, TensorProduct.map_add_right,
    LinearMap.add_apply, map_add]

theorem right_distrib' (x y z : ConvDual K A) : (x + y) * z = x * z + y * z := by
  ext a
  rw [add_apply, mul_apply, mul_apply, mul_apply, toLinearMap_add, TensorProduct.map_add_left,
    LinearMap.add_apply, map_add]

theorem smul_mul' (r : K) (x y : ConvDual K A) : (r • x) * y = r • (x * y) := by
  ext a
  rw [smul_apply, mul_apply, mul_apply, toLinearMap_smul, TensorProduct.map_smul_left,
    LinearMap.smul_apply, map_smul, smul_eq_mul]

theorem mul_smul' (r : K) (x y : ConvDual K A) : x * (r • y) = r • (x * y) := by
  ext a
  rw [smul_apply, mul_apply, mul_apply, toLinearMap_smul, TensorProduct.map_smul_right,
    LinearMap.smul_apply, map_smul, smul_eq_mul]

theorem zero_mul' (x : ConvDual K A) : 0 * x = 0 := by
  have := right_distrib' 0 0 x; simp only [add_zero] at this
  exact (left_eq_add.mp this)

theorem mul_zero' (x : ConvDual K A) : x * 0 = 0 := by
  have := left_distrib' x 0 0; simp only [add_zero] at this
  exact (left_eq_add.mp this)

/-- The convolution ring. -/
noncomputable instance : Ring (ConvDual K A) where
  mul_assoc := mul_assoc'
  one_mul := one_mul'
  mul_one := mul_one'
  left_distrib := left_distrib'
  right_distrib := right_distrib'
  zero_mul := zero_mul'
  mul_zero := mul_zero'

/-- The convolution algebra. -/
noncomputable instance : Algebra K (ConvDual K A) :=
  Algebra.ofModule smul_mul' mul_smul'

end Coalg

section Bialg

variable {K A} [Ring A] [Bialgebra K A]

/-- Convolution of two functionals evaluated on a product (the expansion behind
`tangentLie`): a bilinear identity on `A ⊗ A`. -/
theorem mul'_map_mul (x y : ConvDual K A)
    (hx : ∀ a b, x (a * b) = counit a * x b + x a * counit b)
    (hy : ∀ a b, y (a * b) = counit a * y b + y a * counit b) (t s : A ⊗[K] A) :
    LinearMap.mul' K K (TensorProduct.map (toLinearMap x) (toLinearMap y) (t * s)) =
      LinearMap.mul' K K (TensorProduct.map counit counit t) *
          LinearMap.mul' K K (TensorProduct.map (toLinearMap x) (toLinearMap y) s) +
        LinearMap.mul' K K (TensorProduct.map counit (toLinearMap y) t) *
          LinearMap.mul' K K (TensorProduct.map (toLinearMap x) counit s) +
        LinearMap.mul' K K (TensorProduct.map (toLinearMap x) counit t) *
          LinearMap.mul' K K (TensorProduct.map counit (toLinearMap y) s) +
        LinearMap.mul' K K (TensorProduct.map (toLinearMap x) (toLinearMap y) t) *
          LinearMap.mul' K K (TensorProduct.map counit counit s) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂]; ring
  | tmul a₁ a₂ =>
    induction s using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [mul_add, map_add, h₁, h₂]; ring
    | tmul b₁ b₂ =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul,
        LinearMap.mul'_apply, toLinearMap_apply, hx, hy]
      ring

theorem conv_counit_apply (x : ConvDual K A) (a : A) :
    LinearMap.mul' K K (TensorProduct.map counit (toLinearMap x) (comul a)) = x a := by
  have := LinearMap.congr_fun (congrArg toLinearMap (one_mul' x)) a; exact this

theorem counit_conv_apply (x : ConvDual K A) (a : A) :
    LinearMap.mul' K K (TensorProduct.map (toLinearMap x) counit (comul a)) = x a := by
  have := LinearMap.congr_fun (congrArg toLinearMap (mul_one' x)) a; exact this

theorem counit_counit_apply (a : A) :
    LinearMap.mul' K K (TensorProduct.map (counit (R := K) (A := A)) counit (comul a)) =
      counit a :=
  counit_conv_apply (1 : ConvDual K A) a

/-- **Product rule for convolution of tangent vectors.**
`(x ⋆ y)(ab) = ε a (x ⋆ y) b + y a x b + x a y b + (x ⋆ y) a ε b`. -/
theorem mul_apply_mul (x y : ConvDual K A)
    (hx : ∀ a b, x (a * b) = counit a * x b + x a * counit b)
    (hy : ∀ a b, y (a * b) = counit a * y b + y a * counit b) (a b : A) :
    (x * y) (a * b) = counit a * (x * y) b + y a * x b + x a * y b + (x * y) a * counit b := by
  rw [mul_apply, Bialgebra.comul_mul, mul'_map_mul x y hx hy, counit_counit_apply,
    counit_counit_apply, conv_counit_apply, counit_conv_apply, conv_counit_apply,
    counit_conv_apply]
  rfl

end Bialg

end ConvDual

section Tangent

variable [Ring A] [Bialgebra K A]

open ConvDual

-- Lean v4.35 port: Mathlib now enables the commutator Lie ring of an associative ring locally.
attribute [local instance 100] LieRing.ofAssociativeRing

/-- **The Lie algebra of tangent vectors at the counit.** The functionals `x` with
`x (a * b) = ε a * x b + x a * ε b` form a Lie subalgebra of the convolution
algebra under the commutator. -/
noncomputable def tangentLie : LieSubalgebra K (ConvDual K A) where
  carrier := {x | ∀ a b, x (a * b) = counit a * x b + x a * counit b}
  add_mem' {x y} hx hy a b := by
    simp only [Set.mem_setOf_eq, ConvDual.add_apply] at *
    rw [hx, hy]; ring
  zero_mem' a b := by simp only [ConvDual.zero_apply]; ring
  smul_mem' r x hx a b := by
    simp only [Set.mem_setOf_eq, ConvDual.smul_apply] at *
    rw [hx]; ring
  lie_mem' {x y} hx hy a b := by
    simp only [Set.mem_setOf_eq] at *
    rw [Ring.lie_def, ConvDual.sub_apply, ConvDual.sub_apply, ConvDual.sub_apply, mul_apply_mul x y hx hy,
      mul_apply_mul y x hy hx]
    ring

theorem mem_tangentLie {x : ConvDual K A} :
    x ∈ tangentLie K A ↔ ∀ a b, x (a * b) = counit a * x b + x a * counit b := Iff.rfl

end Tangent

end Coalgebra
