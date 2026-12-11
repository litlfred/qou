import QOU.Transcendental.MassTheory.OrthoschemeRotation.LintegralRotLImage

/-!
# `OrthoschemeRotation`, step 9 of 16: `inner_u_rotL`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 inner_u_rotL
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 3. The wedge at an arbitrary axis

Cartesian definition, rotation proved. -/

/-- **The wedge with axis direction `θ`** — the open isoceles triangle with
apex at the circumcentre, apex angle `2ψ`, and its axis of symmetry pointing
in direction `θ`.

Cut out by dot products against the rotated frame `u = (cos θ, sin θ)`,
`v = (−sin θ, cos θ)`, so that `wedgeAt R 0 ψ` is `wedge R ψ` on the nose. -/
def wedgeAt (R θ ψ : ℝ) : Set (ℝ × ℝ) :=
  {w | w.1 * Real.cos θ + w.2 * Real.sin θ < R * Real.cos ψ ∧
       |(-(w.1 * Real.sin θ) + w.2 * Real.cos θ)|
         < (w.1 * Real.cos θ + w.2 * Real.sin θ) * Real.tan ψ}

/-- Rotating by `θ`, then projecting on the `θ`-axis, returns the abscissa. -/
theorem inner_u_rotL (θ : ℝ) (w : ℝ × ℝ) :
    (rotL θ w).1 * Real.cos θ + (rotL θ w).2 * Real.sin θ = w.1 := by
  have hpyth := Real.sin_sq_add_cos_sq θ
  simp only [rotL_apply]
  linear_combination w.1 * hpyth

end QOU.Archimedean.HyperbolicVolume
