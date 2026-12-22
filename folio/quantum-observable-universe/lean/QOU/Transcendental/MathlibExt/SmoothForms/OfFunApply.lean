import QOU.Transcendental.MathlibExt.SmoothForms.Ext

/-!
# Smooth forms on an open set of a normed space, step 2 of 17: `ofFun_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.ofFun_apply`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

open Classical in
/-- The smooth form given by a function that is smooth on `U`. -/
noncomputable def ofFun (η : E → E [⋀^Fin n]→L[ℝ] F) (h : ContDiffOn ℝ ∞ η U) :
    smoothForms F U n :=
  ⟨(U : Set E).indicator η, h.congr fun _ hx => indicator_of_mem hx _,
    fun _ hx => indicator_of_notMem hx _⟩

theorem ofFun_apply {η : E → E [⋀^Fin n]→L[ℝ] F} (h : ContDiffOn ℝ ∞ η U) {x : E} (hx : x ∈ U) :
    (ofFun η h).1 x = η x :=
  indicator_of_mem hx _

end MathlibExt.SmoothForms
