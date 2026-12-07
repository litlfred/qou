import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.MeasurePreservingReflY

/-!
# `OrthoschemeWedgePair`, step 3 of 13: `isOpen_wedge`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T1 isOpen_wedge
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 2. The wedge, and its split by the sign of `y`

The definition is Cartesian, as `orthoBase`'s is, and for the same reason: a
polar definition would assume the description the computation consumes. -/

/-- **The isoceles wedge** — the OPEN Euclidean triangle with apex at the
origin (the circumcentre), apex angle `2ψ`, and its two far vertices
`(R cos ψ, ± R sin ψ)` on the circle of radius `R`.

One of the three pieces an inscribed triangle is cut into by joining the
circumcentre to its vertices. -/
def wedge (R ψ : ℝ) : Set (ℝ × ℝ) :=
  {w | w.1 < R * Real.cos ψ ∧ |w.2| < w.1 * Real.tan ψ}

/-- **The spine** — where the perpendicular from the apex meets the wedge's
interior.  A genuine part of the open wedge, and the reason the split below
has three pieces rather than two. -/
def wedgeSpine (R ψ : ℝ) : Set (ℝ × ℝ) := Ioo 0 (R * Real.cos ψ) ×ˢ ({0} : Set ℝ)

theorem isOpen_wedge (R ψ : ℝ) : IsOpen (wedge R ψ) := by
  have h₁ : IsOpen {w : ℝ × ℝ | w.1 < R * Real.cos ψ} := isOpen_lt continuous_fst continuous_const
  have h₂ : IsOpen {w : ℝ × ℝ | |w.2| < w.1 * Real.tan ψ} :=
    isOpen_lt continuous_snd.abs (continuous_fst.mul continuous_const)
  simpa [wedge, Set.setOf_and] using h₁.inter h₂

end QOU.Archimedean.HyperbolicVolume
