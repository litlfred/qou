import QOU.Transcendental.QCalculus.FigureEightResurgence.ExtensionSelfSq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.StateEqResidueSeries
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.StatePole
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The state integral through the `q`-series

One step of the chain in `FigureEightResurgence.lean`.

The residue series at `ζ = 0` and at `ζ = −1/b`, with the constant of the residues inserted.

Archimedean step: T3 state_zero_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The state integral at `ζ = 0` through the `q`-series**, for `b` in the open first quadrant. -/
theorem state_zero_series {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) :
    nrm b * G 0 b = -(I * b) * (gA (e (-1 / b ^ 2)) 1 * gW (e (b ^ 2)) - (b ^ 2)⁻¹ * (gA (e (b ^ 2)) 1 * gW (e (-1 / b ^ 2)))) ∧
    nrm b * G (-b⁻¹) b = -(I * b) * (gA (e (-1 / b ^ 2)) (e (-1 / b ^ 2))⁻¹ * gW (e (b ^ 2)) -
      (b ^ 2)⁻¹ * (gA (e (b ^ 2)) 1 * (gB (e (-1 / b ^ 2)) (e (-1 / b ^ 2))⁻¹ +
        (E1 (e (-1 / b ^ 2)) / 2 - 1) * gA (e (-1 / b ^ 2)) (e (-1 / b ^ 2))⁻¹))) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have k : nrm b * kap b = -(I * b) := by
    rw [kap, extension_self_sq hb, nrm, exp_neg]
    have := exp_ne_zero (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6))
    generalize exp (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) = X at *
    field_simp
  have e1 : e 1 = 1 := e_one
  have e0 : e 0 = 1 := by simp [e]
  have x1 : e (-(-b⁻¹ / b)) = (e (-1 / b ^ 2))⁻¹ := by
    unfold e; rw [← exp_neg]; congr 1; field_simp
  have x2 : e (-(-b⁻¹ * b)) = 1 := by rw [neg_mul, neg_neg, inv_mul_cancel₀ hb0, e1]
  constructor
  · rw [state_eq_residueSeries hG.ana hG.eq hb hi, residueSeries, state_pole hb hi, lam, ← k]
    simp only [zero_div, zero_mul, neg_zero, e0, sub_zero, gW]
    ring
  · rw [state_eq_residueSeries hG.ana hG.eq hb hi, residueSeries, state_pole hb hi, lam, ← k, x1, x2,
      neg_mul, inv_mul_cancel₀ hb0]
    simp only [gW]
    ring

end QOU.QCalculus.FigureEightResurgence
