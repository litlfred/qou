import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformValueEqTsum

/-!
# `BorelResummation`, step 11 of 11: `abs_borelTransformValue_le_of_gevrey1`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 abs_borelTransformValue_le_of_gevrey1
-/

namespace Borel

open scoped Nat
open Filter

/-- **Quantitative disc bound**: the Borel value of a Gevrey-1 sequence is
    bounded by `C/(1 − A·|z|)` on the disc. (The exponential-type control that
    feeds the Laplace-integrability step of the resummation half.) -/
theorem abs_borelTransformValue_le_of_gevrey1 {a : ℕ → ℝ} {C A z : ℝ}
    [BorelTransformConverges a z]
    (h : Gevrey1 a C A) (hA : 0 ≤ A) (hz : A * |z| < 1) :
    |borelTransformValue a z| ≤ C / (1 - A * |z|) := by
  have hr : 0 ≤ A * |z| := mul_nonneg hA (abs_nonneg z)
  have habs := summable_abs_borel_of_gevrey1 h hA hz
  rw [borelTransformValue_eq_tsum a z habs.of_abs]
  have h1 : |∑' n, borelCoeff a n * z ^ n| ≤ ∑' n, |borelCoeff a n * z ^ n| := by
    simpa only [Real.norm_eq_abs] using
      norm_tsum_le_tsum_norm (f := fun n => borelCoeff a n * z ^ n)
        (by simpa only [Real.norm_eq_abs] using habs)
  refine h1.trans ?_
  have hgeo : Summable (fun n : ℕ => C * (A * |z|) ^ n) :=
    (summable_geometric_of_lt_one hr hz).mul_left C
  have h2 : ∑' n, |borelCoeff a n * z ^ n| ≤ ∑' n : ℕ, C * (A * |z|) ^ n :=
    habs.tsum_le_tsum (fun n => abs_borelCoeff_mul_pow_le_of_gevrey1 h z n) hgeo
  refine h2.trans ?_
  rw [tsum_mul_left, tsum_geometric_of_lt_one hr hz, div_eq_mul_inv]

/-- The original factorial example is subsumed: `Σ n! zⁿ` gets its
    `BorelTransformConverges` instance from the general Gevrey-1 theorem. -/
example {z : ℝ} (hz : |z| < 1) : BorelTransformConverges (fun k => (k ! : ℝ)) z :=
  borelTransformConverges_of_gevrey1 gevrey1_factorial zero_le_one (by simpa using hz)

end Borel
