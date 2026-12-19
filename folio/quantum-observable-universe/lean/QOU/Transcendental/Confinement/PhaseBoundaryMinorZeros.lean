import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Phase boundaries from principal minors: finitely many zeros

Bean `qou-t3cf`, item 1, the step that does not need Tarski–Seidenberg.
`conj:confinement-phase-boundaries` (1) says each phase boundary is the zero locus of a
principal minor of the SDP Gram matrix, whose entries are Laurent polynomials in `q`. Its
supporting argument says: *each principal minor that is not identically zero has finitely many
real zeros*. This file proves that sentence.

* `laurent_unitZeros_finite`: a nonzero real Laurent polynomial vanishes at finitely many
  units `u ∈ ℝˣ`. Clear denominators with `exists_T_pow` (`p · T^n` is a polynomial `f`), so
  every zero of `p` is a root of `f`, and `f ≠ 0` has finitely many roots.
* `principalMinor_unitZeros_finite`: for a Gram matrix `G` with Laurent entries and an index
  set `s`, if the principal minor `det G[s,s]` is not identically zero, then the evaluated minor
  `det (G(u))[s,s]` vanishes at finitely many `u`. Evaluation is a ring map, so it commutes with
  `det` (`RingHom.map_det`).
* `principalMinor_zeros_gt_one_finite`: the same set of `q > 1` is finite.

## What this does not give

It does not show that loss of strict SDP feasibility happens **exactly** on these zero sets,
which is the content of (1) the supporting argument says is not shown; it does not define the
confinement SDP in Lean (it has no Lean definition yet). The general statement, that the phase
boundaries form a semialgebraic stratification, needs Tarski–Seidenberg (quantifier elimination
for real closed fields), which Mathlib does not have. Items 3–5 stay open.

## Item 2, the step after strict complementarity

`activeSupport_const_of_strictComplementary`: if a primal–dual pair `x_λ, u_λ` is continuous,
nonnegative, complementary (`x_λ u_λ = 0`) and **strictly** complementary (`x_λ + u_λ > 0`) on a
preconnected set `Ω` (a phase), then for each block `λ` either `x_λ > 0` on all of `Ω` or
`x_λ = 0` on all of `Ω`: the active support is constant on the phase. The sets `{x_λ > 0}` and
`{u_λ > 0}` are open, they cover `Ω`, and they are disjoint on `Ω`. What stays open in item 2 is
the hypothesis itself: that the SDP dual pair is continuous and strictly complementary on each
phase (Alizadeh–Haeberly–Overton give it only for generic data).

Base ring: `ℝ`, because the zero set is taken on the real `q`-line. The determinant identity
is generic.

Background (not a cited dependency): Bochnak, Coste, Roy, *Real Algebraic Geometry*, Thm 2.2.1.
-/

namespace QOU.Confinement.PhaseBoundaryMinorZeros

open LaurentPolynomial Polynomial

/-- Evaluation of a real Laurent polynomial at a unit `u`, as a ring map. -/
noncomputable abbrev evalAt (u : ℝˣ) : ℝ[T;T⁻¹] →+* ℝ := LaurentPolynomial.eval₂ (RingHom.id ℝ) u

/-- **A nonzero Laurent polynomial has finitely many zeros among the units of `ℝ`.** -/
theorem laurent_unitZeros_finite (p : ℝ[T;T⁻¹]) (hp : p ≠ 0) :
    {u : ℝˣ | evalAt u p = 0}.Finite := by
  obtain ⟨n, f, hf⟩ := LaurentPolynomial.exists_T_pow p
  have hf0 : f ≠ 0 := by
    rintro rfl
    rw [map_zero] at hf
    exact hp ((isUnit_T (n : ℤ)).mul_left_eq_zero.mp hf.symm)
  have hsub : {u : ℝˣ | evalAt u p = 0} ⊆ Units.val ⁻¹' (f.roots.toFinset : Set ℝ) := by
    intro u hu
    simp only [Set.mem_setOf_eq] at hu
    have h := congrArg (evalAt u) hf
    rw [evalAt, eval₂_toLaurent, map_mul, ← evalAt, hu, zero_mul] at h
    simp only [Set.mem_preimage, Finset.mem_coe, Multiset.mem_toFinset]
    rw [Polynomial.mem_roots hf0, Polynomial.IsRoot.def, Polynomial.eval]
    exact h
  exact ((f.roots.toFinset.finite_toSet).preimage Units.val_injective.injOn).subset hsub

/-- **A principal minor that is not identically zero vanishes at finitely many units.** -/
theorem principalMinor_unitZeros_finite {ι : Type*} [Fintype ι] [DecidableEq ι]
    (G : Matrix ι ι ℝ[T;T⁻¹]) (s : Finset ι)
    (hs : (G.submatrix ((↑) : s → ι) ((↑) : s → ι)).det ≠ 0) :
    {u : ℝˣ | ((G.map (evalAt u)).submatrix ((↑) : s → ι) ((↑) : s → ι)).det = 0}.Finite := by
  have heq : ∀ u : ℝˣ, ((G.map (evalAt u)).submatrix ((↑) : s → ι) ((↑) : s → ι)).det
      = evalAt u (G.submatrix ((↑) : s → ι) ((↑) : s → ι)).det := by
    intro u
    rw [RingHom.map_det]
    rfl
  simp_rw [heq]
  exact laurent_unitZeros_finite _ hs

/-- **On the generic line `q > 1`**: the `q > 1` at which a principal minor that is not
identically zero vanishes form a finite set, so its phase boundaries are isolated points. -/
theorem principalMinor_zeros_gt_one_finite {ι : Type*} [Fintype ι] [DecidableEq ι]
    (G : Matrix ι ι ℝ[T;T⁻¹]) (s : Finset ι)
    (hs : (G.submatrix ((↑) : s → ι) ((↑) : s → ι)).det ≠ 0) :
    {q : ℝ | 1 < q ∧ ∃ u : ℝˣ, (u : ℝ) = q ∧
      ((G.map (evalAt u)).submatrix ((↑) : s → ι) ((↑) : s → ι)).det = 0}.Finite := by
  refine ((principalMinor_unitZeros_finite G s hs).image Units.val).subset ?_
  rintro q ⟨-, u, rfl, hu⟩
  exact ⟨u, hu, rfl⟩

/-- **Strict complementarity makes the active support constant on a phase.** -/
theorem activeSupport_const_of_strictComplementary {X : Type*} [TopologicalSpace X]
    {Ω : Set X} (hΩ : IsPreconnected Ω) (x u : X → ℝ) (hx : Continuous x) (hu : Continuous u)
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
  rcases isPreconnected_iff_subset_of_disjoint.mp hΩ _ _
      (isOpen_lt continuous_const hx) (isOpen_lt continuous_const hu) hcov hdisj with h | h
  · exact Or.inl fun q hq => h hq
  · right
    intro q hq
    have h2 : 0 < u q := h hq
    have := hcomp q hq
    rcases mul_eq_zero.mp this with h0 | h0
    · exact h0
    · exact absurd h0 h2.ne'

end QOU.Confinement.PhaseBoundaryMinorZeros
