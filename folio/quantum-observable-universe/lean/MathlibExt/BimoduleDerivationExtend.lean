/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BimoduleDerivationUnique

/-!
# Extending connections from the factors to `A ⊗ B`

Existence half of the two-body question. Let `A`, `B` be algebras over a commutative ring `R` and
`N` an `A ⊗ B`-bimodule whose two actions commute. Given `R`-linear `δA : A → N`, `δB : B → N`
satisfying the Leibniz rule along `a ↦ a ⊗ 1` and `b ↦ 1 ⊗ b`, the map

`δ (a ⊗ b) = (a ⊗ 1) • δB b + δA a • (1 ⊗ b)`

is a bimodule derivation of `A ⊗ B` exactly when the **cross condition** holds: the two ways of writing
`a ⊗ b` as a product of factor elements give the same value,

`(a ⊗ 1) • δB b + δA a • (1 ⊗ b) = (1 ⊗ b) • δA a + δB b • (a ⊗ 1)`

(`isBimoduleDerivation_extendDerivation`). With `IsBimoduleDerivation.eq_of_tensorProduct` it is the
only extension restricting to `δA` and `δB`.

Scope. These are statements about two-sided (bimodule) derivations, that is, about first-order
differential calculi on a tensor product. They are not statements about the paper's kinetic operator:
the two-sided Leibniz rule forces a twist on the algebra itself to vanish, the twist lives on a module
with the one-sided rule, and the operator on a particle is the main term of the frame coaction of its
strands, whose interaction part on two groups of strands is nonzero.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MulOpposite
open scoped TensorProduct
open Algebra.TensorProduct

variable {R A B N : Type*} [CommRing R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  [AddCommGroup N] [Module R N] [Module (A ⊗[R] B) N] [Module (A ⊗[R] B)ᵐᵒᵖ N]
  [IsScalarTower R (A ⊗[R] B) N] [IsScalarTower R (A ⊗[R] B)ᵐᵒᵖ N]
  [SMulCommClass (A ⊗[R] B) (A ⊗[R] B)ᵐᵒᵖ N]
  [SMulCommClass (A ⊗[R] B) R N] [SMulCommClass (A ⊗[R] B)ᵐᵒᵖ R N]

/-- The candidate extension `a ⊗ b ↦ (a ⊗ 1) • δB b + δA a • (1 ⊗ b)`. -/
noncomputable def extendDerivation (δA : A →ₗ[R] N) (δB : B →ₗ[R] N) : A ⊗[R] B →ₗ[R] N :=
  TensorProduct.lift
    ((((Algebra.lsmul R R N : A ⊗[R] B →ₐ[R] Module.End R N).toLinearMap.compl₁₂
        (includeLeft (R := R) (S := R) (B := B)).toLinearMap δB)) +
      (((Algebra.lsmul R R N : (A ⊗[R] B)ᵐᵒᵖ →ₐ[R] Module.End R N).toLinearMap.compl₁₂
        ((opLinearEquiv R).toLinearMap ∘ₗ
          (includeRight (R := R) (A := A) (B := B)).toLinearMap) δA).flip))

omit [SMulCommClass (A ⊗[R] B) (A ⊗[R] B)ᵐᵒᵖ N] in
theorem extendDerivation_tmul (δA : A →ₗ[R] N) (δB : B →ₗ[R] N) (a : A) (b : B) :
    extendDerivation δA δB (a ⊗ₜ b) =
      (a ⊗ₜ[R] (1 : B)) • δB b + op ((1 : A) ⊗ₜ[R] b) • δA a := by
  simp [extendDerivation]

theorem leibniz_tmul (δA : A →ₗ[R] N) (δB : B →ₗ[R] N)
    (hA : ∀ a a' : A, δA (a * a') = (a ⊗ₜ[R] (1 : B)) • δA a' + op (a' ⊗ₜ[R] (1 : B)) • δA a)
    (hB : ∀ b b' : B, δB (b * b') = ((1 : A) ⊗ₜ[R] b) • δB b' + op ((1 : A) ⊗ₜ[R] b') • δB b)
    (hX : ∀ (a : A) (b : B), (a ⊗ₜ[R] (1 : B)) • δB b + op ((1 : A) ⊗ₜ[R] b) • δA a =
      ((1 : A) ⊗ₜ[R] b) • δA a + op (a ⊗ₜ[R] (1 : B)) • δB b)
    (a a' : A) (b b' : B) :
    extendDerivation δA δB ((a ⊗ₜ[R] b) * (a' ⊗ₜ[R] b')) =
      (a ⊗ₜ[R] b) • extendDerivation δA δB (a' ⊗ₜ[R] b') +
        op (a' ⊗ₜ[R] b') • extendDerivation δA δB (a ⊗ₜ[R] b) := by
  rw [tmul_mul_tmul, extendDerivation_tmul, extendDerivation_tmul, extendDerivation_tmul,
    hA, hB]
  have mv : ∀ (x y : A ⊗[R] B) (m : N), op y • x • m = x • op y • m :=
    fun x y m => (smul_comm x (op y) m).symm
  have hc := congrArg (fun m => (a ⊗ₜ[R] (1 : B)) • op ((1 : A) ⊗ₜ[R] b') • m) (hX a' b)
  simp only [smul_add, mv, smul_smul, ← op_mul, tmul_mul_tmul, mul_one, one_mul] at hc ⊢
  have h2 := congrArg (fun t => ((a * a') ⊗ₜ[R] b) • δB b' + t +
    op (a' ⊗ₜ[R] (b * b')) • δA a) hc
  try simp only at h2
  convert h2 using 1 <;> abel

/-- The extension is a bimodule derivation of `A ⊗ B`, given the Leibniz rules on the factors and
the cross condition. -/
theorem isBimoduleDerivation_extendDerivation (δA : A →ₗ[R] N) (δB : B →ₗ[R] N)
    (hA : ∀ a a' : A, δA (a * a') = (a ⊗ₜ[R] (1 : B)) • δA a' + op (a' ⊗ₜ[R] (1 : B)) • δA a)
    (hB : ∀ b b' : B, δB (b * b') = ((1 : A) ⊗ₜ[R] b) • δB b' + op ((1 : A) ⊗ₜ[R] b') • δB b)
    (hX : ∀ (a : A) (b : B), (a ⊗ₜ[R] (1 : B)) • δB b + op ((1 : A) ⊗ₜ[R] b) • δA a =
      ((1 : A) ⊗ₜ[R] b) • δA a + op (a ⊗ₜ[R] (1 : B)) • δB b) :
    IsBimoduleDerivation (extendDerivation δA δB) := by
  intro x y
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul a' b' => exact leibniz_tmul δA δB hA hB hX a a' b b'
    | add y y' hy hy' =>
      rw [mul_add, map_add, hy, hy', map_add, smul_add, op_add, add_smul]; abel
  | add x x' hx hx' =>
    rw [add_mul, map_add, hx, hx', map_add, smul_add, add_smul]; abel

omit [SMulCommClass (A ⊗[R] B) (A ⊗[R] B)ᵐᵒᵖ N] in
/-- The extension restricts to `δA` on `a ⊗ 1` and to `δB` on `1 ⊗ b`. -/
theorem extendDerivation_restrict (δA : A →ₗ[R] N) (δB : B →ₗ[R] N)
    (hA : ∀ a a' : A, δA (a * a') = (a ⊗ₜ[R] (1 : B)) • δA a' + op (a' ⊗ₜ[R] (1 : B)) • δA a)
    (hB : ∀ b b' : B, δB (b * b') = ((1 : A) ⊗ₜ[R] b) • δB b' + op ((1 : A) ⊗ₜ[R] b') • δB b) :
    (∀ a : A, extendDerivation δA δB (a ⊗ₜ[R] (1 : B)) = δA a) ∧
      ∀ b : B, extendDerivation δA δB ((1 : A) ⊗ₜ[R] b) = δB b := by
  have hA1 : δA 1 = 0 := by
    have h := hA 1 1
    rw [one_mul, ← Algebra.TensorProduct.one_def, one_smul, op_one, one_smul] at h
    exact left_eq_add.mp h
  have hB1 : δB 1 = 0 := by
    have h := hB 1 1
    rw [one_mul, ← Algebra.TensorProduct.one_def, one_smul, op_one, one_smul] at h
    exact left_eq_add.mp h
  refine ⟨fun a => ?_, fun b => ?_⟩
  · rw [extendDerivation_tmul, hB1, smul_zero, zero_add, ← Algebra.TensorProduct.one_def, op_one,
      one_smul]
  · rw [extendDerivation_tmul, hA1, smul_zero, add_zero, ← Algebra.TensorProduct.one_def, one_smul]

end MathlibExt
