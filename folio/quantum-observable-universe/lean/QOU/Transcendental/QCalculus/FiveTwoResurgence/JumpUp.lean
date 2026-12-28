import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisPoints
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MatrixNear
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagRest
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Rates
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Absorb
import QCalculus.FiveTwoJumpBound

/-!
# The jump on the positive imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 jump_up
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The jump on `iℝ₊`** decays at every rate below `−(s + Im e₀)`: the third saddle gives the leading term. -/
theorem jump_up {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (hδ : δ < -(thirdExpo c + (expo z).im)) : ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ t : ℝ, 0 < t → t ≤ r →
      ‖lf G' 0 (expo z) (t * I) - secU G (expo z) (t * I)‖ ≤ C * Real.exp (-(δ / t)) := by
  have pi := Real.pi_gt_three
  obtain ⟨-, rs1, rs2⟩ := rates h
  obtain ⟨M, hM⟩ := imag_axis h hG hG'
  obtain ⟨r, N, r0, r1, hN⟩ := imag_rest h hG hG'
  obtain ⟨ρ, ρ0, K, K0, hK⟩ := matrix_near
  obtain ⟨B, B0, hB⟩ := absorb (η := -(thirdExpo c + (expo z).im) - δ) (by linarith)
  refine ⟨min r ρ, ((3 + K) * M + K * M + K * (3 * M + N)) * B, lt_min r0 ρ0, (min_le_left _ _).trans r1, fun t t0 t1 => ?_⟩
  have tr := t1.trans (min_le_left _ _)
  have t2 : t < 1 := by linarith
  obtain ⟨b, hb, p1, sq', im, -, cb, ex⟩ := axis_points t0 t2
  obtain ⟨-, m2, m3, -⟩ := hM t b t0 (tr.trans r1) p1 sq'
  obtain ⟨-, n6⟩ := hN t b t0 tr p1 sq'
  obtain ⟨-, -, -, κe, κt⟩ := axis_nome t0 t2 p1 sq'
  obtain ⟨⟨s, vs, s0, -⟩, -⟩ := axis_stokes hG hG' t0 t2 p1 sq'
  obtain ⟨a00, a10, a20, -⟩ := (hK _ (κt.trans (t1.trans (min_le_right _ _)))).1 s vs
  clear hK vs hM hN
  have j0 := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 0 p1 (axis_nome t0 t2 p1 sq').2.2.1).2
  rw [neg_zero] at j0
  -- the jump
  have e : lf G' 0 (expo z) (t * I) - secU G (expo z) (t * I) =
      (s.a20 * st G (-1) b + (-(s.a10 * st G 0 b)) + (s.a00 - 1) * (3 * st G 0 b - st G 1 b)) * exp (expo z / (t * I)) := by
    rw [lf, secU, ← hb, cb, j0, s0]; ring
  rw [κe] at a00 a10 a20
  have x0 : Real.exp (-(2 * Real.pi / t)) ≤ 1 := by
    have : 0 ≤ 2 * Real.pi / t := by positivity
    exact Real.exp_le_one_iff.2 (by linarith)
  have q1 : Real.exp (-(2 * Real.pi / t)) ≤ Real.exp ((thirdExpo c + (expo z).im) / t) := by
    refine Real.exp_le_exp.2 ?_
    rw [← neg_div]; gcongr; linarith
  have q2 : Real.exp (-thirdExpo c / t) * Real.exp ((thirdExpo c + (expo z).im) / t) = Real.exp ((expo z).im / t) := by
    rw [← Real.exp_add]; congr 1; ring
  have q3 : Real.exp ((thirdExpo c + (expo z).im) / t) ≤ B * t ^ 10 * Real.exp (-(δ / t)) := by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (hB t t0) (Real.exp_pos _).le)
    rw [← Real.exp_add]; congr 1; ring
  rw [e, norm_mul, (ex _).1]
  have a20' : ‖s.a20‖ ≤ 3 + K := by
    have k := norm_sub_le (s.a20 + 3) 3
    rw [add_sub_cancel_right, Complex.norm_ofNat] at k
    have := mul_le_mul_of_nonneg_left x0 K0
    linarith
  have tri : ‖s.a20 * st G (-1) b + (-(s.a10 * st G 0 b)) + (s.a00 - 1) * (3 * st G 0 b - st G 1 b)‖ ≤
      (3 + K) * ‖st G (-1) b‖ + K * Real.exp (-(2 * Real.pi / t)) * ‖st G 0 b‖ +
        K * Real.exp (-(2 * Real.pi / t)) * (3 * ‖st G 0 b‖ + ‖st G 1 b‖) := by
    refine norm_add₃_le.trans ?_
    rw [norm_neg, norm_mul, norm_mul, norm_mul]
    have k := norm_sub_le (3 * st G 0 b) (st G 1 b)
    rw [norm_mul, Complex.norm_ofNat] at k
    gcongr
  exact QCalculus.FiveTwoStokesQSeries.jump_num t0 K0 (norm_nonneg _) (norm_nonneg _) (norm_nonneg _) (Real.exp_pos _) (Real.exp_pos _) q1 q2 q3 m3 m2 n6 tri

end QOU.QCalculus.FiveTwoResurgence
