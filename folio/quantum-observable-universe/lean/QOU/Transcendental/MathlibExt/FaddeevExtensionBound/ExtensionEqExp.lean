import QOU.Transcendental.MathlibExt.FaddeevStateIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd

/-!
# `FaddeevExtensionBound`, step 2 of 5: `extension_eq_exp`

One archimedean step per module; the overview is in `FaddeevExtensionBound.lean`.

Archimedean step: T2 extension_eq_exp
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- In its strip the extension is `e^{−I}`, with one height for all `b` near `b₀`. -/
theorem extension_eq_exp {b₀ : ℂ} (hb : 0 < b₀.re) : ∃ c, LineBelow c b₀ ∧ LineBelow c b₀⁻¹ ∧
    ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, 0 < w.re → w.re < b.re + b⁻¹.re →
      extension b w = exp (-faddeevIntegral c b w) := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨g, g'⟩ := lineBelow_height hb
  refine ⟨height b₀, g, g', ?_⟩
  filter_upwards [g.eventually, (continuousAt_inv₀ hb0).eventually g'.eventually] with b k k' w h0 h1
  have hbr := k.2.1
  obtain ⟨l, l'⟩ := lineBelow_height hbr
  rw [extension_eq hbr (m := 0) (by simpa using h0) (by simp), shiftLeft]
  simp only [Finset.range_zero, Finset.prod_empty, div_one, Nat.cast_zero, zero_mul, add_zero]
  rw [halfPlaneValue_eq hbr h0 (n := 0) ⟨by simpa using h0, by simpa using h1⟩, shiftRight]
  simp only [Finset.range_zero, Finset.prod_empty, mul_one, Nat.cast_zero, zero_mul, sub_zero]
  exact expNegIntegral_height l l' k k' h0 h1

end Complex.Faddeev
