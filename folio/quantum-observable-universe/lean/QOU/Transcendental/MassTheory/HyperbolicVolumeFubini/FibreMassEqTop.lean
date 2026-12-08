import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.FibreMassEq

/-!
# `HyperbolicVolumeFubini`, step 7 of 9: `fibreMass_eq_top`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T3 fibreMass_eq_top
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-! ### The disk hypothesis is the exact finiteness boundary -/

/-- **Off the open disk the fibre carries infinite mass.**

`Real.sqrt` of a non-positive number is `0`, so the chimney's floor degenerates
to `z > 0` and `∫_0^∞ dz/z³` diverges.  Proved rather than asserted, because it
is what makes `hypVolume_chimney_of_subset_disk`'s hypothesis the exact
boundary between a finite and an infinite volume, not a convenience. -/
theorem fibreMass_eq_top {R : ℝ} {w : ℝ × ℝ} (hw : R ^ 2 ≤ w.1 ^ 2 + w.2 ^ 2) :
    fibreMass R w = ⊤ := by
  have hfloor : Real.sqrt (R ^ 2 - w.1 ^ 2 - w.2 ^ 2) = 0 :=
    Real.sqrt_eq_zero_of_nonpos (by linarith)
  rw [fibreMass, hfloor]
  refine ENNReal.eq_top_of_forall_nnreal_le fun r => ?_
  -- the tail from any `ε > 0` already has mass `1/(2ε²)`; take `ε = 1/(1+r)`
  set ε : ℝ := 1 / (1 + (r : ℝ)) with hε
  have hrnn : (0 : ℝ) ≤ (r : ℝ) := r.coe_nonneg
  have hεpos : 0 < ε := by rw [hε]; positivity
  have hmono : ∫⁻ z in Ioi ε, ENNReal.ofReal (1 / z ^ 3)
      ≤ ∫⁻ z in Ioi (0 : ℝ), ENNReal.ofReal (1 / z ^ 3) :=
    lintegral_mono_set (Ioi_subset_Ioi hεpos.le)
  -- evaluate the tail exactly, by the same bridge as `fibreMass_eq`
  have htail : ∫⁻ z in Ioi ε, ENNReal.ofReal (1 / z ^ 3)
      = ENNReal.ofReal (1 / (2 * ε ^ 2)) := by
    have hcongr : ∫⁻ z in Ioi ε, ENNReal.ofReal (1 / z ^ 3)
        = ∫⁻ z in Ioi ε, ENNReal.ofReal (z ^ (-3 : ℝ)) := by
      refine setLIntegral_congr_fun measurableSet_Ioi fun z hz => ?_
      have hzpos : 0 < z := lt_trans hεpos hz
      rw [Real.rpow_neg hzpos.le, show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num,
        Real.rpow_natCast, one_div]
    have hint : IntegrableOn (fun z : ℝ => z ^ (-3 : ℝ)) (Ioi ε) volume :=
      integrableOn_Ioi_rpow_of_lt (by norm_num) hεpos
    have hnonneg : (0 : ℝ → ℝ) ≤ᵐ[volume.restrict (Ioi ε)] fun z : ℝ => z ^ (-3 : ℝ) := by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
      exact Real.rpow_nonneg (lt_trans hεpos hz).le _
    rw [hcongr, ← ofReal_integral_eq_lintegral_ofReal hint hnonneg,
      integral_Ioi_rpow_neg_three hεpos]
  -- and `1/(2ε²) = (1+r)²/2 ≥ r`
  have hval : (r : ℝ) ≤ 1 / (2 * ε ^ 2) := by
    have h1 : ε ^ 2 = 1 / (1 + (r : ℝ)) ^ 2 := by rw [hε, div_pow, one_pow]
    have hden : (0 : ℝ) < (1 + (r : ℝ)) ^ 2 := by positivity
    rw [h1]
    rw [show 2 * (1 / (1 + (r : ℝ)) ^ 2) = 2 / (1 + (r : ℝ)) ^ 2 by ring,
      one_div_div]
    rw [le_div_iff₀ (by norm_num : (0:ℝ) < 2)]
    nlinarith [sq_nonneg ((r : ℝ) - 1), sq_nonneg (r : ℝ)]
  calc (r : ENNReal) = ENNReal.ofReal (r : ℝ) := by
        simp [ENNReal.ofReal_coe_nnreal]
    _ ≤ ENNReal.ofReal (1 / (2 * ε ^ 2)) := ENNReal.ofReal_le_ofReal hval
    _ = ∫⁻ z in Ioi ε, ENNReal.ofReal (1 / z ^ 3) := htail.symm
    _ ≤ ∫⁻ z in Ioi (0 : ℝ), ENNReal.ofReal (1 / z ^ 3) := hmono

end QOU.Archimedean.HyperbolicVolume
