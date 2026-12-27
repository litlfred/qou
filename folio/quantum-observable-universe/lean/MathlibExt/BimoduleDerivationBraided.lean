/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Extending derivations to a braided (twisted) tensor product

`C` is an algebra over a commutative ring `R` with algebra maps `iA : A → C`, `iB : B → C` such that
`a ⊗ b ↦ iA a * iB b` is a linear isomorphism `e : A ⊗ B ≃ C` (a twisted or braided tensor product
in the sense of Čap–Schichl–Vanžura; the braiding is the map `b ⊗ a ↦ e⁻¹ (iB b * iA a)`). Let `N`
be a `C`-bimodule and `δA : A → N`, `δB : B → N` satisfy the Leibniz rule along `iA` and `iB`.

Put `D = δ̃ ∘ e⁻¹`, `δ̃ (a ⊗ b) = iA a • δB b + δA a • iB b`. Then `D` is a bimodule derivation of
`C` restricting to `δA` and `δB` exactly when the **braided cross condition** holds:

`D (iB b * iA a) = iB b • δA a + δB b • iA a`

(`isBimoduleDerivation_braided`), that is, `D` obeys the Leibniz rule on the braided product of a
`B`-element by an `A`-element. For the ordinary tensor product this is the symmetric cross condition
of `MathlibExt.isBimoduleDerivation_extendDerivation`.

Scope. This is a statement about two-sided (bimodule) derivations, that is, about first-order
differential calculi on a braided product. It is not a statement about the paper's kinetic operator:
the two-sided Leibniz rule forces a twist on the algebra itself to vanish, the twist lives on a module
with the one-sided rule, and the operator on a particle is the main term of the frame coaction of its
strands. On two groups of strands that operator has a nonzero interaction part. Nothing here bounds it.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MulOpposite
open scoped TensorProduct

variable {R A B C N : Type*} [CommRing R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  [Ring C] [Algebra R C] [AddCommGroup N] [Module R N] [Module C N] [Module Cᵐᵒᵖ N]
  [IsScalarTower R C N] [IsScalarTower R Cᵐᵒᵖ N] [SMulCommClass C Cᵐᵒᵖ N]
  [SMulCommClass C R N] [SMulCommClass Cᵐᵒᵖ R N]

/-- `a ⊗ b ↦ iA a • δB b + δA a • iB b`. -/
noncomputable def braidedPre (iA : A →ₐ[R] C) (iB : B →ₐ[R] C) (δA : A →ₗ[R] N)
    (δB : B →ₗ[R] N) : A ⊗[R] B →ₗ[R] N :=
  TensorProduct.lift
    ((((Algebra.lsmul R R N : C →ₐ[R] Module.End R N).toLinearMap.compl₁₂
        iA.toLinearMap δB)) +
      (((Algebra.lsmul R R N : Cᵐᵒᵖ →ₐ[R] Module.End R N).toLinearMap.compl₁₂
        ((opLinearEquiv R).toLinearMap ∘ₗ iB.toLinearMap) δA).flip))

omit [SMulCommClass C Cᵐᵒᵖ N] in
theorem braidedPre_tmul (iA : A →ₐ[R] C) (iB : B →ₐ[R] C) (δA : A →ₗ[R] N) (δB : B →ₗ[R] N)
    (a : A) (b : B) :
    braidedPre iA iB δA δB (a ⊗ₜ b) = iA a • δB b + op (iB b) • δA a := by
  simp [braidedPre]

section

variable (iA : A →ₐ[R] C) (iB : B →ₐ[R] C) (e : A ⊗[R] B ≃ₗ[R] C)
  (he : ∀ a b, e (a ⊗ₜ b) = iA a * iB b) (δA : A →ₗ[R] N) (δB : B →ₗ[R] N)
  (hA : ∀ a a' : A, δA (a * a') = iA a • δA a' + op (iA a') • δA a)
  (hB : ∀ b b' : B, δB (b * b') = iB b • δB b' + op (iB b') • δB b)

/-- The extension `D = δ̃ ∘ e⁻¹`. -/
noncomputable def braidedExt : C →ₗ[R] N := braidedPre iA iB δA δB ∘ₗ e.symm.toLinearMap

include he in
omit [SMulCommClass C Cᵐᵒᵖ N] in
theorem braidedExt_mul (a : A) (b : B) :
    braidedExt iA iB e δA δB (iA a * iB b) = iA a • δB b + op (iB b) • δA a := by
  rw [braidedExt, LinearMap.comp_apply, LinearEquiv.coe_coe, ← he, LinearEquiv.symm_apply_apply,
    braidedPre_tmul]

include he hA in
/-- Left rule: `D (iA a * z) = iA a • D z + δA a • z`. -/
theorem braidedExt_left (a : A) (z : C) :
    braidedExt iA iB e δA δB (iA a * z) =
      iA a • braidedExt iA iB e δA δB z + op z • δA a := by
  obtain ⟨t, rfl⟩ := e.surjective z
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul a' b =>
    have mv : ∀ (x y : C) (m : N), op y • x • m = x • op y • m :=
      fun x y m => (smul_comm x (op y) m).symm
    rw [he, ← mul_assoc, ← map_mul, braidedExt_mul iA iB e he, braidedExt_mul iA iB e he, hA]
    simp only [smul_add, mv, smul_smul, ← op_mul, map_mul]
    abel
  | add t t' ht ht' => rw [map_add, mul_add, map_add, ht, ht', map_add, smul_add, op_add, add_smul]; abel

include he hB in
/-- Right rule: `D (z * iB b) = z • δB b + D z • iB b`. -/
theorem braidedExt_right (b : B) (z : C) :
    braidedExt iA iB e δA δB (z * iB b) =
      z • δB b + op (iB b) • braidedExt iA iB e δA δB z := by
  obtain ⟨t, rfl⟩ := e.surjective z
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul a b' =>
    have mv : ∀ (x y : C) (m : N), op y • x • m = x • op y • m :=
      fun x y m => (smul_comm x (op y) m).symm
    rw [he, mul_assoc, ← map_mul, braidedExt_mul iA iB e he, braidedExt_mul iA iB e he, hB]
    simp only [smul_add, mv, smul_smul, ← op_mul, map_mul]
    abel
  | add t t' ht ht' => rw [map_add, add_mul, map_add, ht, ht', map_add, add_smul, smul_add]; abel

include he hA hB in
/-- **Braided extension.** Under the braided cross condition, `D` is a bimodule derivation of `C`
(the two-sided Leibniz rule `D (x y) = x • D y + D x • y`). -/
theorem isBimoduleDerivation_braided
    (hX : ∀ (a : A) (b : B), braidedExt iA iB e δA δB (iB b * iA a) =
      iB b • δA a + op (iA a) • δB b)
    (x y : C) :
    braidedExt iA iB e δA δB (x * y) =
      x • braidedExt iA iB e δA δB y + op y • braidedExt iA iB e δA δB x := by
  have mv : ∀ (u v : C) (m : N), op v • u • m = u • op v • m :=
    fun u v m => (smul_comm u (op v) m).symm
  -- the `B`-left rule
  have hBl : ∀ (b : B) (w : C), braidedExt iA iB e δA δB (iB b * w) =
      iB b • braidedExt iA iB e δA δB w + op w • δB b := by
    intro b w
    obtain ⟨t, rfl⟩ := e.surjective w
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul a' b' =>
      rw [he, ← mul_assoc, braidedExt_right iA iB e he δA δB hB, hX, braidedExt_mul iA iB e he]
      simp only [smul_add, mv, smul_smul, ← op_mul]
      abel
    | add t t' ht ht' =>
      rw [map_add, mul_add, map_add, ht, ht', map_add, smul_add, op_add, add_smul]; abel
  obtain ⟨t, rfl⟩ := e.surjective x
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    rw [he, mul_assoc, braidedExt_left iA iB e he δA δB hA, hBl, braidedExt_mul iA iB e he]
    simp only [smul_add, mv, smul_smul, ← op_mul]
    abel
  | add t t' ht ht' => rw [map_add, add_mul, map_add, ht, ht', map_add, smul_add, add_smul]; abel

include he hA hB in
omit [SMulCommClass C Cᵐᵒᵖ N] in
/-- `D` restricts to `δA` along `iA` and to `δB` along `iB`. -/
theorem braidedExt_restrict :
    (∀ a : A, braidedExt iA iB e δA δB (iA a) = δA a) ∧
      ∀ b : B, braidedExt iA iB e δA δB (iB b) = δB b := by
  have hA1 : δA 1 = 0 := by
    have h := hA (1 : A) 1
    simp only [mul_one, map_one, one_smul, op_one] at h
    exact left_eq_add.mp h
  have hB1 : δB 1 = 0 := by
    have h := hB (1 : B) 1
    simp only [mul_one, map_one, one_smul, op_one] at h
    exact left_eq_add.mp h
  refine ⟨fun a => ?_, fun b => ?_⟩
  · have := braidedExt_mul iA iB e he δA δB a 1
    simpa [hB1] using this
  · have := braidedExt_mul iA iB e he δA δB 1 b
    simpa [hA1] using this

end

end MathlibExt
