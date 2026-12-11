import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.IntegralRadial

/-!
# `OrthoschemePolarReduction`, step 3 of 9: `isOpen_orthoBase`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T1 isOpen_orthoBase
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The orthoscheme base triangle** — the OPEN Euclidean triangle with vertices
`(0,0)`, `(R cos ψ, 0)`, `(R cos ψ, R sin ψ)`: the circumcentre, the foot of the
perpendicular to a chord, and that chord's endpoint on the circle of radius `R`.

One of the six pieces Milnor's circumcentre subdivision cuts an inscribed
triangle into. -/
def orthoBase (R ψ : ℝ) : Set (ℝ × ℝ) :=
  {w | 0 < w.1 ∧ w.1 < R * Real.cos ψ ∧ 0 < w.2 ∧ w.2 < w.1 * Real.tan ψ}

theorem isOpen_orthoBase (R ψ : ℝ) : IsOpen (orthoBase R ψ) := by
  unfold orthoBase
  have h₁ : IsOpen {w : ℝ × ℝ | 0 < w.1} := isOpen_lt continuous_const continuous_fst
  have h₂ : IsOpen {w : ℝ × ℝ | w.1 < R * Real.cos ψ} := isOpen_lt continuous_fst continuous_const
  have h₃ : IsOpen {w : ℝ × ℝ | 0 < w.2} := isOpen_lt continuous_const continuous_snd
  have h₄ : IsOpen {w : ℝ × ℝ | w.2 < w.1 * Real.tan ψ} :=
    isOpen_lt continuous_snd (continuous_fst.mul continuous_const)
  simpa [Set.setOf_and, Set.inter_assoc] using
    ((h₁.inter h₂).inter (h₃.inter h₄))

end QOU.Archimedean.HyperbolicVolume
