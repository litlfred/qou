import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.WhiteheadRhoLe

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `WhiteheadMajorantRate`, step 7 of 14: `whiteheadPsi1D_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 whiteheadPsi1D_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The ψ brick.**  `ψ(u) = clausen u + 4·clausen(π − u/2)` is monotone on
    `[0, π]` (same derivative sign as ρ after `sin(π/2 − u/4) = cos(u/4)`),
    so it is at most its endpoint value `ψ(π) = 4·clausen(π/2)`. -/
theorem whiteheadPsi1D_le {u : ℝ} (h0 : 0 ≤ u) (h2 : u ≤ π) :
    clausen u + 4 * clausen (π - u / 2) ≤ 4 * clausen (π / 2) := by
  have hpi := Real.pi_pos
  set ψ : ℝ → ℝ := fun t => clausen t + 4 * clausen (π - t / 2) with hψdef
  have hcont : Continuous ψ := by
    have h1 : Continuous fun t : ℝ => clausen (π - t / 2) :=
      continuous_clausen.comp (continuous_const.sub (continuous_id.div_const 2))
    exact continuous_clausen.add (continuous_const.mul h1)
  have hderiv : ∀ t ∈ Set.Ioo (0:ℝ) π,
      HasDerivAt ψ (-Real.log (2 * Real.sin (t / 2))
        + 2 * Real.log (2 * Real.sin (π / 2 - t / 4))) t := by
    intro t ht
    have hd1 := hasDerivAt_clausen (θ := t) ht.1 (by linarith [ht.2])
    have hlin : HasDerivAt (fun s : ℝ => π - s / 2) (-(1 / 2)) t := by
      simpa [Pi.sub_def] using (hasDerivAt_const t π).sub ((hasDerivAt_id t).div_const 2)
    have hd2 := (hasDerivAt_clausen (θ := π - t / 2)
      (by linarith [ht.2]) (by linarith [ht.1])).comp t hlin
    have hcomb := hd1.add (hd2.const_mul (4:ℝ))
    convert hcomb using 1
    all_goals try (rw [hψdef]; funext xx; simp only [Pi.add_apply, Function.comp_apply]; done)
    rw [show (π - t / 2) / 2 = π / 2 - t / 4 by ring]
    ring
  have hmono : MonotoneOn ψ (Set.Icc 0 π) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) hcont.continuousOn ?_ ?_
    · rw [interior_Icc]
      intro t ht
      exact (hderiv t ht).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hderiv t ht).deriv, Real.sin_pi_div_two_sub,
        log_two_sin_half_split ht.1 (by linarith [ht.2])]
      linarith [log_sin_quarter_le_log_cos_quarter ht.1 (le_of_lt ht.2)]
  have hend : ψ π = 4 * clausen (π / 2) := by
    simp only [hψdef, clausen_pi, show π - π / 2 = π / 2 by ring]
    ring
  have := hmono ⟨h0, h2⟩ ⟨by linarith, le_refl _⟩ h2
  rw [hend] at this
  exact this

end QOU.Knot.FigureEightVolume
