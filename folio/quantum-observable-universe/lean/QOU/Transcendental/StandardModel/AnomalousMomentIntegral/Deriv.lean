/-
  The derivative-GDH integral for the electron anomalous moment, one step:
  the derivative of the antiderivative F (calculus identity). Part of the chain under `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`;
  the root module states the result and its sources.

  Archimedean step: T3 hasDerivAt_F
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

/-- The κ₀-derivative of the tree Compton helicity difference, in units 2πα²/(M²x). -/
noncomputable def g (x : ℝ) : ℝ := 6 - 2 * x / (1 + 2 * x) ^ 2 - (2 + 3 / x) * log (1 + 2 * x)

/-- The antiderivative of g(x)/x². -/
noncomputable def F (x : ℝ) : ℝ :=
  (-x * (8 * x + 3) + (2 * x + 1) * (4 * x + 3) * log (2 * x + 1) / 2) / (x ^ 2 * (2 * x + 1))

theorem hasDerivAt_F {x : ℝ} (hx : 0 < x) : HasDerivAt F (g x / x ^ 2) x := by
  have hu : 0 < 2 * x + 1 := by linarith
  have hL : HasDerivAt (fun y => log (2 * y + 1)) (2 / (2 * x + 1)) x := by
    have h1 : HasDerivAt (fun y : ℝ => 2 * y + 1) 2 x := by
      simpa using ((hasDerivAt_id x).const_mul 2).add_const 1
    simpa using h1.log hu.ne'
  have hN : HasDerivAt (fun y => -y * (8 * y + 3) + (2 * y + 1) * (4 * y + 3) * log (2 * y + 1) / 2)
      (-(8 * x + 3) - x * 8 + (2 * (4 * x + 3) + (2 * x + 1) * 4) * log (2 * x + 1) / 2
        + (2 * x + 1) * (4 * x + 3) * (2 / (2 * x + 1)) / 2) x := by
    have a : HasDerivAt (fun y : ℝ => -y * (8 * y + 3)) (-(8 * x + 3) - x * 8) x := by
      have := ((hasDerivAt_id x).neg).mul (((hasDerivAt_id x).const_mul 8).add_const 3)
      convert this using 1
      · funext y; simp only [Pi.mul_apply, Pi.neg_apply, id]
      · simp; ring
    have b : HasDerivAt (fun y : ℝ => (2 * y + 1) * (4 * y + 3)) (2 * (4 * x + 3) + (2 * x + 1) * 4) x := by
      have := (((hasDerivAt_id x).const_mul 2).add_const 1).mul (((hasDerivAt_id x).const_mul 4).add_const 3)
      convert this using 1
      · funext y; simp only [Pi.mul_apply, id]
      · simp
    have c := (b.mul hL).div_const 2
    convert a.add c using 1
    ring
  have hQ : HasDerivAt (fun y : ℝ => y ^ 2 * (2 * y + 1)) (2 * x * (2 * x + 1) + x ^ 2 * 2) x := by
    have := ((hasDerivAt_pow 2 x)).mul (((hasDerivAt_id x).const_mul 2).add_const 1)
    convert this using 1
    · funext y; simp only [Pi.mul_apply, id]
    · simp
  have hQ0 : x ^ 2 * (2 * x + 1) ≠ 0 := by positivity
  have := hN.div hQ hQ0
  convert this using 1
  · funext y; simp only [F, Pi.div_apply]
  unfold g
  have hx0 : x ≠ 0 := hx.ne'
  have h1 : (1 + 2 * x) = 2 * x + 1 := by ring
  rw [h1]
  field_simp
  ring

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
