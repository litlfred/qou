import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The ball profile integrated over a plane

`∫_{−R}^{R} ∫_{−R}^{R} max(R − √(y² + t² + u²), 0) du dt = (π/3)(R³ − 3Ry² + 2|y|³)` for `|y| ≤ R`, and
`0` for `|y| > R`. The plane integral is computed in polar coordinates
(`integral_fun_norm_addHaar`, with the area `π` of the unit disc), and Fubini on the square
`[−R, R]²` (outside it the integrand vanishes) turns it into the iterated integral.

Archimedean step: T3 theta_iter
-/

open Real MeasureTheory intervalIntegral Set

namespace QOU.Radial

local notation "E2" => EuclideanSpace ℝ (Fin 2)

set_option maxHeartbeats 4000000 in
theorem theta_iter (R y : ℝ) (hR : 0 < R) :
    ∫ t in (-R)..R, ∫ u in (-R)..R, max (R - Real.sqrt ((y ^ 2 + t ^ 2) + u ^ 2)) 0 =
      if |y| ≤ R then π / 3 * (R ^ 3 - 3 * R * y ^ 2 + 2 * |y| ^ 3) else 0 := by
  have plane_integral : ∀ (R y : ℝ) (hy : |y| ≤ R), ∫ p : ℝ × ℝ, max (R - Real.sqrt (p.1 ^ 2 + y ^ 2 + p.2 ^ 2)) 0 = π / 3 * (R ^ 3 - 3 * R * y ^ 2 + 2 * |y| ^ 3) := by
    intro R y hy
    have hR : 0 ≤ R := (abs_nonneg y).trans hy
    set F : ℝ → ℝ := fun ρ => max (R - Real.sqrt (ρ ^ 2 + y ^ 2)) 0 with hF
    set e : E2 ≃ᵐ ℝ × ℝ := ((MeasurableEquiv.toLp 2 (Fin 2 → ℝ)).symm).trans MeasurableEquiv.finTwoArrow
    have he : MeasurePreserving e volume volume :=
      (EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 2)).trans (volume_preserving_finTwoArrow ℝ)
    have hcomp : ∫ p : ℝ × ℝ, max (R - Real.sqrt (p.1 ^ 2 + y ^ 2 + p.2 ^ 2)) 0 =
        ∫ v : E2, F ‖v‖ := by
      rw [← he.integral_comp' (g := fun p : ℝ × ℝ => max (R - Real.sqrt (p.1 ^ 2 + y ^ 2 + p.2 ^ 2)) 0)]
      congr 1; ext v
      simp only [hF, EuclideanSpace.norm_eq, Fin.sum_univ_two, Real.norm_eq_abs, sq_abs]
      rw [Real.sq_sqrt (by positivity)]
      have hev : e v = (v.ofLp 0, v.ofLp 1) := rfl
      rw [hev]
      ring_nf
    rw [hcomp, integral_fun_norm_addHaar (volume : Measure E2) F, finrank_euclideanSpace_fin]
    have hv : (volume : Measure E2).real (Metric.ball 0 1) = π := by
      rw [measureReal_def, EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow,
        ENNReal.toReal_ofReal zero_le_one, ENNReal.toReal_ofReal Real.pi_pos.le]; ring
    rw [hv]
    set X := Real.sqrt (R ^ 2 - y ^ 2) with hX
    have hX0 : 0 ≤ X := Real.sqrt_nonneg _
    have hy2 : y ^ 2 ≤ R ^ 2 := by rw [← sq_abs]; nlinarith [abs_nonneg y]
    have hX2 : X ^ 2 = R ^ 2 - y ^ 2 := Real.sq_sqrt (by linarith)
    have hFz : ∀ ρ, X ≤ ρ → F ρ = 0 := by
      intro ρ hρ; apply max_eq_right
      have : R ≤ Real.sqrt (ρ ^ 2 + y ^ 2) := by
        rw [show R = Real.sqrt (R ^ 2) from (Real.sqrt_sq hR).symm]
        exact Real.sqrt_le_sqrt (by nlinarith)
      linarith
    have hind : ∀ ρ ∈ Set.Ioi (0 : ℝ), ρ ^ (2 - 1) • F ρ = (Set.Ioc 0 X).indicator
        (fun ρ => ρ * (R - Real.sqrt (ρ ^ 2 + y ^ 2))) ρ := by
      intro ρ hρ
      by_cases h : ρ ≤ X
      · rw [Set.indicator_of_mem (show ρ ∈ Set.Ioc 0 X from ⟨hρ, h⟩), smul_eq_mul, pow_one]
        congr 1; apply max_eq_left
        have hρ' : 0 < ρ := hρ
        have : Real.sqrt (ρ ^ 2 + y ^ 2) ≤ R := by
          rw [show R = Real.sqrt (R ^ 2) from (Real.sqrt_sq hR).symm]
          exact Real.sqrt_le_sqrt (by nlinarith)
        linarith
      · push_neg at h
        rw [Set.indicator_of_notMem (fun hm => by linarith [hm.2]), hFz ρ h.le, smul_zero]
    rw [setIntegral_congr_fun measurableSet_Ioi hind, setIntegral_indicator measurableSet_Ioc,
      show Set.Ioi (0 : ℝ) ∩ Set.Ioc 0 X = Set.Ioc 0 X by
        ext ρ; simp only [Set.mem_inter_iff, Set.mem_Ioi, Set.mem_Ioc]; constructor
        · exact fun h => h.2
        · exact fun h => ⟨h.1, h⟩, ← intervalIntegral.integral_of_le hX0]
    have hd : ∀ ρ ∈ Set.uIcc 0 X, HasDerivAt
        (fun ρ => R * ρ ^ 2 / 2 - (ρ ^ 2 + y ^ 2) * Real.sqrt (ρ ^ 2 + y ^ 2) / 3)
        (ρ * (R - Real.sqrt (ρ ^ 2 + y ^ 2))) ρ := by
      intro ρ _
      by_cases hq : ρ ^ 2 + y ^ 2 = 0
      · have hρ0 : ρ = 0 := by nlinarith [sq_nonneg ρ, sq_nonneg y]
        have hy0 : y = 0 := by nlinarith [sq_nonneg ρ, sq_nonneg y]
        subst hρ0; subst hy0
        have : (fun ρ : ℝ => R * ρ ^ 2 / 2 - (ρ ^ 2 + 0 ^ 2) * Real.sqrt (ρ ^ 2 + 0 ^ 2) / 3) =
            fun ρ => R * ρ ^ 2 / 2 - ρ ^ 2 * |ρ| / 3 := by
          ext ρ; rw [show ρ ^ 2 + (0 : ℝ) ^ 2 = ρ ^ 2 by ring, Real.sqrt_sq_eq_abs]
        rw [this]
        simp only [zero_mul]
        have h1 : HasDerivAt (fun ρ : ℝ => R * ρ ^ 2 / 2) 0 0 := by
          have := ((hasDerivAt_pow 2 (0 : ℝ)).const_mul R).div_const 2; simpa using this
        have h2 : HasDerivAt (fun ρ : ℝ => ρ ^ 2 * |ρ| / 3) 0 0 := by
          rw [hasDerivAt_iff_isLittleO_nhds_zero]
          simp only [zero_add, sub_zero, smul_zero, pow_two, zero_mul, abs_zero, zero_div]
          refine Asymptotics.IsLittleO.of_bound fun c hc => ?_
          filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (show 0 < min 1 (3 * c) by positivity)] with h hh
          rw [Metric.mem_ball, dist_zero_right] at hh
          rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_div, abs_mul, abs_mul, abs_abs,
            abs_of_pos (by norm_num : (0 : ℝ) < 3)]
          have h1 := lt_of_lt_of_le hh (min_le_left _ _)
          have h2 := lt_of_lt_of_le hh (min_le_right _ _)
          rw [Real.norm_eq_abs] at h1 h2
          rw [div_le_iff₀ (by norm_num)]
          have := abs_nonneg h
          nlinarith [mul_le_mul_of_nonneg_left h2.le (mul_nonneg this this)]
        convert h1.sub h2 using 1; ring
      · have hpos : 0 < ρ ^ 2 + y ^ 2 := lt_of_le_of_ne (by positivity) (Ne.symm hq)
        have hq' : HasDerivAt (fun ρ : ℝ => ρ ^ 2 + y ^ 2) (2 * ρ) ρ := by
          convert (hasDerivAt_pow 2 ρ).add_const (y ^ 2) using 1; ring
        have hs := hq'.sqrt hq
        have hR2 : HasDerivAt (fun ρ : ℝ => R * ρ ^ 2 / 2) (R * ρ) ρ := by
          convert ((hasDerivAt_pow 2 ρ).const_mul R).div_const 2 using 1; ring
        convert hR2.sub ((hq'.mul hs).div_const 3) using 1
        have hS := Real.sqrt_pos.2 hpos
        have hSS := Real.mul_self_sqrt hpos.le
        field_simp
        linear_combination (-ρ) * (Real.sq_sqrt hpos.le)
    rw [integral_eq_sub_of_hasDerivAt hd ((by fun_prop : Continuous fun ρ : ℝ =>
      ρ * (R - Real.sqrt (ρ ^ 2 + y ^ 2))).intervalIntegrable _ _)]
    rw [hX2, show R ^ 2 - y ^ 2 + y ^ 2 = R ^ 2 by ring, Real.sqrt_sq hR,
      show (0 : ℝ) ^ 2 + y ^ 2 = y ^ 2 by ring, Real.sqrt_sq_eq_abs]
    have : |y| ^ 2 = y ^ 2 := sq_abs y
    simp only [nsmul_eq_mul, smul_eq_mul]; push_cast
    rw [← sq_abs y]; ring
  set F : ℝ × ℝ → ℝ := fun p => max (R - Real.sqrt (p.1 ^ 2 + y ^ 2 + p.2 ^ 2)) 0 with hF
  have hz : ∀ a b : ℝ, R ≤ |a| ∨ R ≤ |b| → max (R - Real.sqrt (a ^ 2 + y ^ 2 + b ^ 2)) 0 = 0 := by
    intro a b h
    apply max_eq_right; rw [sub_nonpos]
    have : R ^ 2 ≤ a ^ 2 + y ^ 2 + b ^ 2 := by
      rcases h with h | h
      · have := sq_le_sq' (by linarith [neg_abs_le a]) h
        nlinarith [sq_abs a, sq_nonneg y, sq_nonneg b, abs_nonneg a]
      · nlinarith [sq_abs b, sq_nonneg y, sq_nonneg a, abs_nonneg b]
    calc R = Real.sqrt (R ^ 2) := (Real.sqrt_sq hR.le).symm
      _ ≤ _ := Real.sqrt_le_sqrt this
  have hcont : Continuous F := by fun_prop
  have hiter : ∫ t in (-R)..R, ∫ u in (-R)..R, max (R - Real.sqrt ((y ^ 2 + t ^ 2) + u ^ 2)) 0 =
      ∫ p : ℝ × ℝ, F p := by
    have e1 : ∀ t u : ℝ, max (R - Real.sqrt ((y ^ 2 + t ^ 2) + u ^ 2)) 0 = F (t, u) := by
      intro t u; simp only [hF]; ring_nf
    simp_rw [e1]
    simp_rw [intervalIntegral.integral_of_le (by linarith : -R ≤ R)]
    have hint : Integrable F ((volume.restrict (Ioc (-R) R)).prod (volume.restrict (Ioc (-R) R))) := by
      rw [Measure.prod_restrict]
      exact (hcont.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
        (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
    rw [← integral_prod F hint, Measure.prod_restrict, ← Measure.volume_eq_prod]
    apply setIntegral_eq_integral_of_forall_compl_eq_zero
    intro p hp
    simp only [mem_prod, mem_Ioc, not_and_or, not_lt, not_le] at hp
    apply hz
    rcases hp with (h | h) | (h | h)
    · left; rw [abs_of_nonpos (by linarith)]; linarith
    · left; rw [abs_of_pos (by linarith)]; linarith
    · right; rw [abs_of_nonpos (by linarith)]; linarith
    · right; rw [abs_of_pos (by linarith)]; linarith
  rw [hiter]
  split_ifs with hy
  · exact plane_integral R y hy
  · push_neg at hy
    rw [show F = fun _ => 0 from funext fun p => by
      simp only [hF]; apply max_eq_right; rw [sub_nonpos]
      calc R ≤ |y| := hy.le
        _ = Real.sqrt (y ^ 2) := (Real.sqrt_sq_eq_abs y).symm
        _ ≤ _ := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg p.1, sq_nonneg p.2])]
    simp

end QOU.Radial
