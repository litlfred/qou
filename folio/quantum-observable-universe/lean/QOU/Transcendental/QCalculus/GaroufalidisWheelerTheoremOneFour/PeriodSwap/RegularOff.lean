/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PeriodSwap.SplitIntegralAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `regularOff`

Exchange of the periods, and the continuation to the lower half plane.

Archimedean step: T3 `regularOff`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem regularOff [Nonempty ι] {x : LineParam ι} {τ₀ : ℂ} (hs : τ₀ ∈ slitPlane) (h : OffTruePoles ((x, τ₀) : StateParam ι)) : RegularOff (splitIntegral (ι := ι)) τ₀ x := by
  have h1 := h.eventually hs
  rw [nhds_prod_eq] at h1
  obtain ⟨pa, ha, basePoint, hb, hab⟩ := Filter.eventually_prod_iff.1 h1
  obtain ⟨R, hR, hR'⟩ := Metric.eventually_nhds_iff_ball.1 ha
  obtain ⟨d, hd, hd'⟩ := Metric.eventually_nhds_iff_ball.1 hb
  refine ⟨R, hR, d / 2, by positivity, fun x' hx' τ hτ hi => ?_⟩
  have h2 := splitIntegral_ana (hab (hR' x' hx') (hd' τ (closedBall_subset_ball (by linarith) hτ))) hi
  refine ⟨h2.continuousAt, fun v => ?_⟩
  exact h2.an0.2 (fun ζ : ℂ => ((x' + ζ • v, τ) : StateParam ι)) 0 ((analyticAt_const.add (analyticAt_id.smul analyticAt_const)).prod analyticAt_const) (by simp)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
