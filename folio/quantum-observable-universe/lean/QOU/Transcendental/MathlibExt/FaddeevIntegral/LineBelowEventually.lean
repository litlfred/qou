/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# An admissible height for `a` is admissible for all nearby parameters

Archimedean step: T3 `LineBelow.eventually`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a b : ℂ}

/-- An admissible height for `a` is admissible for all nearby parameters. -/
theorem LineBelow.eventually {c : ℝ} {a : ℂ} (h : LineBelow c a) : ∀ᶠ b in 𝓝 a, LineBelow c b := by
  have h1 : ∀ᶠ b in 𝓝 a, 0 < b.re := (continuous_re.tendsto a).eventually (lt_mem_nhds h.2.1)
  have h2 : ∀ᶠ b in 𝓝 a, 0 < 2 * Real.pi * b.re - c * normSq b := by
    have : Continuous fun b : ℂ => 2 * Real.pi * b.re - c * normSq b := by fun_prop
    exact (this.tendsto a).eventually (lt_mem_nhds (by linarith [h.2.2]))
  filter_upwards [h1, h2] with b hb1 hb2 using ⟨h.1, hb1, by linarith⟩

end Complex.Faddeev
