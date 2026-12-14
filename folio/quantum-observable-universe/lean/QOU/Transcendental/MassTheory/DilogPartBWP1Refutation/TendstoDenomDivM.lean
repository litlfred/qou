import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoLogDivSelfAtTop

/-!
# `DilogPartBWP1Refutation`, step 17 of 24: `tendsto_denom_div_m`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_denom_div_m
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `(m+e^{−m})/m → 1`. -/
theorem tendsto_denom_div_m :
    Tendsto (fun m : ℕ => ((m : ℝ) + Real.exp (-(m : ℝ))) / (m : ℝ)) atTop (𝓝 1) := by
  have hexp : Tendsto (fun m : ℕ => Real.exp (-(m : ℝ))) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp
      (tendsto_neg_atBot_iff.mpr (tendsto_natCast_atTop_atTop (R := ℝ)))
  have hinv : Tendsto (fun m : ℕ => ((m : ℝ))⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop (R := ℝ))
  have hquot : Tendsto (fun m : ℕ => Real.exp (-(m : ℝ)) / (m : ℝ)) atTop (𝓝 0) := by
    have := hexp.mul hinv; rw [mul_zero] at this; simpa [div_eq_mul_inv] using this
  have h1 : Tendsto (fun m : ℕ => (1 : ℝ) + Real.exp (-(m : ℝ)) / (m : ℝ)) atTop (𝓝 (1 + 0)) :=
    tendsto_const_nhds.add hquot
  rw [add_zero] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with m hm
  have hm0 : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  field_simp

end QOU.Archimedean
