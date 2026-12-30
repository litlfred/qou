import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.Defs

/-!
# Differentiation along left translations on a locally compact group: `deriv_at`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

Archimedean step: T2 `deriv_at`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

variable {g : ι → ℝ → G} {V : G → E} {V' : ι → G → E}

lemma HasFlow.deriv_at (hg : Flows g) (h : HasFlow g V V') (a : ι) (x : G) (s : ℝ) :
    HasDerivAt (fun s => V (g a s * x)) (V' a (g a s * x)) s := by
  have h1 := h.deriv a (g a s * x)
  have h2 : HasDerivAt (fun r => V (g a (r - s) * (g a s * x))) (V' a (g a s * x)) s :=
    HasDerivAt.comp_sub_const (f := fun r => V (g a r * (g a s * x))) s s (by rwa [sub_self])
  refine h2.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
  simp only [← mul_assoc, ← hg.add, sub_add_cancel]

end QOU.FluidDynamics.SingularGroup
