import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.HasDerivAtPsiLR

/-!
# `WhiteheadSharpBand`, step 6 of 24: `psi_le_neg_curv_mul`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 psi_le_neg_curv_mul
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Global strong log-concavity.**  For `0 < σ ≤ π/2` and `0 ≤ t < σ`,
`log sin(σ−t) − log sin(σ+t) ≤ −(sin 2σ / sin²σ)·t`. -/
theorem psi_le_neg_curv_mul {σ t : ℝ} (hσ : 0 < σ) (hσ2 : σ ≤ π / 2) (ht : 0 ≤ t)
    (htσ : t < σ) :
    Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t))
      ≤ -(Real.sin (2 * σ) / Real.sin σ ^ 2) * t := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le ht with h0 | htpos
  · subst h0; simp
  have hsσ : 0 < Real.sin σ := Real.sin_pos_of_pos_of_lt_pi hσ (by linarith)
  have hs2 : 0 ≤ Real.sin (2 * σ) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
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
  have hp : 0 < Real.sin (σ - c) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.2]) (by linarith [hc.1])
  have hq : 0 < Real.sin (σ + c) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
  have hpq : Real.sin (σ - c) * Real.sin (σ + c) ≤ Real.sin σ ^ 2 := by
    rw [show Real.sin (σ - c) * Real.sin (σ + c) = Real.sin σ ^ 2 - Real.sin c ^ 2 by
      rw [Real.sin_sub, Real.sin_add]
      exact QOU.Core.WhiteheadBand.sin_sub_mul_sin_add_of_sq_add_sq _ _ _ _
        (Real.sin_sq_add_cos_sq σ) (Real.sin_sq_add_cos_sq c)]
    nlinarith [sq_nonneg (Real.sin c)]
  have hfrac : Real.sin (2 * σ) / Real.sin σ ^ 2
      ≤ Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c)) :=
    div_le_div_of_nonneg_left hs2 (by positivity) hpq
  have hslope : psiLR σ t - psiLR σ 0
      = -(Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))) * t := by
    rw [hcd, sub_zero, div_mul_cancel₀ _ htpos.ne']
  rw [psiLR_zero] at hslope
  have : psiLR σ t = Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t)) := rfl
  rw [← this]
  nlinarith [hslope, hfrac, htpos]

end QOU.Knot.FigureEightVolume
