import QOU.Transcendental.MathlibExt.KhesinClosed.PatchCurve.PatchMem

/-!
# A curve changed on an interval, inside a chart: `patch_out`

One step towards `isPath_patch`; see `PatchCurve.lean`.

Archimedean step: T2 patch_out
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

end

end MathlibExt.KhesinClosed
