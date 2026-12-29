/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Group.UniqueProds.Basic
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors
import Mathlib.Tactic

/-!
# Functions on a lattice as a module over its group ring

The group ring `ℤ[A]` acts on all functions `A → ℤ` by translation. A function killed by a non-zero
element is *torsion*; a function with a non-zero period is torsion. The integer-point transform of
a set `K` at a ring homomorphism `φ : ℤ[A] → R` is the value `φ N / φ D` when `D · 1_K = N` is
finitely supported and `φ D ≠ 0`. It does not depend on `D`, and it is additive.
-/

set_option autoImplicit false

namespace MathlibExt.LatticeFunctionTorsion

open Finset

variable {A : Type*} [AddCommGroup A]

/-- Translation of a function by `a`. -/
def shift (a : A) : Module.End ℤ (A → ℤ) where
  toFun f x := f (x - a)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The action of the group ring on functions. -/
noncomputable def act : AddMonoidAlgebra ℤ A →ₐ[ℤ] Module.End ℤ (A → ℤ) :=
  AddMonoidAlgebra.lift ℤ (Module.End ℤ (A → ℤ)) A
    { toFun := fun a => shift a.toAdd
      map_one' := by ext f x; simp [shift]
      map_mul' := fun a b => by
        ext f x
        show f (x - (a.toAdd + b.toAdd)) = f (x - a.toAdd - b.toAdd)
        rw [sub_sub] }

/-- The monomial `zᵃ`. -/
noncomputable def mon (a : A) : AddMonoidAlgebra ℤ A := AddMonoidAlgebra.single a 1

theorem act_mon (a : A) (f : A → ℤ) (x : A) : act (mon a) f x = f (x - a) := by
  simp [act, mon, shift, AddMonoidAlgebra.lift_single]

theorem act_one_sub_mon (a : A) (f : A → ℤ) (x : A) :
    act (1 - mon a) f x = f x - f (x - a) := by
  rw [map_sub, map_one, LinearMap.sub_apply, Pi.sub_apply, act_mon]; rfl

theorem act_mul (D E : AddMonoidAlgebra ℤ A) (f : A → ℤ) : act (D * E) f = act D (act E f) := by
  rw [map_mul]; rfl

/-- On finitely supported functions the action is multiplication. -/
theorem act_coe (D N : AddMonoidAlgebra ℤ A) : act D (fun x => N.coeff x) = fun x => (D * N).coeff x := by
  induction D using AddMonoidAlgebra.induction_on with
  | of a =>
    ext x
    show act (mon a) _ x = (AddMonoidAlgebra.single a 1 * N : AddMonoidAlgebra ℤ A).coeff x
    rw [act_mon, AddMonoidAlgebra.coeff_single_mul_apply, one_mul, neg_add_eq_sub]
  | add f g hf hg => ext x; rw [map_add, LinearMap.add_apply, hf, hg, add_mul]; rfl
  | smul r f hf => ext x; rw [map_smul, LinearMap.smul_apply, hf, smul_mul_assoc]; rfl

/-- `f` is killed by a non-zero element of the group ring. -/
def IsTorsion (f : A → ℤ) : Prop := ∃ D : AddMonoidAlgebra ℤ A, D ≠ 0 ∧ act D f = 0

theorem isTorsion_zero : IsTorsion (0 : A → ℤ) := ⟨1, one_ne_zero, map_zero _⟩

theorem isTorsion_of_period {f : A → ℤ} {a : A} (ha : a ≠ 0) (h : ∀ x, f (x - a) = f x) :
    IsTorsion f := by
  refine ⟨1 - mon a, fun h0 => ha ?_, ?_⟩
  · have := sub_eq_zero.1 h0
    rw [AddMonoidAlgebra.one_def, mon] at this
    exact ((AddMonoidAlgebra.single_left_inj one_ne_zero).1 this).symm
  · ext x; rw [act_one_sub_mon, h, sub_self]; rfl

theorem IsTorsion.neg {f : A → ℤ} (hf : IsTorsion f) : IsTorsion (-f) := by
  obtain ⟨D, hD, h⟩ := hf
  exact ⟨D, hD, by rw [map_neg, h, neg_zero]⟩

theorem IsTorsion.zsmul {f : A → ℤ} (hf : IsTorsion f) (k : ℤ) : IsTorsion (k • f) := by
  obtain ⟨D, hD, h⟩ := hf
  exact ⟨D, hD, by rw [map_smul, h, smul_zero]⟩

section Domain

variable [NoZeroDivisors (AddMonoidAlgebra ℤ A)]

theorem IsTorsion.add {f g : A → ℤ} (hf : IsTorsion f) (hg : IsTorsion g) : IsTorsion (f + g) := by
  obtain ⟨D, hD, h⟩ := hf
  obtain ⟨E, hE, h'⟩ := hg
  refine ⟨D * E, mul_ne_zero hD hE, ?_⟩
  rw [map_add, act_mul, act_mul, h', map_zero, add_zero, ← act_mul, mul_comm, act_mul, h, map_zero]

theorem isTorsion_sum {ι : Type*} (s : Finset ι) (f : ι → A → ℤ) (h : ∀ i ∈ s, IsTorsion (f i)) :
    IsTorsion (∑ i ∈ s, f i) :=
  Finset.sum_induction _ _ (fun _ _ => IsTorsion.add) isTorsion_zero h

/-- A finitely supported torsion function is zero. -/
theorem eq_zero_of_isTorsion {N : AddMonoidAlgebra ℤ A} (h : IsTorsion fun x => N.coeff x) : N = 0 := by
  obtain ⟨D, hD, h⟩ := h
  rw [act_coe] at h
  have : D * N = 0 := AddMonoidAlgebra.ext (Finsupp.ext fun x => congrFun h x)
  exact (mul_eq_zero.1 this).resolve_left hD

end Domain

/-! ### Values -/

variable {R : Type*} [CommRing R] (φ : AddMonoidAlgebra ℤ A →+* R)

/-- `ρ` is the value at `φ` of the transform of `f`: `D · f = N` is finitely supported, `φ D ≠ 0`,
and `ρ = φ N / φ D`. -/
def HasValue (f : A → ℤ) (ρ : R) : Prop :=
  ∃ D N : AddMonoidAlgebra ℤ A, φ D ≠ 0 ∧ act D f = (fun x => N.coeff x) ∧ ρ * φ D = φ N

/-- The value is unique. -/
theorem HasValue.unique [IsDomain R] {f : A → ℤ} {ρ ρ' : R} (h : HasValue φ f ρ)
    (h' : HasValue φ f ρ') : ρ = ρ' := by
  obtain ⟨D, N, hD, hf, hρ⟩ := h
  obtain ⟨D', N', hD', hf', hρ'⟩ := h'
  have : D' * N = D * N' := by
    refine AddMonoidAlgebra.ext (Finsupp.ext fun x => ?_)
    have h1 := congrFun (act_coe D' N) x
    have h2 := congrFun (act_coe D N') x
    rw [← h1, ← h2, ← hf, ← hf', ← act_mul, ← act_mul, mul_comm]
  have h3 := congrArg φ this
  rw [map_mul, map_mul, ← hρ, ← hρ'] at h3
  refine mul_right_cancel₀ (mul_ne_zero hD hD') ?_
  linear_combination h3

theorem HasValue.add [IsDomain R] {f g : A → ℤ} {ρ ρ' : R} (h : HasValue φ f ρ)
    (h' : HasValue φ g ρ') : HasValue φ (f + g) (ρ + ρ') := by
  obtain ⟨D, N, hD, hf, hρ⟩ := h
  obtain ⟨D', N', hD', hg, hρ'⟩ := h'
  refine ⟨D * D', D' * N + D * N', by rw [map_mul]; exact mul_ne_zero hD hD', ?_, ?_⟩
  · rw [map_add, act_mul D D' g, hg, mul_comm D D', act_mul, hf, act_coe, act_coe]; rfl
  · rw [map_mul, map_add, map_mul, map_mul, ← hρ, ← hρ']; ring

theorem HasValue.neg {f : A → ℤ} {ρ : R} (h : HasValue φ f ρ) : HasValue φ (-f) (-ρ) := by
  obtain ⟨D, N, hD, hf, hρ⟩ := h
  exact ⟨D, -N, hD, by rw [map_neg, hf]; rfl, by rw [map_neg, neg_mul, hρ]⟩

/-- A finitely supported function has the obvious value. -/
theorem hasValue_coe [Nontrivial R] (N : AddMonoidAlgebra ℤ A) : HasValue φ (fun x => N.coeff x) (φ N) :=
  ⟨1, N, by simp, by rw [map_one]; rfl, by simp⟩

theorem hasValue_sum [IsDomain R] {ι : Type*} (s : Finset ι) (f : ι → A → ℤ) (ρ : ι → R)
    (h : ∀ i ∈ s, HasValue φ (f i) (ρ i)) : HasValue φ (∑ i ∈ s, f i) (∑ i ∈ s, ρ i) := by
  induction s using Finset.cons_induction with
  | empty => simpa [← Pi.zero_def] using hasValue_coe φ (0 : AddMonoidAlgebra ℤ A)
  | cons i s hi ih =>
    rw [sum_cons, sum_cons]
    exact (h i (mem_cons_self _ _)).add φ (ih fun j hj => h j (mem_cons_of_mem hj))

/-- Translation multiplies the value by `φ (zᵃ)`. -/
theorem HasValue.shift {f : A → ℤ} {ρ : R} (h : HasValue φ f ρ) (a : A) :
    HasValue φ (fun x => f (x - a)) (φ (mon a) * ρ) := by
  obtain ⟨D, N, hD, hf, hρ⟩ := h
  refine ⟨D, mon a * N, hD, ?_, by rw [map_mul, mul_assoc, hρ]⟩
  have : (fun x => f (x - a)) = act (mon a) f := funext fun x => (act_mon a f x).symm
  rw [this, ← act_mul, mul_comm, act_mul, hf, act_coe]

/-- **Vanishing.** If a sum of functions with values is torsion, the values add up to zero. -/
theorem HasValue.eq_zero_of_isTorsion [NoZeroDivisors (AddMonoidAlgebra ℤ A)] [IsDomain R]
    {f : A → ℤ} {ρ : R} (h : HasValue φ f ρ) (ht : IsTorsion f) : ρ = 0 := by
  obtain ⟨D, N, hD, hf, hρ⟩ := h
  obtain ⟨E, hE, h0⟩ := ht
  have hN : N = 0 := by
    refine LatticeFunctionTorsion.eq_zero_of_isTorsion ⟨E, hE, ?_⟩
    rw [← hf, ← act_mul, mul_comm, act_mul, h0, map_zero]
  rw [hN, map_zero] at hρ
  exact (mul_eq_zero.1 hρ).resolve_right hD

end MathlibExt.LatticeFunctionTorsion
