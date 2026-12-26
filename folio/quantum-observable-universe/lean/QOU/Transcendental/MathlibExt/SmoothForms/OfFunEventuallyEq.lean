import QOU.Transcendental.MathlibExt.SmoothForms.OfFunApply

/-!
# Smooth forms on an open set of a normed space, step 3 of 17: `ofFun_eventuallyEq`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.ofFun_eventuallyEq`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem ofFun_eventuallyEq {η : E → E [⋀^Fin n]→L[ℝ] F} (h : ContDiffOn ℝ ∞ η U) {x : E}
    (hx : x ∈ U) : (ofFun η h).1 =ᶠ[𝓝 x] η :=
  Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun _ hy => ofFun_apply h hy

end MathlibExt.SmoothForms
