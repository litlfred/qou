import QOU.Transcendental.Radial.RowBoundary
import QOU.Transcendental.Radial.RowBox
import QOU.Transcendental.Radial.ThetaIter

/-!
# Rows inside the depth integral

For `R > 0`, `0 < η ≤ 1`, `T > 0`, `H` and a box `|x|, |y| ≤ K` with `K ≥ R + 1`,
`∫_{−R}^{R} ∑_{y} ∑_{x} max(R − √(y² + t² + x²), 0) dt` differs from `∑_{y} (π/3)(R³ − 3Ry² + 2|y|³)`
(over `|y| ≤ R`) by at most `2R` times the row bound of `full_row` plus `2K(1/(3R) + 1/(3T)) + 2T + 2`.
For each `t ≠ 0` and `y`, the `x`-row is `row_box` with `c = √(y² + t²)`; its remainder is at most
`1/(3R) + 1/(3T)` when `c ≥ T` and at most `1` otherwise (at most `2T + 2` such `y`); the
boundary terms along `y` are one `full_row`; `theta_iter` evaluates the main term.

Archimedean step: T3 stepB
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial



set_option maxHeartbeats 8000000 in
/-- **Step B**: the `x`-rows inside the `t`-integral. -/
theorem stepB (R η T : ℝ) (H K : ℕ) (hR : 0 < R) (hη : 0 < η) (hη1 : η ≤ 1) (hT : 0 < T)
    (hK : R + 1 ≤ K) :
    |(∫ t in -R..R, ∑ y ∈ Ioc (-(K : ℤ)) K, ∑ x ∈ Ioc (-(K : ℤ)) K,
        max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0) -
      ∑ y ∈ Ioc (-(K : ℤ)) K,
        (if |(y : ℝ)| ≤ R then π / 3 * (R ^ 3 - 3 * R * (y : ℝ) ^ 2 + 2 * |(y : ℝ)| ^ 3) else 0)| ≤
      (2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (1 ^ 2 / (1 * R)) +
        1 / Real.sqrt (1 ^ 2 / (1 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)) +
        2 * K * (1 / (3 * R) + 1 / (3 * T)) + (2 * T + 2)) * (2 * R) := by
  have Pk2_neg : ∀ (x : ℝ), Pk 2 (-x) = Pk 2 x := by
    intro x
    have hb : ∀ u : ℝ, bernoulliFun 2 u = u ^ 2 - u + 1 / 6 := fun u => by
      simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]; ring
    by_cases h : Int.fract x = 0
    · rw [Pk, Pk, Int.fract_neg_eq_zero.2 h, h]
    · rw [Pk, Pk, Int.fract_neg h, hb, hb]; ring
  have ycell : ∀ (R T t : ℝ) (y : ℤ) (K : ℕ) (hR : 0 < R) (hT : 0 < T) (ht : t ≠ 0) (htR : |t| ≤ R) (hK : R + 1 ≤ K), |∑ x ∈ Ioc (-(K : ℤ)) K, max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0 - (∫ u in -R..R, max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + u ^ 2)) 0) + Real.sqrt (Real.sqrt (R ^ 2 - t ^ 2) ^ 2 - (1 * (y : ℝ) + 0) ^ 2) / R * Pk 2 ((0 - Real.sqrt (Real.sqrt (R ^ 2 - t ^ 2) ^ 2 - (1 * (y : ℝ) + 0) ^ 2)) / 1)| ≤ 1 / (3 * R) + 1 / (3 * T) + (if |(y : ℝ)| < T then 1 else 0) := by
    intro R T t y K hR hT ht htR hK
    set c := Real.sqrt ((y : ℝ) ^ 2 + t ^ 2) with hc
    have hc2 : c ^ 2 = (y : ℝ) ^ 2 + t ^ 2 := Real.sq_sqrt (by positivity)
    have hc0 : 0 < c := Real.sqrt_pos.2 (by have := pow_pos (abs_pos.2 ht) 2; rw [sq_abs] at this; positivity)
    have ht2 : t ^ 2 ≤ R ^ 2 := by rw [← sq_abs t]; exact pow_le_pow_left₀ (abs_nonneg t) htR 2
    have hY2 : Real.sqrt (R ^ 2 - t ^ 2) ^ 2 = R ^ 2 - t ^ 2 := Real.sq_sqrt (by linarith)
    have e_sum : ∑ x ∈ Ioc (-(K : ℤ)) K, max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0 =
        ∑ x ∈ Ioc (-(K : ℤ)) K, max (R - Real.sqrt (c ^ 2 + (1 * (x : ℝ) + 0) ^ 2)) 0 := by
      refine sum_congr rfl fun x _ => ?_; rw [hc2]; ring_nf
    have e_int : (∫ u in -R..R, max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + u ^ 2)) 0) =
        ∫ u in -R..R, max (R - Real.sqrt (c ^ 2 + u ^ 2)) 0 := by rw [hc2]
    have e_bd : Real.sqrt (R ^ 2 - t ^ 2) ^ 2 - (1 * (y : ℝ) + 0) ^ 2 = R ^ 2 - c ^ 2 := by
      rw [hY2, hc2]; ring
    rw [e_sum, e_int, e_bd]
    have hRT : 0 ≤ 1 / (3 * R) + 1 / (3 * T) := by positivity
    have hite : 0 ≤ (if |(y : ℝ)| < T then (1 : ℝ) else 0) := by split_ifs <;> norm_num
    rcases lt_or_ge c R with hcR | hcR
    · set X := Real.sqrt (R ^ 2 - c ^ 2) with hX
      have hXR : X ≤ R := by
        calc X ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
          _ = R := Real.sqrt_sq hR.le
      have hX0 : 0 ≤ X := Real.sqrt_nonneg _
      have hA : -(K : ℤ) ≤ ⌊(-X - 0) / 1⌋ := by
        rw [Int.le_floor]; push_cast; linarith
      have hB : ⌊(X - 0) / 1⌋ ≤ (K : ℤ) := by
        rw [Int.floor_le_iff]; push_cast; linarith
      have key := row_box R c 1 0 (-(K : ℤ)) K hc0 hcR one_pos hA hB
      have e2 : 1 * X / (2 * R) * (Pk 2 ((X - 0) / 1) + Pk 2 ((-X - 0) / 1)) =
          X / R * Pk 2 ((0 - X) / 1) := by
        have : Pk 2 ((X - 0) / 1) = Pk 2 ((-X - 0) / 1) := by
          rw [show (X - 0) / 1 = -((-X - 0) / 1) by ring, Pk2_neg]
        rw [this, show (0 - X) / 1 = (-X - 0) / 1 by ring]; field_simp; ring
      rw [e2, one_div_one, one_mul] at key
      refine key.trans ?_
      rcases le_or_gt T c with hTc | hTc
      · refine (min_le_left _ _).trans ?_
        have : 1 ^ 2 / (3 * c) ≤ 1 / (3 * T) := by
          rw [one_pow]; exact div_le_div_of_nonneg_left zero_le_one (by positivity) (by linarith)
        rw [one_pow] at this ⊢; linarith
      · refine (min_le_right _ _).trans ?_
        have hy : |(y : ℝ)| < T := by
          have : |(y : ℝ)| ≤ c := by
            rw [hc, ← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg t])
          linarith
        rw [if_pos hy]; linarith
    · have hz : ∀ v : ℝ, max (R - Real.sqrt (c ^ 2 + v ^ 2)) 0 = 0 := by
        intro v; apply max_eq_right; rw [sub_nonpos]
        calc R ≤ c := hcR
          _ = Real.sqrt (c ^ 2) := (Real.sqrt_sq hc0.le).symm
          _ ≤ _ := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg v])
      have h0 : Real.sqrt (R ^ 2 - c ^ 2) = 0 := Real.sqrt_eq_zero'.2 (by nlinarith)
      simp only [hz, h0, sum_const_zero, intervalIntegral.integral_zero, zero_div, zero_mul,
        sub_zero, add_zero, abs_zero]
      linarith
  have card_small : ∀ (T : ℝ) (hT : 0 < T) (K : ℕ), ∑ y ∈ Ioc (-(K : ℤ)) K, (if |(y : ℝ)| < T then (1 : ℝ) else 0) ≤ 2 * T + 2 := by
    intro T hT K
    rw [Finset.sum_boole]
    have hsub : (Ioc (-(K : ℤ)) K).filter (fun y : ℤ => |(y : ℝ)| < T) ⊆ Ioc (-⌈T⌉) ⌈T⌉ := by
      intro y hy
      simp only [mem_filter, mem_Ioc, abs_lt] at hy ⊢
      obtain ⟨_, h1, h2⟩ := hy
      have hc := Int.le_ceil T
      constructor
      · have : (-(⌈T⌉ : ℝ)) < y := by linarith
        exact_mod_cast this
      · have : (y : ℝ) ≤ ⌈T⌉ := by linarith
        exact_mod_cast this
    calc (((Ioc (-(K : ℤ)) K).filter (fun y : ℤ => |(y : ℝ)| < T)).card : ℝ)
        ≤ ((Ioc (-⌈T⌉) ⌈T⌉).card : ℝ) := by exact_mod_cast card_le_card hsub
      _ = 2 * (⌈T⌉ : ℝ) := by
        have hpos := Int.ceil_pos.2 hT
        have e : (((⌈T⌉ - -⌈T⌉).toNat : ℕ) : ℤ) = 2 * ⌈T⌉ := by
          rw [Int.toNat_of_nonneg (by omega)]; ring
        have e' : (((⌈T⌉ - -⌈T⌉).toNat : ℕ) : ℝ) = 2 * (⌈T⌉ : ℝ) := by exact_mod_cast e
        rw [Int.card_Ioc, e']
      _ ≤ 2 * T + 2 := by have := Int.ceil_lt_add_one T; linarith
  set f : ℤ → ℝ → ℝ → ℝ := fun y t u => max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + u ^ 2)) 0
    with hf
  have hfc : ∀ y : ℤ, Continuous (Function.uncurry (f y)) := by intro y; simp only [hf]; fun_prop
  set g : ℤ → ℝ → ℝ := fun y t => ∫ u in -R..R, f y t u with hg
  have hgc : ∀ y, Continuous (g y) := fun y =>
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' (hfc y) _ _
  have hΘ : ∑ y ∈ Ioc (-(K : ℤ)) K,
      (if |(y : ℝ)| ≤ R then π / 3 * (R ^ 3 - 3 * R * (y : ℝ) ^ 2 + 2 * |(y : ℝ)| ^ 3) else 0) =
      ∫ t in -R..R, ∑ y ∈ Ioc (-(K : ℤ)) K, g y t := by
    rw [intervalIntegral.integral_finset_sum (fun y _ => (hgc y).intervalIntegrable _ _)]
    exact sum_congr rfl fun y _ => (theta_iter R y hR).symm
  have hS : Continuous fun t : ℝ => ∑ y ∈ Ioc (-(K : ℤ)) K, ∑ x ∈ Ioc (-(K : ℤ)) K,
      max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0 := by fun_prop
  have hG : Continuous fun t => ∑ y ∈ Ioc (-(K : ℤ)) K, g y t :=
    continuous_finset_sum _ fun y _ => hgc y
  rw [hΘ, ← intervalIntegral.integral_sub (hS.intervalIntegrable _ _) (hG.intervalIntegrable _ _),
    ← Real.norm_eq_abs]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const_ae ?_).trans
    (le_of_eq (by rw [show R - -R = 2 * R by ring, abs_of_pos (by linarith)]))
  have hae : ∀ᵐ t ∂(volume : Measure ℝ), t ≠ 0 := compl_mem_ae_iff.2 (measure_singleton 0)
  filter_upwards [hae] with t ht htI
  rw [Set.uIoc_of_le (by linarith)] at htI
  have htR : |t| ≤ R := abs_le.2 ⟨htI.1.le, htI.2⟩
  set bd : ℤ → ℝ := fun y => Real.sqrt (Real.sqrt (R ^ 2 - t ^ 2) ^ 2 - (1 * (y : ℝ) + 0) ^ 2) / R *
    Pk 2 ((0 - Real.sqrt (Real.sqrt (R ^ 2 - t ^ 2) ^ 2 - (1 * (y : ℝ) + 0) ^ 2)) / 1) with hbd
  have hsplit : (∑ y ∈ Ioc (-(K : ℤ)) K, ∑ x ∈ Ioc (-(K : ℤ)) K,
      max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0) - ∑ y ∈ Ioc (-(K : ℤ)) K, g y t =
      ∑ y ∈ Ioc (-(K : ℤ)) K, ((∑ x ∈ Ioc (-(K : ℤ)) K,
        max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0) - g y t + bd y) -
      ∑ y ∈ Ioc (-(K : ℤ)) K, bd y := by
    rw [sum_add_distrib, sum_sub_distrib]; ring
  rw [hsplit, Real.norm_eq_abs]
  have hcell : ∑ y ∈ Ioc (-(K : ℤ)) K, |(∑ x ∈ Ioc (-(K : ℤ)) K,
        max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0) - g y t + bd y| ≤
      2 * K * (1 / (3 * R) + 1 / (3 * T)) + (2 * T + 2) := by
    calc _ ≤ ∑ y ∈ Ioc (-(K : ℤ)) K, (1 / (3 * R) + 1 / (3 * T) +
          (if |(y : ℝ)| < T then (1 : ℝ) else 0)) :=
          sum_le_sum fun y _ => ycell R T t y K hR hT ht htR hK
      _ = 2 * K * (1 / (3 * R) + 1 / (3 * T)) +
          ∑ y ∈ Ioc (-(K : ℤ)) K, (if |(y : ℝ)| < T then (1 : ℝ) else 0) := by
          rw [sum_add_distrib, sum_const, Int.card_Ioc, nsmul_eq_mul]
          congr 1
          rw [show ((K : ℤ) - -(K : ℤ)) = ((2 * K : ℕ) : ℤ) by push_cast; ring, Int.toNat_natCast]
          push_cast; ring
      _ ≤ _ := by linarith [card_small T hT K]
  have hBB : |∑ y ∈ Ioc (-(K : ℤ)) K, bd y| ≤
      2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (1 ^ 2 / (1 * R)) +
        1 / Real.sqrt (1 ^ 2 / (1 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)) := by
    rcases lt_or_eq_of_le htR with h | h
    · have hY : 0 < Real.sqrt (R ^ 2 - t ^ 2) := Real.sqrt_pos.2 (by
        have : t ^ 2 < R ^ 2 := by rw [← sq_abs t]; exact pow_lt_pow_left₀ h (abs_nonneg t) two_ne_zero
        linarith)
      have hYR : Real.sqrt (R ^ 2 - t ^ 2) ≤ R := by
        calc _ ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg t])
          _ = R := Real.sqrt_sq hR.le
      exact full_row (Real.sqrt (R ^ 2 - t ^ 2)) R η 0 1 1 0 H (-(K : ℤ)) K hR hY hYR hη hη1
        one_pos le_rfl (by push_cast; linarith) (by push_cast; linarith)
    · have h0 : ∀ y : ℤ, bd y = 0 := by
        intro y
        have : Real.sqrt (R ^ 2 - t ^ 2) = 0 := by
          rw [Real.sqrt_eq_zero', ← sq_abs t, h]; simp
        simp only [hbd, this]
        rw [Real.sqrt_eq_zero'.2 (by nlinarith [sq_nonneg (1 * (y : ℝ) + 0)])]; simp
      rw [sum_congr rfl fun y _ => h0 y, sum_const_zero, abs_zero]
      positivity
  refine (abs_sub _ _).trans ?_
  refine (add_le_add ((abs_sum_le_sum_abs _ _).trans hcell) hBB).trans (le_of_eq ?_)
  ring

end QOU.Radial
