import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.LogKashaevLeLogAdd

/-!
# `FigureEightVolumeSaddle`, step 8 of 10: `neg_Cl_2_pi_div_three_le`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **Saddle brick E3c — the global minimum of `Cl₂` (sorry-free).** On
    `[0, 2π]`, `Cl₂(θ) ≥ −Cl₂(π/3)`. Compactness gives a minimiser; it is
    interior (the endpoints give `0`, but `Cl₂(5π/3) = −Cl₂(π/3) < 0` by E2+E3b);
    interior minimisers are critical (`IsLocalMin.deriv_eq_zero` +
    `hasDerivAt_cl_2`), so by E3a the minimiser is `π/3` or `5π/3`; positivity
    (E3b) rules out `π/3`. Hence the minimum is `Cl₂(5π/3) = −Cl₂(π/3)`.
    (bean qou-yzs2) -/
theorem neg_Cl_2_pi_div_three_le {θ : ℝ} (hθ : θ ∈ Set.Icc (0 : ℝ) (2 * π)) :
    -ClausenFunctionMathlibFiller.Cl_2 (π / 3) ≤ ClausenFunctionMathlibFiller.Cl_2 θ := by
  have hpi := Real.pi_pos
  obtain ⟨θ₀, hθ₀mem, hmin⟩ :=
    (isCompact_Icc (a := (0 : ℝ)) (b := 2 * π)).exists_isMinOn
      (Set.nonempty_Icc.mpr (by linarith)) QOU.Knot.continuous_Cl_2.continuousOn
  have h53 : ClausenFunctionMathlibFiller.Cl_2 (5 * π / 3) = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
    have h := QOU.Knot.Cl_2_two_pi_sub (π / 3)
    rw [show 2 * π - π / 3 = 5 * π / 3 by ring] at h
    exact h
  have hminle : ClausenFunctionMathlibFiller.Cl_2 θ₀ ≤ -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
    have h5mem : (5 * π / 3 : ℝ) ∈ Set.Icc (0 : ℝ) (2 * π) := ⟨by linarith, by linarith⟩
    have := hmin h5mem
    simp only [Set.mem_setOf_eq] at this
    rwa [h53] at this
  have hneg : ClausenFunctionMathlibFiller.Cl_2 θ₀ < 0 := by
    linarith [QOU.Knot.Cl_2_pi_div_three_pos]
  have h00 : θ₀ ≠ 0 := by
    intro h; rw [h, ClausenFunctionMathlibFiller.Cl_2_zero] at hneg; linarith
  have h2p : θ₀ ≠ 2 * π := by
    intro h; rw [h, ClausenFunctionMathlibFiller.Cl_2_two_pi] at hneg; linarith
  have hint : θ₀ ∈ Set.Ioo (0 : ℝ) (2 * π) :=
    ⟨lt_of_le_of_ne hθ₀mem.1 (Ne.symm h00), lt_of_le_of_ne hθ₀mem.2 h2p⟩
  have hloc : IsLocalMin ClausenFunctionMathlibFiller.Cl_2 θ₀ :=
    hmin.isLocalMin (Icc_mem_nhds hint.1 hint.2)
  have hd := QOU.Knot.hasDerivAt_cl_2 hint.1 hint.2
  have hderiv0 : -Real.log (2 * Real.sin (θ₀ / 2)) = 0 := by
    rw [← hd.deriv]
    exact hloc.deriv_eq_zero
  have hspos : 0 < 2 * Real.sin (θ₀ / 2) := by
    have := Real.sin_pos_of_pos_of_lt_pi
      (by linarith [hint.1] : 0 < θ₀ / 2) (by linarith [hint.2] : θ₀ / 2 < π)
    linarith
  have hcrit : 2 * Real.sin (θ₀ / 2) = 1 := by
    have hlog0 : Real.log (2 * Real.sin (θ₀ / 2)) = 0 := by linarith
    have h := congrArg Real.exp hlog0
    rwa [Real.exp_log hspos, Real.exp_zero] at h
  rcases (saddle_critical_point_two_pi hint.1 hint.2).mp hcrit with h13 | h53'
  · exfalso
    rw [h13] at hneg
    linarith [QOU.Knot.Cl_2_pi_div_three_pos]
  · have hval : ClausenFunctionMathlibFiller.Cl_2 θ₀ = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
      rw [h53']; exact h53
    calc -ClausenFunctionMathlibFiller.Cl_2 (π / 3) = ClausenFunctionMathlibFiller.Cl_2 θ₀ := hval.symm
      _ ≤ ClausenFunctionMathlibFiller.Cl_2 θ := hmin hθ

end QOU.Knot.FigureEightVolume
