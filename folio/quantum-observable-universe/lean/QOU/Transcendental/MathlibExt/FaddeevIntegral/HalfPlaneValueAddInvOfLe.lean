/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtHalfPlaneValue
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAddInvOfLt

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `halfPlaneValue_add_inv_of_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The shift equation by `1/b` for `0 < Re w ≤ Re b`, by continuity. -/
theorem halfPlaneValue_add_inv_of_le (hb : 0 < b.re) (h0 : 0 < w.re) (h1 : w.re ≤ b.re) :
    halfPlaneValue b (w + b⁻¹) = (1 - expMul b⁻¹ w) * halfPlaneValue b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hr : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hc : ∀ v : ℂ, 0 < v.re → ContinuousAt (halfPlaneValue b) v := fun v hv =>
    ContinuousAt.comp (g := fun p : ℂ × ℂ => halfPlaneValue p.2 p.1) (f := fun v : ℂ => (v, b))
      (analyticAt_halfPlaneValue hb hv).continuousAt (by fun_prop)
  have hl : Tendsto (fun t : ℝ => w - t) (𝓝[>] 0) (𝓝 w) := by
    have : Tendsto (fun t : ℝ => w - t) (𝓝 0) (𝓝 (w - (0:ℝ))) := Continuous.tendsto (by fun_prop) 0
    rw [ofReal_zero, sub_zero] at this; exact this.mono_left nhdsWithin_le_nhds
  have cl : ContinuousAt (fun v => halfPlaneValue b (v + b⁻¹)) w :=
    ContinuousAt.comp (g := halfPlaneValue b) (f := fun v => v + b⁻¹) (hc _ (by rw [add_re]; linarith)) (by fun_prop)
  have cr : ContinuousAt (fun v => (1 - expMul b⁻¹ v) * halfPlaneValue b v) w :=
    (by unfold expMul; fun_prop : ContinuousAt (fun v => 1 - expMul b⁻¹ v) w).mul (hc _ h0)
  refine tendsto_nhds_unique_of_eventuallyEq (cl.tendsto.comp hl) (cr.tendsto.comp hl) ?_
  filter_upwards [Ioo_mem_nhdsGT h0] with t ht
  exact halfPlaneValue_add_inv_of_lt hb (by simpa using ht.2) (by simp; linarith [ht.1])

end Complex.Faddeev
