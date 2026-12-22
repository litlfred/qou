import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.PhiExtSucc
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 8 of 10: `ae_phi_le_phiExt`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ae_phi_le_phiExt
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- On each cell, `φ` stays under the cell ceiling — a.e., the single
    exception being `u = 0` in the first cell (where `φ`'s junk value is
    irrelevant). -/
theorem ae_phi_le_phiExt {h : ℝ} (hh : 0 < h) {i n : ℕ} (hi : i < n)
    (hnπ : (n : ℝ) * h < π) :
    ∀ᵐ u ∂(MeasureTheory.volume.restrict
        (Set.Icc ((i : ℝ) * h) (((i : ℝ) + 1) * h))),
      phi u ≤ phiExt h i := by
  have hpi := Real.pi_pos
  have hi1 : ((i : ℝ) + 1) * h ≤ (n : ℝ) * h := by
    have : ((i : ℝ) + 1) ≤ (n : ℝ) := by exact_mod_cast hi
    nlinarith
  have hnull : ∀ᵐ (u : ℝ), u ≠ 0 := by
    rw [MeasureTheory.ae_iff]
    simpa using (Real.volume_singleton (a := (0 : ℝ)))
  filter_upwards [MeasureTheory.ae_restrict_of_ae hnull,
    MeasureTheory.ae_restrict_mem measurableSet_Icc] with u hu0 humem
  obtain ⟨hu1, hu2⟩ := humem
  have hupos : 0 < u := by
    rcases Nat.eq_zero_or_pos i with hi0 | hi0
    · subst hi0
      simp only [Nat.cast_zero, zero_mul] at hu1
      exact lt_of_le_of_ne hu1 (Ne.symm hu0)
    · have : (0:ℝ) < (i : ℝ) * h := by
        have : (0:ℝ) < (i : ℝ) := by exact_mod_cast hi0
        positivity
      linarith
  have huπ : u < π := by linarith [hi1, hnπ]
  rcases Nat.eq_zero_or_pos i with hi0 | hi0
  · subst hi0
    rw [phiExt_zero]
    exact phi_le_log_two hupos huπ
  · have hine : i ≠ 0 := by omega
    have hxpos : (0:ℝ) < (i : ℝ) * h := by
      have : (0:ℝ) < (i : ℝ) := by exact_mod_cast hi0
      positivity
    have hxπ : (i : ℝ) * h < π := by nlinarith [hi1, hnπ]
    rw [phiExt, if_neg hine]
    rcases eq_or_lt_of_le hu1 with heq | hlt
    · rw [heq]
    · exact le_of_lt (strictAntiOn_phi ⟨hxpos, hxπ⟩ ⟨hupos, huπ⟩ hlt)

end QOU.Knot.FigureEightVolume
