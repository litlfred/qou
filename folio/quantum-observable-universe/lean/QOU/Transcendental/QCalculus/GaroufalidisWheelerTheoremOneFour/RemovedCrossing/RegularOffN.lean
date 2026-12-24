/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedCrossing.GoodNNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `regularOffN`

The product extends across the positive real axis.

Archimedean step: T3 `regularOffN`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem regularOffN [Nonempty ι] {N : ℕ} {x : LineParam ι} {τ₀ : ℂ} (h1 : ∀ᶠ q in 𝓝 ((x, τ₀) : StateParam ι), OffTruePolesN N q) : RegularOff (splitIntegralN (ι := ι) N) τ₀ x := by
  rw [nhds_prod_eq] at h1
  obtain ⟨pa, ha, basePoint, hb, hab⟩ := Filter.eventually_prod_iff.1 h1
  obtain ⟨R, hR, hR'⟩ := Metric.eventually_nhds_iff_ball.1 ha
  obtain ⟨d, hd, hd'⟩ := Metric.eventually_nhds_iff_ball.1 hb
  refine ⟨R, hR, d / 2, by positivity, fun x' hx' τ hτ hi => ?_⟩
  have h2 := splitIntegralN_ana (hab (hR' x' hx') (hd' τ (closedBall_subset_ball (by linarith) hτ))) hi
  refine ⟨h2.continuousAt, fun v => ?_⟩
  exact h2.an0.2 (fun ζ : ℂ => ((x' + ζ • v, τ) : StateParam ι)) 0 ((analyticAt_const.add (analyticAt_id.smul analyticAt_const)).prod analyticAt_const) (by simp)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
