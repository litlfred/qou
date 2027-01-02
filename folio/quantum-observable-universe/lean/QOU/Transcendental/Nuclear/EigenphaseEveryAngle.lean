import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Nuclear.EigenphaseAnyAngle

/-!
# Every real angle is an eigenphase of an element of `H₃(q)`

`QOU.QBeta.EigenphaseAnyAngle` shows that each point of the conic `s² = 2 t − m t²`, `m = h² + 3`,
gives an element of `H₃(q)` that acts on the two-dimensional representation as a rotation with cosine
`1 − m t`. Here the conic is parametrised by a real angle `θ`, with `t = (1 − cos θ) / m` and
`s = sin θ / √m`. So for real `q ≠ 0` and every real `θ` there is an element with trace `2 cos θ` that
satisfies `T² − 2 cos θ T + 1 = 0`, in particular for `θ = (z − 1) h / 2`. The coefficients are real
functions of `q`; by `QOU.Transcendental.CosResummationNoGo.no_hecke_element_trace_eq` they cannot be
rational for that `θ`.

Archimedean step: the sine and cosine of a real angle, and `√m`. Bean qou-pdix.
-/

namespace QOU.Transcendental.EigenphaseEveryAngle

open QOU.QBeta.EigenphaseAnyAngle QOU.QuarkState QOU.QuarkState.NucleonPhotonColourWeights

/-- **Every real angle occurs.** For real `q ≠ 0` and every real `θ` there are `s, t` on the conic
`s² = 2 t − (h² + 3) t²` with `1 − (h² + 3) t = cos θ`. On the two-dimensional representation the turn
`T` with these `s, t` has trace `2 cos θ` and satisfies `T² − 2 cos θ T + 1 = 0`, so its eigenvalues are
`e^{± i θ}`. -/
theorem exists_turn_trace_eq {q : ℝ} (hq : q ≠ 0) (θ : ℝ) :
    ∃ s t : ℝ, s ^ 2 = 2 * t - ((q - q⁻¹) ^ 2 + 3) * t ^ 2 ∧
      1 - ((q - q⁻¹) ^ 2 + 3) * t = Real.cos θ ∧
      (rho q (turnNF (q - q⁻¹) s t)).trace = 2 * Real.cos θ ∧
      rho q (turnNF (q - q⁻¹) s t) * rho q (turnNF (q - q⁻¹) s t)
        - (2 * Real.cos θ) • rho q (turnNF (q - q⁻¹) s t) + 1 = 0 := by
  have hm : 0 < (q - q⁻¹) ^ 2 + 3 := by positivity
  have hc : 1 - ((q - q⁻¹) ^ 2 + 3) * ((1 - Real.cos θ) / ((q - q⁻¹) ^ 2 + 3)) = Real.cos θ := by
    rw [mul_div_cancel₀ _ hm.ne']; ring
  have hs : (Real.sin θ / √((q - q⁻¹) ^ 2 + 3)) ^ 2 =
      2 * ((1 - Real.cos θ) / ((q - q⁻¹) ^ 2 + 3)) -
        ((q - q⁻¹) ^ 2 + 3) * ((1 - Real.cos θ) / ((q - q⁻¹) ^ 2 + 3)) ^ 2 := by
    rw [div_pow, Real.sq_sqrt hm.le, Real.sin_sq]
    generalize (q - q⁻¹) ^ 2 + 3 = m at hm
    field_simp
    ring
  refine ⟨_, _, hs, hc, by rw [trace_rho_eq_chi21 q hq, chi21_turn, hc], ?_⟩
  have h := rho_turn_quadratic hq.isUnit (by rw [Ring.inverse_eq_inv']; exact hs)
  rw [Ring.inverse_eq_inv', hc] at h
  exact h

end QOU.Transcendental.EigenphaseEveryAngle
