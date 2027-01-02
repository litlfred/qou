import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Nuclear.EigenphaseAnyAngle
import QOU.Transcendental.Nuclear.CosResummationNoGo.Alpha

/-!
# Every real angle is an eigenphase of an element of `H₃(q)`

`QOU.QBeta.EigenphaseAnyAngle` shows that each point of the conic `s² = 2 t − m t²`, `m = h² + 3`,
gives an element of `H₃(q)` that acts on the two-dimensional representation as a rotation with cosine
`1 − m t`. Here the conic is parametrised by a real angle `θ`, with `t = (1 − cos θ) / m` and
`s = sin θ / √m`. So for real `q ≠ 0` and every real `θ` there is an element with trace `2 cos θ`
(`exists_turn_trace_eq`), in particular for `θ = α(q) = (z − 1) h / 2` (`exists_turn_trace_eq_alpha`).
The coefficients are real functions of `q`; by
`QOU.Transcendental.CosResummationNoGo.no_hecke_element_trace_eq` they cannot be rational for `θ = α`.

Archimedean step: the sine and cosine of a real angle, and `√m`. Bean qou-pdix.
-/

namespace QOU.Transcendental.EigenphaseEveryAngle

open QOU.QBeta.EigenphaseAnyAngle QOU.QuarkState

/-- **Every real angle occurs.** For real `q ≠ 0` and every real `θ` there are `s, t` on the conic
`s² = 2 t − (h² + 3) t²` with `1 − (h² + 3) t = cos θ`, and the turn `(s, t)` has trace `2 cos θ` and
determinant `1` on the two-dimensional representation, hence eigenvalues `e^{± i θ}` there. -/
theorem exists_turn_trace_eq {q : ℝ} (hq : q ≠ 0) (θ : ℝ) :
    ∃ s t : ℝ, s ^ 2 = 2 * t - ((q - q⁻¹) ^ 2 + 3) * t ^ 2 ∧
      1 - ((q - q⁻¹) ^ 2 + 3) * t = Real.cos θ ∧
      (rho q (turnNF (q - q⁻¹) s t)).trace = 2 * Real.cos θ ∧
      (rho q (turnNF (q - q⁻¹) s t)).det = 1 := by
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
  refine ⟨_, _, hs, hc, ?_, det_turn hq hs⟩
  rw [(trace_turn hq _ _).1, hc]

/-- **The angle `α(q) = (z − 1) h / 2` occurs**, like every other. -/
theorem exists_turn_trace_eq_alpha {q : ℝ} (hq : q ≠ 0) :
    ∃ s t : ℝ, s ^ 2 = 2 * t - ((q - q⁻¹) ^ 2 + 3) * t ^ 2 ∧
      1 - ((q - q⁻¹) ^ 2 + 3) * t = Real.cos (QOU.Transcendental.CosResummationNoGo.alpha q) ∧
      (rho q (turnNF (q - q⁻¹) s t)).trace =
        2 * Real.cos (QOU.Transcendental.CosResummationNoGo.alpha q) ∧
      (rho q (turnNF (q - q⁻¹) s t)).det = 1 :=
  exists_turn_trace_eq hq _

end QOU.Transcendental.EigenphaseEveryAngle
