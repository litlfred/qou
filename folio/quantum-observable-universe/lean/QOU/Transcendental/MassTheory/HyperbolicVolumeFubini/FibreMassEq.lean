import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.HypVolumeChimney

/-!
# `HyperbolicVolumeFubini`, step 6 of 9: `fibreMass_eq`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T3 fibreMass_eq
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-! ### H4-2b — the `lintegral`/Bochner bridge

`hypVolume` integrates in `ℝ≥0∞`; H4-1 is a Bochner integral.  This is the
reconciliation, and it is where H4-1's convergence does real work: the bridge
lemma needs genuine integrability, which holds exactly because the exponent
`−3` is `< −1`. -/

/-- **H4-2b — the fibre mass over a base point strictly inside the circle.**

`∫_{√(R²−d²)}^{∞} dz/z³ = 1/(2(R²−d²))`, now as an `ℝ≥0∞` mass.  This is H4-1's
value, transported across the `∫⁻`/`∫` boundary. -/
theorem fibreMass_eq {R : ℝ} {w : ℝ × ℝ} (hw : w.1 ^ 2 + w.2 ^ 2 < R ^ 2) :
    fibreMass R w = ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) := by
  have hpos : 0 < R ^ 2 - w.1 ^ 2 - w.2 ^ 2 := by linarith
  have hz₀ : 0 < Real.sqrt (R ^ 2 - w.1 ^ 2 - w.2 ^ 2) := Real.sqrt_pos.mpr hpos
  set z₀ := Real.sqrt (R ^ 2 - w.1 ^ 2 - w.2 ^ 2) with hz₀def
  -- rewrite the integrand as an rpow, valid because every `z > z₀ > 0` is positive
  have hcongr : fibreMass R w = ∫⁻ z in Ioi z₀, ENNReal.ofReal (z ^ (-3 : ℝ)) := by
    rw [fibreMass, ← hz₀def]
    refine setLIntegral_congr_fun measurableSet_Ioi fun z hz => ?_
    have hzpos : 0 < z := lt_trans hz₀ hz
    rw [Real.rpow_neg hzpos.le, show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num,
      Real.rpow_natCast, one_div]
  rw [hcongr]
  -- the Bochner integral is honestly integrable, so `ofReal` commutes with it
  have hint : IntegrableOn (fun z : ℝ => z ^ (-3 : ℝ)) (Ioi z₀) volume :=
    integrableOn_Ioi_rpow_of_lt (by norm_num) hz₀
  have hnonneg : (0 : ℝ → ℝ) ≤ᵐ[volume.restrict (Ioi z₀)] fun z : ℝ => z ^ (-3 : ℝ) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
    exact Real.rpow_nonneg (lt_trans hz₀ hz).le _
  rw [← ofReal_integral_eq_lintegral_ofReal hint hnonneg, integral_Ioi_rpow_neg_three hz₀,
    hz₀def, Real.sq_sqrt hpos.le]

end QOU.Archimedean.HyperbolicVolume
