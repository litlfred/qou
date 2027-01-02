import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.IntegrableOnBall
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.IsCompactChLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.MemBallIffCh

/-!
# Local integrability of the kernels in hyperbolic space: `locallyIntegrable_of_bound`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `locallyIntegrable_of_bound`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **Local integrability.** -/
theorem locallyIntegrable_of_bound {E : Type*} [NormedAddCommGroup E] {f : H3 → E} (hf : AEStronglyMeasurable f vol) {g : H3 → ℝ}
    (hg : Continuous g) (h : ∀ x, x ≠ 1 → ‖f x‖ * ‖hy x‖ ^ 2 ≤ g x) : LocallyIntegrable f vol := by
  refine fun x => ?_
  set R := dist x 1 + 1 with hR
  have hR0 : 0 < R := by positivity
  obtain ⟨C, hC⟩ := (isCompact_ch_le (cosh R)).exists_bound_of_continuousOn hg.continuousOn
  refine ⟨Metric.ball 1 R, Metric.isOpen_ball.mem_nhds (by rw [Metric.mem_ball, hR]; linarith), integrableOn_ball hf hR0 (C := C)
    fun y hy h1 => (h y h1).trans ((le_abs_self _).trans (hC y ((mem_ball_iff_ch hR0).1 hy).le))⟩

end QOU.FluidDynamics.H3
