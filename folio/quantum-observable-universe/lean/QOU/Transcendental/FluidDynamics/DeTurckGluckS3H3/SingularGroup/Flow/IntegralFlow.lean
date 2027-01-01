import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.HasDerivAtConv

/-!
# Differentiation along left translations on a locally compact group: `integral_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

Archimedean step: T2 `integral_flow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

variable {g : ι → ℝ → G} {V : G → E} {V' : ι → G → E}

variable [IsTopologicalGroup G]

variable [T2Space G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G] {μ : Measure G}

/-- **The integral of a derivative along the flow is zero.** -/
theorem integral_flow [LocallyCompactSpace G] [μ.IsMulLeftInvariant] [IsFiniteMeasureOnCompacts μ] (hg : Flows g) (h : HasFlow g V V')
    (hs : HasCompactSupport V) (a : ι) : ∫ x, V' a x ∂μ = 0 := by
  have hc : LocallyIntegrable (fun _ : G => ContinuousLinearMap.id ℝ E) μ := continuous_const.locallyIntegrable
  have h1 := hasDerivAt_conv (μ := μ) hg h hs (k := fun _ => ContinuousLinearMap.id ℝ E) hc a
  simp only [ContinuousLinearMap.id_apply, integral_mul_left_eq_self] at h1
  exact h1.unique (hasDerivAt_const _ _)

end QOU.FluidDynamics.SingularGroup
