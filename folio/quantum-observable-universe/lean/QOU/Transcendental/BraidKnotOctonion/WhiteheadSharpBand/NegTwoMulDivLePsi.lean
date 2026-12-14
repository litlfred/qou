import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.PsiLeNegCurvMul

/-!
# `WhiteheadSharpBand`, step 7 of 24: `neg_two_mul_div_le_psi`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 neg_two_mul_div_le_psi
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Log-concavity from the other side, inside a window.**  For
`π/4 ≤ σ ≤ π/2`, `0 ≤ t ≤ τ`, `t < σ`, `2τ² < 1`:
`log sin(σ−t) − log sin(σ+t) ≥ −2t/(1 − 2τ²)`. -/
theorem neg_two_mul_div_le_psi {σ t τ : ℝ} (hσ : π / 4 ≤ σ) (hσ2 : σ ≤ π / 2)
    (ht : 0 ≤ t) (htτ : t ≤ τ) (htσ : t < σ) (hτ : 2 * τ ^ 2 < 1) :
    -(2 * t / (1 - 2 * τ ^ 2))
      ≤ Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t)) := by
  have hpi := Real.pi_pos
  have hden : 0 < 1 - 2 * τ ^ 2 := by linarith
  rcases eq_or_lt_of_le ht with h0 | htpos
  · subst h0; simp
  -- `sin²σ ≥ ½`
  have hsσ : Real.sqrt 2 / 2 ≤ Real.sin σ := by
    rw [← Real.sin_pi_div_four]
    exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) hσ2 hσ
  have hsq2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hsσ2 : 1 / 2 ≤ Real.sin σ ^ 2 := by
    have h0 : 0 ≤ Real.sqrt 2 / 2 := by positivity
    nlinarith [hsσ, h0]
  have hderiv : ∀ x ∈ Set.Icc (0:ℝ) t, HasDerivAt (psiLR σ)
      (-(Real.sin (2 * σ) / (Real.sin (σ - x) * Real.sin (σ + x)))) x := by
    intro x hx
    exact hasDerivAt_psiLR (by linarith [hx.2]) (by linarith [hx.2]) (by linarith [hx.1])
      (by linarith [hx.1])
  have hcont : ContinuousOn (psiLR σ) (Set.Icc 0 t) :=
    fun x hx => (hderiv x hx).continuousAt.continuousWithinAt
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (psiLR σ)
    (fun x => -(Real.sin (2 * σ) / (Real.sin (σ - x) * Real.sin (σ + x))))
    htpos hcont (fun x hx => hderiv x ⟨hx.1.le, hx.2.le⟩)
  -- `sin² c ≤ c² ≤ τ²`
  have hsc : Real.sin c ^ 2 ≤ τ ^ 2 := by
    have h1 : Real.sin c ≤ c := Real.sin_le hc.1.le
    have h2 : 0 ≤ Real.sin c :=
      Real.sin_nonneg_of_nonneg_of_le_pi hc.1.le (by linarith [hc.2])
    nlinarith [hc.2]
  have hpq : 1 / 2 - τ ^ 2 ≤ Real.sin (σ - c) * Real.sin (σ + c) := by
    rw [show Real.sin (σ - c) * Real.sin (σ + c) = Real.sin σ ^ 2 - Real.sin c ^ 2 by
      rw [Real.sin_sub, Real.sin_add]
      exact QOU.Core.WhiteheadBand.sin_sub_mul_sin_add_of_sq_add_sq _ _ _ _
        (Real.sin_sq_add_cos_sq σ) (Real.sin_sq_add_cos_sq c)]
    linarith
  have hpq0 : 0 < 1 / 2 - τ ^ 2 := by linarith
  have hs2 : Real.sin (2 * σ) ≤ 1 := Real.sin_le_one _
  have hs20 : 0 ≤ Real.sin (2 * σ) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hfrac : Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))
      ≤ 1 / (1 / 2 - τ ^ 2) := by
    calc Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))
        ≤ 1 / (Real.sin (σ - c) * Real.sin (σ + c)) :=
          div_le_div_of_nonneg_right hs2 (by linarith)
      _ ≤ 1 / (1 / 2 - τ ^ 2) := one_div_le_one_div_of_le hpq0 hpq
  have hslope : psiLR σ t - psiLR σ 0
      = -(Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))) * t := by
    rw [hcd, sub_zero, div_mul_cancel₀ _ htpos.ne']
  rw [psiLR_zero] at hslope
  have : psiLR σ t = Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t)) := rfl
  rw [← this]
  have hconv : 2 * t / (1 - 2 * τ ^ 2) = 1 / (1 / 2 - τ ^ 2) * t := by
    field_simp; try ring
  rw [hconv]
  nlinarith [hslope, hfrac, htpos]

end QOU.Knot.FigureEightVolume
