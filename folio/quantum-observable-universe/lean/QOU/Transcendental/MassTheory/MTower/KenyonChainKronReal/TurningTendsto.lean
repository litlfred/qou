import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.StepAngleLt

/-!
# `KenyonChainKronReal`, step 5 of 11: `turning_tendsto`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T2 turning_tendsto
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
/-- **The turning tends to `4 arctan q − π = 2 gd(ln q)`.** -/
theorem turning_tendsto (hq : 1 < q) :
    Tendsto (fun k => turning q (k + 1)) atTop (𝓝 (4 * Real.arctan q - π)) := by
  /- `α_k → arctan q`. -/
  have stepAngle_tendsto (hq : 1 < q) :
      Tendsto (fun k => stepAngle q (k + 1)) atTop (𝓝 (Real.arctan q)) := by
    /- `[k+2]/[k] → q²`. -/
    have stepRatio_tendsto (hq : 1 < q) :
        Tendsto (fun k => stepRatio q (k + 1)) atTop (𝓝 (q ^ 2)) := by
      have hq0 : q ≠ 0 := by positivity
      -- `[k+3]/[k+1] = q² + [2] q^{-(k+1)}/[k+1]`
      have key : ∀ k : ℕ, stepRatio q (k + 1) =
          q ^ 2 + qIntBal q 2 * ((q ^ (k + 1))⁻¹ / qIntBal q (k + 1)) := by
        intro k
        have g := step_limit_gap q (k + 1)
        rw [Ring.inverse_eq_inv', inv_pow] at g
        have p := (qIntBal_pos hq k).ne'
        simp only [stepRatio]
        rw [← mul_div_assoc, ← g]
        field_simp
        ring
      simp_rw [key]
      have hpow : Tendsto (fun k : ℕ => (q ^ (k + 1))⁻¹) atTop (𝓝 0) :=
        (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop_atTop_of_one_lt hq)).comp
          (tendsto_add_atTop_nat 1)
      have hsmall : Tendsto (fun k : ℕ => (q ^ (k + 1))⁻¹ / qIntBal q (k + 1)) atTop (𝓝 0) := by
        apply squeeze_zero (fun k => ?_) (fun k => ?_) hpow
        · exact div_nonneg (inv_nonneg.mpr (by positivity)) (qIntBal_pos hq k).le
        · exact div_le_self (inv_nonneg.mpr (by positivity)) (qIntBal_one_le hq k)
      simpa using (tendsto_const_nhds (x := q ^ 2)).add (hsmall.const_mul (qIntBal q 2))
    have h := ((Real.continuous_sqrt.tendsto _).comp (stepRatio_tendsto hq))
    rw [Real.sqrt_sq (by linarith)] at h
    exact (Real.continuous_arctan.tendsto _).comp h
  have h1 := stepAngle_tendsto hq
  have h2 : Tendsto (fun k => stepAngle q (k + 1 + 1)) atTop (𝓝 (Real.arctan q)) :=
    h1.comp (tendsto_add_atTop_nat 1)
  have := ((h1.add h2).const_mul 2).sub_const π
  unfold turning
  convert this using 2
  ring

end QOU.MassTheory.MTower.KenyonChainKron
