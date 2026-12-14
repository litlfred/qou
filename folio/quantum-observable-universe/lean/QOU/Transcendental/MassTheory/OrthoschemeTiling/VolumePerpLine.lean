import QOU.Transcendental.MassTheory.OrthoschemeTiling.PerpFunctionalApply

/-!
# `OrthoschemeTiling`, step 16 of 19: `volume_perpLine`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 volume_perpLine
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **An edge line is null.**  A line through the origin in the plane. -/
theorem volume_perpLine (φ : ℝ) :
    (volume : Measure (ℝ × ℝ)) {w | -(w.1 * Real.sin φ) + w.2 * Real.cos φ = 0} = 0 := by
  have hne : LinearMap.ker (perpFunctional φ) ≠ ⊤ := by
    intro htop
    have hmem : (-Real.sin φ, Real.cos φ) ∈ LinearMap.ker (perpFunctional φ) := by
      rw [htop]; trivial
    rw [LinearMap.mem_ker, perpFunctional_apply] at hmem
    nlinarith [Real.sin_sq_add_cos_sq φ]
  have hset : {w : ℝ × ℝ | -(w.1 * Real.sin φ) + w.2 * Real.cos φ = 0}
      = (LinearMap.ker (perpFunctional φ) : Set (ℝ × ℝ)) := by
    ext w; simp [LinearMap.mem_ker]
  rw [hset]
  exact Measure.addHaar_submodule _ _ hne

end QOU.Archimedean.HyperbolicVolume
