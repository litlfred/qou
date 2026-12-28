import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Finiteness
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Module.BigOperators

/-!
# A weak bialgebra with a non-degenerate counit is commutative

A *weak bialgebra* (Böhm–Nill–Szlachányi 1999) is an algebra `A` with a coassociative,
counital, multiplicative `Δ : A → A ⊗ A`, in which `Δ 1 = 1 ⊗ 1` and `ε(xy) = ε(x)ε(y)` are
weakened to

* `(Δ ⊗ id) Δ 1 = (Δ 1 ⊗ 1)(1 ⊗ Δ 1) = (1 ⊗ Δ 1)(Δ 1 ⊗ 1)`,
* `ε(x y z) = ε(x y₁) ε(y₂ z) = ε(x y₂) ε(y₁ z)`.

Suppose that the form `(x, y) ↦ ε(xy)` is non-degenerate on the right. Over any commutative ring:

* `IsWeakBialgebra.mul_comm`: `A` is commutative;
* `IsWeakBialgebra.exists_dual`: `Δ 1 = ∑ aᵢ ⊗ bᵢ` is a finite pair of dual bases of the form, with
  `∑ aᵢ bᵢ = 1`, so that `ε 1 = ∑ ε(aᵢ bᵢ)` is the rank;
* `IsWeakBialgebra.gram_eq_zero`: if moreover `A` is spanned by `1` and `s`, then
  `(ε(1) ε(s²) - ε(s)²)(ε(1) - 2) = 0`.

Conversely a normalised multiplicative form that is non-degenerate is the counit of a weak
bialgebra (`isWeakBialgebra_of_multiplicative`); then `A` is spanned by `1`.

-- Ref: [bohm-nill-szlachanyi1999-weak-hopf] Weak Hopf algebras I, J. Algebra 221 (1999) 385-438,
-- https://arxiv.org/abs/math/9805116 (axioms; the counit is non-degenerate on `A_L ⊗ A_R`)
-/

set_option autoImplicit false

open scoped TensorProduct

namespace MathlibExt

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `Δ` and `ε` make the algebra `A` a weak bialgebra. -/
structure IsWeakBialgebra (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) : Prop where
  coassoc : ∀ x, TensorProduct.assoc R A A A (Δ.rTensor A (Δ x)) = Δ.lTensor A (Δ x)
  counit_left : ∀ x, TensorProduct.lid R A (ε.rTensor A (Δ x)) = x
  counit_right : ∀ x, TensorProduct.rid R A (ε.lTensor A (Δ x)) = x
  map_mul : ∀ x y, Δ (x * y) = Δ x * Δ y
  comul_one : Δ.lTensor A (Δ 1)
    = TensorProduct.assoc R A A A (Δ 1 ⊗ₜ 1) * (1 ⊗ₜ Δ 1)
  comul_one' : Δ.lTensor A (Δ 1)
    = (1 ⊗ₜ Δ 1) * TensorProduct.assoc R A A A (Δ 1 ⊗ₜ 1)
  counit_mul : ∀ x y z, ε (x * y * z)
    = LinearMap.mul' R R (TensorProduct.map (ε ∘ₗ LinearMap.mulLeft R x)
        (ε ∘ₗ LinearMap.mulRight R z) (Δ y))
  counit_mul' : ∀ x y z, ε (x * y * z)
    = LinearMap.mul' R R (TensorProduct.map (ε ∘ₗ LinearMap.mulRight R z)
        (ε ∘ₗ LinearMap.mulLeft R x) (Δ y))

namespace IsWeakBialgebra

variable {Δ : A →ₗ[R] A ⊗[R] A} {ε : A →ₗ[R] R}

/-- `Δ 1` is a pair of dual bases for the form `ε(xy)`, on both sides, and its legs commute in the
middle. -/
theorem dual (h : IsWeakBialgebra Δ ε) (hnd : ∀ w : A, (∀ x, ε (x * w) = 0) → w = 0)
    {S : Finset (A × A)} (hS : Δ 1 = ∑ p ∈ S, p.1 ⊗ₜ[R] p.2) (z : A) :
    ∑ p ∈ S, ε (p.2 * z) • p.1 = z ∧ ∑ p ∈ S, ε (p.1 * z) • p.2 = z := by
  constructor <;> refine sub_eq_zero.1 (hnd _ fun x => ?_)
  · have e := h.counit_mul x 1 z
    rw [mul_one, hS] at e
    simp only [map_sum, TensorProduct.map_tmul, LinearMap.mul'_apply, LinearMap.comp_apply,
      LinearMap.mulLeft_apply, LinearMap.mulRight_apply] at e
    simp only [mul_sub, map_sub, e, Finset.mul_sum, mul_smul_comm, map_sum, map_smul, smul_eq_mul]
    exact sub_eq_zero.2 (Finset.sum_congr rfl fun p _ => mul_comm _ _)
  · have e := h.counit_mul' x 1 z
    rw [mul_one, hS] at e
    simp only [map_sum, TensorProduct.map_tmul, LinearMap.mul'_apply, LinearMap.comp_apply,
      LinearMap.mulLeft_apply, LinearMap.mulRight_apply] at e
    simp only [mul_sub, map_sub, e, Finset.mul_sum, mul_smul_comm, map_sum, map_smul, smul_eq_mul,
      sub_self]

/-- **A weak bialgebra with a non-degenerate counit is commutative.** -/
protected theorem mul_comm (h : IsWeakBialgebra Δ ε)
    (hnd : ∀ w : A, (∀ x, ε (x * w) = 0) → w = 0) (x z : A) : x * z = z * x := by
  obtain ⟨S, hS⟩ := TensorProduct.exists_finset (R := R) (Δ 1)
  have hd := h.dual hnd hS
  -- `ε(· x) ⊗ id ⊗ ε(· z)` on the two forms of `(id ⊗ Δ) Δ 1`
  let F : A ⊗[R] (A ⊗[R] A) →ₗ[R] A :=
    (TensorProduct.lid R A).toLinearMap ∘ₗ TensorProduct.map (ε ∘ₗ LinearMap.mulRight R x)
      ((TensorProduct.rid R A).toLinearMap ∘ₗ TensorProduct.map LinearMap.id (ε ∘ₗ LinearMap.mulRight R z))
  have e := congrArg F (h.comul_one.symm.trans h.comul_one')
  rw [hS] at e
  simp only [F, TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, TensorProduct.assoc_tmul,
    Finset.sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
    LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.mulRight_apply, LinearMap.id_apply,
    LinearEquiv.coe_coe, TensorProduct.lid_tmul, TensorProduct.rid_tmul] at e
  have l : ∑ p ∈ S, ∑ r ∈ S, ε (p.1 * x) • ε (r.2 * z) • (p.2 * r.1) = x * z := by
    conv_rhs => rw [← (hd x).2, ← (hd z).1, Finset.sum_mul_sum]
    simp only [smul_mul_smul_comm, smul_smul]
  have r : ∑ r ∈ S, ∑ p ∈ S, ε (p.1 * x) • ε (r.2 * z) • (r.1 * p.2) = z * x := by
    conv_rhs => rw [← (hd x).2, ← (hd z).1, Finset.sum_mul_sum]
    simp only [smul_mul_smul_comm, smul_smul, mul_comm (ε (_ * x))]
  rw [← l, ← r, e]

/-- `Δ 1 = ∑ aᵢ ⊗ bᵢ` with `∑ ε(bᵢ z) aᵢ = z` and `∑ aᵢ bᵢ = 1`. -/
theorem exists_dual (h : IsWeakBialgebra Δ ε)
    (hnd : ∀ w : A, (∀ x, ε (x * w) = 0) → w = 0) :
    ∃ S : Finset (A × A), (∀ z, ∑ p ∈ S, ε (p.2 * z) • p.1 = z) ∧
      ∑ p ∈ S, p.1 * p.2 = 1 := by
  obtain ⟨S, hS⟩ := TensorProduct.exists_finset (R := R) (Δ 1)
  have hd := h.dual hnd hS
  refine ⟨S, fun z => (hd z).1, ?_⟩
  have e := h.counit_right 1
  have hm := h.map_mul 1 1
  rw [mul_one] at hm
  rw [hm, hS, Finset.sum_mul_sum] at e
  simp only [Algebra.TensorProduct.tmul_mul_tmul, map_sum, LinearMap.lTensor_tmul,
    TensorProduct.rid_tmul] at e
  rw [← e]
  refine Finset.sum_congr rfl fun p _ => ?_
  conv_lhs => rw [← (hd p.2).1, Finset.mul_sum]
  exact Finset.sum_congr rfl fun r _ => by rw [mul_smul_comm, h.mul_comm hnd p.2 r.2]

/-- **The rank condition for an algebra spanned by `1` and `s`.** -/
theorem gram_eq_zero (h : IsWeakBialgebra Δ ε)
    (hnd : ∀ w : A, (∀ x, ε (x * w) = 0) → w = 0) (s : A)
    (hs : ∀ a : A, ∃ α β : R, a = α • 1 + β • s) :
    (ε 1 * ε (s * s) - ε s * ε s) * (ε 1 - 2) = 0 := by
  obtain ⟨S, hd, h1⟩ := h.exists_dual hnd
  choose α β hαβ using hs
  set p := ∑ i ∈ S, α i.1 * ε i.2 with hp
  set r := ∑ i ∈ S, β i.1 * ε i.2 with hr
  set p' := ∑ i ∈ S, α i.1 * ε (i.2 * s) with hp'
  set r' := ∑ i ∈ S, β i.1 * ε (i.2 * s) with hr'
  have e1 : p • (1 : A) + r • s = 1 := by
    conv_rhs => rw [← hd 1]
    rw [hp, hr, Finset.sum_smul, Finset.sum_smul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_rhs => rw [mul_one, hαβ i.1]
    rw [smul_add, smul_smul, smul_smul, mul_comm (α _), mul_comm (β _)]
  have e2 : p' • (1 : A) + r' • s = s := by
    conv_rhs => rw [← hd s]
    rw [hp', hr', Finset.sum_smul, Finset.sum_smul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_rhs => rw [hαβ i.1]
    rw [smul_add, smul_smul, smul_smul, mul_comm (α _), mul_comm (β _)]
  have e3 : ε 1 = p + r' := by
    rw [← h1, map_sum, hp, hr', ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_lhs => rw [hαβ i.1]
    rw [add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, map_add, map_smul, map_smul, smul_eq_mul,
      smul_eq_mul, h.mul_comm hnd s]
  have f1 := congrArg ε e1
  have f2 := congrArg (fun x => ε (x * s)) e1
  have f3 := congrArg ε e2
  have f4 := congrArg (fun x => ε (x * s)) e2
  simp only [add_mul, smul_mul_assoc, one_mul, map_add, map_smul, smul_eq_mul] at f1 f2 f3 f4
  set g := ε 1
  linear_combination (g * ε (s * s) - ε s * ε s) * e3 + ε (s * s) * f1 - ε s * f2
    + g * f4 - ε s * f3

end IsWeakBialgebra

/-- A normalised multiplicative form whose pairing is non-degenerate is the counit of a weak
bialgebra, with `Δ x = ε(x) 1 ⊗ 1`. -/
theorem isWeakBialgebra_of_multiplicative (ε : A →ₗ[R] R) (h1 : ε 1 = 1)
    (hmul : ∀ x y, ε (x * y) = ε x * ε y) (hnd : ∀ w : A, (∀ x, ε (x * w) = 0) → w = 0) :
    IsWeakBialgebra (ε.smulRight (1 ⊗ₜ[R] 1 : A ⊗[R] A)) ε := by
  have hx : ∀ x : A, ε x • (1 : A) = x := fun x => by
    refine sub_eq_zero.1 (hnd _ fun y => ?_)
    rw [mul_sub, map_sub, mul_smul_comm, mul_one, map_smul, smul_eq_mul, hmul, mul_comm, sub_self]
  constructor <;> intros <;>
    simp [h1, hx, hmul, smul_smul, mul_comm, mul_left_comm]

end MathlibExt
