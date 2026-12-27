import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths
import QOU.Transcendental.MathlibExt.KhesinClosed.Link
import MathlibExt.CurvePieces.Joined

/-!
# Crossing numbers and winding numbers add up over edges: `piecewiseC1_affine`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 piecewiseC1_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Another speed, or the other direction. -/
lemma piecewiseC1_affine {b : ℝ → M} (hb : PiecewiseC1 I b 1) {α β : ℝ} (hα : α ≠ 0)
    (hm : ∀ s ∈ Icc (0 : ℝ) 1, α * s + β ∈ Icc (0 : ℝ) 1) :
    PiecewiseC1 I (fun s => b (α * s + β)) 1 := by
  obtain ⟨S, hS⟩ := hb
  refine ⟨S.image fun r => (r - β) / α, fun s t hs hst ht hd => ?_⟩
  have hcd : ContDiff ℝ 1 fun s : ℝ => α * s + β := by fun_prop
  have h0 := hm s ⟨hs, hst.le.trans ht⟩
  have h1 := hm t ⟨hs.trans hst.le, ht⟩
  have hinv : ∀ r, (α * r + β - β) / α = r := fun r => by field_simp; ring
  have hmem : ∀ r, α * r + β ∈ S → r ∉ Ioo s t := fun r hr hrI =>
    disjoint_left.1 hd hrI (Finset.mem_coe.2 (Finset.mem_image.2 ⟨_, hr, hinv r⟩))
  have hback : ∀ x, α * ((x - β) / α) + β = x := fun x => by field_simp; ring
  rcases hα.lt_or_gt with hneg | hpos
  · have h2 : α * t + β < α * s + β := by nlinarith
    refine (hS _ _ h1.1 h2 h0.2 (disjoint_left.2 fun x hx hxS => ?_)).comp
      hcd.contMDiff.contMDiffOn fun r hr => ⟨by nlinarith [hr.2], by nlinarith [hr.1]⟩
    refine hmem ((x - β) / α) (by rw [hback]; exact hxS) ⟨?_, ?_⟩
    · rw [lt_div_iff_of_neg hneg]; linarith [hx.2]
    · rw [div_lt_iff_of_neg hneg]; linarith [hx.1]
  · have h2 : α * s + β < α * t + β := by nlinarith
    refine (hS _ _ h0.1 h2 h1.2 (disjoint_left.2 fun x hx hxS => ?_)).comp
      hcd.contMDiff.contMDiffOn fun r hr => ⟨by nlinarith [hr.1], by nlinarith [hr.2]⟩
    refine hmem ((x - β) / α) (by rw [hback]; exact hxS) ⟨?_, ?_⟩
    · rw [lt_div_iff₀ hpos]; linarith [hx.1]
    · rw [div_lt_iff₀ hpos]; linarith [hx.2]

end MathlibExt.KhesinClosed
