import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisPoints
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MatrixNear
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagAxis
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagRest
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Rates
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Absorb
import QCalculus.FiveTwoJumpBound
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdDefs

/-!
# The jump of the third function on the positive imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_up
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The third function on `iℝ₊`**: the jump decays at every rate below `−(s + Im e₀)`. -/
theorem third_up {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (hδ : δ < -(thirdExpo c + (expo z).im)) : ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ t : ℝ, 0 < t → t ≤ r →
      ‖lf G (-1) (I * thirdExpo c) (t * I) - secT G' (I * thirdExpo c) (t * I)‖ ≤ C * Real.exp (-(δ / t)) := by
  have pi := Real.pi_gt_three
  obtain ⟨-, rs1, rs2⟩ := rates h
  obtain ⟨M, hM⟩ := imag_axis h hG hG'
  obtain ⟨r, N, r0, r1, hN⟩ := imag_rest h hG hG'
  obtain ⟨ρ, ρ0, K, K0, hK⟩ := matrix_near
  obtain ⟨B, B0, hB⟩ := absorb (η := -(thirdExpo c + (expo z).im) - δ) (by linarith)
  refine ⟨min r ρ, ((3 + 2 * K) * (N + M) + 2 * K * (N + M) + 2 * K * (3 * (N + M) + 0)) * B, lt_min r0 ρ0, (min_le_left _ _).trans r1,
    fun t t0 t1 => ?_⟩
  have tr := t1.trans (min_le_left _ _)
  have t2 : t < 1 := by linarith
  obtain ⟨b, hb, p1, sq', im, n1, cb, ex⟩ := axis_points t0 t2
  obtain ⟨m0, -, -, m1⟩ := hM t b t0 (tr.trans r1) p1 sq'
  obtain ⟨m3, -⟩ := hN t b t0 tr p1 sq'
  obtain ⟨-, -, -, κe, κt⟩ := axis_nome t0 t2 p1 sq'
  obtain ⟨-, s, vs, -, s1⟩ := axis_stokes hG hG' t0 t2 p1 sq'
  obtain ⟨-, -, -, a02, a12, a22⟩ := (hK _ (κt.trans (t1.trans (min_le_right _ _)))).2 s vs
  clear hK vs hM hN
  have j0 := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' (-1) p1 n1).2
  rw [neg_neg] at j0
  have e : lf G (-1) (I * thirdExpo c) (t * I) - secT G' (I * thirdExpo c) (t * I) =
      (s.a12 * st G' (-1) b + (s.a02 + s.a12) * st G' 0 b + (1 - s.a22) * st G' 1 b) * exp (I * thirdExpo c / (t * I)) := by
    rw [lf, secT, ← hb, cb, j0, s1]; ring
  obtain ⟨q, hq⟩ : ∃ q, q = Real.exp (-(2 * Real.pi / t)) := ⟨_, rfl⟩
  have q0 : 0 < q := hq ▸ Real.exp_pos _
  rw [κe, ← hq] at a02 a12 a22
  have q1' : q ≤ 1 := by
    have : 0 ≤ 2 * Real.pi / t := by positivity
    rw [hq]; exact Real.exp_le_one_iff.2 (by linarith)
  have q1 : q ≤ Real.exp ((thirdExpo c + (expo z).im) / t) := by
    rw [hq]; refine Real.exp_le_exp.2 ?_
    rw [← neg_div]; gcongr; linarith
  have q2 : Real.exp (-(expo z).im / t) * Real.exp ((thirdExpo c + (expo z).im) / t) = Real.exp (thirdExpo c / t) := by
    rw [← Real.exp_add]; congr 1; ring
  have q3 : Real.exp ((thirdExpo c + (expo z).im) / t) ≤ B * t ^ 10 * Real.exp (-(δ / t)) := by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (hB t t0) (Real.exp_pos _).le)
    rw [← Real.exp_add]; congr 1; ring
  have im' : (I * (thirdExpo c : ℂ)).im = thirdExpo c := by simp
  rw [e, norm_mul, (ex _).1, im']
  have Kq : K * q ≤ K := mul_le_of_le_one_right K0 q1'
  have b12 : ‖s.a12‖ ≤ 3 + 2 * K := by
    have k := norm_sub_le (s.a12 + 3) 3
    rw [add_sub_cancel_right, Complex.norm_ofNat] at k
    linarith
  have b02 : ‖s.a02 + s.a12‖ ≤ 3 + 2 * K := by
    have k := norm_add_le (s.a02 - 3) (s.a12 + 3)
    rw [show s.a02 - 3 + (s.a12 + 3) = s.a02 + s.a12 by ring] at k
    linarith
  rw [norm_sub_rev] at a22
  have M0 : 0 ≤ M := le_trans (by positivity) m0
  have N0 : 0 ≤ N := le_trans (by positivity) m3
  have tri : ‖s.a12 * st G' (-1) b + (s.a02 + s.a12) * st G' 0 b + (1 - s.a22) * st G' 1 b‖ ≤
      (3 + 2 * K) * (‖st G' (-1) b‖ + ‖st G' 0 b‖) + 2 * K * q * ‖st G' 1 b‖ + 2 * K * q * (3 * ‖st G' 1 b‖ + 0) := by
    have t3 : ‖(1 - s.a22) * st G' 1 b‖ ≤ 2 * K * q * ‖st G' 1 b‖ := by
      rw [norm_mul]; gcongr
      have : 0 ≤ K * q := by positivity
      linarith
    have t4 : 0 ≤ 2 * K * q * (3 * ‖st G' 1 b‖ + 0) := by positivity
    have t1 : ‖s.a12 * st G' (-1) b‖ ≤ (3 + 2 * K) * ‖st G' (-1) b‖ := by rw [norm_mul]; gcongr
    have t2 : ‖(s.a02 + s.a12) * st G' 0 b‖ ≤ (3 + 2 * K) * ‖st G' 0 b‖ := by rw [norm_mul]; gcongr
    refine norm_add₃_le.trans ?_
    linarith
  refine QCalculus.FiveTwoStokesQSeries.jump_num t0 (by positivity) (by positivity) (norm_nonneg _) le_rfl (Real.exp_pos _) (Real.exp_pos _) q1 q2 q3 ?_ (m1.trans (by linarith))
    (by rw [zero_mul, mul_zero]) tri
  rw [add_mul, mul_add]
  exact add_le_add m3 m0

end QOU.QCalculus.FiveTwoResurgence
