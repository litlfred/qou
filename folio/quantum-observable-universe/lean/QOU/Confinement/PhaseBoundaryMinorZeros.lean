import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Topology.Connected.Clopen
import MathlibExt.EndMap

/-!
# Phase boundaries from principal minors: finitely many zeros and constant active support

Bean `qou-t3cf` (continues PR #15844). `conj:confinement-phase-boundaries` (1) says each phase
boundary is the zero locus of a principal minor of the SDP Gram operator, whose entries are
Laurent polynomials in `q`.

## Item 1 (finitely many zeros)

Over any commutative integral domain `R` (the real `q`-line is the case `R = ℝ`):

* `laurent_unitZeros_finite`: a nonzero Laurent polynomial over `R` vanishes at finitely many
  units `u ∈ Rˣ`. Clear denominators with `exists_T_pow` (`p · T^n` is a polynomial `f`), so
  every zero of `p` is a root of `f`, and `f ≠ 0` has finitely many roots.
* `end_det_unitZeros_finite`: for a basis-free endomorphism `G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹])`
  with `LinearMap.det G ≠ 0`, `Module.End.det_mapEnd` commutes evaluation `evalAt u` with
  `LinearMap.det`, so `LinearMap.det (Module.End.mapEnd (evalAt u) G) = 0` for only finitely
  many units `u ∈ Rˣ`.
* `principalBlock`: the principal sub-endomorphism on a subset `s : Finset (Fin n)` of indices,
  ordered via `s.orderEmbOfFin rfl`, as an element of `Module.End A (Fin s.card → A)` (no
  coordinate `Matrix` type required).
* `principalMinor_unitZeros_finite` / `principalMinor_zeros_finite`: any principal minor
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

end Laurent

section Minors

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

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **An endomorphism over `R[T;T⁻¹]` whose determinant is not identically zero has singular
evaluation at finitely many units.** -/
theorem end_det_unitZeros_finite {n : ℕ} (G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹]))
    (hG : LinearMap.det G ≠ 0) :
    {u : Rˣ | LinearMap.det (Module.End.mapEnd (evalAt u) G) = 0}.Finite := by
  simp_rw [Module.End.det_mapEnd]
  exact laurent_unitZeros_finite _ hG

/-- **A principal minor that is not identically zero vanishes at finitely many units.** -/
theorem principalMinor_unitZeros_finite {n : ℕ} (G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹]))
    (s : Finset (Fin n)) (hs : LinearMap.det (principalBlock G s) ≠ 0) :
    {u : Rˣ | LinearMap.det (principalBlock (Module.End.mapEnd (evalAt u) G) s) = 0}.Finite := by
  simp_rw [det_principalBlock_mapEnd]
  exact laurent_unitZeros_finite _ hs

/-- **On any subset `S` of the `q`-line** (for `R = ℝ`, the generic line `q > 1`): the `q ∈ S`
at which a principal minor that is not identically zero vanishes form a finite set, so its
phase boundaries are isolated points. -/
theorem principalMinor_zeros_finite {n : ℕ} (G : Module.End R[T;T⁻¹] (Fin n → R[T;T⁻¹]))
    (s : Finset (Fin n)) (hs : LinearMap.det (principalBlock G s) ≠ 0) (S : Set R) :
    {q : R | q ∈ S ∧ ∃ u : Rˣ, (u : R) = q ∧
      LinearMap.det (principalBlock (Module.End.mapEnd (evalAt u) G) s) = 0}.Finite := by
  refine ((principalMinor_unitZeros_finite G s hs).image Units.val).subset ?_
  rintro q ⟨-, u, rfl, hu⟩
  exact ⟨u, hu, rfl⟩

end Minors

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
