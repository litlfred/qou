import QOU.Transcendental.MathlibExt.CompactSurface.Correction.ThetaEventuallyZero

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `error_contDiffAt`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 error_contDiffAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

section cutoff

variable {χ : ℂ → ℂ} (hχ : ContDiff ℝ 2 χ) (h1 : ∀ w, ‖w‖ ≤ 2 → χ w = 1)
  (h0 : ∀ w, 3 < ‖w‖ → χ w = 0)
include hχ h1 h0

/-- The error term: smooth, although `g` is only continuous. -/
theorem error_contDiffAt {g : ℂ → ℂ} (hg : ContinuousOn g (closedBall 0 1))
    (hg0 : ∀ w, 1 < ‖w‖ → g w = 0) (i l : ι) {w : ℂ} (hw : w ∈ (C.e i).target) :
    ContDiffAt ℝ 1 (fun w => C.θ χ i l w * cauchy g (C.e l ((C.e i).symm w))) w := by
  by_cases hx : (C.e i).symm w ∈ (C.e l).source → ‖C.e l ((C.e i).symm w)‖ < 2
  · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
    filter_upwards [C.θ_eventually_zero hχ h1 h0 i l hw hx] with v hv
    rw [hv, zero_mul]
  · push_neg at hx
    obtain ⟨hs, h2⟩ := hx
    refine (C.θ_contDiffAt hχ h1 h0 i l hw).mul ?_
    have h3 : AnalyticAt ℂ (cauchy g) (C.e l ((C.e i).symm w)) := by
      rw [Complex.analyticAt_iff_eventually_differentiableAt]
      filter_upwards [(isOpen_lt continuous_const continuous_norm).eventually_mem
        (show (1 : ℝ) < ‖C.e l ((C.e i).symm w)‖ by linarith)] with v hv
      exact cauchy_differentiableAt hg hg0 hv
    exact ContDiffAt.comp (g := cauchy g) (f := fun w => C.e l ((C.e i).symm w)) w
      ((h3.contDiffAt (n := 1)).restrict_scalars ℝ)
      ((transition_contDiffAt (C.md i) (C.md l) hw hs).of_le
          (show (1 : WithTop ℕ∞) ≤ 2 by norm_num))

end cutoff

end DiscCover

end CompactSurface
