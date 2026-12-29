import MathlibExt.TangentBundleFibre
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv

/-!
# A smooth map into one fibre of a tangent bundle

Archimedean step: T3 contMDiff_fibre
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

/-- The fibre component of a `C^m` map into one fibre of `TG`. -/
theorem contMDiff_fibre {f : M → TangentBundle I G} (hf : ContMDiff IM I.tangent m f) {b : G}
    (hb : ∀ x, (f x).1 = b) : ContMDiff IM 𝓘(ℝ, E) m fun x => ((f x).2 : E) := fun x => by
  refine (contMDiffAt_totalSpace.1 (hf x)).2.congr_of_eventuallyEq (.of_forall fun y => ?_)
  exact (TangentBundleFibre.trivializationAt_same (f x) (f y) ((hb y).trans (hb x).symm)).symm

end PrincipalBundle
