/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.ContinuousAtCosRoot

/-!
# The equations of the two ideal tetrahedra of the figure-eight knot near a solution

Archimedean step: T3 `IsShapes.eventually`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- The shape `e^{-u-φ}` of the first ideal tetrahedron of the figure-eight knot complement. -/
noncomputable def shapeOne (u : ℂ) : ℂ := exp (-u - phiC u)

/-- The shape `1 - e^{φ-u}` of the second ideal tetrahedron of the figure-eight knot complement. -/
noncomputable def shapeTwo (u : ℂ) : ℂ := 1 - exp (phiC u - u)

/-- Both shapes have positive imaginary part, and the principal logarithms satisfy the gluing
equation and the equation for the meridian exactly, not only modulo `2πi`. -/
def IsShapes (u : ℂ) : Prop :=
  AnalyticAt ℂ phiC u ∧ 0 < (shapeOne u).im ∧ 0 < (shapeTwo u).im ∧
    log (shapeOne u) = -u - phiC u ∧ log (1 - shapeTwo u) = phiC u - u ∧
      log (1 - shapeOne u) + log (shapeTwo u) = -u

/-- The equations hold in a neighbourhood of each point at which they hold. -/
theorem IsShapes.eventually {u₀ : ℂ} (h : IsShapes u₀) : ∀ᶠ u in 𝓝 u₀, IsShapes u := by
  obtain ⟨h0, h1, h2, h3, h4, h5⟩ := h
  have hp := Real.pi_pos
  have hc : ContinuousAt phiC u₀ := h0.continuousAt
  have c1 : ContinuousAt (fun u : ℂ => -u - phiC u) u₀ := continuousAt_neg.sub hc
  have c2 : ContinuousAt (fun u : ℂ => phiC u - u) u₀ := hc.sub continuousAt_id
  have k1 : ContinuousAt shapeOne u₀ := continuous_exp.continuousAt.comp c1
  have k2 : ContinuousAt shapeTwo u₀ :=
    continuousAt_const.sub (continuous_exp.continuousAt.comp c2)
  have v1 : -Real.pi < (-u₀ - phiC u₀).im ∧ (-u₀ - phiC u₀).im < Real.pi := by
    rw [← h3, log_im]
    exact ⟨neg_pi_lt_arg _, (arg_lt_pi_iff.2 (Or.inr h1.ne'))⟩
  have n2 : (1 - shapeTwo u₀).im ≠ 0 := by
    rw [sub_im, one_im, zero_sub]
    exact neg_ne_zero.2 h2.ne'
  have n1 : (1 - shapeOne u₀).im ≠ 0 := by
    rw [sub_im, one_im, zero_sub]
    exact neg_ne_zero.2 h1.ne'
  have v2 : -Real.pi < (phiC u₀ - u₀).im ∧ (phiC u₀ - u₀).im < Real.pi := by
    rw [← h4, log_im]
    exact ⟨neg_pi_lt_arg _, (arg_lt_pi_iff.2 (Or.inr n2))⟩
  have c3 : ContinuousAt (fun u => (log (1 - shapeOne u) + log (shapeTwo u) + u).im) u₀ :=
    continuous_im.continuousAt.comp ((((continuousAt_const.sub k1).clog (Or.inr n1)).add
      (k2.clog (Or.inr h2.ne'))).add continuousAt_id)
  have v3 : (log (1 - shapeOne u₀) + log (shapeTwo u₀) + u₀).im = 0 := by rw [h5]; simp
  filter_upwards [h0.eventually_analyticAt,
    (continuous_im.continuousAt.comp k1).eventually (lt_mem_nhds h1),
    (continuous_im.continuousAt.comp k2).eventually (lt_mem_nhds h2),
    (continuous_im.continuousAt.comp c1).eventually (Ioo_mem_nhds v1.1 v1.2),
    (continuous_im.continuousAt.comp c2).eventually (Ioo_mem_nhds v2.1 v2.2),
    c3.eventually (Ioo_mem_nhds (a := -Real.pi) (b := Real.pi)
      (by beta_reduce; rw [v3]; linarith) (by beta_reduce; rw [v3]; linarith))]
    with u e0 e1 e2 e3 e4 e5
  refine ⟨e0, e1, e2, log_exp e3.1 e3.2.le, ?_, ?_⟩
  · rw [shapeTwo, sub_sub_cancel]; exact log_exp e4.1 e4.2.le
  · have n1 : 1 - shapeOne u ≠ 0 := fun h => by
      have := congrArg im h
      simp only [sub_im, one_im, zero_im, zero_sub, neg_eq_zero] at this
      exact absurd this e1.ne'
    have n2 : shapeTwo u ≠ 0 := fun h => by
      have := congrArg im h
      exact absurd this e2.ne'
    have hx : exp (log (1 - shapeOne u) + log (shapeTwo u) + u) = 1 := by
      rw [Complex.exp_add, Complex.exp_add, exp_log n1, exp_log n2, shapeOne, shapeTwo]
      have q1 := cosh_phiC u
      rw [cosh, cosh] at q1
      have q2 : exp u * exp (-u) = 1 := by rw [← Complex.exp_add]; simp
      have q3 : exp (phiC u) * exp (-phiC u) = 1 := by rw [← Complex.exp_add]; simp
      rw [sub_eq_add_neg (-u), sub_eq_add_neg (phiC u) u, Complex.exp_add, Complex.exp_add]
      linear_combination -2 * q1 + (exp (-u) - exp (-phiC u) - exp (phiC u)) * q2 +
        exp (-u) * (exp u * exp (-u)) * q3
    have hl := log_exp e5.1 e5.2.le
    rw [hx, log_one] at hl
    linear_combination -hl

end MathlibExt.MurakamiYokota
