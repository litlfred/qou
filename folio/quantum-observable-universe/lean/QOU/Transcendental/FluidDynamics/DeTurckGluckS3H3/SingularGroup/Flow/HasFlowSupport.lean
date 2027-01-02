import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.FlowsZero

/-!
# Differentiation along left translations on a locally compact group: `support`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

Archimedean step: T2 `support`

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

/-- The derivative vanishes off the support. -/
lemma HasFlow.support (h : HasFlow g V V') (hg : Flows g) (a : ι) : tsupport (V' a) ⊆ tsupport V := by
  refine closure_minimal (fun x hx => ?_) (isClosed_tsupport V)
  by_contra hn
  have h1 : ∀ᶠ s in 𝓝 (0 : ℝ), V (g a s * x) = 0 := by
    have hc : Tendsto (fun s => g a s * x) (𝓝 0) (𝓝 x) := by
      have := ((hg.cont a).mul (continuous_const (y := x))).tendsto 0
      simp only [Pi.mul_apply, hg.zero, one_mul] at this
      exact this
    filter_upwards [hc ((isClosed_tsupport V).isOpen_compl.mem_nhds hn)] with s hs
    exact image_eq_zero_of_notMem_tsupport hs
  exact hx ((h.deriv a x).unique ((hasDerivAt_const (0 : ℝ) (0 : E)).congr_of_eventuallyEq h1))

end QOU.FluidDynamics.SingularGroup
