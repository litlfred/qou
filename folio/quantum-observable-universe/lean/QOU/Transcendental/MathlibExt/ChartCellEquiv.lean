import MathlibExt.ChartCell
import QOU.Transcendental.MathlibExt.StarConvexRadial

/-!
# The complement of a cell and of its centre

Let `h : U ≃ₜ E` be a chart of a space `X` onto a real normed space and `S ⊆ E` bounded and star-convex
about `h x ∈ S`. The inclusion `U ∖ cell h S → U ∖ {x}` is a homotopy equivalence (`cellEquiv`): the chart
carries it to `E ∖ S → E ∖ {h x}` (`MathlibExt.StarConvexRadial.complEquiv`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ChartCellEquiv

open Set MathlibExt.ChartCell

variable {X : Type*} [TopologicalSpace X] {U : Set X} {E : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The complement of a cell in a chart is homotopy equivalent to the complement of its centre.** -/
def cellEquiv (h : U ≃ₜ E) {S : Set E} {x : X} (hx : x ∈ U) {R : ℝ} (hR : 0 < R)
    (hS : StarConvex ℝ (h ⟨x, hx⟩) S) (hxS : h ⟨x, hx⟩ ∈ S)
    (hb : S ⊆ Metric.ball (h ⟨x, hx⟩) R) :
    ContinuousMap.HomotopyEquiv ↥(U ∩ (cell h S)ᶜ) ↥(U ∩ {x}ᶜ) :=
  ((complHomeo h S).toHomotopyEquiv.trans (StarConvexRadial.complEquiv hR hS hxS hb)).trans
    ((complHomeo h {h ⟨x, hx⟩}).symm.trans
      (Homeomorph.setCongr (by rw [cell_singleton h hx]))).toHomotopyEquiv

end MathlibExt.ChartCellEquiv

end
