import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-!
# Interlacing contents and the transition measure of a Young diagram

Moved out of `QOU.Transcendental.Observations.BianeConcentration` by the per-theorem
strangler (names and namespace unchanged).  Only finite sums, products and quotients of
cell contents occur; no analytic step.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open scoped BigOperators

/-- The content `j − i` of the cell in row `i`, column `j`. -/
def content (c : ℕ × ℕ) : ℤ := (c.2 : ℤ) - c.1

/-- Cells outside `μ` whose addition gives a Young diagram (the "outer corners"). -/
def addableCells (μ : YoungDiagram) : Finset (ℕ × ℕ) :=
  (insert (0, 0) (μ.cells.image (fun c => (c.1 + 1, c.2)) ∪ μ.cells.image (fun c => (c.1, c.2 + 1)))).filter
    fun c => c ∉ μ.cells ∧ (c.1 = 0 ∨ (c.1 - 1, c.2) ∈ μ.cells) ∧ (c.2 = 0 ∨ (c.1, c.2 - 1) ∈ μ.cells)

/-- Cells of `μ` whose removal leaves a Young diagram (the "inner corners"). -/
def removableCells (μ : YoungDiagram) : Finset (ℕ × ℕ) :=
  μ.cells.filter fun c => (c.1 + 1, c.2) ∉ μ.cells ∧ (c.1, c.2 + 1) ∉ μ.cells

/-- The local minima `x_1 < … < x_n` of the rotated diagram. -/
def minima (μ : YoungDiagram) : Finset ℤ := (addableCells μ).image content

/-- The local maxima `y_1 < … < y_{n−1}` of the rotated diagram. -/
def maxima (μ : YoungDiagram) : Finset ℤ := (removableCells μ).image content

/-- Kerov's formula: the mass of the transition measure `m_μ` at the minimum `x`,
`Π_i (x − y_i) / Π_{x_j ≠ x} (x − x_j)`. -/
noncomputable def transitionWeight (μ : YoungDiagram) (x : ℤ) : ℝ :=
  (∏ y ∈ maxima μ, ((x : ℝ) - y)) / ∏ x' ∈ (minima μ).erase x, ((x : ℝ) - x')

/-- The moment `m_l(μ) = ∫ x^l m_μ(dx)` of the transition measure. -/
noncomputable def transitionMoment (μ : YoungDiagram) (l : ℕ) : ℝ :=
  ∑ x ∈ minima μ, transitionWeight μ x * (x : ℝ) ^ l

theorem addableCells_empty : addableCells ⊥ = {(0, 0)} := by
  decide

theorem removableCells_empty : removableCells ⊥ = ∅ := by
  decide

/-- The empty diagram's transition measure is the point mass at `0`. -/
theorem transitionWeight_empty : minima ⊥ = {0} ∧ transitionWeight ⊥ 0 = 1 := by
  refine ⟨by simp [minima, addableCells_empty, content], ?_⟩
  simp [transitionWeight, minima, maxima, addableCells_empty, removableCells_empty, content]

end QOU.Observations.BianeConcentration
