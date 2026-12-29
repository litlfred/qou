import QOU.Transcendental.MathlibExt.KhesinClosed.PatchCurve.PatchOut

/-!
# A curve changed on an interval, inside a chart

The curve `c` runs through the chart `k` for the times in `[a, b]`. It is replaced there by the
curve with the coordinates `k (c t) + φ t`, where `φ` is of class `C¹` and vanishes at `a` and `b`.
The new curve is piecewise of class `C¹` as well, with the same ends (`isPath_patch`).

Archimedean step: T2 isPath_patch
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {k : OpenPartialHomeomorph M R3} {c : ℝ → M} {a b : ℝ} {φ : ℝ → R3}

/-- **The changed curve is a path with the same ends.** -/
theorem isPath_patch (hk : SmoothChart I k) {x y : M} (hc : IsPath I c x y) (h0 : 0 ≤ a)
    (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source) (hφ : ContDiff ℝ 1 φ) (ha : φ a = 0)
    (hb : φ b = 0) : IsPath I (patch k c a b φ) x y := by
  obtain ⟨hx, hy, S, hS⟩ := hc
  refine ⟨?_, ?_, S ∪ {a, b}, fun s t hs0 hst ht1 hd => ?_⟩
  · rw [patch_out hs ha hb fun h => absurd h.1 (not_lt.2 h0), hx]
  · rw [patch_out hs ha hb fun h => absurd h.2 (not_lt.2 h1), hy]
  have hdS : Disjoint (Ioo s t) (S : Set ℝ) := hd.mono_right (by
    rw [Finset.coe_union]; exact subset_union_left)
  have hda : a ∉ Ioo s t := fun h => disjoint_left.1 hd h (by simp)
  have hdb : b ∉ Ioo s t := fun h => disjoint_left.1 hd h (by simp)
  have hcs := hS s t hs0 hst ht1 hdS
  by_cases hin : Icc s t ⊆ Icc a b
  · have h2 : ContDiffOn ℝ 1 (fun t => k (c t) + φ t) (Icc s t) :=
      (contDiffOn_chart hk hcs fun r hr => hs r (hin hr)).add hφ.contDiffOn
    have h3 : ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun t => k.symm (k (c t) + φ t)) (Icc s t) :=
      hk.smooth_symm.comp_contMDiffOn h2.contMDiffOn
    exact h3.congr fun r hr => patch_mem (hin hr)
  · refine hcs.congr fun r hr => patch_out hs ha hb fun h => hin ?_
    have e1 : a ≤ s := by
      by_contra h4; exact hda ⟨not_le.1 h4, h.1.trans_le hr.2⟩
    have e2 : t ≤ b := by
      by_contra h4; exact hdb ⟨hr.1.trans_lt h.2, not_le.1 h4⟩
    exact Icc_subset_Icc e1 e2

end

end MathlibExt.KhesinClosed
