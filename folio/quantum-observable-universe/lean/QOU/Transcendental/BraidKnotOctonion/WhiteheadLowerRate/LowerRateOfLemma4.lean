import QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate.WhiteheadLinkVolumeOfLowerRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds

/-!
# `WhiteheadLowerRate`, step 4 of 4: `lowerRate_of_lemma4`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lowerRate_of_lemma4
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **Nothing is lost by the narrowing**: van der Veen's Lemma 4 implies the
    one-sided rate.  So any discharge of `VdVWhiteheadLemma4` still yields the
    volume conjecture through `whiteheadLink_volume_of_lowerRate`, while an
    attack may now target the weaker `WhiteheadLinkLowerRate` instead.

    The `N^p` factor costs `p·(2π/N)·log N → 0`, which is why a *polynomial*
    phase cost is invisible at this scale — the content of Lemma 4 is that the
    cost is not exponential. -/
theorem lowerRate_of_lemma4 [VdVWhiteheadLemma4] : WhiteheadLinkLowerRate where
  lower := by
    intro ε hε
    obtain ⟨p, hp⟩ := VdVWhiteheadLemma4.phase_cost
    have hmaj := tendsto_log_whiteheadLinkMajorant_vol
    -- `(2π/N)·log(majorant) → a`, so eventually it exceeds `a − ε/2`
    have hmajlow : ∀ᶠ N : ℕ in Filter.atTop,
        ClausenFunctionMathlibFiller.Vol_Borromean / 2 - ε / 2
          < (2 * π / (N : ℝ)) * Real.log (whiteheadLinkMajorant N) :=
      hmaj.eventually (eventually_gt_nhds (by linarith))
    -- the `N^p` correction is `o(1)`
    have hcorr : Filter.Tendsto
        (fun N : ℕ => (2 * π / (N : ℝ)) * ((p : ℝ) * Real.log (N : ℝ)))
        Filter.atTop (nhds 0) := by
      have h := Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 (by norm_num)
      have h' : Filter.Tendsto (fun x : ℝ => Real.log x / x) Filter.atTop (nhds 0) := by
        simpa using h
      have hnat : Filter.Tendsto (fun N : ℕ => Real.log (N : ℝ) / (N : ℝ))
          Filter.atTop (nhds 0) := h'.comp tendsto_natCast_atTop_atTop
      have hmul := hnat.const_mul (2 * π * (p : ℝ))
      rw [mul_zero] at hmul
      refine hmul.congr fun N => ?_
      ring
    have hsmall : ∀ᶠ N : ℕ in Filter.atTop,
        (2 * π / (N : ℝ)) * ((p : ℝ) * Real.log (N : ℝ)) < ε / 2 := by
      have := hcorr.eventually (eventually_lt_nhds (show (0:ℝ) < ε / 2 by linarith))
      simpa using this
    have hNpos : ∀ᶠ N : ℕ in Filter.atTop, 1 ≤ N :=
      Filter.eventually_atTop.2 ⟨1, fun _ h => h⟩
    filter_upwards [hp, hmajlow, hsmall, hNpos] with N hpN hmajN hsmallN hNpos
    have hNR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    have hcoef : 0 < 2 * π / (N : ℝ) := by positivity
    have hMpos : 0 < whiteheadLinkMajorant N := by
      have := whiteheadLink_inner_pos (N := N) (n := 0) (by omega)
      have hsum : 0 < ∑ n ∈ Finset.range N,
          ((2 * n + 1 : ℕ) : ℝ) * (∑ k ∈ Finset.range (N - n), whiteheadTerm N n k) := by
        apply Finset.sum_pos
        · intro n hn
          have hnN : n < N := Finset.mem_range.mp hn
          have := whiteheadLink_inner_pos (N := N) (n := n) hnN
          positivity
        · exact ⟨0, Finset.mem_range.mpr (by omega)⟩
      exact hsum
    have hJpos : 0 < ‖whiteheadLinkKashaev N‖ := by
      rcases (norm_nonneg (whiteheadLinkKashaev N)).lt_or_eq with h | h
      · exact h
      · exfalso
        rw [← h] at hpN
        simp only [mul_zero] at hpN
        linarith
    -- `log majorant ≤ p·log N + log ‖J‖`
    have hNpow : (0 : ℝ) < (N : ℝ) ^ p := by positivity
    have hlog : Real.log (whiteheadLinkMajorant N)
        ≤ (p : ℝ) * Real.log (N : ℝ) + Real.log ‖whiteheadLinkKashaev N‖ := by
      have := Real.log_le_log hMpos hpN
      rwa [Real.log_mul (ne_of_gt hNpow) (ne_of_gt hJpos), Real.log_pow] at this
    have hscaled : (2 * π / (N : ℝ)) * Real.log (whiteheadLinkMajorant N)
        ≤ (2 * π / (N : ℝ)) * ((p : ℝ) * Real.log (N : ℝ))
          + (2 * π / (N : ℝ)) * Real.log ‖whiteheadLinkKashaev N‖ := by
      have := mul_le_mul_of_nonneg_left hlog hcoef.le
      linarith [this]
    linarith


end QOU.Knot.FigureEightVolume
