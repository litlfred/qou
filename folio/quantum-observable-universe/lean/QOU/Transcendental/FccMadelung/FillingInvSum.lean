import QOU.Transcendental.FccMadelung.FillingCount
import QOU.Transcendental.FccMadelung.FillingPartialCount

/-!
# `Σ_{a ∈ P, a ≠ 0} 1/|a| = πN + o(N)`

Abel summation against the count: `1/x = 1/R + ∫_1^R [x ≤ r] r⁻² dr` for `1 ≤ x ≤ R`, so
`Σ 1/|a| = (|P| − 1)/R + ∫_1^R C(r)/r² dr` with `C(r) = (2π/3)r³ + O(r²)` the partial count; the
integral is `(π/3)R² + O(R)` and the boundary term `(2π/3)R² + O(R)`.

Archimedean step: T3 filling_inv_sum
-/

open Real Finset MeasureTheory
open QOU.Nuclear.FccBallCoulombLimit QOU.Radial

namespace QOU.FccMadelung



set_option maxHeartbeats 16000000 in
/-- **`Σ_{a ∈ P, a ≠ 0} 1/|a| = πN + o(N)`** for ball fillings. -/
theorem filling_inv_sum (ε : ℝ) (hε : 0 < ε) : ∃ N₀ : ℝ, ∀ P : Finset Site,
    (∀ x ∈ P, IsFcc x) → ∀ N : ℤ, (∀ x ∈ P, normSq x ≤ N) →
    (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    |∑ a ∈ P.filter (fun a : Site => a ≠ 0),
        1 / √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) - π * N| ≤ ε * N := by
  have inv_layer : ∀ (x R : ℝ) (hx1 : 1 ≤ x) (hxR : x ≤ R), 1 / x = 1 / R + ∫ r in (1 : ℝ)..R, (if x ≤ r then 1 / r ^ 2 else 0) := by
    intro x R hx1 hxR
    have hcont : ContinuousOn (fun r : ℝ => 1 / r ^ 2) (Set.uIcc 1 R) := by
      refine ContinuousOn.div continuousOn_const (continuousOn_pow 2) fun r hr => ?_
      rw [Set.uIcc_of_le (by linarith)] at hr
      exact pow_ne_zero 2 (by linarith [hr.1])
    have hii : IntervalIntegrable (fun r : ℝ => if x ≤ r then 1 / r ^ 2 else 0) volume 1 R := by
      have h1 := hcont.intervalIntegrable (μ := volume)
      rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (by linarith)] at h1 ⊢
      have := h1.indicator (measurableSet_Ici (a := x))
      refine this.congr_fun (fun r _ => ?_) measurableSet_Ioc
      simp only [Set.indicator, Set.mem_Ici]
    have hA : IntervalIntegrable (fun r : ℝ => if x ≤ r then 1 / r ^ 2 else 0) volume 1 x :=
      hii.mono_set (by rw [Set.uIcc_of_le hx1, Set.uIcc_of_le (by linarith)]; exact Set.Icc_subset_Icc le_rfl hxR)
    have hB : IntervalIntegrable (fun r : ℝ => if x ≤ r then 1 / r ^ 2 else 0) volume x R :=
      hii.mono_set (by rw [Set.uIcc_of_le hxR, Set.uIcc_of_le (by linarith)]; exact Set.Icc_subset_Icc hx1 le_rfl)
    rw [← intervalIntegral.integral_add_adjacent_intervals hA hB]
    have h0 : ∫ r in (1 : ℝ)..x, (if x ≤ r then 1 / r ^ 2 else 0) = 0 := by
      have : ∫ r in (1 : ℝ)..x, (if x ≤ r then 1 / r ^ 2 else 0) = ∫ r in (1 : ℝ)..x, (0 : ℝ) := by
        refine intervalIntegral.integral_congr_ae ?_
        filter_upwards [compl_mem_ae_iff.2 (measure_singleton x)] with r hr hrI
        rw [Set.uIoc_of_le hx1] at hrI
        have : r < x := lt_of_le_of_ne hrI.2 hr
        simp [not_le.2 this]
      rw [this, intervalIntegral.integral_zero]
    have h1 : ∫ r in x..R, (if x ≤ r then 1 / r ^ 2 else 0) = 1 / x - 1 / R := by
      have : ∫ r in x..R, (if x ≤ r then 1 / r ^ 2 else 0) = ∫ r in x..R, 1 / r ^ 2 := by
        refine intervalIntegral.integral_congr fun r hr => ?_
        rw [Set.uIcc_of_le hxR] at hr
        simp [hr.1]
      rw [this]
      have hderiv : ∀ r ∈ Set.uIcc x R, HasDerivAt (fun r : ℝ => -r⁻¹) (1 / r ^ 2) r := by
        intro r hr
        rw [Set.uIcc_of_le hxR] at hr
        have hr0 : r ≠ 0 := by linarith [hr.1]
        have := (hasDerivAt_inv hr0).neg
        convert this using 1
        field_simp
      have hci : IntervalIntegrable (fun r : ℝ => 1 / r ^ 2) volume x R := by
        refine (hcont.mono ?_).intervalIntegrable
        rw [Set.uIcc_of_le hxR, Set.uIcc_of_le (by linarith)]
        exact Set.Icc_subset_Icc hx1 le_rfl
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hci]
      simp only [one_div]
      ring
    rw [h0, h1]; ring
  have ite_ii : ∀ (x R : ℝ) (hR : 1 ≤ R), IntervalIntegrable (fun r : ℝ => if x ≤ r then 1 / r ^ 2 else 0) volume 1 R := by
    intro x R hR
    have hcont : ContinuousOn (fun r : ℝ => 1 / r ^ 2) (Set.uIcc 1 R) := by
      refine ContinuousOn.div continuousOn_const (continuousOn_pow 2) fun r hr => ?_
      rw [Set.uIcc_of_le hR] at hr
      exact pow_ne_zero 2 (by linarith [hr.1])
    have h1 := hcont.intervalIntegrable (μ := volume)
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hR] at h1 ⊢
    have := h1.indicator (measurableSet_Ici (a := x))
    refine this.congr_fun (fun r _ => ?_) measurableSet_Ioc
    simp only [Set.indicator, Set.mem_Ici]
  have inv_sum_abel : ∀ (S : Finset Site) (g : Site → ℝ) (R : ℝ) (hR : 1 ≤ R) (hg : ∀ a ∈ S, 1 ≤ g a ∧ g a ≤ R), ∑ a ∈ S, 1 / g a = (S.card : ℝ) / R + ∫ r in (1 : ℝ)..R, ((S.filter (fun a => g a ≤ r)).card : ℝ) / r ^ 2 := by
    intro S g R hR hg
    rw [Finset.sum_congr rfl fun a ha => inv_layer (g a) R (hg a ha).1 (hg a ha).2,
      Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul,
      ← intervalIntegral.integral_finset_sum fun a _ => ite_ii (g a) R hR]
    congr 1
    · ring
    · refine intervalIntegral.integral_congr fun r _ => ?_
      rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul]
      ring
  obtain ⟨R₀, hR₀⟩ := count_little_o 1 one_pos
  obtain ⟨N₁, hN₁⟩ := filling_count 1 one_pos
  set T := max R₀ 1 + 1 with hT
  have hT2 : 2 ≤ T := by have := le_max_right R₀ 1; linarith
  have hTR₀ : R₀ ≤ T := by have := le_max_left R₀ 1; linarith
  set M := 2 * π / 3 * T ^ 3 + T ^ 2 + 3 * T with hM
  have hpi4 := Real.pi_le_four
  have hpi2 := Real.two_le_pi
  have hM0 : 0 ≤ M := by positivity
  set Rs := (6 + M * T) / ε + T + 1 with hRs
  have hRs1 : T + 1 ≤ Rs := by
    have : 0 ≤ (6 + M * T) / ε := by positivity
    linarith
  refine ⟨max N₁ (Rs ^ 2), fun P hF N hle hlt hN => ?_⟩
  have hNN₁ : N₁ ≤ (N : ℝ) := (le_max_left _ _).trans hN
  have hNRs : Rs ^ 2 ≤ (N : ℝ) := (le_max_right _ _).trans hN
  set R := √(N : ℝ) with hRdef
  have hRRs : Rs ≤ R := Real.le_sqrt_of_sq_le hNRs
  have hRT : T + 1 ≤ R := hRs1.trans hRRs
  have hN0 : (0 : ℝ) ≤ N := le_trans (sq_nonneg _) hNRs
  have hRsq : R ^ 2 = N := Real.sq_sqrt hN0
  set g : Site → ℝ := fun a => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) with hg
  set S := P.filter (fun a : Site => a ≠ 0) with hSdef
  -- every nonzero site has length in [1, R]
  have hgS : ∀ a ∈ S, 1 ≤ g a ∧ g a ≤ R := by
    intro a ha
    rw [Finset.mem_filter] at ha
    constructor
    · have hns : (1 : ℤ) ≤ normSq a := by
        obtain ⟨x, y, z⟩ := a
        simp only [normSq]
        by_contra h
        push_neg at h
        have hx : x = 0 := by nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
        have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
        have hz : z = 0 := by nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
        exact ha.2 (by simp [hx, hy, hz])
      have : (1 : ℝ) ≤ ((normSq a : ℤ) : ℝ) := by exact_mod_cast hns
      simp only [normSq] at this; push_cast at this
      rw [hg]; simp only
      rw [show (1 : ℝ) = √1 from Real.sqrt_one.symm]
      exact Real.sqrt_le_sqrt this
    · have : ((normSq a : ℤ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hle a ha.1
      simp only [normSq] at this; push_cast at this
      exact Real.sqrt_le_sqrt this
  have habel := inv_sum_abel S g R (by linarith) hgS
  -- the count of `S`
  have hcardS : (S.card : ℝ) = P.card - 1 := by
    have h0P : (0 : Site) ∈ P := by
      refine hlt 0 (by simp [IsFcc]) ?_
      have : (0 : ℝ) < N := by nlinarith
      have : (0 : ℤ) < N := by exact_mod_cast this
      simpa [normSq] using this
    have hsplit := Finset.filter_card_add_filter_neg_card_eq_card (s := P) (fun a : Site => a ≠ 0)
    have hone : P.filter (fun a : Site => ¬ a ≠ 0) = {0} := by
      ext p; simp only [Finset.mem_filter, not_not, Finset.mem_singleton]
      constructor
      · exact fun h => h.2
      · rintro rfl; exact ⟨h0P, rfl⟩
    rw [hone, Finset.card_singleton] at hsplit
    rw [← hsplit]; push_cast; ring
  have hcnt := hN₁ P hF N hle hlt hNN₁
  rw [abs_le] at hcnt
  -- the counting function
  set F : ℝ → ℝ := fun r => ((S.filter (fun a => g a ≤ r)).card : ℝ) with hFdef
  have hFmono : Monotone F := by
    intro r1 r2 h12
    simp only [hFdef]
    exact Nat.cast_le.2 (Finset.card_le_card (Finset.monotone_filter_right _ fun a h => le_trans h h12))
  have hFS : ∀ r, 0 ≤ r → r < R → F r = ∑ x ∈ Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)),
      ∑ y ∈ Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)),
        ∑ z ∈ Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)),
          (if (x + y + z) % 2 = 0 ∧ √((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ r
            then (1 : ℝ) else 0) - 1 := by
    intro r hr0 hrR
    rw [← filling_partial_count P hF N hlt r hr0 hrR]
    simp only [hFdef, hSdef, Finset.filter_filter, hg]
  -- the integrand
  have hcont : ContinuousOn (fun r : ℝ => 1 / r ^ 2) (Set.uIcc 1 R) := by
    refine ContinuousOn.div continuousOn_const (continuousOn_pow 2) fun r hr => ?_
    rw [Set.uIcc_of_le (by linarith)] at hr
    exact pow_ne_zero 2 (by linarith [hr.1])
  have hFi : IntervalIntegrable (fun r => F r / r ^ 2) volume 1 R := by
    have := (hFmono.intervalIntegrable (μ := volume) (a := 1) (b := R)).mul_continuousOn hcont
    refine this.congr fun r _ => ?_
    simp only [div_eq_mul_one_div (F r)]
  have hlin : IntervalIntegrable (fun r : ℝ => 2 * π / 3 * r) volume 1 R :=
    (continuous_const.mul continuous_id).intervalIntegrable _ _
  have hdi := hFi.sub hlin
  have hsplitI : ∫ r in (1 : ℝ)..R, F r / r ^ 2 =
      (∫ r in (1 : ℝ)..R, 2 * π / 3 * r) + ((∫ r in (1 : ℝ)..T, (F r / r ^ 2 - 2 * π / 3 * r)) +
        ∫ r in T..R, (F r / r ^ 2 - 2 * π / 3 * r)) := by
    have hs1 : Set.uIcc 1 T ⊆ Set.uIcc 1 R := by
      rw [Set.uIcc_of_le (by linarith), Set.uIcc_of_le (by linarith)]
      exact Set.Icc_subset_Icc le_rfl (by linarith)
    have hs2 : Set.uIcc T R ⊆ Set.uIcc 1 R := by
      rw [Set.uIcc_of_le (by linarith), Set.uIcc_of_le (by linarith)]
      exact Set.Icc_subset_Icc (by linarith) le_rfl
    rw [intervalIntegral.integral_add_adjacent_intervals (hdi.mono_set hs1) (hdi.mono_set hs2),
      intervalIntegral.integral_sub hFi hlin]
    ring
  have hlinI : ∫ r in (1 : ℝ)..R, 2 * π / 3 * r = π / 3 * (R ^ 2 - 1) := by
    rw [intervalIntegral.integral_const_mul, integral_id]; ring
  -- the inner part
  have hFT : F T ≤ 2 * π / 3 * T ^ 3 + T ^ 2 := by
    have := hR₀ T hTR₀
    rw [abs_le] at this
    rw [hFS T (by linarith) (by linarith)]
    have h2 : (1 : ℝ) * T ^ 2 = T ^ 2 := one_mul _
    linarith
  have hin : |∫ r in (1 : ℝ)..T, (F r / r ^ 2 - 2 * π / 3 * r)| ≤ M * |T - 1| := by
    rw [← Real.norm_eq_abs]
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun r hr => ?_
    rw [Set.uIoc_of_le (by linarith)] at hr
    have hr1 : 1 ≤ r := le_of_lt hr.1
    have hF0 : 0 ≤ F r := Nat.cast_nonneg _
    have hFr : F r ≤ F T := hFmono hr.2
    have hq : F r / r ^ 2 ≤ F r := div_le_self hF0 (by nlinarith)
    have hq0 : 0 ≤ F r / r ^ 2 := by positivity
    have hpr : π * r ≤ 4 * T := by nlinarith [hr.2, Real.pi_pos]
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> nlinarith
  -- the outer part
  have hout : |∫ r in T..R, (F r / r ^ 2 - 2 * π / 3 * r)| ≤ 2 * |R - T| := by
    rw [← Real.norm_eq_abs]
    refine intervalIntegral.norm_integral_le_of_norm_le_const_ae ?_
    filter_upwards [compl_mem_ae_iff.2 (measure_singleton R)] with r hrne hr
    rw [Set.uIoc_of_le (by linarith)] at hr
    have hrR : r < R := lt_of_le_of_ne hr.2 hrne
    have hrT : T < r := hr.1
    have hc := hR₀ r (by linarith)
    have hFr := hFS r (by linarith) hrR
    have hc' : |F r + 1 - 2 * π / 3 * r ^ 3| ≤ 1 * r ^ 2 := by
      rw [hFr]; convert hc using 2; ring
    rw [abs_le] at hc'
    have hr0 : 0 < r := by linarith
    have hr2 : 0 < r ^ 2 := by positivity
    have hr21 : 1 ≤ r ^ 2 := by nlinarith
    have key : F r / r ^ 2 - 2 * π / 3 * r = (F r - 2 * π / 3 * r ^ 3) / r ^ 2 := by
      field_simp
    rw [Real.norm_eq_abs, key, abs_div, abs_of_pos hr2, div_le_iff₀ hr2, abs_le]
    constructor <;> nlinarith
  -- assemble
  rw [← hRsq]
  rw [habel, hsplitI, hlinI, hcardS]
  have hR1 : 1 ≤ R := by linarith
  have hRpos : 0 < R := by linarith
  have hfrac : (P.card - 1 : ℝ) / R = 2 * π / 3 * R ^ 2 + ((P.card : ℝ) - 2 * π / 3 * R ^ 3 - 1) / R := by
    field_simp; ring
  rw [hfrac]
  have hRsq' : √(N : ℝ) = R := rfl
  rw [hRsq'] at hcnt
  have he1 : |((P.card : ℝ) - 2 * π / 3 * R ^ 3 - 1) / R| ≤ R + 1 := by
    rw [abs_div, abs_of_pos hRpos, div_le_iff₀ hRpos, abs_le]
    constructor <;> nlinarith
  rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤ T - 1)] at hin
  rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤ R - T)] at hout
  have hεR : 6 + M * T ≤ ε * R := by
    have : (6 + M * T) / ε ≤ R := by linarith
    have := (div_le_iff₀ hε).1 this
    linarith [mul_comm R ε]
  rw [abs_le] at he1 hin hout ⊢
  have hMT : M * (T - 1) ≤ M * T := by nlinarith
  constructor <;> nlinarith

end QOU.FccMadelung
