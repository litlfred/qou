import MathlibExt.TangentBundleFibre
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv

/-!
# The inclusion of a fibre in the tangent bundle is smooth

Archimedean step: T3 contMDiff_mk_fibre
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold Bundle

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G]
  {n m : ℕ∞}
  [IsManifold I 1 G]

/-- The inclusion of a fibre in `TG` is `C^m`. -/
theorem contMDiff_mk_fibre (b : G) :
    ContMDiff 𝓘(ℝ, E) I.tangent m fun ξ : E => (⟨b, ξ⟩ : TangentBundle I G) := fun ξ => by
  refine contMDiffAt_totalSpace.2 ⟨contMDiffAt_const, ?_⟩
  exact contMDiffAt_id.congr_of_eventuallyEq
    (.of_forall fun η => TangentBundleFibre.trivializationAt_same (⟨b, ξ⟩ : TangentBundle I G) ⟨b, η⟩ rfl)

end PrincipalBundle
