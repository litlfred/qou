import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection

/-!
# The class of a `1`-form with values in a normed space
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold Bundle

section Form

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [TopologicalSpace M] [ChartedSpace HM M]
  [IsManifold IM 1 M] {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The `1`-form `A` is of class `C^m`. -/
def IsCkForm (m : ℕ∞) (A : ∀ x : M, TangentSpace IM x →L[ℝ] E) : Prop :=
  ContMDiff IM.tangent 𝓘(ℝ, E) m fun v : TangentBundle IM M => A v.1 v.2

end Form

end PrincipalBundle
