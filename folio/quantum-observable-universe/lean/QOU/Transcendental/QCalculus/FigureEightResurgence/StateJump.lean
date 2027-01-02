import QOU.Transcendental.QCalculus.FigureEightResurgence.StateZeroSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateInv
import QOU.Transcendental.QCalculus.FigureEightResurgence.InvSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.AxisSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.JumpAlgebra
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs

/-!
# The jump on the imaginary axis

One step of the chain in `FigureEightResurgence.lean`.

At `c = −ib` use the symmetry `c ↦ 1/c`. Then both sides are combinations of the same two pairs of series.

Archimedean step: T3 state_jump
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The two sectorial functions agree on the imaginary axis up to `e^{−2π/t}`**, for `b² = it`, `c = −ib`. -/
theorem state_jump {G : ℂ → ℂ → ℂ} (hG : IsState G) : ∃ C : ℝ, 0 < C ∧ ∀ (t : ℝ) (b : ℂ), 0 < t → t ≤ 1 →
    0 < b.re → 0 < b.im → b ^ 2 = t * I →
    ‖J0 G (-(I * b)) - I * (J0 G b + Jm G b)‖ ≤ C / t ^ 2 * Real.exp (-(2 * Real.pi / t)) := by
  obtain ⟨K, K0, hK⟩ := axis_series
  refine ⟨4 * (10 * K + 2 * K ^ 2) + 2 * K * 68, by positivity, fun t b t0 t1 hb hi hbt => ?_⟩
  obtain ⟨-, p1, a1, w1, b1, c1, b2, c2, b3⟩ := hK t t0 t1
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨c, hc⟩ : ∃ c, c = -(I * b) := ⟨_, rfl⟩
  have cr : c.re = b.im := by rw [hc]; simp
  have ci : c.im = -b.re := by rw [hc]; simp
  have c0 : c ≠ 0 := by rintro h; rw [h] at cr; simp at cr; linarith
  have nc := normSq_pos.2 c0
  have ir : 0 < c⁻¹.re := by rw [inv_re, cr]; positivity
  have ii : 0 < c⁻¹.im := by rw [inv_im, ci, neg_neg]; positivity
  have crp : 0 < c.re := by rw [cr]; exact hi
  have inv : J0 G c = J0 G c⁻¹ := by
    rw [J0, J0, state_inv hG crp, nrm, nrm, inv_inv, add_comm (c⁻¹ ^ 2)]
  have csq' : c ^ 2 = -(b ^ 2) := by rw [hc]; linear_combination b ^ 2 * I_sq
  have q1 : e (c⁻¹ ^ 2) = e (-1 / b ^ 2) := by rw [inv_pow, csq', inv_neg, neg_div, one_div]
  have q2 : e (-1 / c⁻¹ ^ 2) = e (b ^ 2) := by rw [inv_pow, div_inv_eq_mul, csq']; ring_nf
  obtain ⟨u, -⟩ := state_zero_series hG ir ii
  obtain ⟨s0, sm⟩ := state_zero_series hG hb hi
  have p0 : e (-1 / b ^ 2) ≠ 0 := exp_ne_zero _
  obtain ⟨i1, i2⟩ := inv_series p0 (norm_q_lt hb hi).2
  have nb2 : ‖b‖ ^ 2 = t := by rw [← norm_pow, hbt, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg t0.le]
  have h1 : ‖b‖ ≤ 1 := (pow_le_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by rw [nb2]; exact t1)
  have h2 : ‖b⁻¹‖ ≤ 1 / t := by
    have n0 : 0 < ‖b‖ := norm_pos_iff.2 b0
    rw [norm_inv, ← one_div]
    refine one_div_le_one_div_of_le t0 ?_
    rw [← nb2]; nlinarith
  rw [← hc, inv, J0, J0, Jm, u, s0, sm, i1, i2, q1, q2]
  rw [← hbt] at a1 w1 b1 b2 b3 c1 c2
  rw [show gW (e (-1 / b ^ 2)) = gB (e (-1 / b ^ 2)) 1 + E1 (e (-1 / b ^ 2)) / 2 * gA (e (-1 / b ^ 2)) 1 from rfl]
  refine (jump_algebra t0 (Real.exp_pos _) p1 K0 hc b0 h1 h2 a1 w1 b1 c1 b2 c2 b3).trans ?_
  have it : 1 / t ≤ 1 / t ^ 2 := by gcongr; nlinarith
  rw [mul_comm]
  refine mul_le_mul_of_nonneg_right ?_ (Real.exp_pos _).le
  calc _ ≤ 1 / t ^ 2 * (4 * (10 * K + 2 * K ^ 2)) + 2 * K * (68 / t ^ 2) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.FigureEightResurgence
