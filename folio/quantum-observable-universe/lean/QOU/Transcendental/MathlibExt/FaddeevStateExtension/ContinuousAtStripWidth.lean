import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs

/-!
# `FaddeevStateExtension`, step 5 of 8: `continuousAt_stripWidth`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 continuousAt_stripWidth
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

theorem continuousAt_stripWidth {b : ℂ} (hb : b ≠ 0) : ContinuousAt stripWidth b := by
  have h1 : ContinuousAt (fun b : ℂ => b⁻¹.re) b :=
    continuous_re.continuousAt.comp (continuousAt_inv₀ hb)
  have h2 : ContinuousAt (fun b : ℂ => (b + b⁻¹).re) b :=
    continuous_re.continuousAt.comp (continuousAt_id.add (continuousAt_inv₀ hb))
  exact (h2.div_const 2).add (continuous_re.continuousAt.min h1)

end Complex.Faddeev
