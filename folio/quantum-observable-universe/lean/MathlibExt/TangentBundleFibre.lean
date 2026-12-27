import Mathlib.Geometry.Manifold.VectorBundle.Tangent

/-!
# The trivialisation of the tangent bundle at a point, on the fibre over that point

It is the identity: a tangent vector at `b` has itself as coordinate in the chart at `b`. The base
field is any nontrivially normed field.
-/

set_option autoImplicit false

namespace TangentBundleFibre

variable {𝕜 E H G : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H} [TopologicalSpace G] [ChartedSpace H G]
  [IsManifold I 1 G]

theorem trivializationAt_same (z w : TangentBundle I G) (h : w.1 = z.1) :
    (trivializationAt E (TangentSpace I : G → Type _) z.1 w).2 = (w.2 : E) := by
  obtain ⟨b, z⟩ := z
  obtain ⟨c, w⟩ := w
  obtain rfl : c = b := h
  exact (tangentBundleCore I G).coordChange_self (achart H c) c (mem_chart_source H c) w

end TangentBundleFibre
