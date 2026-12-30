import Mathlib.RingTheory.Kaehler.Basic

/-!
# Kähler differentials and ring homomorphisms over a ring homomorphism

`exists_semilinear`: ring homomorphisms `σ : A → B` and `ρ : R → R'` with `σ(r) = ρ(r)` induce one additive map `Ω[A⁄R] → Ω[B⁄R']` with
`a db ↦ σ(a) d(σ b)`. For `A = B`, `R = R'` and an involution this is the involution of the differentials of a `*`-algebra.
-/

set_option autoImplicit false

open scoped KaehlerDifferential

namespace MathlibExt.KaehlerSemilinear

open KaehlerDifferential

variable {R R' A B : Type*} [CommRing R] [CommRing R'] [CommRing A] [CommRing B] [Algebra R A] [Algebra R' B]

/-- Two additive maps on the differentials that agree on the `a db` are equal. -/
theorem add_ext {M : Type*} [AddCommGroup M] {S T : Ω[A⁄R] →+ M} (h : ∀ a b : A, S (a • D R A b) = T (a • D R A b)) : S = T := by
  refine AddMonoidHom.ext fun z => ?_
  have m : z ∈ Submodule.span A (Set.range (D R A)) := by rw [span_range_derivation]; trivial
  refine Submodule.span_induction (p := fun z _ => ∀ a : A, S (a • z) = T (a • z)) ?_ ?_ ?_ ?_ m 1 |> fun e => by simpa using e
  · rintro _ ⟨b, rfl⟩ a; exact h a b
  · intro a; rw [smul_zero, map_zero, map_zero]
  · intro x y _ _ hx hy a; rw [smul_add, map_add, map_add, hx, hy]
  · intro c x _ hx a; rw [smul_smul, hx]

/-- **The map of differentials of a semilinear ring homomorphism.** -/
theorem exists_semilinear (σ : A →+* B) (ρ : R →+* R') (h : ∀ r, σ (algebraMap R A r) = algebraMap R' B (ρ r)) :
    ∃! S : Ω[A⁄R] →+ Ω[B⁄R'], ∀ a b, S (a • D R A b) = σ a • D R' B (σ b) := by
  letI : Algebra A B := σ.toAlgebra
  letI : Algebra R R' := ρ.toAlgebra
  letI : Algebra R B := ((algebraMap R' B).comp ρ).toAlgebra
  haveI : SMulCommClass R' A B := ⟨fun r a b => (mul_smul_comm r (σ a) b).symm⟩
  haveI : IsScalarTower R R' B := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower R A B := IsScalarTower.of_algebraMap_eq fun r => (h r).symm
  refine ⟨(KaehlerDifferential.map R R' A B).toAddMonoidHom, fun a b => ?_, fun S hS => add_ext fun a b => ?_⟩
  · change KaehlerDifferential.map R R' A B (a • D R A b) = _
    rw [map_smul, map_D]
    exact (algebraMap_smul B a _).symm
  · rw [hS]
    change _ = KaehlerDifferential.map R R' A B (a • D R A b)
    rw [map_smul, map_D]
    exact algebraMap_smul B a _

end MathlibExt.KaehlerSemilinear
