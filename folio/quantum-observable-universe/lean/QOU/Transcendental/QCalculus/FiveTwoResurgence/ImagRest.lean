import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagAxis
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ScaleThree
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MatrixNear
import QOU.Transcendental.MathlibExt.StateAxis.RateSum

/-!
# The other two integrals on the positive imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 imag_rest
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateHeight Complex.StateAxis in
open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The other two integrals for `b² = it`**, by the Stokes relations: their exponents are `Im e₀` and `−Im e₀`. -/
theorem imag_rest {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ (t : ℝ) (b : ℂ), 0 < t → t ≤ r → 0 < b.re → b ^ 2 = t * I →
      t ^ 10 * (‖st G' (-1) b‖ * Real.exp (-(expo z).im / t)) ≤ C ∧
      t ^ 10 * (‖st G 1 b‖ * Real.exp ((expo z).im / t)) ≤ C := by
  have pi := Real.pi_gt_three
  obtain ⟨C, hC⟩ := imag_axis h hG hG'
  obtain ⟨ρ, ρ0, K, K0, hK⟩ := matrix_near
  have rs := rate_sum h.cubic h.p1 h.p2 h.im h.re1 h.re2 h.hc
  have ei : (expo z).im = (action 1 2 0 z).im - Real.pi / 8 := by simp [expo]
  rw [← ei] at rs
  have es : upper 2 (-1) (-1 + c * I) - Real.pi / 4 = thirdExpo c := rfl
  rw [es] at rs
  obtain ⟨rs1, rs2⟩ := rs
  obtain ⟨μ, μ0, μ1, μ2, μ3⟩ : ∃ μ : ℝ, 0 < μ ∧ μ ≤ 1 / 10 ∧ μ ≤ ρ ∧ μ * K ≤ 1 / 4 := by
    refine ⟨min (1 / 10) (min ρ (1 / (4 * (K + 1)))), by positivity, min_le_left _ _,
      (min_le_right _ _).trans (min_le_left _ _), ?_⟩
    have : min (1 / 10) (min ρ (1 / (4 * (K + 1)))) ≤ 1 / (4 * (K + 1)) := (min_le_right _ _).trans (min_le_right _ _)
    refine (mul_le_mul_of_nonneg_right this K0).trans ?_
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; linarith
  refine ⟨μ, (12 + 2 * K) * C, μ0, μ1, fun t b ht t1 hr hb => ?_⟩
  obtain ⟨b1, b2, b3, b4⟩ := hC t b ht (t1.trans μ1) hr hb
  have C0 : 0 ≤ C := le_trans (by positivity) b1
  obtain ⟨κe, κt⟩ : ‖e (-1 / b ^ 2)‖ = Real.exp (-(2 * Real.pi / t)) ∧ ‖e (-1 / b ^ 2)‖ ≤ t := (axis_nome ht (by linarith) hr hb).2.2.2
  obtain ⟨⟨s, vs, s0, -⟩, s', vs', s1, -⟩ := axis_stokes hG hG' ht (by linarith) hr hb
  have κρ := κt.trans (t1.trans μ2)
  obtain ⟨m00, m10, m20, -⟩ := (hK _ κρ).1 s vs
  obtain ⟨w01, w11, w21, -⟩ := (hK _ κρ).2 s' vs'
  have kq : K * ‖e (-1 / b ^ 2)‖ ≤ 1 / 4 := by
    exact (mul_le_mul_of_nonneg_left (κt.trans t1) K0).trans (by linarith)
  clear hK vs vs'
  constructor
  · -- the mirror image at `−1/b`
    have eq : s'.a11 * st G' (-1) b = -((starRingEnd ℂ) (st G' 0 b)) - (s'.a01 + s'.a11) * st G' 0 b + s'.a21 * st G' 1 b := by
      linear_combination s1
    have n11 : 3 / 4 ≤ ‖s'.a11‖ := by
      have := norm_sub_norm_le (1 : ℂ) (1 - s'.a11)
      rw [norm_one, sub_sub_cancel, norm_sub_rev] at this; linarith
    have n2 : ‖s'.a01 + s'.a11‖ ≤ 3 / 2 := by
      have := norm_add₃_le (a := s'.a01) (b := s'.a11 - 1) (c := 1)
      rw [norm_one, show s'.a01 + (s'.a11 - 1) + 1 = s'.a01 + s'.a11 by ring] at this; linarith
    have b4' : t ^ 10 * (‖s'.a21‖ * ‖st G' 1 b‖ * Real.exp (-(expo z).im / t)) ≤ K * C := by
      have x : Real.exp (-(2 * Real.pi / t)) * Real.exp (-(expo z).im / t) ≤ Real.exp (thirdExpo c / t) := by
        rw [← Real.exp_add]
        refine Real.exp_le_exp.2 ?_
        rw [← neg_div, ← add_div]
        gcongr; linarith
      calc _ ≤ t ^ 10 * (K * Real.exp (-(2 * Real.pi / t)) * ‖st G' 1 b‖ * Real.exp (-(expo z).im / t)) := by
            gcongr; exact w21.trans (by rw [κe])
        _ = K * (t ^ 10 * (‖st G' 1 b‖ * (Real.exp (-(2 * Real.pi / t)) * Real.exp (-(expo z).im / t)))) := by ring
        _ ≤ K * (t ^ 10 * (‖st G' 1 b‖ * Real.exp (thirdExpo c / t))) := by gcongr
        _ ≤ _ := by gcongr
    have y₁ : t ^ 10 * (‖-((starRingEnd ℂ) (st G' 0 b))‖ * Real.exp (-(expo z).im / t)) ≤ C := by rw [norm_neg, norm_conj]; exact b1
    have y₂ : t ^ 10 * (‖-((s'.a01 + s'.a11) * st G' 0 b)‖ * Real.exp (-(expo z).im / t)) ≤ 3 / 2 * C := by
      rw [norm_neg, norm_mul]
      calc _ ≤ t ^ 10 * (3 / 2 * ‖st G' 0 b‖ * Real.exp (-(expo z).im / t)) := by gcongr
        _ = 3 / 2 * (t ^ 10 * (‖st G' 0 b‖ * Real.exp (-(expo z).im / t))) := by ring
        _ ≤ _ := by gcongr
    rw [← norm_mul] at b4'
    refine (scale_three ht (Real.exp_pos _).le n11 (by rw [eq]; ring) (add_le_add (add_le_add y₁ y₂) b4')).trans ?_
    have := mul_nonneg K0 C0
    linarith
  · -- the knot at `1/b`
    have eq : s.a00 * st G 1 b = -((starRingEnd ℂ) (st G 0 b)) - (s.a10 - 3 * s.a00) * st G 0 b + s.a20 * st G (-1) b := by
      linear_combination s0
    have n00 : 3 / 4 ≤ ‖s.a00‖ := by
      have := norm_sub_norm_le (1 : ℂ) (1 - s.a00)
      rw [norm_one, sub_sub_cancel, norm_sub_rev] at this; linarith
    have n2 : ‖s.a10 - 3 * s.a00‖ ≤ 4 := by
      have := norm_add₃_le (a := s.a10) (b := -(3 * (s.a00 - 1))) (c := -3)
      rw [norm_neg, norm_neg, norm_mul, Complex.norm_ofNat, show s.a10 + -(3 * (s.a00 - 1)) + -3 = s.a10 - 3 * s.a00 by ring] at this
      linarith
    have n3 : ‖s.a20‖ ≤ 4 := by
      have := norm_sub_le (s.a20 + 3) 3
      rw [add_sub_cancel_right, Complex.norm_ofNat] at this; linarith
    have y₁ : t ^ 10 * (‖-((starRingEnd ℂ) (st G 0 b))‖ * Real.exp ((expo z).im / t)) ≤ C := by rw [norm_neg, norm_conj]; exact b2
    have y₂ : t ^ 10 * (‖-((s.a10 - 3 * s.a00) * st G 0 b)‖ * Real.exp ((expo z).im / t)) ≤ 4 * C := by
      rw [norm_neg, norm_mul]
      calc _ ≤ t ^ 10 * (4 * ‖st G 0 b‖ * Real.exp ((expo z).im / t)) := by gcongr
        _ = 4 * (t ^ 10 * (‖st G 0 b‖ * Real.exp ((expo z).im / t))) := by ring
        _ ≤ _ := by gcongr
    have y₃ : t ^ 10 * (‖s.a20 * st G (-1) b‖ * Real.exp ((expo z).im / t)) ≤ 4 * C := by
      rw [norm_mul]
      calc _ ≤ t ^ 10 * (4 * ‖st G (-1) b‖ * Real.exp (-thirdExpo c / t)) := by gcongr; linarith
        _ = 4 * (t ^ 10 * (‖st G (-1) b‖ * Real.exp (-thirdExpo c / t))) := by ring
        _ ≤ _ := by gcongr
    refine (scale_three ht (Real.exp_pos _).le n00 (by rw [eq]; ring) (add_le_add (add_le_add y₁ y₂) y₃)).trans ?_
    have := mul_nonneg K0 C0
    linarith

end QOU.QCalculus.FiveTwoResurgence
