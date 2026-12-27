import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric
import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths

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

/-- The curve `c`, moved by `φ` in the chart `k` for the times in `[a, b]`. -/
def patch (k : OpenPartialHomeomorph M R3) (c : ℝ → M) (a b : ℝ) (φ : ℝ → R3) (t : ℝ) : M :=
  if a ≤ t ∧ t ≤ b then k.symm (k (c t) + φ t) else c t

variable {k : OpenPartialHomeomorph M R3} {c : ℝ → M} {a b : ℝ} {φ : ℝ → R3}

lemma patch_mem {t : ℝ} (ht : t ∈ Icc a b) : patch k c a b φ t = k.symm (k (c t) + φ t) := if_pos ht

lemma patch_out (hs : ∀ t ∈ Icc a b, c t ∈ k.source) (ha : φ a = 0) (hb : φ b = 0) {t : ℝ}
    (ht : t ∉ Ioo a b) : patch k c a b φ t = c t := by
  by_cases h : t ∈ Icc a b
  · rw [patch_mem h]
    have h0 : φ t = 0 := by
      rcases h.1.eq_or_lt with h1 | h1
      · rw [← h1, ha]
      · rcases h.2.eq_or_lt with h2 | h2
        · rw [h2, hb]
        · exact absurd ⟨h1, h2⟩ ht
    rw [h0, add_zero, k.left_inv (hs t h)]
  · exact if_neg h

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
