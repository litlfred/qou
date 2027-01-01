import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelLe

/-!
# The decay of the integrand, uniformly in the parameters

One step of `PowerStateIntegral.lean`.

Archimedean step: T3 powKernel_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Filter Topology

/-- The kernel decays exponentially along a good line, uniformly near `(ζ₀, b₀)`. -/
theorem powKernel_bound {A D : ℕ} {h : ℝ} {b₀ ζ₀ : ℂ} (hb0 : b₀ ≠ 0) (hg : GoodLine h b₀)
    (hζ : InStrip A D h b₀ ζ₀) :
    ∃ η > 0, ∃ C, ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, b₀), ∀ y : ℝ,
      ‖powKernel A D p.2 p.1 (h + y * I)‖ ≤ C * Real.exp (-(η * |y|)) := by
  obtain ⟨C, hC, hE⟩ := hg.1
  set d := stripGap A D h b₀ ζ₀
  have hd : 0 < d := lt_min hζ.1 hζ.2
  have cQ : ContinuousAt (fun p : ℂ × ℂ => p.2 + p.2⁻¹) (ζ₀, b₀) :=
    continuousAt_snd.add (continuousAt_snd.inv₀ hb0)
  have cQr := continuous_re.continuousAt.comp cQ
  have cz : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (ζ₀, b₀) := by fun_prop
  have k1 : ContinuousAt (fun p : ℂ × ℂ => powConst A D p.2 p.1 h) (ζ₀, b₀) := by
    unfold powConst
    refine ContinuousAt.mul (continuousAt_const.add ((continuous_norm.continuousAt.comp
      (continuous_exp.continuousAt.comp ?_)).pow _)) (Real.continuous_exp.continuousAt.comp
        (ContinuousAt.add (continuousAt_const.mul (continuousAt_const.mul (continuousAt_const.mul
          (continuous_abs.continuousAt.comp (continuous_im.continuousAt.comp cQ))))) (by fun_prop)))
    exact continuousAt_const.mul
      ((((continuousAt_snd.pow 2).add ((continuousAt_snd.inv₀ hb0).pow 2)).add
        continuousAt_const).div_const _)
  have ev : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, b₀), d / 2 < stripGap A D h p.2 p.1 := by
    have : ContinuousAt (fun p : ℂ × ℂ => stripGap A D h p.2 p.1) (ζ₀, b₀) :=
      ((continuousAt_const.mul ((cQr.div_const _).sub continuousAt_const)).add cz).min
        ((continuousAt_const.mul ((cQr.div_const _).sub continuousAt_const)).sub cz)
    exact this.eventually (lt_mem_nhds (half_lt_self hd))
  refine ⟨2 * Real.pi * (d / 2), by have := Real.pi_pos; positivity,
    C ^ (A + D) * (powConst A D b₀ ζ₀ h + 1), ?_⟩
  filter_upwards [(continuous_snd.tendsto (ζ₀, b₀)).eventually hE, ev,
    k1.eventually (gt_mem_nhds (lt_add_one _))] with p hE hd' m1 y
  refine (powKernel_le (hd'.le.trans (min_le_left _ _)) (hd'.le.trans (min_le_right _ _))
    (hE y).1 (hE y).2).trans ?_
  have := m1.le
  gcongr

end Complex.Faddeev
