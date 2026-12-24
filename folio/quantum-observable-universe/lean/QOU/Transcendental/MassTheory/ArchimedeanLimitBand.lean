import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints
import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints.ArchimedeanLimitShiftedOnePiSqDivSix

/-!
# Faddeev limit on the band `q² ≤ x ≤ q` (bean `qou-adgd`, brick B1)

The shifted-index limit at `x = 1` (`archimedeanLimit_shifted_one`) is the case `x = q`
of `D_n(x; q) = ∏_{k<n} (1 - x qᵏ)`. This file proves the same limit `π²/6`
**uniformly** for `x` in the band `q² ≤ x ≤ q`, where `x` may move with `q`. Writing
`x = q^(1+θ)`, this is the offset product `∏_{k<n} (1 - q^(k+1+θ))` for `θ ∈ [0, 1]`.

It is the first input to the off-resonance limit above `x = 1`
(`OffResonanceArchimedeanLimit`, `ArchimedeanLimitAboveOne.lean`). There, after the
product is split at the resonance index, each half is an offset product of this kind,
and its first factor is estimated separately.

The proof follows `archimedeanLimit_shifted_one`. The `m`-series term carries `x^(m+1)`
in place of `q^(m+1)`. The upper bound uses `x ≤ q`; the lower bound uses
`x^(m+1) ≥ (q²)^(m+1) ≥ 1 - 2(m+1)(1 - q)` (Bernoulli).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer

/-- **Faddeev limit on the band `q² ≤ x ≤ q`.** As `q → 1⁻` and `n(1 - q) → ∞`,
    `(1 - q) · log Φ_n(x; q) → Li₂(1) = π²/6`, uniformly for `q² ≤ x ≤ q`. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
theorem archimedeanLimit_band :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q x : ℝ) (n : ℕ),
      (1 - δ < q) ∧ (q < 1) ∧ (n : ℝ) * (1 - q) > δ⁻¹ ∧ q ^ 2 ≤ x ∧ x ≤ q →
        ‖(1 - q) * Real.log (partialProductLocal q x n) - LiTwo 1‖ < ε := by
  -- the `m`-series term
  let T : ℝ → ℝ → ℕ → ℕ → ℝ := fun q x n m =>
    (1 - q) * (x ^ (m + 1) / ((m : ℝ) + 1) * ((q ^ ((m + 1) * n) - 1) / (q ^ (m + 1) - 1)))
  have T_geom : ∀ {q x : ℝ}, 0 < q → q < 1 → ∀ n m : ℕ,
      T q x n m = (x ^ (m + 1) / ∑ j ∈ Finset.range (m + 1), q ^ j) *
        (1 - q ^ ((m + 1) * n)) / ((m : ℝ) + 1) := by
    intro q x hq0 hq1 n m
    set S : ℝ := ∑ j ∈ Finset.range (m + 1), q ^ j
    have hS1 : 1 ≤ S := by
      have h0 : (0 : ℕ) ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.succ_pos m)
      have := Finset.single_le_sum (fun j _ => pow_nonneg hq0.le j) h0
      simpa using this
    have hSne : S ≠ 0 := by linarith
    have h1qne : 1 - q ≠ 0 := by linarith
    have hgm : q ^ (m + 1) - 1 = -((1 - q) * S) := by
      have := geom_sum_mul q (m + 1)
      linarith
    have hmne : ((m : ℝ) + 1) ≠ 0 := by positivity
    simp only [T]
    rw [hgm]
    field_simp
    ring
  have T_bounds : ∀ {q x : ℝ}, 0 < q → q < 1 → q ^ 2 ≤ x → x ≤ q → ∀ n m : ℕ,
      0 ≤ T q x n m ∧ T q x n m ≤ 1 / ((m : ℝ) + 1) ^ 2 ∧
        1 / ((m : ℝ) + 1) ^ 2 - T q x n m ≤ 2 * (1 - q) + q ^ n := by
    intro q x hq0 hq1 hxlo hxhi n m
    have hx0 : 0 ≤ x := le_trans (sq_nonneg q) hxlo
    set S : ℝ := ∑ j ∈ Finset.range (m + 1), q ^ j
    have hm_pos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have hS1 : 1 ≤ S := by
      have h0 : (0 : ℕ) ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.succ_pos m)
      have := Finset.single_le_sum (fun j _ => pow_nonneg hq0.le j) h0
      simpa using this
    have hSpos : 0 < S := by linarith
    have hS_lo : ((m : ℝ) + 1) * q ^ (m + 1) ≤ S := by
      calc ((m : ℝ) + 1) * q ^ (m + 1)
          = ∑ _j ∈ Finset.range (m + 1), q ^ (m + 1) := by
              simp [Finset.sum_const, Nat.cast_add, Nat.cast_one]
        _ ≤ ∑ j ∈ Finset.range (m + 1), q ^ j := by
              refine Finset.sum_le_sum (fun j hj => ?_)
              exact pow_le_pow_of_le_one hq0.le hq1.le
                (Nat.le_of_lt (Finset.mem_range.mp hj))
    have hS_hi : S ≤ (m : ℝ) + 1 := by
      calc ∑ j ∈ Finset.range (m + 1), q ^ j
          ≤ ∑ _j ∈ Finset.range (m + 1), (1 : ℝ) :=
            Finset.sum_le_sum (fun j _ => pow_le_one₀ hq0.le hq1.le)
        _ = (m : ℝ) + 1 := by simp
    have hxq : x ^ (m + 1) ≤ q ^ (m + 1) := pow_le_pow_left₀ hx0 hxhi (m + 1)
    set u : ℝ := x ^ (m + 1) / S
    set v : ℝ := 1 - q ^ ((m + 1) * n)
    have hu0 : 0 ≤ u := div_nonneg (pow_nonneg hx0 _) hSpos.le
    have hu_hi : u ≤ 1 / ((m : ℝ) + 1) := by
      rw [div_le_div_iff₀ hSpos hm_pos, one_mul, mul_comm]
      nlinarith
    have hv0 : 0 ≤ v := by
      have : q ^ ((m + 1) * n) ≤ 1 := pow_le_one₀ hq0.le hq1.le
      linarith
    have hv_hi : v ≤ 1 := by
      have : 0 ≤ q ^ ((m + 1) * n) := pow_nonneg hq0.le _
      linarith
    rw [T_geom hq0 hq1 n m]
    change 0 ≤ u * v / ((m : ℝ) + 1) ∧
      u * v / ((m : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) ^ 2 ∧
      1 / ((m : ℝ) + 1) ^ 2 - u * v / ((m : ℝ) + 1) ≤ 2 * (1 - q) + q ^ n
    refine ⟨div_nonneg (mul_nonneg hu0 hv0) hm_pos.le, ?_, ?_⟩
    · have huv : u * v ≤ 1 / ((m : ℝ) + 1) := by
        calc u * v ≤ (1 / ((m : ℝ) + 1)) * 1 :=
              mul_le_mul hu_hi hv_hi hv0 (by positivity)
          _ = 1 / ((m : ℝ) + 1) := mul_one _
      calc u * v / ((m : ℝ) + 1)
          ≤ (1 / ((m : ℝ) + 1)) / ((m : ℝ) + 1) :=
            div_le_div_of_nonneg_right huv hm_pos.le
        _ = 1 / ((m : ℝ) + 1) ^ 2 := by rw [div_div, sq]
    · -- Bernoulli for `(q²)^(m+1)`, and `x^(m+1) ≥ (q²)^(m+1)`
      have hq2 : (q ^ 2) ^ (m + 1) ≤ x ^ (m + 1) := pow_le_pow_left₀ (sq_nonneg q) hxlo (m + 1)
      have hbern : 1 - ((m : ℝ) + 1) * (2 * (1 - q)) ≤ x ^ (m + 1) := by
        have hq2lo : -2 ≤ -(1 - q ^ 2) := by nlinarith
        have h := one_add_mul_le_pow (a := -(1 - q ^ 2)) hq2lo (m + 1)
        have heq : 1 + -(1 - q ^ 2) = q ^ 2 := by ring
        rw [heq] at h
        push_cast at h
        have h1q2 : 1 - q ^ 2 ≤ 2 * (1 - q) := by nlinarith
        nlinarith
      have hu_lo : 1 / ((m : ℝ) + 1) - 2 * (1 - q) ≤ u := by
        have hstep1 : x ^ (m + 1) / ((m : ℝ) + 1) ≤ x ^ (m + 1) / S :=
          div_le_div_of_nonneg_left (pow_nonneg hx0 _) hSpos hS_hi
        have hstep2 : 1 / ((m : ℝ) + 1) - 2 * (1 - q) ≤ x ^ (m + 1) / ((m : ℝ) + 1) := by
          rw [le_div_iff₀ hm_pos]
          have : (1 / ((m : ℝ) + 1) - 2 * (1 - q)) * ((m : ℝ) + 1) =
              1 - ((m : ℝ) + 1) * (2 * (1 - q)) := by field_simp
          linarith
        exact le_trans hstep2 hstep1
      have hqmn : q ^ ((m + 1) * n) ≤ q ^ n :=
        pow_le_pow_of_le_one hq0.le hq1.le (Nat.le_mul_of_pos_left n (Nat.succ_pos m))
      have hv_lo : 1 - q ^ n ≤ v := by simp only [v]; linarith
      have hgap : 1 / ((m : ℝ) + 1) - u * v ≤ 2 * (1 - q) + q ^ n := by
        have h1 : 1 / ((m : ℝ) + 1) - u ≤ 2 * (1 - q) := by linarith
        have h2 : u * (1 - v) ≤ q ^ n := by
          have h1v : 1 - v ≤ q ^ n := by linarith
          have hu1 : u ≤ 1 := le_trans hu_hi (by rw [div_le_one hm_pos]; linarith)
          calc u * (1 - v) ≤ 1 * q ^ n :=
                mul_le_mul hu1 h1v (by linarith) zero_le_one
            _ = q ^ n := one_mul _
        linarith
      have hdiv : 1 / ((m : ℝ) + 1) ^ 2 - u * v / ((m : ℝ) + 1) =
          (1 / ((m : ℝ) + 1) - u * v) / ((m : ℝ) + 1) := by
        field_simp
      rw [hdiv]
      calc (1 / ((m : ℝ) + 1) - u * v) / ((m : ℝ) + 1)
          ≤ (2 * (1 - q) + q ^ n) / ((m : ℝ) + 1) :=
            div_le_div_of_nonneg_right hgap hm_pos.le
        _ ≤ 2 * (1 - q) + q ^ n :=
            div_le_self (by linarith [pow_nonneg hq0.le n])
              (by linarith [Nat.cast_nonneg (α := ℝ) m])
  have rescaled_eq_tsum : ∀ {q x : ℝ}, 0 < q → q < 1 → 0 ≤ x → x ≤ q → ∀ n : ℕ,
      (1 - q) * Real.log (partialProductLocal q x n) = ∑' m : ℕ, T q x n m := by
    intro q x hq0 hq1 hx0 hxq n
    have hxk : ∀ k : ℕ, x * q ^ k < 1 := by
      intro k
      have h1 : x * q ^ k ≤ q * 1 :=
        mul_le_mul hxq (pow_le_one₀ hq0.le hq1.le) (pow_nonneg hq0.le k) hq0.le
      linarith
    have hpos : ∀ k ∈ Finset.range n, (0 : ℝ) < 1 - x * q ^ k := by
      intro k _; linarith [hxk k]
    have hlt : ∀ k ∈ Finset.range n, |x * q ^ k| < 1 := by
      intro k _
      rw [abs_of_nonneg (mul_nonneg hx0 (pow_nonneg hq0.le k))]
      exact hxk k
    have hqpow : ∀ m : ℕ, q ^ (m + 1) ≠ 1 :=
      fun m => (pow_lt_one₀ hq0.le hq1 (Nat.succ_ne_zero m)).ne
    rw [partialProduct_log_eq_mseries q x n hpos hlt hqpow, ← tsum_mul_left]
  intro ε hε
  have hone : Summable (fun m : ℕ => (1 : ℝ) / ((m : ℝ) + 1) ^ 2) := by
    simpa using summable_LiTwo_terms (x := 1) (by norm_num)
  have hhas : HasSum (fun m : ℕ => (1 : ℝ) / ((m : ℝ) + 1) ^ 2) (LiTwo 1) := by
    rw [LiTwo_one_eq_tsum]
    exact hone.hasSum
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp hhas.tendsto_sum_nat (ε / 2) (by positivity)
  have hM' := hM M le_rfl
  rw [Real.dist_eq] at hM'
  set K : ℝ := (M : ℝ) + 1
  have hK1 : (1 : ℝ) ≤ K := by simp only [K]; linarith [Nat.cast_nonneg (α := ℝ) M]
  have hK0 : 0 < K := lt_of_lt_of_le one_pos hK1
  set D : ℝ := max 1 (Real.log (4 * K / ε))
  have hD1 : (1 : ℝ) ≤ D := le_max_left _ _
  have hD0 : 0 < D := lt_of_lt_of_le one_pos hD1
  set δ : ℝ := min (min (ε / (8 * K)) (1 / D)) (1 / 2)
  have hδ0 : 0 < δ := lt_min (lt_min (by positivity) (by positivity)) (by norm_num)
  refine ⟨δ, hδ0, ?_⟩
  rintro q x n ⟨hq_lo, hq1, hn, hxlo, hxhi⟩
  have hδ_half : δ ≤ 1 / 2 := min_le_right _ _
  have hδ_ε : δ ≤ ε / (8 * K) := le_trans (min_le_left _ _) (min_le_left _ _)
  have hδ_D : δ ≤ 1 / D := le_trans (min_le_left _ _) (min_le_right _ _)
  have hq0 : 0 < q := by linarith
  have hx0 : 0 ≤ x := le_trans (sq_nonneg q) hxlo
  have hsum_q : Summable (T q x n) :=
    Summable.of_nonneg_of_le (fun m => (T_bounds hq0 hq1 hxlo hxhi n m).1)
      (fun m => (T_bounds hq0 hq1 hxlo hxhi n m).2.1) hone
  have h_le : (1 - q) * Real.log (partialProductLocal q x n) ≤ LiTwo 1 := by
    rw [rescaled_eq_tsum hq0 hq1 hx0 hxhi n, LiTwo_one_eq_tsum]
    exact hsum_q.tsum_le_tsum (fun m => (T_bounds hq0 hq1 hxlo hxhi n m).2.1) hone
  have h_part_le : ∑ m ∈ Finset.range M, T q x n m ≤
      (1 - q) * Real.log (partialProductLocal q x n) := by
    rw [rescaled_eq_tsum hq0 hq1 hx0 hxhi n]
    exact hsum_q.sum_le_tsum (Finset.range M)
      (fun m _ => (T_bounds hq0 hq1 hxlo hxhi n m).1)
  have h_fin_gap :
      (∑ m ∈ Finset.range M, (1 : ℝ) / ((m : ℝ) + 1) ^ 2) -
        ∑ m ∈ Finset.range M, T q x n m ≤ (M : ℝ) * (2 * (1 - q) + q ^ n) := by
    rw [← Finset.sum_sub_distrib]
    calc ∑ m ∈ Finset.range M, ((1 : ℝ) / ((m : ℝ) + 1) ^ 2 - T q x n m)
        ≤ ∑ _m ∈ Finset.range M, (2 * (1 - q) + q ^ n) :=
          Finset.sum_le_sum (fun m _ => (T_bounds hq0 hq1 hxlo hxhi n m).2.2)
      _ = (M : ℝ) * (2 * (1 - q) + q ^ n) := by simp; ring
  have hb1 : K * (2 * (1 - q)) < ε / 4 := by
    have h1q : 1 - q < δ := by linarith
    calc K * (2 * (1 - q)) < K * (2 * δ) := by nlinarith
      _ ≤ K * (2 * (ε / (8 * K))) := by nlinarith
      _ = ε / 4 := by field_simp; ring
  have hb2 : K * q ^ n < ε / 4 := by
    have hqn_le : q ^ n ≤ Real.exp (-((n : ℝ) * (1 - q))) := pow_le_exp_neg_mul hq0 n
    have hlt : Real.exp (-((n : ℝ) * (1 - q))) < Real.exp (-δ⁻¹) :=
      Real.exp_lt_exp.mpr (by linarith [hn])
    have hDδinv : D ≤ δ⁻¹ := by
      rw [← one_div, le_div_iff₀ hδ0, mul_comm]
      exact (le_div_iff₀ hD0).mp hδ_D
    have hexp_le : Real.exp (-δ⁻¹) ≤ ε / (4 * K) := by
      have hy : (0 : ℝ) < 4 * K / ε := by positivity
      have hstep : Real.exp (-δ⁻¹) ≤ Real.exp (-Real.log (4 * K / ε)) :=
        Real.exp_le_exp.mpr (by linarith [le_max_right (1 : ℝ) (Real.log (4 * K / ε))])
      have hval : Real.exp (-Real.log (4 * K / ε)) = ε / (4 * K) := by
        rw [Real.exp_neg, Real.exp_log hy, inv_div]
      rwa [hval] at hstep
    calc K * q ^ n ≤ K * Real.exp (-((n : ℝ) * (1 - q))) :=
          mul_le_mul_of_nonneg_left hqn_le hK0.le
      _ < K * Real.exp (-δ⁻¹) := mul_lt_mul_of_pos_left hlt hK0
      _ ≤ K * (ε / (4 * K)) := mul_le_mul_of_nonneg_left hexp_le hK0.le
      _ = ε / 4 := by field_simp
  have hMK : (M : ℝ) * (2 * (1 - q) + q ^ n) ≤ K * (2 * (1 - q) + q ^ n) := by
    apply mul_le_mul_of_nonneg_right _ (by linarith [pow_nonneg hq0.le n])
    simp only [K]; linarith
  have htail : LiTwo 1 - ε / 2 < ∑ m ∈ Finset.range M, (1 : ℝ) / ((m : ℝ) + 1) ^ 2 := by
    linarith [(abs_lt.mp hM').1]
  rw [Real.norm_eq_abs, abs_lt]
  refine ⟨?_, by linarith⟩
  nlinarith

end QOU.Archimedean
