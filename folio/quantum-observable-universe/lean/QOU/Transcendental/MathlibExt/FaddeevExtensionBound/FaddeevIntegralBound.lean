import QOU.Transcendental.MathlibExt.FaddeevStateIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd

/-!
# `FaddeevExtensionBound`, step 1 of 5: `faddeevIntegral_bound`

One archimedean step per module; the overview is in `FaddeevExtensionBound.lean`.

Archimedean step: T2 faddeevIntegral_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- Faddeev's integral is bounded above any height, away from the edges of its strip. -/
theorem faddeevIntegral_bound {c : ℝ} {b₀ : ℂ} (h : LineBelow c b₀) (h' : LineBelow c b₀⁻¹) {δ : ℝ}
    (hδ : 0 < δ) (Y : ℝ) : ∃ C, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, δ ≤ w.re → w.re + δ ≤ b.re + b⁻¹.re →
      -Y ≤ w.im → ‖faddeevIntegral c b w‖ ≤ C := by
  obtain ⟨κ, hκ, hb⟩ := (kernelFamily_faddeev h h').bound
  refine ⟨κ * Real.exp (Y * c) * ∫ x : ℝ, Real.exp (-(δ * |x|)), ?_⟩
  filter_upwards [hb] with b hb w h1 h2 h3
  refine (norm_integral_le_of_norm_le
    ((RamanujanMaster.integrable_exp_neg_mul_abs hδ).const_mul (κ * Real.exp (-(w.im * c))))
    (Eventually.of_forall fun x => norm_integrand_le (hb x).1 (hb x).2 h1 h2 hκ)).trans ?_
  rw [integral_const_mul]
  have hI : 0 ≤ ∫ x : ℝ, Real.exp (-(δ * |x|)) := integral_nonneg fun x => (Real.exp_pos _).le
  have := h.1
  gcongr
  nlinarith

end Complex.Faddeev
