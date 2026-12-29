import QOU.Transcendental.Core.RatioMajorantLocatedCut
import QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal

/-!
# The Hahn–Exton series `S(y) = ∑ c_j y^j` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `0 < Q < 1` and `0 ≤ a < 1` the ratio of consecutive terms of
`hahnExtonSeries Q a y` is at most `Q^{j+1}|y| / ((1−Q)(1−a))`, which is below `1/2`
from an explicit `K₀` on. The terms themselves are then a halving majorant, and
`convergesTo_tsum_of_halving_majorant` gives the located cut.

Archimedean step: T2 hahnExtonSeries_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.HahnExtonSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.RatioMajorantLocatedCut
open QOU.Transcendental.Nuclear.QHankelReal

/-- **The Hahn–Exton series is a located cut for `0 < Q < 1`, `0 ≤ a < 1`, every `y`,
with a geometric rate.** -/
theorem hahnExtonSeries_convergesTo {Q a : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ha0 : 0 ≤ a) (ha1 : a < 1) (y : ℝ) :
    ConvergesTo (fun n => ∑ j ∈ Finset.range n, hahnExtonCoeff Q a j * y ^ j)
      (hahnExtonSeries Q a y) := by
  have hden_pos : 0 < (1 - Q) * (1 - a) := mul_pos (by linarith) (by linarith)
  obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one
    (show (0 : ℝ) < (1 - Q) * (1 - a) / (2 * (|y| + 1)) by positivity) hQ1
  refine convergesTo_tsum_of_halving_majorant (K₀ := K₀)
    (g := fun j => |hahnExtonCoeff Q a j * y ^ j|) (fun j => le_rfl) (fun j hj => ?_)
  have h1 : 1 - Q ≤ 1 - Q ^ (j + 1) := by
    have : Q ^ (j + 1) ≤ Q ^ 1 := pow_le_pow_of_le_one hQ0.le hQ1.le (by omega)
    linarith
  have h2 : 1 - a ≤ 1 - a * Q ^ j := by
    have : Q ^ j ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
    nlinarith
  have hden_le : (1 - Q) * (1 - a) ≤ (1 - Q ^ (j + 1)) * (1 - a * Q ^ j) :=
    mul_le_mul h1 h2 (by linarith) (by linarith)
  have hstep : hahnExtonCoeff Q a (j + 1) * y ^ (j + 1) =
      (-(Q ^ (j + 1) * y) / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))) *
        (hahnExtonCoeff Q a j * y ^ j) := by
    rw [hahnExtonCoeff_succ, pow_succ, Ring.inverse_eq_inv']
    ring
  have hQj : Q ^ (j + 1) ≤ Q ^ K₀ := pow_le_pow_of_le_one hQ0.le hQ1.le (by omega)
  have hsmall : Q ^ (j + 1) * |y| ≤ (1 - Q) * (1 - a) / 2 := by
    have h3 : Q ^ K₀ * (2 * (|y| + 1)) < (1 - Q) * (1 - a) := by
      rwa [lt_div_iff₀ (by positivity)] at hK₀
    nlinarith [abs_nonneg y, pow_nonneg hQ0.le (j + 1), pow_nonneg hQ0.le K₀]
  have hfrac : Q ^ (j + 1) * |y| / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) ≤ 1 / 2 := by
    calc Q ^ (j + 1) * |y| / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))
        ≤ Q ^ (j + 1) * |y| / ((1 - Q) * (1 - a)) :=
          div_le_div_of_nonneg_left (by positivity) hden_pos hden_le
      _ ≤ 1 / 2 := by rw [div_le_iff₀ hden_pos]; linarith
  try simp only
  rw [hstep, abs_mul, abs_div, abs_neg, abs_mul, abs_of_pos (pow_pos hQ0 _),
    abs_of_pos (lt_of_lt_of_le hden_pos hden_le)]
  calc Q ^ (j + 1) * |y| / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) *
        |hahnExtonCoeff Q a j * y ^ j|
      ≤ 1 / 2 * |hahnExtonCoeff Q a j * y ^ j| :=
        mul_le_mul_of_nonneg_right hfrac (abs_nonneg _)
    _ = |hahnExtonCoeff Q a j * y ^ j| / 2 := by ring

end QOU.Transcendental.HahnExtonSeriesLocatedCut
