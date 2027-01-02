import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.LogSinQuarterLeLogCosQuarter

/-!
# `WhiteheadMajorantRate`, step 6 of 14: `whiteheadRho_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 whiteheadRho_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The ρ brick.**  `ρ(c) = 4·clausen(c/2) − clausen c` is monotone on
    `[0, π]` (derivative `log(2cos(c/4)) − log(2sin(c/4)) ≥ 0`), so it is at
    most its endpoint value `ρ(π) = 4·clausen(π/2)`. -/
theorem whiteheadRho_le {c : ℝ} (h0 : 0 ≤ c) (h2 : c ≤ π) :
    4 * clausen (c / 2) - clausen c ≤ 4 * clausen (π / 2) := by
  have hpi := Real.pi_pos
  set ρ : ℝ → ℝ := fun t => 4 * clausen (t / 2) - clausen t with hρdef
  have hcont : Continuous ρ := by
    have h1 : Continuous fun t : ℝ => clausen (t / 2) :=
      continuous_clausen.comp (continuous_id.div_const 2)
    exact (continuous_const.mul h1).sub continuous_clausen
  have hderiv : ∀ t ∈ Set.Ioo (0:ℝ) π,
      HasDerivAt ρ (-2 * Real.log (2 * Real.sin (t / 4))
        + Real.log (2 * Real.sin (t / 2))) t := by
    intro t ht
    have hlin : HasDerivAt (fun s : ℝ => s / 2) (1 / 2) t := by
      simpa using (hasDerivAt_id t).div_const 2
    have hd1 := (hasDerivAt_clausen (θ := t / 2)
      (by linarith [ht.1]) (by linarith [ht.2])).comp t hlin
    have hd2 := hasDerivAt_clausen (θ := t) ht.1 (by linarith [ht.2])
    have hcomb := (hd1.const_mul (4:ℝ)).sub hd2
    convert hcomb using 1
    all_goals try (funext xx; (try simp only [Pi.sub_apply, Pi.mul_apply, Function.comp_apply, hρdef]) <;> first | rfl | ring1)
    rw [show t / 2 / 2 = t / 4 by ring]
    ring
  have hmono : MonotoneOn ρ (Set.Icc 0 π) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) hcont.continuousOn ?_ ?_
    · rw [interior_Icc]
      intro t ht
      exact (hderiv t ht).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hderiv t ht).deriv,
        log_two_sin_half_split ht.1 (by linarith [ht.2])]
      linarith [log_sin_quarter_le_log_cos_quarter ht.1 (le_of_lt ht.2)]
  have hend : ρ π = 4 * clausen (π / 2) := by
    simp only [hρdef, clausen_pi]
    ring
  have := hmono ⟨h0, h2⟩ ⟨by linarith, le_refl _⟩ h2
  rw [hend] at this
  exact this

end QOU.Knot.FigureEightVolume
