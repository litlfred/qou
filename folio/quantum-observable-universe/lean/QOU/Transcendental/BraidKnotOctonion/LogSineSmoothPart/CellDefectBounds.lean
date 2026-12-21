import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.AePhiLePhiExt
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 9 of 10: `cell_defect_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cell_defect_bounds
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Per-cell two-sided bound.**  Each cell defect is `≤ 0` (antitonicity)
    and `≥ h·(φ(x_{i+1}) − ceiling_i)`. -/
theorem cell_defect_bounds {h : ℝ} (hh : 0 < h) {i n : ℕ} (hi : i < n)
    (hnπ : (n : ℝ) * h < π) :
    h * (phiExt h (i + 1) - phiExt h i)
      ≤ (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
          (phi (((i : ℝ) + 1) * h) - phi u))
    ∧ (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
          (phi (((i : ℝ) + 1) * h) - phi u)) ≤ 0 := by
  have hpi := Real.pi_pos
  have hab : (i : ℝ) * h ≤ ((i : ℝ) + 1) * h := by nlinarith
  have hae := ae_phi_le_phiExt hh hi hnπ
  have hc0 : IntervalIntegrable (fun _ : ℝ => phi (((i : ℝ) + 1) * h))
      MeasureTheory.volume ((i : ℝ) * h) (((i : ℝ) + 1) * h) :=
    intervalIntegrable_const
  have hint : IntervalIntegrable (fun u => phi (((i : ℝ) + 1) * h) - phi u)
      MeasureTheory.volume ((i : ℝ) * h) (((i : ℝ) + 1) * h) :=
    hc0.sub (intervalIntegrable_phi _ _)
  constructor
  · -- lower: replace φ(u) by the ceiling
    have hcap : IntervalIntegrable
        (fun _ : ℝ => phi (((i : ℝ) + 1) * h) - phiExt h i)
        MeasureTheory.volume ((i : ℝ) * h) (((i : ℝ) + 1) * h) :=
      intervalIntegrable_const
    have hmono := intervalIntegral.integral_mono_ae_restrict hab hcap hint
      (by
        filter_upwards [hae] with u hu
        linarith [hu])
    have hconst : (∫ _u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
          (phi (((i : ℝ) + 1) * h) - phiExt h i))
        = h * (phiExt h (i + 1) - phiExt h i) := by
      rw [intervalIntegral.integral_const, smul_eq_mul, phiExt_succ]
      ring
    rw [hconst] at hmono
    exact hmono
  · -- upper: antitonicity makes every cell defect nonpositive
    have hae2 : ∀ᵐ u ∂(MeasureTheory.volume.restrict
        (Set.Icc ((i : ℝ) * h) (((i : ℝ) + 1) * h))),
        phi (((i : ℝ) + 1) * h) - phi u ≤ 0 := by
      have hnull : ∀ᵐ (u : ℝ), u ≠ 0 := by
        rw [MeasureTheory.ae_iff]
        simpa using (Real.volume_singleton (a := (0 : ℝ)))
      have hi1 : ((i : ℝ) + 1) * h ≤ (n : ℝ) * h := by
        have : ((i : ℝ) + 1) ≤ (n : ℝ) := by exact_mod_cast hi
        nlinarith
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
      have hxpos : (0:ℝ) < ((i : ℝ) + 1) * h := by positivity
      have hxπ : ((i : ℝ) + 1) * h < π := by linarith [hi1, hnπ]
      rcases eq_or_lt_of_le hu2 with heq | hlt
      · rw [heq]
        simp
      · have := strictAntiOn_phi ⟨hupos, huπ⟩ ⟨hxpos, hxπ⟩ hlt
        linarith
    have := intervalIntegral.integral_mono_ae_restrict hab hint
      intervalIntegrable_const hae2
    simpa using this

end QOU.Knot.FigureEightVolume
