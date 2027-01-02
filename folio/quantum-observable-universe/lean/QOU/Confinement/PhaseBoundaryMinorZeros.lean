import Mathlib.Topology.Connected.Clopen
import MathlibExt.EndPrincipalBlock

/-!
# Phase boundaries from principal minors: finitely many zeros and constant active support

Bean `qou-t3cf` (continues PR #15844). The setting is a semidefinite program whose Gram operator
has entries that are Laurent polynomials in `q`. The file treats the values of `q`
at which a principal minor of that operator vanishes.

## Item 1 (finitely many zeros)

Over any commutative integral domain `R` (the real `q`-line is the case `R = ℝ`):

* `laurent_unitZeros_finite`: a nonzero Laurent polynomial over `R` vanishes at finitely many
  units `u ∈ Rˣ`. Clear denominators with `exists_T_pow` (`p · T^n` is a polynomial `f`), so
  every zero of `p` is a root of `f`, and `f ≠ 0` has finitely many roots.
* `LaurentPolynomial.end_det_unitZeros_finite` (in `MathlibExt.EndPrincipalBlock`): for a basis-free endomorphism `G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹])`
  with `LinearMap.det G ≠ 0`, `Module.End.det_mapEnd` commutes evaluation `evalAt u` with
  `LinearMap.det`, so `LinearMap.det (Module.End.mapEnd (evalAt u) G) = 0` for only finitely
  many units `u ∈ Rˣ`.
* `Module.End.principalBlock` (in `MathlibExt.EndPrincipalBlock`): the principal sub-endomorphism on a subset `s : Finset (Fin n)` of indices,
  ordered via `s.orderEmbOfFin rfl`, as an element of `Module.End A (Fin s.card → A)` (no
  coordinate `Matrix` type required).
* `LaurentPolynomial.principalMinor_unitZeros_finite` / `principalMinor_zeros_finite` (in
  `MathlibExt.EndPrincipalBlock`): any principal minor
  `LinearMap.det (principalBlock G s)` that is not identically zero vanishes at finitely many
  units `u ∈ Rˣ` (hence at finitely many `q ∈ S` on any subset `S` of the `q`-line).

## Item 2 (constant active support on a phase)

* `activeSupport_const_of_strictComplementary`: over any topological space `X` and any strictly
  ordered commutative ring `R`, if a primal–dual pair `x, u : X → R` on a preconnected phase `Ω`
  has open positivity loci `{q | 0 < x q}` and `{q | 0 < u q}` (in particular whenever `x, u`
  are real-valued and continuous), is nonnegative (`0 ≤ x q`), complementary (`x q * u q = 0`),
  and strictly complementary (`0 < x q + u q`), then either `0 < x q` on all of `Ω` or
  `x q = 0` on all of `Ω`.

## What this does not give

It does not show that loss of strict SDP feasibility happens **exactly** on the zero sets of
item 1, nor does it define the confinement SDP or semialgebraic stratification (Tarski–Seidenberg)
in Lean. In item 2, establishing that the SDP primal–dual pair is continuous and strictly
complementary on each phase remains open.

Base ring: commutative integral domain `R` for item 1; strictly ordered commutative ring `R`
for item 2. No `Field`, no `Matrix`, no `ℝ`, no `sorry`, no custom axioms.

Background (not a cited dependency): Bochnak, Coste, Roy, *Real Algebraic Geometry*, Thm 2.2.1.
-/

set_option autoImplicit false

namespace QOU.Confinement.PhaseBoundaryMinorZeros

open LaurentPolynomial Polynomial

section Laurent

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Evaluation of a Laurent polynomial over `R` at a unit `u`, as a ring homomorphism. -/
noncomputable abbrev evalAt (u : Rˣ) : R[T;T⁻¹] →+* R := LaurentPolynomial.evalUnit u

/-- **A nonzero Laurent polynomial has finitely many zeros among the units of `R`.** -/
theorem laurent_unitZeros_finite (p : R[T;T⁻¹]) (hp : p ≠ 0) :
    {u : Rˣ | evalAt u p = 0}.Finite :=
  LaurentPolynomial.unitZeros_finite p hp

end Laurent

/-! ## Principal minors

The principal sub-endomorphism `principalBlock` of the Gram operator and the finiteness of the
zeros of its determinant are generic statements about endomorphisms over `R[T;T⁻¹]`; they live in
`MathlibExt.EndPrincipalBlock`, under the same short names: `Module.End.principalBlock`,
`Module.End.entry_principalBlock`, `Module.End.mapEnd_principalBlock`,
`Module.End.det_principalBlock_mapEnd`, `LaurentPolynomial.end_det_unitZeros_finite`,
`LaurentPolynomial.principalMinor_unitZeros_finite`, `LaurentPolynomial.principalMinor_zeros_finite`
(evaluation `LaurentPolynomial.evalUnit u`, which is `evalAt u`). For the confinement Gram operator
these say: a principal minor that is not identically zero vanishes at finitely many `q`, so its phase
boundaries are isolated points of the `q`-line. -/

section ActiveSupport

/-- **Strict complementarity makes the active support constant on a connected phase.**
Stated over any strictly ordered commutative ring `R` and any topological space `X`, using only
that the positivity loci `{q | 0 < x q}` and `{q | 0 < u q}` are open (which holds in particular
for continuous real-valued functions via `isOpen_lt`). -/
theorem activeSupport_const_of_strictComplementary {X R : Type*} [TopologicalSpace X]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Ω : Set X} (hΩ : IsPreconnected Ω) (x u : X → R)
    (hxOpen : IsOpen {q | 0 < x q}) (huOpen : IsOpen {q | 0 < u q})
    (hx0 : ∀ q ∈ Ω, 0 ≤ x q) (hcomp : ∀ q ∈ Ω, x q * u q = 0)
    (hstrict : ∀ q ∈ Ω, 0 < x q + u q) :
    (∀ q ∈ Ω, 0 < x q) ∨ (∀ q ∈ Ω, x q = 0) := by
  have hcov : Ω ⊆ {q | 0 < x q} ∪ {q | 0 < u q} := by
    intro q hq
    rcases (hx0 q hq).lt_or_eq with h | h
    · exact Or.inl h
    · right
      have := hstrict q hq
      rw [← h, zero_add] at this
      exact this
  have hdisj : Ω ∩ ({q | 0 < x q} ∩ {q | 0 < u q}) = ∅ := by
    ext q
    simp only [Set.mem_inter_iff, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
    rintro ⟨hq, h1, h2⟩
    have := hcomp q hq
    exact (mul_pos h1 h2).ne' this
  rcases isPreconnected_iff_subset_of_disjoint.mp hΩ _ _ hxOpen huOpen hcov hdisj with h | h
  · exact Or.inl fun q hq => h hq
  · right
    intro q hq
    have h2 : 0 < u q := h hq
    have := hcomp q hq
    rcases mul_eq_zero.mp this with h0 | h0
    · exact h0
    · exact absurd h0 h2.ne'

end ActiveSupport

end QOU.Confinement.PhaseBoundaryMinorZeros
