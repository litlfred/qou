import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Phase boundaries from principal minors: finitely many zeros

Bean `qou-t3cf`, item 1, the step that does not need Tarski–Seidenberg.
`conj:confinement-phase-boundaries` (1) says each phase boundary is the zero locus of a
principal minor of the SDP Gram matrix, whose entries are Laurent polynomials in `q`. Its
supporting argument says: *each principal minor that is not identically zero has finitely many
zeros*. This file proves that sentence over any integral domain `R`; the real `q`-line is the
case `R = ℝ`.

* `laurent_unitZeros_finite`: a nonzero Laurent polynomial over `R` vanishes at finitely many
  units `u ∈ Rˣ`. Clear denominators with `exists_T_pow` (`p · T^n` is a polynomial `f`), so
  every zero of `p` is a root of `f`, and `f ≠ 0` has finitely many roots.
* `principalMinor_unitZeros_finite`: for a Gram matrix `G` with Laurent entries and an index
  set `s`, if the principal minor `det G[s,s]` is not identically zero, then the evaluated minor
  `det (G(u))[s,s]` vanishes at finitely many `u`. Evaluation is a ring map, so it commutes with
  `det` (`RingHom.map_det`).
* `principalMinor_zeros_finite`: the values `q ∈ S` at which the minor vanishes form a finite
  set, for any `S ⊆ R`. With `R = ℝ` and `S = {q | 1 < q}` this is the generic line `q > 1`:
  the phase boundaries there are isolated points.

What this does not give, and item 2 (constant active support on a phase), are in
`QOU.Transcendental.Confinement.PhaseBoundaryMinorZeros`.

Base ring: a commutative integral domain `R`. Root counting needs no division and no order.
The Gram matrix stays a matrix: a principal minor is a determinant of a submatrix (case 4 of the
matrix-to-end skill).

Background (not a cited dependency): Bochnak, Coste, Roy, *Real Algebraic Geometry*, Thm 2.2.1.
-/

namespace QOU.Confinement.PhaseBoundaryMinorZeros

open LaurentPolynomial Polynomial

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Evaluation of a Laurent polynomial over `R` at a unit `u`, as a ring map. -/
noncomputable abbrev evalAt (u : Rˣ) : R[T;T⁻¹] →+* R := LaurentPolynomial.eval₂ (RingHom.id R) u

/-- **A nonzero Laurent polynomial has finitely many zeros among the units of `R`.** -/
theorem laurent_unitZeros_finite (p : R[T;T⁻¹]) (hp : p ≠ 0) :
    {u : Rˣ | evalAt u p = 0}.Finite := by
  obtain ⟨n, f, hf⟩ := LaurentPolynomial.exists_T_pow p
  have hf0 : f ≠ 0 := by
    rintro rfl
    rw [map_zero] at hf
    exact hp ((isUnit_T (n : ℤ)).mul_left_eq_zero.mp hf.symm)
  have hsub : {u : Rˣ | evalAt u p = 0} ⊆ Units.val ⁻¹' {x : R | x ∈ f.roots} := by
    intro u hu
    simp only [Set.mem_setOf_eq] at hu
    have h := congrArg (evalAt u) hf
    rw [evalAt, eval₂_toLaurent, map_mul, ← evalAt, hu, zero_mul] at h
    simp only [Set.mem_preimage, Set.mem_setOf_eq]
    rw [Polynomial.mem_roots hf0, Polynomial.IsRoot.def, Polynomial.eval]
    exact h
  exact ((Multiset.finite_toSet f.roots).preimage Units.val_injective.injOn).subset hsub

/-- **A principal minor that is not identically zero vanishes at finitely many units.** -/
theorem principalMinor_unitZeros_finite {ι : Type*} [Fintype ι] [DecidableEq ι]
    (G : Matrix ι ι R[T;T⁻¹]) (s : Finset ι)
    (hs : (G.submatrix ((↑) : s → ι) ((↑) : s → ι)).det ≠ 0) :
    {u : Rˣ | ((G.map (evalAt u)).submatrix ((↑) : s → ι) ((↑) : s → ι)).det = 0}.Finite := by
  have heq : ∀ u : Rˣ, ((G.map (evalAt u)).submatrix ((↑) : s → ι) ((↑) : s → ι)).det
      = evalAt u (G.submatrix ((↑) : s → ι) ((↑) : s → ι)).det := by
    intro u
    rw [RingHom.map_det]
    rfl
  simp_rw [heq]
  exact laurent_unitZeros_finite _ hs

/-- **On any subset `S` of the `q`-line** (for `R = ℝ`, the generic line `q > 1`): the `q ∈ S`
at which a principal minor that is not identically zero vanishes form a finite set, so its
phase boundaries are isolated points. -/
theorem principalMinor_zeros_finite {ι : Type*} [Fintype ι] [DecidableEq ι]
    (G : Matrix ι ι R[T;T⁻¹]) (s : Finset ι)
    (hs : (G.submatrix ((↑) : s → ι) ((↑) : s → ι)).det ≠ 0) (S : Set R) :
    {q : R | q ∈ S ∧ ∃ u : Rˣ, (u : R) = q ∧
      ((G.map (evalAt u)).submatrix ((↑) : s → ι) ((↑) : s → ι)).det = 0}.Finite := by
  refine ((principalMinor_unitZeros_finite G s hs).image Units.val).subset ?_
  rintro q ⟨-, u, rfl, hu⟩
  exact ⟨u, hu, rfl⟩

end QOU.Confinement.PhaseBoundaryMinorZeros
