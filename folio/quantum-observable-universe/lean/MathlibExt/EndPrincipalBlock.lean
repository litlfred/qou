/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Roots
import MathlibExt.EndMap

/-!
# Principal sub-endomorphisms and zeros of Laurent-polynomial determinants

* `Module.End.principalBlock`: the principal sub-endomorphism of `G : Module.End A (Fin n → A)` on
  a subset `s : Finset (Fin n)` of indices, ordered via `s.orderEmbOfFin rfl`, as an element of
  `Module.End A (Fin s.card → A)` (no coordinate `Matrix` type). It commutes with base change
  `Module.End.mapEnd` (`mapEnd_principalBlock`), and so does its determinant
  (`det_principalBlock_mapEnd`).
* `LaurentPolynomial.unitZeros_finite`: over an integral domain `R`, a nonzero Laurent polynomial
  vanishes at finitely many units `u ∈ Rˣ` (clear denominators with `exists_T_pow`; a nonzero
  polynomial has finitely many roots).
* `LaurentPolynomial.end_det_unitZeros_finite`, `LaurentPolynomial.principalMinor_unitZeros_finite`,
  `LaurentPolynomial.principalMinor_zeros_finite`: an endomorphism of `R[T;T⁻¹]ⁿ` (or a principal
  sub-endomorphism of it) whose determinant is not identically zero has singular evaluation at
  finitely many units, hence at finitely many points of any subset of `R`.

These were stated in `QOU.Confinement.PhaseBoundaryMinorZeros` (item 1 of
`conj:confinement-phase-boundaries`) and moved here unchanged (same short names) because they are
generic statements about endomorphisms over Laurent polynomial rings.

Background (not a cited dependency): Bochnak, Coste, Roy, *Real Algebraic Geometry*, Thm 2.2.1.
-/

set_option autoImplicit false

namespace Module.End

/-- The principal sub-endomorphism of `G : Module.End A (Fin n → A)` on a subset
`s : Finset (Fin n)`, indexed by `Fin s.card` via `s.orderEmbOfFin rfl`. -/
def principalBlock {A : Type*} [CommRing A] {n : ℕ}
    (G : Module.End A (Fin n → A)) (s : Finset (Fin n)) :
    Module.End A (Fin s.card → A) :=
  Module.End.ofEntries fun i j =>
    Module.End.entry G (s.orderEmbOfFin rfl i) (s.orderEmbOfFin rfl j)

theorem entry_principalBlock {A : Type*} [CommRing A] {n : ℕ}
    (G : Module.End A (Fin n → A)) (s : Finset (Fin n)) (i j : Fin s.card) :
    Module.End.entry (principalBlock G s) i j =
      Module.End.entry G (s.orderEmbOfFin rfl i) (s.orderEmbOfFin rfl j) :=
  Module.End.entry_ofEntries _ i j

theorem mapEnd_principalBlock {A B : Type*} [CommRing A] [CommRing B] {n : ℕ}
    (φ : A →+* B) (G : Module.End A (Fin n → A)) (s : Finset (Fin n)) :
    Module.End.mapEnd φ (principalBlock G s) = principalBlock (Module.End.mapEnd φ G) s := by
  refine Module.End.ext_entry fun i j => ?_
  rw [Module.End.entry_mapEnd, entry_principalBlock, entry_principalBlock, Module.End.entry_mapEnd]

theorem det_principalBlock_mapEnd {A B : Type*} [CommRing A] [CommRing B] {n : ℕ}
    (φ : A →+* B) (G : Module.End A (Fin n → A)) (s : Finset (Fin n)) :
    LinearMap.det (principalBlock (Module.End.mapEnd φ G) s) =
      φ (LinearMap.det (principalBlock G s)) := by
  rw [← mapEnd_principalBlock, Module.End.det_mapEnd]

end Module.End

namespace LaurentPolynomial

open Polynomial Module.End

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Evaluation of a Laurent polynomial over `R` at a unit `u`, as a ring homomorphism. -/
noncomputable abbrev evalUnit (u : Rˣ) : R[T;T⁻¹] →+* R := LaurentPolynomial.eval₂ (RingHom.id R) u

/-- **A nonzero Laurent polynomial has finitely many zeros among the units of `R`.** -/
theorem unitZeros_finite (p : R[T;T⁻¹]) (hp : p ≠ 0) :
    {u : Rˣ | evalUnit u p = 0}.Finite := by
  obtain ⟨n, f, hf⟩ := LaurentPolynomial.exists_T_pow p
  have hf0 : f ≠ 0 := by
    rintro rfl
    rw [map_zero] at hf
    exact hp ((isUnit_T (n : ℤ)).mul_left_eq_zero.mp hf.symm)
  have hsub : {u : Rˣ | evalUnit u p = 0} ⊆ Units.val ⁻¹' {x : R | x ∈ f.roots} := by
    intro u hu
    simp only [Set.mem_setOf_eq] at hu
    have h := congrArg (evalUnit u) hf
    rw [evalUnit, eval₂_toLaurent, map_mul, ← evalUnit, hu, zero_mul] at h
    simp only [Set.mem_preimage, Set.mem_setOf_eq]
    rw [Polynomial.mem_roots hf0, Polynomial.IsRoot.def, Polynomial.eval]
    exact h
  exact ((Multiset.finite_toSet f.roots).preimage Units.val_injective.injOn).subset hsub

/-- **An endomorphism over `R[T;T⁻¹]` whose determinant is not identically zero has singular
evaluation at finitely many units.** -/
theorem end_det_unitZeros_finite {n : ℕ} (G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹]))
    (hG : LinearMap.det G ≠ 0) :
    {u : Rˣ | LinearMap.det (Module.End.mapEnd (evalUnit u) G) = 0}.Finite := by
  simp_rw [Module.End.det_mapEnd]
  exact unitZeros_finite _ hG

/-- **A principal minor that is not identically zero vanishes at finitely many units.** -/
theorem principalMinor_unitZeros_finite {n : ℕ} (G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹]))
    (s : Finset (Fin n)) (hs : LinearMap.det (principalBlock G s) ≠ 0) :
    {u : Rˣ | LinearMap.det (principalBlock (Module.End.mapEnd (evalUnit u) G) s) = 0}.Finite := by
  simp_rw [det_principalBlock_mapEnd]
  exact unitZeros_finite _ hs

/-- **On any subset `S` of `R`**: the `q ∈ S` at which a principal minor that is not identically
zero vanishes form a finite set. -/
theorem principalMinor_zeros_finite {n : ℕ} (G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹]))
    (s : Finset (Fin n)) (hs : LinearMap.det (principalBlock G s) ≠ 0) (S : Set R) :
    {q : R | q ∈ S ∧ ∃ u : Rˣ, (u : R) = q ∧
      LinearMap.det (principalBlock (Module.End.mapEnd (evalUnit u) G) s) = 0}.Finite := by
  refine ((principalMinor_unitZeros_finite G s hs).image Units.val).subset ?_
  rintro q ⟨-, u, rfl, hu⟩
  exact ⟨u, hu, rfl⟩

end LaurentPolynomial
