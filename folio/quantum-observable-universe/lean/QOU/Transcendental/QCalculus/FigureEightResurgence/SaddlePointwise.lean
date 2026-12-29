import QOU.Transcendental.QCalculus.FigureEightResurgence.WindowLe

/-!
# The exponent on the line through the saddle

One step of the chain in `FigureEightResurgence.lean`.

Replacing `sinh τs` by `τs` makes the main term larger. The cosine gives the rest.

Archimedean step: T3 saddle_pointwise
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The exponent on the line through the saddle, at one point `s`. -/
theorem saddle_pointwise {τ s ω m c : ℝ} (hτ : 0 < τ) (hτ1 : τ ≤ 1) (hs : 0 < s) (hm1 : m ≤ 1)
    (hm : |ω| * m ≤ 1) (hc : c = ω ^ 2 / (30 * τ)) :
    -(2 / 3) / (τ * s ^ 2) - Real.sinh (-(2 / 3) * s) * Real.cos (ω * s) /
      (s * Real.sinh (τ * s) * Real.sinh s) ≤
    -((1 / τ) * ((2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2)) -
      (Ioc 0 m).indicator (fun _ => c) s := by
  have S := Real.sinh_pos_iff.2 hs
  have T := Real.sinh_pos_iff.2 (mul_pos hτ hs)
  have X : 0 < Real.sinh (2 / 3 * s) := Real.sinh_pos_iff.2 (by positivity)
  have h3 : τ * s ≤ Real.sinh (τ * s) := Real.self_le_sinh_iff.2 (by positivity)
  have full : Real.sinh (2 / 3 * s) / (s * Real.sinh (τ * s) * Real.sinh s) ≤
      Real.sinh (2 / 3 * s) / Real.sinh s / (τ * s ^ 2) := by
    calc _ ≤ Real.sinh (2 / 3 * s) / (s * (τ * s) * Real.sinh s) := by gcongr
      _ = _ := by field_simp
  have cs : (Ioc 0 m).indicator (fun _ => c) s ≤
      Real.sinh (2 / 3 * s) / (s * Real.sinh (τ * s) * Real.sinh s) * (1 - Real.cos (ω * s)) := by
    have c1 : 0 ≤ 1 - Real.cos (ω * s) := by linarith [Real.cos_le_one (ω * s)]
    by_cases hms : s ∈ Ioc 0 m
    · rw [indicator_of_mem hms, hc]
      exact window_le hτ hτ1 hs (hms.2.trans hm1) hms.2 hm
    · rw [indicator_of_notMem hms]; positivity
  have e : -(2 / 3) / (τ * s ^ 2) - Real.sinh (-(2 / 3) * s) * Real.cos (ω * s) /
      (s * Real.sinh (τ * s) * Real.sinh s) = -(2 / 3 / (τ * s ^ 2)) +
      Real.sinh (2 / 3 * s) / (s * Real.sinh (τ * s) * Real.sinh s) -
      Real.sinh (2 / 3 * s) / (s * Real.sinh (τ * s) * Real.sinh s) * (1 - Real.cos (ω * s)) := by
    rw [neg_mul, Real.sinh_neg]; ring
  have e' : -((1 / τ) * ((2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2)) =
      -(2 / 3 / (τ * s ^ 2)) + Real.sinh (2 / 3 * s) / Real.sinh s / (τ * s ^ 2) := by
    field_simp; ring
  rw [e, e']
  linarith

end QOU.QCalculus.FigureEightResurgence
