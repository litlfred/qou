import QOU.Transcendental.MassTheory.OrthoschemeTiling.WedgeAtLtChordPrev

/-!
# `OrthoschemeTiling`, step 6 of 19: `isOpen_chordHalfplane`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 isOpen_chordHalfplane
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 4. The inscribed triangle, and the anchor that pins the definition -/

/-- **The chord half-plane** — the open side, containing the circumcentre, of
the line through the chord whose midpoint direction is `θ` and which subtends
central angle `2ψ`. -/
def chordHalfplane (R θ ψ : ℝ) : Set (ℝ × ℝ) :=
  {w | w.1 * Real.cos θ + w.2 * Real.sin θ < R * Real.cos ψ}

theorem isOpen_chordHalfplane (R θ ψ : ℝ) : IsOpen (chordHalfplane R θ ψ) :=
  isOpen_lt (by fun_prop) continuous_const

end QOU.Archimedean.HyperbolicVolume
