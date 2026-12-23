import QOU.Transcendental.MathlibExt.StarConvexRadial

/-!
# Cells in a chart

For a chart `h : U ≃ₜ E` of a space `X` onto a real normed space and `S ⊆ E`, `cell h S` is the set
of points of `U` that `h` sends into `S`. If `S` is bounded and star-convex about `h x`, the inclusion
`U ∖ cell h S → U ∖ {x}` is a homotopy equivalence (`cellEquiv`): the chart carries it to
`E ∖ S → E ∖ {h x}` (`MathlibExt.StarConvexRadial.complEquiv`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ChartCell

open Set

variable {X : Type*} [TopologicalSpace X] {U : Set X} {E : Type*}

/-- The points of `U` that the chart sends into `S`. -/
def cell [TopologicalSpace E] (h : U ≃ₜ E) (S : Set E) : Set X := {y | ∃ hy : y ∈ U, h ⟨y, hy⟩ ∈ S}

theorem cell_subset [TopologicalSpace E] (h : U ≃ₜ E) (S : Set E) : cell h S ⊆ U := fun _ hy => hy.1

theorem cell_inter [TopologicalSpace E] (h : U ≃ₜ E) (S T : Set E) :
    cell h S ∩ cell h T = cell h (S ∩ T) :=
  ext fun _ => ⟨fun ⟨⟨hy, hS⟩, ⟨_, hT⟩⟩ => ⟨hy, hS, hT⟩, fun ⟨hy, hS, hT⟩ => ⟨⟨hy, hS⟩, ⟨hy, hT⟩⟩⟩

theorem cell_eq_image [TopologicalSpace E] (h : U ≃ₜ E) (S : Set E) :
    cell h S = (fun v => (h.symm v : X)) '' S :=
  ext fun y => ⟨fun ⟨hy, hS⟩ => ⟨h ⟨y, hy⟩, hS, by simp⟩, by
    rintro ⟨v, hv, rfl⟩
    exact ⟨(h.symm v).2, by simpa using hv⟩⟩

/-- The chart, from the complement of a cell in `U` to the complement in `E`. -/
def complHomeo [TopologicalSpace E] (h : U ≃ₜ E) (S : Set E) : ↥(U ∩ (cell h S)ᶜ) ≃ₜ (Sᶜ : Set E) where
  toFun y := ⟨h ⟨y, y.2.1⟩, fun hS => y.2.2 ⟨y.2.1, hS⟩⟩
  invFun v := ⟨h.symm v, (h.symm v).2, fun ⟨_, hS⟩ => v.2 (by simpa using hS)⟩
  left_inv y := Subtype.ext (by simp)
  right_inv v := Subtype.ext (by simp)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem cell_singleton [TopologicalSpace E] (h : U ≃ₜ E) {x : X} (hx : x ∈ U) :
    cell h {h ⟨x, hx⟩} = {x} :=
  ext fun _ => ⟨fun ⟨_, hy⟩ => congrArg Subtype.val (h.injective hy), by
    rintro rfl; exact ⟨hx, rfl⟩⟩

variable [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The complement of a cell in a chart is homotopy equivalent to the complement of its centre.** -/
def cellEquiv (h : U ≃ₜ E) {S : Set E} {x : X} (hx : x ∈ U) {R : ℝ} (hR : 0 < R)
    (hS : StarConvex ℝ (h ⟨x, hx⟩) S) (hxS : h ⟨x, hx⟩ ∈ S)
    (hb : S ⊆ Metric.ball (h ⟨x, hx⟩) R) :
    ContinuousMap.HomotopyEquiv ↥(U ∩ (cell h S)ᶜ) ↥(U ∩ {x}ᶜ) :=
  ((complHomeo h S).toHomotopyEquiv.trans (StarConvexRadial.complEquiv hR hS hxS hb)).trans
    ((complHomeo h {h ⟨x, hx⟩}).symm.trans
      (Homeomorph.setCongr (by rw [cell_singleton h hx]))).toHomotopyEquiv

theorem cellEquiv_apply (h : U ≃ₜ E) {S : Set E} {x : X} (hx : x ∈ U) {R : ℝ} (hR : 0 < R)
    (hS : StarConvex ℝ (h ⟨x, hx⟩) S) (hxS : h ⟨x, hx⟩ ∈ S)
    (hb : S ⊆ Metric.ball (h ⟨x, hx⟩) R) (y : ↥(U ∩ (cell h S)ᶜ)) :
    ((cellEquiv h hx hR hS hxS hb).toFun y : X) = y := by
  change ((h.symm (h ⟨y, y.2.1⟩) : U) : X) = y
  rw [h.symm_apply_apply]

end MathlibExt.ChartCell

end
