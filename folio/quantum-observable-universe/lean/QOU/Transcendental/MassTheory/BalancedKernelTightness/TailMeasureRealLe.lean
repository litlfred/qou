import Mathlib.MeasureTheory.Measure.Tight
import Mathlib.MeasureTheory.Measure.TightNormed
import QOU.Transcendental.FrechetShohat
import QOU.Transcendental.MassTheory.BalancedKernelConfluence

/-!
# `BalancedKernelTightness`, step 1 of 7: `tail_measureReal_le`

Split from `QOU.Transcendental.MassTheory.BalancedKernelTightness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelTightness.lean`.

Archimedean step: T3 tail_measureReal_le
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat
open QOU.Archimedean.BalancedKernelConfluence

/-! ## The Markov second-moment tail bound (PROVED) -/

/-- **Markov tail bound from the second moment.** A finite Borel measure
on `ℝ` with second moment `∫ s² ∂μ ≤ C` puts mass at most `C/R²` outside
`(−R, R)`: `μ.real {s | R ≤ |s|} ≤ C/R²`. This is
`mul_meas_ge_le_integral_of_nonneg` applied to `f = s²` at level `R²`. -/
theorem tail_measureReal_le {μ : Measure ℝ} [IsFiniteMeasure μ]
    (hint : Integrable (fun s : ℝ => s ^ 2) μ)
    {C R : ℝ} (hC : ∫ s, s ^ 2 ∂μ ≤ C) (hR : 0 < R) :
    μ.real {s : ℝ | R ≤ |s|} ≤ C / R ^ 2 := by
  have hsub : {s : ℝ | R ≤ |s|} ⊆ {s : ℝ | R ^ 2 ≤ s ^ 2} := by
    intro s hs
    have h1 : R ≤ |s| := hs
    have h2 : R ^ 2 ≤ |s| ^ 2 := by nlinarith [hR.le, abs_nonneg s]
    simpa [sq_abs] using h2
  have hmarkov :
      R ^ 2 * μ.real {s : ℝ | R ^ 2 ≤ s ^ 2} ≤ ∫ s, s ^ 2 ∂μ :=
    mul_meas_ge_le_integral_of_nonneg
      (Filter.Eventually.of_forall fun s : ℝ => sq_nonneg s) hint (R ^ 2)
  have hmono : μ.real {s : ℝ | R ≤ |s|} ≤ μ.real {s : ℝ | R ^ 2 ≤ s ^ 2} :=
    measureReal_mono hsub (measure_ne_top μ _)
  have hR2 : (0 : ℝ) < R ^ 2 := by positivity
  rw [le_div_iff₀ hR2]
  calc μ.real {s : ℝ | R ≤ |s|} * R ^ 2
      ≤ μ.real {s : ℝ | R ^ 2 ≤ s ^ 2} * R ^ 2 :=
        mul_le_mul_of_nonneg_right hmono hR2.le
    _ = R ^ 2 * μ.real {s : ℝ | R ^ 2 ≤ s ^ 2} := mul_comm _ _
    _ ≤ ∫ s, s ^ 2 ∂μ := hmarkov
    _ ≤ C := hC

end QOU.Archimedean.BalancedKernelTightness
