import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux.Defs

/-!
# The divergence theorem on a group for fields with a singularity at the identity: `continuous_cut`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux`.

Archimedean step: T2 `continuous_cut`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

/-- A function that is continuous off `1` becomes continuous after multiplication with a function that vanishes near `1`. -/
lemma continuous_cut {G : Type*} [One G] [TopologicalSpace G] [T2Space G] {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {a : G → ℝ} {f : G → E} (ha : Continuous a) (h0 : ∀ᶠ x in 𝓝 (1 : G), a x = 0) (hf : ContinuousOn f {1}ᶜ) :
    Continuous fun x => a x • f x := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : x = 1
  · subst hx
    exact (continuousAt_const (y := (0 : E))).congr (h0.mono fun y hy => by simp [hy])
  · exact ha.continuousAt.smul (hf.continuousAt (isOpen_compl_singleton.mem_nhds hx))

end QOU.FluidDynamics.SingularGroup
