import QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds

/-!
# `WhiteheadLowerRate`, step 2 of 4: `eventually_one_lt_norm`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_one_lt_norm
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- Under the lower rate, `‖J_N‖ > 1` eventually — so `Real.log`'s junk value
    at `0` never bites in the upper comparison below. -/
theorem eventually_one_lt_norm [WhiteheadLinkLowerRate] :
    ∀ᶠ N : ℕ in Filter.atTop, 1 < ‖whiteheadLinkKashaev N‖ := by
  have hpos := vol_borromean_half_pos
  have hlow := WhiteheadLinkLowerRate.lower
    (ClausenFunctionMathlibFiller.Vol_Borromean / 4) (by linarith)
  have hN : ∀ᶠ N : ℕ in Filter.atTop, 1 ≤ N := Filter.eventually_atTop.2 ⟨1, fun _ h => h⟩
  filter_upwards [hlow, hN] with N hN1 hNpos
  by_contra hcon
  push_neg at hcon
  -- `‖J‖ ≤ 1` forces `log ‖J‖ ≤ 0`, hence the scaled log is `≤ 0`
  have hlog : Real.log ‖whiteheadLinkKashaev N‖ ≤ 0 :=
    Real.log_nonpos (norm_nonneg _) hcon
  have hNR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
  have hcoef : 0 < 2 * π / (N : ℝ) := by positivity
  have : (2 * π / (N : ℝ)) * Real.log ‖whiteheadLinkKashaev N‖ ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos hcoef.le hlog
  -- but the rate says it is at least `Vol/2 − Vol/4 = Vol/4 > 0`
  have hquarter : ClausenFunctionMathlibFiller.Vol_Borromean / 2
      - ClausenFunctionMathlibFiller.Vol_Borromean / 4 = ClausenFunctionMathlibFiller.Vol_Borromean / 4 := by
    ring
  rw [hquarter] at hN1
  have : (0 : ℝ) < ClausenFunctionMathlibFiller.Vol_Borromean / 4 := by linarith
  linarith


end QOU.Knot.FigureEightVolume
