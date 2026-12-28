import QOU.Transcendental.QCalculus.FigureEightResurgence.StateZeroSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.InvSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.AxisSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.AxisAlgebra
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs

/-!
# The state integral for `b² = it`

One step of the chain in `FigureEightResurgence.lean`.

Insert the bounds of the series into the residue series.

Archimedean step: T3 state_axis
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **On the imaginary axis the state integral grows at most like a power.** -/
theorem state_axis {G : ℂ → ℂ → ℂ} (hG : IsState G) : ∃ C : ℝ, 0 < C ∧ ∀ (t : ℝ) (b : ℂ), 0 < t → t ≤ 1 →
    0 < b.re → 0 < b.im → b ^ 2 = t * I → ‖J0 G b‖ ≤ C / t ^ 2 ∧ ‖Jm G b‖ ≤ C / t ^ 2 := by
  obtain ⟨K, K0, hK⟩ := axis_series
  refine ⟨13 * (68 * (1 + K) ^ 3), by positivity, fun t b t0 t1 hb hi hbt => ?_⟩
  obtain ⟨p, p1, a1, w1, b1, c1, b2, c2, b3⟩ := hK t t0 t1
  obtain ⟨s0, sm⟩ := state_zero_series hG hb hi
  have q1 := (norm_q_lt hb hi).2
  have p0 : e (-1 / b ^ 2) ≠ 0 := exp_ne_zero _
  obtain ⟨i1, i2⟩ := inv_series p0 q1
  have ti : ‖(b ^ 2)⁻¹‖ = 1 / t := by
    rw [hbt, norm_inv, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg t0.le, one_div]
  have h1 : ‖b‖ ≤ 1 := by
    have : ‖b‖ ^ 2 = t := by rw [← norm_pow, hbt, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg t0.le]
    exact (pow_le_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by rw [this]; exact t1)
  rw [J0, Jm, s0, sm, i1, i2]
  rw [← hbt] at a1 w1 b1 b2 b3 c1 c2
  rw [show gW (e (-1 / b ^ 2)) = gB (e (-1 / b ^ 2)) 1 + E1 (e (-1 / b ^ 2)) / 2 * gA (e (-1 / b ^ 2)) 1 from rfl]
  clear p p0 s0 sm i1 i2 q1 hK
  generalize (b ^ 2)⁻¹ = T at *
  generalize e (b ^ 2) = q at *
  generalize e (-1 / b ^ 2) = p at *
  generalize Real.exp (-(2 * Real.pi / t)) = ρ at *
  have sm : ρ * K ≤ K := by nlinarith
  have near : ∀ z : ℂ, ‖z - 1‖ ≤ ρ * K → ‖z‖ ≤ 1 + K := fun z hz => by
    have := norm_add_le (z - 1) 1
    rw [sub_add_cancel, norm_one] at this; linarith
  replace b1 := near _ b1
  replace c1 := near _ c1
  replace b3 := near _ b3
  replace b2 : ‖gB p 1‖ ≤ 1 + K := b2.trans (by linarith)
  replace c2 : ‖gB p p‖ ≤ 1 + K := c2.trans (by linarith)
  have N1 : 1 ≤ 1 + K := by linarith
  exact axis_algebra t0 t1 N1 ti.le h1 a1 w1 b1 b2 b3 c1 c2

end QOU.QCalculus.FigureEightResurgence
