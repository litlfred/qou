import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor
import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.DwNstep

/-!
# `WhiteheadWindowTaylor`, step 2 of 2: `Dw_window`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Dw_window
-/


namespace QOU.Knot.WhiteheadInner

open Real
open QOU.Knot.FigureEightVolume QOU.Core.WhiteheadWindowAlgebra


/-- **Window brick (vdV Lemma 2a, signed, quantitative).**  On the window
`|n − N/2| ≤ R`, `|k − N/4| ≤ R` with `24(R+2) ≤ N`,
`|D(n,k) − D(⌊N/2⌋,⌊N/4⌋)| ≤ (2R+2)·(2π/N + 40π²(R+2)²/N²)`. -/
theorem Dw_window {N n k : ℕ} {R : ℝ} (hN : 0 < N) (hR : 0 ≤ R) (hRN : 24 * (R + 2) ≤ N)
    (hx : |(n : ℝ) - N / 2| ≤ R) (hy : |(k : ℝ) - N / 4| ≤ R) :
    |Dw N n k - Dw N (N / 2) (N / 4)| ≤ stepErr N (R + 2) * (2 * R + 2) := by
  have hε := stepErr_nonneg N (R + 2)
  have hk0 : |((N / 4 : ℕ) : ℝ) - N / 4| ≤ 1 := by
    have h := abs_mul_div_sub_le (R := ℝ) (m := 4) (by norm_num) N
    push_cast at h
    rw [abs_le] at h ⊢
    constructor <;> linarith [h.1, h.2]
  have hn0 : |((N / 2 : ℕ) : ℝ) - N / 2| ≤ 1 := by
    have h := abs_mul_div_sub_le (R := ℝ) (m := 2) (by norm_num) N
    push_cast at h
    rw [abs_le] at h ⊢
    constructor <;> linarith [h.1, h.2]
  -- k-leg at row n
  have hK : |Dw N n k - Dw N n (N / 4)| ≤ stepErr N (R + 2) * |(k : ℝ) - ((N / 4 : ℕ) : ℝ)| := by
    refine abs_sub_le_steps (fun i => Dw N n i) (N / 4) k _ (fun i h1 h2 => ?_)
    refine Dw_kstep hN hRN (by linarith) ?_
    exact abs_between_le (by linarith) (by linarith) h1 h2.le
  -- n-leg at column ⌊N/4⌋
  have hNl : |Dw N n (N / 4) - Dw N (N / 2) (N / 4)|
      ≤ stepErr N (R + 2) * |(n : ℝ) - ((N / 2 : ℕ) : ℝ)| := by
    refine abs_sub_le_steps (fun i => Dw N i (N / 4)) (N / 2) n _ (fun i h1 h2 => ?_)
    refine Dw_nstep hN hRN ?_ (by linarith)
    exact abs_between_le (by linarith) (by linarith) h1 h2.le
  have hdk : |(k : ℝ) - ((N / 4 : ℕ) : ℝ)| ≤ R + 1 := by
    calc |(k : ℝ) - ((N / 4 : ℕ) : ℝ)| = |((k : ℝ) - N / 4) - (((N / 4 : ℕ) : ℝ) - N / 4)| := by
          congr 1; ring
      _ ≤ |(k : ℝ) - N / 4| + |((N / 4 : ℕ) : ℝ) - N / 4| := abs_sub _ _
      _ ≤ R + 1 := by linarith
  have hdn : |(n : ℝ) - ((N / 2 : ℕ) : ℝ)| ≤ R + 1 := by
    calc |(n : ℝ) - ((N / 2 : ℕ) : ℝ)| = |((n : ℝ) - N / 2) - (((N / 2 : ℕ) : ℝ) - N / 2)| := by
          congr 1; ring
      _ ≤ |(n : ℝ) - N / 2| + |((N / 2 : ℕ) : ℝ) - N / 2| := abs_sub _ _
      _ ≤ R + 1 := by linarith
  have h1 := mul_le_mul_of_nonneg_left hdk hε
  have h2 := mul_le_mul_of_nonneg_left hdn hε
  calc |Dw N n k - Dw N (N / 2) (N / 4)|
      ≤ |Dw N n k - Dw N n (N / 4)| + |Dw N n (N / 4) - Dw N (N / 2) (N / 4)| := abs_sub_le _ _ _
    _ ≤ stepErr N (R + 2) * (R + 1) + stepErr N (R + 2) * (R + 1) := by linarith
    _ = stepErr N (R + 2) * (2 * R + 2) := by ring


end QOU.Knot.WhiteheadInner
