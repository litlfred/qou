import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.QThetaCThreeSteps

/-!
# Orders of the theta function of a rescaled variable

`w ↦ θ_P (w / a)` is analytic off zero, with simple zeros only.

Archimedean step: T3 qThetaC_div_order
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles

namespace QOU.QBeta.C1Analytic

/-- For `a, z ≠ 0` the function `w ↦ θ_P (w / a)` is analytic at `z`; it has order `1` there if it vanishes and order `0` if not. -/
theorem qThetaC_div_order {P : ℝ} (hP : 1 < P) {a z : ℂ} (ha : a ≠ 0) (hz : z ≠ 0) :
    AnalyticAt ℂ (fun w => qThetaC P (w / a)) z ∧
      (qThetaC P (z / a) = 0 → meromorphicOrderAt (fun w => qThetaC P (w / a)) z = 1) ∧
      (qThetaC P (z / a) ≠ 0 → meromorphicOrderAt (fun w => qThetaC P (w / a)) z = 0) := by
  have hza : z / a ≠ 0 := div_ne_zero hz ha
  have hθ : AnalyticAt ℂ (qThetaC P) (z / a) :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton _ hza
  have hdiv : AnalyticAt ℂ (fun w : ℂ => w / a) z := analyticAt_id.div analyticAt_const ha
  have hcomp : AnalyticAt ℂ (fun w => qThetaC P (w / a)) z := hθ.comp_of_eq hdiv rfl
  refine ⟨hcomp, fun h0 => ?_, fun h0 => ?_⟩
  · obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP _ hza).mp h0
    have hord : analyticOrderAt (qThetaC P) (z / a) = ((1 : ℕ) : ℕ∞) := by
      rw [hk]; exact_mod_cast qThetaC_analyticOrderAt_neg_zpow P hP k
    obtain ⟨g, hg, hg0, he⟩ := hθ.analyticOrderAt_eq_natCast.mp hord
    have h1 : meromorphicOrderAt (fun w => qThetaC P (w / a)) z = ((1 : ℤ) : WithTop ℤ) := by
      refine (meromorphicOrderAt_eq_int_iff hcomp.meromorphicAt).mpr
        ⟨fun w => a⁻¹ * g (w / a), analyticAt_const.mul (hg.comp_of_eq hdiv rfl), mul_ne_zero (inv_ne_zero ha) hg0, ?_⟩
      refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
      filter_upwards [hdiv.continuousAt.eventually he] with w hw
      rw [hw, pow_one, zpow_one, smul_eq_mul, smul_eq_mul]
      ring
    exact h1
  · have h1 : meromorphicOrderAt (fun w => qThetaC P (w / a)) z = ((0 : ℤ) : WithTop ℤ) :=
      (meromorphicOrderAt_eq_int_iff hcomp.meromorphicAt).mpr
        ⟨fun w => qThetaC P (w / a), hcomp, h0, Filter.Eventually.of_forall fun w => by simp⟩
    exact h1

end QOU.QBeta.C1Analytic
