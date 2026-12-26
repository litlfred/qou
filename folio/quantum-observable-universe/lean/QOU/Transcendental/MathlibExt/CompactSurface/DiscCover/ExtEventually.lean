import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover.TransitionContDiffAt

/-!
# Finite covers of a compact Riemann surface by coordinate discs: `ext_eventually`

One step towards `exists_discCover`; see `DiscCover.lean`.

Archimedean step: T3 ext_eventually
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Outside the source, `ext` vanishes on a neighbourhood. -/
theorem ext_eventually [T2Space X] {e : OpenPartialHomeomorph X ℂ} (hb : closedBall 0 4 ⊆ e.target)
    {r : ℝ} (hr : r ≤ 4) {x : X}
    (hx : x ∈ e.source → r < ‖e x‖) : ∀ᶠ y in 𝓝 x, y ∈ e.source → r < ‖e y‖ := by
  have hK : IsCompact (e.symm '' closedBall 0 r) :=
    (isCompact_closedBall 0 r).image_of_continuousOn
      (e.continuousOn_symm.mono ((closedBall_subset_closedBall hr).trans hb))
  have hxK : x ∉ e.symm '' closedBall 0 r := by
    rintro ⟨w, hw, rfl⟩
    have hwt := hb (closedBall_subset_closedBall hr hw)
    have := hx (e.map_target hwt)
    rw [e.right_inv hwt] at this
    exact absurd (mem_closedBall_zero_iff.1 hw) (not_le.2 this)
  filter_upwards [hK.isClosed.isOpen_compl.eventually_mem hxK] with y hy hys
  by_contra hle
  exact hy ⟨e y, mem_closedBall_zero_iff.2 (not_lt.1 hle), e.left_inv hys⟩

end CompactSurface
