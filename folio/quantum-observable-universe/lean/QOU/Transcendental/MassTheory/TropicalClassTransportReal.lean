import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.MassTheory.TropicalClassTransport

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Archimedean Jackson log-correction limit for tropical-class transport

Archimedean (`ℝ`) companion to `QOU.MassTheory.TropicalClassTransport`:
for `1 < q`, `log(1 − q^{-(k+1)}) → 0` as `k → ∞`, so the Jackson correction
factor in `balancedNormalizer_ratio` vanishes asymptotically in logarithmic
coordinates.

-- Ref: [leitner2026] predicted-spectra, conj:schwinger-measure-computational-time.
-/

namespace QOU.Archimedean.TropicalClassTransport

open Filter Topology

/-- For `1 < q`, `Real.log (1 - (q⁻¹) ^ (k + 1)) → 0` as `k → ∞`. -/
theorem tendsto_jacksonLogCorrection (q : ℝ) (hq : 1 < q) :
    Tendsto (fun k : ℕ => Real.log (1 - (q⁻¹) ^ (k + 1))) atTop (𝓝 0) := by
  have hq0 : (0 : ℝ) < q := lt_trans zero_lt_one hq
  have hinv : |q⁻¹| < 1 := by
    rw [abs_of_pos (inv_pos.mpr hq0)]
    exact inv_lt_one_of_one_lt₀ hq
  have hpow : Tendsto (fun k : ℕ => (q⁻¹) ^ (k + 1)) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_abs_lt_one hinv).comp
      (tendsto_add_atTop_nat 1)
    refine this.congr fun k => ?_
    simp [Function.comp_apply]
  have hsub : Tendsto (fun k : ℕ => 1 - (q⁻¹) ^ (k + 1)) atTop (𝓝 1) := by
    simpa using tendsto_const_nhds.sub hpow
  have := (Real.continuousAt_log (by norm_num : (1 : ℝ) ≠ 0)).tendsto.comp hsub
  refine (this.congr fun k => ?_).trans (by simp)
  simp [Function.comp_apply]

end QOU.Archimedean.TropicalClassTransport
