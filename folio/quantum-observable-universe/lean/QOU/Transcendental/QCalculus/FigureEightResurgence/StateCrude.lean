import QOU.Transcendental.QCalculus.FigureEightResurgence.StateZeroSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.InvSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormEEq
import QOU.Transcendental.QCalculus.FigureEightResurgence.SeriesBound
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs
import QOU.Transcendental.QCalculus.FigureEightResurgence.CrudeAlgebra
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormQLt

/-!
# The crude bound of the state integral

One step of the chain in `FigureEightResurgence.lean`.

Insert the bounds of the `q`-series into the residue series. The bound is infinite at the real axis.

Archimedean step: T3 state_crude
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The crude bound**: `|J₀|, |J₋₁| ≤ 13 (1 + K(y))³/y` with `y = Im b²`, for `|b| ≤ 1`. -/
theorem state_crude {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) (h1 : ‖b‖ ≤ 1) :
    ‖J0 G b‖ ≤ 13 * (1 + serK (b ^ 2).im) ^ 3 / (b ^ 2).im ∧
    ‖Jm G b‖ ≤ 13 * (1 + serK (b ^ 2).im) ^ 3 / (b ^ 2).im := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have pi := Real.pi_gt_three
  obtain ⟨s0, sm⟩ := state_zero_series hG hb hi
  obtain ⟨q1, p1⟩ := norm_q_lt hb hi
  have q0 : e (b ^ 2) ≠ 0 := exp_ne_zero _
  have p0 : e (-1 / b ^ 2) ≠ 0 := exp_ne_zero _
  obtain ⟨i1, i2⟩ := inv_series p0 p1
  obtain ⟨n1, n2⟩ := norm_e_eq (b ^ 2)
  have y0 : 0 < (b ^ 2).im := by rw [sq, mul_im]; nlinarith [mul_pos hb hi]
  have t1 : ‖b ^ 2‖ ≤ 1 := by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) h1
  have t0 : 0 < ‖b ^ 2‖ := norm_pos_iff.2 (pow_ne_zero 2 hb0)
  have yt : (b ^ 2).im ≤ ‖b ^ 2‖ := im_le_norm _
  have ns : normSq (b ^ 2) ≤ 1 := by rw [normSq_eq_norm_sq]; exact pow_le_one₀ (norm_nonneg _) t1
  have ns0 : 0 < normSq (b ^ 2) := normSq_pos.2 (pow_ne_zero 2 hb0)
  have ti : ‖(b ^ 2)⁻¹‖ ≤ 1 / (b ^ 2).im := by rw [norm_inv, ← one_div]; gcongr
  rw [J0, Jm, s0, sm, i1, i2, gW, gW]
  generalize (b ^ 2).im = y at *
  generalize (b ^ 2)⁻¹ = T at *
  generalize e (b ^ 2) = q at *
  generalize e (-1 / b ^ 2) = p at *
  have qy : ‖q‖ ≤ Real.exp (-y) := by rw [n1]; exact Real.exp_le_exp.2 (by nlinarith)
  have py : ‖p‖ ≤ Real.exp (-y) := by
    rw [n2]
    have : y ≤ y / normSq (b ^ 2) := le_div_self y0.le ns0 ns
    exact Real.exp_le_exp.2 (by nlinarith)
  have y1 : y ≤ 1 := yt.trans t1
  have K0 : 0 ≤ serK y := by unfold serK; positivity
  have one : ‖(1 : ℂ)‖ ≤ 1 := by simp
  have small : ∀ r : ℂ, ‖r‖ < 1 → ‖r‖ * serK y ≤ serK y := fun r hr => by nlinarith [norm_nonneg r]
  have near : ∀ z : ℂ, ‖z - 1‖ ≤ serK y → ‖z‖ ≤ 1 + serK y := fun z hz => by
    have := norm_add_le (z - 1) 1
    rw [sub_add_cancel, norm_one] at this; linarith
  obtain ⟨a1, a2, a3⟩ := series_bound y0 y1 q0 qy one
  obtain ⟨b1, b2, b3⟩ := series_bound y0 y1 p0 py one
  obtain ⟨c1, c2, -⟩ := series_bound y0 y1 p0 py p1.le
  replace a1 := near _ (a1.trans (small q q1))
  replace a2 : ‖gB q 1‖ ≤ 1 + serK y := (a2.trans (small q q1)).trans (by linarith)
  replace a3 := near _ (a3.trans (small q q1))
  replace b1 := near _ (b1.trans (small p p1))
  replace b2 : ‖gB p 1‖ ≤ 1 + serK y := (b2.trans (small p p1)).trans (by linarith)
  replace b3 := near _ (b3.trans (small p p1))
  replace c1 := near _ (c1.trans (small p p1))
  replace c2 : ‖gB p p‖ ≤ 1 + serK y := (c2.trans (small p p1)).trans (by linarith)
  have N1 : 1 ≤ 1 + serK y := by linarith
  exact crude_algebra y0 y1 N1 ti h1 a1 a2 a3 b1 b2 b3 c1 c2

end QOU.QCalculus.FigureEightResurgence
