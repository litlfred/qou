import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.ArgmaxAngleMem
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 5 of 8: `log_kashaevProd_argmax`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_kashaevProd_argmax
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- **The peak value, with every constant explicit.**  `log_kashaevProd_saddle`
instantiated at `k = ⌊5N/6⌋` and `M = 4`.

`M = 4` is not an estimate: `1/sin²` is exactly `4` at the saddle and smaller
everywhere else on `[π/6, 5π/6]`, so it is the sharp constant for this
interval. -/
theorem log_kashaevProd_argmax {N : ℕ} (hN : 6 ≤ N) :
    |Real.log (kashaevProd N (5 * N / 6))
        - (-(2 * (N : ℝ) / π) * Lob (5 * π / 6)
           + Real.log (2 * N * Real.sin (((5 * N / 6 : ℕ) : ℝ) * π / N))
           + (π / (6 * N)) * (Real.cos (((5 * N / 6 : ℕ) : ℝ) * π / N)
                              / Real.sin (((5 * N / 6 : ℕ) : ℝ) * π / N)))|
      ≤ 2 * (1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
             + (π / N) ^ 2
               / (12 * Real.sin (((5 * N / 6 : ℕ) : ℝ) * π / N) ^ 2))
        + (2 * (N : ℝ) / π) * (Real.sqrt 3 * (π / N) ^ 2 / 2
                               + 4 * (π / N) ^ 3 / 6) := by
  obtain ⟨hlo, hhi⟩ := argmax_angle_mem hN
  refine log_kashaevProd_saddle (k := 5 * N / 6) (by omega) (by omega) (by omega)
    ?_ (argmax_offset_le (by omega))
  intro t ht
  rw [Set.mem_uIcc] at ht
  have ht2 : π / 6 ≤ t ∧ t ≤ 5 * π / 6 := by
    rcases ht with ⟨ha, hb⟩ | ⟨ha, hb⟩ <;> constructor <;> linarith
  have hst : (1 : ℝ) / 2 ≤ Real.sin t := half_le_sin ht2.1 ht2.2
  have hsq : (0 : ℝ) < Real.sin t ^ 2 := by nlinarith
  rw [div_le_iff₀ hsq]
  nlinarith

end QOU.Knot.FigureEightVolume
