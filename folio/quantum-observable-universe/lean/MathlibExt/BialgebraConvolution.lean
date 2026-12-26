import Mathlib.Algebra.Algebra.Opposite
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Convolution inverses are checked on generators

Let `A` be a bialgebra, `f : A → H` an algebra map and `g : A → Hᵐᵒᵖ` an algebra map, that is, an
anti-homomorphism to `H`. If `Σ g(a₁) f(a₂) = ε(a)` holds on a set of algebra generators, it holds
on all of `A` (`convLeft_eq`), and the same for `Σ f(a₁) g(a₂) = ε(a)` (`convRight_eq`). With
`f = id` this constructs an antipode on a bialgebra that need not be commutative
(`HopfAlgebra.ofAdjoin`).
-/

namespace Bialgebra

open scoped TensorProduct
open MulOpposite

variable {R A H : Type*} [CommRing R] [Ring A] [Bialgebra R A] [Ring H] [Algebra R H]
  (f : A →ₐ[R] H) (g : A →ₐ[R] Hᵐᵒᵖ)

/-- `a ⊗ b ↦ g(a) f(b)`. -/
noncomputable def convLeft : A ⊗[R] A →ₗ[R] H := TensorProduct.lift
  ((LinearMap.mul R H).compl₁₂ ((opLinearEquiv R).symm.toLinearMap ∘ₗ g.toLinearMap) f.toLinearMap)

/-- `a ⊗ b ↦ f(a) g(b)`. -/
noncomputable def convRight : A ⊗[R] A →ₗ[R] H := TensorProduct.lift
  ((LinearMap.mul R H).compl₁₂ f.toLinearMap ((opLinearEquiv R).symm.toLinearMap ∘ₗ g.toLinearMap))

@[simp] theorem convLeft_tmul (a b : A) : convLeft f g (a ⊗ₜ b) = unop (g a) * f b := rfl

@[simp] theorem convRight_tmul (a b : A) : convRight f g (a ⊗ₜ b) = f a * unop (g b) := rfl

theorem convLeft_mul_tmul (u : A ⊗[R] A) (a b : A) :
    convLeft f g (u * a ⊗ₜ b) = unop (g a) * convLeft f g u * f b := by
  induction u with
  | zero => simp
  | add u v hu hv => rw [add_mul, map_add, map_add, hu, hv, mul_add, add_mul]
  | tmul c d => simp [mul_assoc]

theorem convRight_tmul_mul (u : A ⊗[R] A) (a b : A) :
    convRight f g (a ⊗ₜ b * u) = f a * convRight f g u * unop (g b) := by
  induction u with
  | zero => simp
  | add u v hu hv => rw [mul_add, map_add, map_add, hu, hv, mul_add, add_mul]
  | tmul c d => simp [mul_assoc]

theorem convLeft_mul {u : A ⊗[R] A} {r : R} (hu : convLeft f g u = algebraMap R H r)
    (v : A ⊗[R] A) : convLeft f g (u * v) = r • convLeft f g v := by
  induction v with
  | zero => simp
  | add v w hv hw => rw [mul_add, map_add, map_add, hv, hw, smul_add]
  | tmul a b =>
    rw [convLeft_mul_tmul, hu, ← Algebra.commutes, mul_assoc, convLeft_tmul, Algebra.smul_def]

theorem convRight_mul {v : A ⊗[R] A} {r : R} (hv : convRight f g v = algebraMap R H r)
    (u : A ⊗[R] A) : convRight f g (u * v) = r • convRight f g u := by
  induction u with
  | zero => simp
  | add u w hu hw => rw [add_mul, map_add, map_add, hu, hw, smul_add]
  | tmul a b =>
    rw [convRight_tmul_mul, hv, ← Algebra.commutes, mul_assoc, convRight_tmul, Algebra.smul_def]

variable {s : Set A}

theorem convLeft_eq (hs : Algebra.adjoin R s = ⊤)
    (h : ∀ a ∈ s, convLeft f g (Coalgebra.comul (R := R) a) =
      algebraMap R H (Coalgebra.counit a)) (a : A) :
    convLeft f g (Coalgebra.comul (R := R) a) = algebraMap R H (Coalgebra.counit a) := by
  have ha : a ∈ Algebra.adjoin R s := hs ▸ Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem a ha => exact h a ha
  | algebraMap r =>
    rw [Bialgebra.comul_algebraMap, Bialgebra.counit_algebraMap,
      Algebra.TensorProduct.algebraMap_apply, convLeft_tmul, map_one, mul_one, AlgHom.commutes]
    rfl
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb, map_add, map_add]
  | mul a b _ _ ha hb =>
    rw [Bialgebra.comul_mul, convLeft_mul f g ha, hb, Bialgebra.counit_mul, map_mul,
      Algebra.smul_def]

theorem convRight_eq (hs : Algebra.adjoin R s = ⊤)
    (h : ∀ a ∈ s, convRight f g (Coalgebra.comul (R := R) a) =
      algebraMap R H (Coalgebra.counit a)) (a : A) :
    convRight f g (Coalgebra.comul (R := R) a) = algebraMap R H (Coalgebra.counit a) := by
  have ha : a ∈ Algebra.adjoin R s := hs ▸ Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem a ha => exact h a ha
  | algebraMap r =>
    rw [Bialgebra.comul_algebraMap, Bialgebra.counit_algebraMap,
      Algebra.TensorProduct.algebraMap_apply, convRight_tmul, map_one, unop_one, mul_one,
      AlgHom.commutes]
  | add a b _ _ ha hb => rw [map_add, map_add, ha, hb, map_add, map_add]
  | mul a b _ _ ha hb =>
    rw [Bialgebra.comul_mul, convRight_mul f g hb, ha, Bialgebra.counit_mul, map_mul,
      Algebra.smul_def, Algebra.commutes]

end Bialgebra

open Bialgebra in
/-- An anti-homomorphism that satisfies the antipode identities on algebra generators makes a
bialgebra a Hopf algebra. -/
noncomputable def HopfAlgebra.ofAdjoin {R A : Type*} [CommRing R] [Ring A] [Bialgebra R A]
    {s : Set A} (hs : Algebra.adjoin R s = ⊤) (S : A →ₐ[R] Aᵐᵒᵖ)
    (hl : ∀ a ∈ s, convLeft (AlgHom.id R A) S (Coalgebra.comul (R := R) a) =
      algebraMap R A (Coalgebra.counit a))
    (hr : ∀ a ∈ s, convRight (AlgHom.id R A) S (Coalgebra.comul (R := R) a) =
      algebraMap R A (Coalgebra.counit a)) : HopfAlgebra R A where
  antipode := (MulOpposite.opLinearEquiv R).symm.toLinearMap ∘ₗ S.toLinearMap
  mul_antipode_rTensor_comul := by
    ext a
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      Algebra.linearMap_apply, ← convLeft_eq (AlgHom.id R A) S hs hl a]
    induction Coalgebra.comul (R := R) a with
    | zero => simp
    | add u v hu hv => rw [map_add, map_add, map_add, hu, hv]
    | tmul u v => rfl
  mul_antipode_lTensor_comul := by
    ext a
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      Algebra.linearMap_apply, ← convRight_eq (AlgHom.id R A) S hs hr a]
    induction Coalgebra.comul (R := R) a with
    | zero => simp
    | add u v hu hv => rw [map_add, map_add, map_add, hu, hv]
    | tmul u v => rfl
