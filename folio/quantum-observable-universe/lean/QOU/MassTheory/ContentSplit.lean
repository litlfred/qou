import HeckeTemperleyLieb.MurphyProductScalar
import Mathlib.Combinatorics.Young.YoungDiagram

/-!
# The split of a block sum by the content sum, and transposition

The content sum `c(μ) = ∑ (column - row)` changes sign under transposition, so the diagrams with
content sum `0` are closed under transposition and contain every self-transpose diagram. The two
classes are different: `(6, 3, 2, 2, 2)` has content sum `0` and is not self-transpose. Any
stratified sum over diagrams splits into the part with content sum `0` and the rest.

## References
- [leitner2026] mass-habiro-plancherel/chirality-residue-mass-term
-/

set_option autoImplicit false

namespace QOU.MassTheory.ContentSplit

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep

/-- The content sum changes sign under transposition. -/
theorem contentSum_transpose (μ : YoungDiagram) : contentSum μ.transpose = -contentSum μ := by
  rw [contentSum, contentSum, ← Finset.sum_neg_distrib]
  refine Finset.sum_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_
  · intro c hc
    simpa [YoungDiagram.mem_transpose] using hc
  · intro c hc
    simpa [YoungDiagram.mem_transpose] using hc
  · exact fun _ _ => rfl
  · exact fun _ _ => rfl
  · intro c _
    simp [cellContent]

/-- The diagram `(6, 3, 2, 2, 2)`. -/
def exampleDiagram : YoungDiagram :=
  YoungDiagram.ofRowLens [6, 3, 2, 2, 2] (by decide)

/-- **The split by content sum.** -/
-- Ref: [leitner2026] mass-habiro-plancherel/chirality-residue-mass-term
theorem content_split {R : Type*} [CommRing R] :
    (∀ (S : Finset YoungDiagram) (n : ℕ) (α : ℕ → R) (d : YoungDiagram → ℕ) (m : YoungDiagram → R),
      ∑ k ∈ Finset.range n, α k * ∑ μ ∈ S with d μ = k, m μ =
        (∑ k ∈ Finset.range n, α k * ∑ μ ∈ S with d μ = k ∧ contentSum μ = 0, m μ) +
          ∑ k ∈ Finset.range n, α k * ∑ μ ∈ S with d μ = k ∧ contentSum μ ≠ 0, m μ) ∧
    (∀ μ : YoungDiagram, contentSum μ.transpose = 0 ↔ contentSum μ = 0) ∧
    (∀ μ : YoungDiagram, μ.transpose = μ → contentSum μ = 0) ∧
    contentSum exampleDiagram = 0 ∧ exampleDiagram.transpose ≠ exampleDiagram := by
  refine ⟨fun S n α d m => ?_, fun μ => by rw [contentSum_transpose, neg_eq_zero], fun μ h => ?_,
    by decide, fun h => ?_⟩
  · rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← mul_add, ← Finset.filter_filter, ← Finset.filter_filter,
      Finset.sum_filter_add_sum_filter_not]
  · have h1 := contentSum_transpose μ
    rw [h] at h1
    omega
  · have h1 : ((0, 5) : ℕ × ℕ) ∈ exampleDiagram.transpose := by
      rw [h]
      decide
    revert h1
    decide

end QOU.MassTheory.ContentSplit
