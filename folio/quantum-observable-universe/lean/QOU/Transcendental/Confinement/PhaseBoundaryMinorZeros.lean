import QOU.Confinement.PhaseBoundaryMinorZeros
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Phase boundaries: constant active support on a phase

Bean `qou-t3cf`. Item 1: a principal minor of a Laurent Gram matrix that is not identically
zero vanishes at finitely many `q` (`principalMinor_unitZeros_finite`,
`principalMinor_zeros_finite`, over any integral domain `R`; the Laurent-polynomial step
`laurent_unitZeros_finite` is in `QOU.Confinement.PhaseBoundaryMinorZeros`). Evaluation is a
ring map, so it commutes with `det` (`RingHom.map_det`). Item 2 is the topological step below.
The Gram matrix stays a matrix: a principal minor is a determinant of a submatrix (case 4 of
the matrix-to-end skill).

## What this does not give

It does not show that loss of strict SDP feasibility happens **exactly** on the zero sets of
item 1, which is the content of (1) the supporting argument says is not shown; it does not
define the confinement SDP in Lean (it has no Lean definition yet). The general statement, that
the phase boundaries form a semialgebraic stratification, needs Tarski–Seidenberg (quantifier
elimination for real closed fields), which Mathlib does not have. Items 3–5 stay open.

## Item 2, the step after strict complementarity

`activeSupport_const_of_strictComplementary`: if a primal–dual pair `x_λ, u_λ` is continuous,
nonnegative, complementary (`x_λ u_λ = 0`) and **strictly** complementary (`x_λ + u_λ > 0`) on a
preconnected set `Ω` (a phase), then for each block `λ` either `x_λ > 0` on all of `Ω` or
`x_λ = 0` on all of `Ω`: the active support is constant on the phase. The sets `{x_λ > 0}` and
`{u_λ > 0}` are open, they cover `Ω`, and they are disjoint on `Ω`. What stays open in item 2 is
the hypothesis itself: that the SDP dual pair is continuous and strictly complementary on each
phase (Alizadeh–Haeberly–Overton give it only for generic data).

Base ring: `ℝ`, because openness of `{x > 0}` is a statement about the real topology.
-/

namespace QOU.Confinement.PhaseBoundaryMinorZeros

open LaurentPolynomial

section Minors

variable {R : Type*} [CommRing R] [IsDomain R]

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

end Minors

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
