import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Algebra.Prod
import Mathlib.Algebra.Algebra.Equiv

/-!
# QOU.Core.ReebFlowPeriodicity

`def:categorical-reeb-derivation` asks for a morphism `ξ_q : A → A` that is

* a **derivation** (Leibniz rule `ξ ∘ μ = μ ∘ (ξ ⊗ id + id ⊗ ξ)`), and
* **periodic** (`ξ^{Ω} = id_A` for a positive integer `Ω`).

This file proves that the two together force `1 = 0` in `A`, so the only algebra
carrying such a `ξ` is the zero algebra (`periodic_derivation_forces_trivial`).
The argument is division-free and holds over any commutative ring: the Leibniz rule
on `1 · 1` gives `ξ 1 = 0`, so every positive iterate of `ξ` kills `1`, while
periodicity says the `Ω`-th iterate fixes `1`. No `2⁻¹`, no `n!⁻¹`, no field.

On the standard example (`ex:categorical-reeb-derivation-su2`, the Hopf-fibre
generator on `O(SU(2))`) the derivation is not periodic: it kills `ᾱα`. What is
periodic there is the **flow** it generates. Writing the flow as `exp(t ξ)` needs
divided powers `ξⁿ / n!`, which a generic commutative ring does not have.

The division-free replacement recorded here is the **time-one step**: an algebra
automorphism `φ` with `φ^{Ω} = 1`, and its difference operator `φ - id`. The
difference operator kills `1` and satisfies the *twisted* Leibniz rule
`(φ - id)(ab) = (φ - id)(a) · φ(b) + a · (φ - id)(b)` (`reebStep_mul`), the same
shape as a `q`-difference (Jackson) operator. A periodic step exists on a nonzero
algebra (`swap_periodic`, `swap_ne_one`), so the replacement is not vacuous.

Nothing here selects which replacement the paper should adopt; that is an owner
decision. Ref: [leitner2026] `def:categorical-reeb-derivation`.
-/

set_option autoImplicit false

namespace QOU.Core.ReebFlowPeriodicity

section Derivation

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- Every iterate of a derivation sends `0` to `0`. -/
theorem iterate_derivation_zero (D : Derivation R A A) :
    ∀ n : ℕ, (⇑D)^[n] (0 : A) = 0
  | 0 => rfl
  | n + 1 => by
      rw [Function.iterate_succ_apply, D.map_zero]
      exact iterate_derivation_zero D n

/-- Every positive iterate of a derivation sends `1` to `0`. -/
theorem iterate_derivation_one (D : Derivation R A A) (n : ℕ) :
    (⇑D)^[n + 1] (1 : A) = 0 := by
  rw [Function.iterate_succ_apply, D.map_one_eq_zero]
  exact iterate_derivation_zero D n

/-- **A periodic derivation lives only on the zero algebra.** If a derivation `D`
satisfies `D^[Ω] = id` for some `Ω ≠ 0`, then `1 = 0` in `A`. -/
theorem periodic_derivation_forces_one_eq_zero (D : Derivation R A A) {Ω : ℕ}
    (hΩ : Ω ≠ 0) (hper : (⇑D)^[Ω] = id) : (1 : A) = 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hΩ
  have h := congrFun hper 1
  rw [iterate_derivation_one D m] at h
  exact h.symm

/-- The same statement as a subsingleton conclusion: the algebra has one element. -/
theorem periodic_derivation_forces_trivial (D : Derivation R A A) {Ω : ℕ}
    (hΩ : Ω ≠ 0) (hper : (⇑D)^[Ω] = id) : Subsingleton A :=
  subsingleton_of_zero_eq_one (periodic_derivation_forces_one_eq_zero D hΩ hper).symm

/-- So on a nontrivial algebra no derivation is periodic with positive period. -/
theorem not_periodic_of_nontrivial [Nontrivial A] (D : Derivation R A A) {Ω : ℕ}
    (hΩ : Ω ≠ 0) : (⇑D)^[Ω] ≠ id := fun hper =>
  one_ne_zero (periodic_derivation_forces_one_eq_zero D hΩ hper)

end Derivation

section Step

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- The time-one difference operator of an algebra automorphism `φ`: `φ - id`. -/
def reebStep (φ : A ≃ₐ[R] A) : A →ₗ[R] A :=
  φ.toLinearMap - LinearMap.id

@[simp] theorem reebStep_apply (φ : A ≃ₐ[R] A) (a : A) : reebStep φ a = φ a - a := rfl

/-- The difference operator kills the unit. -/
theorem reebStep_one (φ : A ≃ₐ[R] A) : reebStep φ 1 = 0 := by
  simp

/-- Twisted Leibniz rule: `(φ - id)(ab) = (φ - id)(a) · φ(b) + a · (φ - id)(b)`. -/
theorem reebStep_mul (φ : A ≃ₐ[R] A) (a b : A) :
    reebStep φ (a * b) = reebStep φ a * φ b + a * reebStep φ b := by
  simp only [reebStep_apply, map_mul]
  ring

end Step

section Example

variable {R : Type*} [CommRing R]

/-- The coordinate swap on `R × R`, an `R`-algebra automorphism. -/
def swap : (R × R) ≃ₐ[R] (R × R) where
  toFun x := (x.2, x.1)
  invFun x := (x.2, x.1)
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

@[simp] theorem swap_apply (x : R × R) : swap x = (x.2, x.1) := rfl

/-- The swap has period two. -/
theorem swap_periodic (x : R × R) : swap (swap x) = x := rfl

/-- The swap is not the identity on a nonzero ring, so period two is its exact period
and the time-one-step reading is not vacuous. -/
theorem swap_ne_one [Nontrivial R] : swap (R := R) ≠ AlgEquiv.refl := by
  intro h
  have h1 := congrArg (fun f : (R × R) ≃ₐ[R] (R × R) => (f ((1 : R), (0 : R))).1) h
  simp only [swap_apply] at h1
  exact zero_ne_one h1

end Example

end QOU.Core.ReebFlowPeriodicity
