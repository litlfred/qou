import QOU.Transcendental.MathlibExt.CompactSurface.Correction.ThetaContDiffAt

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `θ_eventually_zero`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 θ_eventually_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

section cutoff

variable {χ : ℂ → ℂ} (hχ : ContDiff ℝ 2 χ) (h1 : ∀ w, ‖w‖ ≤ 2 → χ w = 1)
  (h0 : ∀ w, 3 < ‖w‖ → χ w = 0)
include hχ h1 h0

theorem θ_eventually_zero (i l : ι) {w : ℂ} (hw : w ∈ (C.e i).target)
    (hx : (C.e i).symm w ∈ (C.e l).source → ‖C.e l ((C.e i).symm w)‖ < 2) :
    ∀ᶠ v in 𝓝 w, C.θ χ i l v = 0 := by
  have key : ∃ c : ℂ, ∀ᶠ v in 𝓝 w, ext (C.e l) χ ((C.e i).symm v) = c := by
    by_cases hs : (C.e i).symm w ∈ (C.e l).source
    · refine ⟨1, ?_⟩
      have h2 := ((transition (C.md i) (C.md l) hw hs).continuousAt.norm).eventually
        (gt_mem_nhds (hx hs))
      filter_upwards [h2, transition_eventually hw hs] with v hv hv'
      rw [ext_of_mem hv'.2, h1 _ hv.le]
    · refine ⟨0, ?_⟩
      have h2 := ext_eventually (C.ball l) (r := 3) (by norm_num) (x := (C.e i).symm w)
        fun h => absurd h hs
      filter_upwards [((C.e i).continuousAt_symm hw).eventually h2] with v hv
      by_cases hv' : (C.e i).symm v ∈ (C.e l).source
      · rw [ext_of_mem hv', h0 _ (hv hv')]
      · exact ext_of_notMem hv'
  obtain ⟨c, hc⟩ := key
  filter_upwards [hc.eventually_nhds] with v hv
  rw [θ, dzbar_congr (g := fun _ => c) hv, dzbar_const]

end cutoff

end DiscCover

end CompactSurface
