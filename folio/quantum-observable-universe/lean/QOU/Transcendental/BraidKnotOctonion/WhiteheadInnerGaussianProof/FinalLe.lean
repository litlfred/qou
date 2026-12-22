import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.TwoMulTailFLe

/-!
# `WhiteheadInnerGaussianProof`, step 11 of 11: `final_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem final_le {N : ℕ} {t : ℝ} (hN : 24 ≤ N) (h5 : 5 ≤ t) (hN5 : t ^ 5 = N)
    (hδ : (8 * π + 1440 * π ^ 2) * t⁻¹ ≤ 1 / 2048) (hf : tailProf t ≤ 1 / 16) :
    24 * (t ^ 3 + 2) ≤ N ∧ 8 * winF N (t ^ 3) + 2 * N * tailF N (t ^ 3) ≤ 1 / 8 := by
  have ht1 : 1 ≤ t := by linarith
  have ht3 : 125 ≤ t ^ 3 := by nlinarith [sq_nonneg t]
  refine ⟨?_, ?_⟩
  · rw [← hN5]
    have : 25 * t ^ 3 ≤ t ^ 2 * t ^ 3 := mul_le_mul_of_nonneg_right (by nlinarith) (by positivity)
    nlinarith
  · have hd := delta_le ht1 hN5
    have hd0 : 0 ≤ stepErr N (t ^ 3 + 2) * (2 * t ^ 3 + 2) := by
      have := stepErr_nonneg N (t ^ 3 + 2); positivity
    have hd1 : stepErr N (t ^ 3 + 2) * (2 * t ^ 3 + 2) ≤ 1 / 2048 := hd.trans hδ
    have hw : winF N (t ^ 3) ≤ 1 / 1024 := by
      unfold winF
      have := Real.abs_exp_sub_one_le (x := stepErr N (t ^ 3 + 2) * (2 * t ^ 3 + 2))
        (by rw [abs_of_nonneg hd0]; linarith)
      rw [abs_of_nonneg hd0] at this
      linarith [le_abs_self (Real.exp (stepErr N (t ^ 3 + 2) * (2 * t ^ 3 + 2)) - 1)]
    have ht := two_mul_tailF_le (by omega) ht1 hN5
    linarith

/-- **vdV Lemma 2 (signed, `L¹`), proved.** -/
instance whiteheadInnerGaussianModel : WhiteheadInnerGaussianModel where
  model := by
    refine ⟨ampB, ?_⟩
    have htend : Filter.Tendsto (fun N : ℕ => (N : ℝ) ^ ((1 : ℝ) / 5)) Filter.atTop
        Filter.atTop :=
      (tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop
    have e1 : ∀ᶠ t : ℝ in Filter.atTop, 5 ≤ t := Filter.eventually_ge_atTop 5
    have e2 : ∀ᶠ t : ℝ in Filter.atTop, (8 * π + 1440 * π ^ 2) * t⁻¹ ≤ 1 / 2048 := by
      have h := tendsto_inv_atTop_zero.const_mul (8 * π + 1440 * π ^ 2)
      rw [mul_zero] at h
      exact h.eventually (Iic_mem_nhds (by norm_num))
    have e3 : ∀ᶠ t : ℝ in Filter.atTop, tailProf t ≤ 1 / 16 :=
      tendsto_tailProf.eventually (Iic_mem_nhds (by norm_num))
    filter_upwards [htend.eventually (e1.and (e2.and e3)), Filter.eventually_ge_atTop 24]
      with N ⟨h5, hδ, hf⟩ hN
    have hN5 : ((N : ℝ) ^ ((1 : ℝ) / 5)) ^ 5 = N := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg _)]; norm_num
    obtain ⟨hRN, hfin⟩ := final_le hN h5 hN5 hδ hf
    have hBpos : 0 < ampB N := by unfold ampB; positivity
    refine ⟨hBpos, ?_⟩
    have hsum := sum_bound hN (R := ((N : ℝ) ^ ((1 : ℝ) / 5)) ^ 3) (by positivity) hRN
    refine hsum.trans ?_
    have hN2 : (0 : ℝ) ≤ (N : ℝ) ^ 2 := by positivity
    have := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hfin hN2) hBpos.le
    linarith

end QOU.Knot.WhiteheadInner

namespace QOU.Knot.FigureEightVolume

/-- **vdV Lemma 4, unconditional** (the outer model follows from the inner instance). -/
example : WhiteheadInnerGaussianModel := inferInstance

end QOU.Knot.FigureEightVolume

