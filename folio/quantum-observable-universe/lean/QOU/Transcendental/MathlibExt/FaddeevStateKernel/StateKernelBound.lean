import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.StateKernelLe

/-!
# `FaddeevStateKernel`, step 5 of 7: `stateKernel_bound`

One archimedean step per module; the overview is in `FaddeevStateKernel.lean`.

Archimedean step: T2 stateKernel_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- The kernel decays exponentially along a good line, uniformly near `(ζ₀, b₀)`. -/
theorem stateKernel_bound {h : ℝ} {b₀ ζ₀ : ℂ} (hb0 : b₀ ≠ 0) (hg : GoodLine h b₀)
    (hζ : |ζ₀.re| < (b₀ + b₀⁻¹).re / 2 - h) :
    ∃ η > 0, ∃ C, ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, b₀), ∀ y : ℝ,
      ‖stateKernel p.2 p.1 (h + y * I)‖ ≤ C * Real.exp (-(η * |y|)) := by
  obtain ⟨C, hC, hE⟩ := hg.1
  set d := (b₀ + b₀⁻¹).re / 2 - h - |ζ₀.re|
  have hd : 0 < d := by simp only [d]; linarith
  have cQ : ContinuousAt (fun p : ℂ × ℂ => p.2 + p.2⁻¹) (ζ₀, b₀) :=
    continuousAt_snd.add (continuousAt_snd.inv₀ hb0)
  have k1 : ContinuousAt (fun p : ℂ × ℂ => kernelConst p.2 p.1 h) (ζ₀, b₀) := by
    unfold kernelConst
    refine ContinuousAt.mul (continuousAt_const.add (continuous_norm.continuousAt.comp
      (continuous_exp.continuousAt.comp ?_))) (Real.continuous_exp.continuousAt.comp
        (ContinuousAt.add (continuousAt_const.mul (continuous_abs.continuousAt.comp
          (continuous_im.continuousAt.comp cQ))) (by fun_prop)))
    exact continuousAt_const.mul (continuousAt_const.mul
      ((((continuousAt_snd.pow 2).add ((continuousAt_snd.inv₀ hb0).pow 2)).add
        continuousAt_const).div_const _))
  have ev : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, b₀), d / 2 < (p.2 + p.2⁻¹).re / 2 - h - |p.1.re| := by
    have : ContinuousAt (fun p : ℂ × ℂ => (p.2 + p.2⁻¹).re / 2 - h - |p.1.re|) (ζ₀, b₀) :=
      (((continuous_re.continuousAt.comp cQ).div_const _).sub continuousAt_const).sub (by fun_prop)
    exact this.eventually (lt_mem_nhds (half_lt_self hd))
  refine ⟨2 * Real.pi * (d / 2), by have := Real.pi_pos; positivity,
    C ^ 2 * (kernelConst b₀ ζ₀ h + 1), ?_⟩
  filter_upwards [(continuous_snd.tendsto (ζ₀, b₀)).eventually hE, ev,
    k1.eventually (gt_mem_nhds (lt_add_one _))] with p hE hd' m1 y
  refine (stateKernel_le hd'.le (hE y).1 (hE y).2).trans ?_
  have := m1.le
  gcongr

end Complex.Faddeev
