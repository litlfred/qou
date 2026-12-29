import Mathlib.Data.Real.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Order.Interval.Set.UnorderedInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.ENat.Basic
import Mathlib.Algebra.Order.Field.Basic

/-!
# Times in the unit interval

Elementary inequalities for times and bounds, used for curves that are cut into pieces.
-/

set_option autoImplicit false

open Set

namespace MathlibExt.KhesinClosed

section


lemma sq_bound {c K M X n d : ℝ} (hc : 0 < c) (hK : 1 ≤ K) (hM : 0 ≤ M)
    (hMc : 8 * K ^ 2 ≤ c ^ 2 * M ^ 2) (hn : 0 ≤ n) (hd : 0 ≤ d)
        (h : c ^ 2 * X ^ 2 ≤ 8 * (K * n ^ 2 + K ^ 2 * d ^ 2)) :
    X ≤ M * (n + d) := by
  refine le_of_sq_le_sq ?_ (by positivity)
  have h1 : 8 * (K * n ^ 2 + K ^ 2 * d ^ 2) ≤ 8 * K ^ 2 * (n + d) ^ 2 := by
    have : K * n ^ 2 ≤ K ^ 2 * n ^ 2 := by gcongr; nlinarith
    nlinarith [mul_nonneg (sq_nonneg K) (mul_nonneg hn hd)]
  have h2 : 8 * K ^ 2 * (n + d) ^ 2 ≤ c ^ 2 * M ^ 2 * (n + d) ^ 2 := by gcongr
  have h3 : c ^ 2 * X ^ 2 ≤ c ^ 2 * (M * (n + d)) ^ 2 := by nlinarith
  exact le_of_mul_le_mul_left h3 (by positivity)

lemma le_of_sq_le_mul {c A z : ℝ} (hc : 0 < c) (hA : 0 ≤ A) (hz : 0 ≤ z)
    (h : c * z ^ 2 ≤ A * z) : z ≤ A / c := by
  rcases hz.eq_or_lt with h0 | h0
  · rw [← h0]; positivity
  · rw [le_div_iff₀ hc]
    refine le_of_mul_le_mul_right ?_ h0
    linarith [pow_two z]

/-- The number of pieces. -/
lemma exists_number {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (D : ℝ) :
    ∃ N : ℕ, 0 < N ∧ (1 : ℝ) / N ≤ η ∧ ∀ L, L ≤ D → L * (1 / N) ≤ δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max (1 / η) (|D| / δ))
  have h1 := (le_max_left _ _).trans_lt hn
  have h2 := (le_max_right _ _).trans_lt hn
  have hn0 : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) h1
  refine ⟨n, by exact_mod_cast hn0, ?_, fun L hL => ?_⟩
  · rw [div_le_iff₀ hn0]; rw [div_lt_iff₀ hη] at h1; linarith
  · rw [mul_one_div, div_le_iff₀ hn0]; rw [div_lt_iff₀ hδ] at h2
    linarith [le_abs_self D]

lemma piece_bounds {N : ℕ} (hN : 0 < N) (i : Fin N) : (0 : ℝ) ≤ (i : ℝ) / N ∧
    (i : ℝ) / N < ((i : ℝ) + 1) / N ∧ ((i : ℝ) + 1) / N ≤ 1 ∧
      ((i : ℝ) + 1) / N - (i : ℝ) / N = 1 / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨by positivity, by gcongr; linarith, ?_, by ring⟩
  rw [div_le_one hN']; exact_mod_cast i.2

/-- The time, cut off to the unit interval. -/
noncomputable def cut (t : ℝ) : ℝ := max 0 (min 1 t)

lemma cut_mem (t : ℝ) : cut t ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

lemma cut_eq {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : cut t = t := by
  rw [cut, min_eq_right ht.2, max_eq_right ht.1]

lemma exists_min_pos (n : ℕ) {δ : ℕ → ℝ} (h : ∀ i, 0 < δ i) : ∃ d > 0, ∀ i < n, d ≤ δ i := by
  induction n with
  | zero => exact ⟨1, one_pos, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
  | succ n ih =>
    obtain ⟨d, hd, h1⟩ := ih
    refine ⟨min d (δ n), lt_min hd (h n), fun i hi => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h2 | rfl
    · exact (min_le_left _ _).trans (h1 i h2)
    · exact min_le_right _ _

/-- The bound for the integrand. -/
lemma angle_upper {K c d σ N e : ℝ} (hc : 0 < c) (hd : 0 < d) (hK : 0 ≤ K)
    (he : (2 * d + c * |σ|) / 4 ≤ e) (hN : N ≤ 2 * K * d + 4 * K ^ 2 * σ ^ 2) :
    N / e ^ 2 ≤ (16 * K / c) * (2 * d * c / (2 * d + c * |σ|) ^ 2) + 64 * K ^ 2 / c ^ 2 := by
  have hσ := abs_nonneg σ
  have h0 : 0 < 2 * d + c * |σ| := by positivity
  have h1 : 0 < e := lt_of_lt_of_le (by positivity) he
  have h2 : ((2 * d + c * |σ|) / 4) ^ 2 ≤ e ^ 2 := pow_le_pow_left₀ (by positivity) he 2
  calc N / e ^ 2 ≤ (2 * K * d + 4 * K ^ 2 * σ ^ 2) / ((2 * d + c * |σ|) / 4) ^ 2 :=
        div_le_div₀ (by positivity) hN (by positivity) h2
    _ = (16 * K / c) * (2 * d * c / (2 * d + c * |σ|) ^ 2) +
          64 * K ^ 2 * (σ ^ 2 / (2 * d + c * |σ|) ^ 2) := by
        have hi := mul_inv_cancel₀ hc.ne'
        generalize 2 * d + c * |σ| = u
        linear_combination -(32 * K * d * u⁻¹ ^ 2) * hi
    _ ≤ _ := by
        have h3 : σ ^ 2 / (2 * d + c * |σ|) ^ 2 ≤ (c ^ 2)⁻¹ := by
          rw [div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀ (by positivity),
            ← sq_abs σ, ← mul_pow]
          exact pow_le_pow_left₀ (by positivity) (by linarith) 2
        have := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 64 * K ^ 2)
        rw [div_eq_mul_inv (64 * K ^ 2)]
        linarith

lemma mul_mem_unit {u τ : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hτ : τ ∈ Icc (0 : ℝ) 1) :
    u * τ ∈ Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg hu.1 hτ.1, mul_le_one₀ hu.2 hτ.1 hτ.2⟩

/-- For each `t`, the time `t` is a multiple of a short time. -/
lemma exists_short (t : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, 0 < n ∧ |t / n| < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (|t| / ε)
  have hn0 : (0 : ℝ) < n := (by positivity : 0 ≤ |t| / ε).trans_lt hn
  refine ⟨n, Nat.cast_pos.1 hn0, ?_⟩
  rw [abs_div, abs_of_pos hn0, div_lt_iff₀ hn0, mul_comm]
  rwa [div_lt_iff₀ hε] at hn

/-- Around each time there are two short intervals without break points. -/
lemma exists_gap (S : Finset ℝ) (t : ℝ) {ε₀ : ℝ} (hε₀ : 0 < ε₀) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ ε₀ ∧ ∀ s, |s - t| < ε → s ≠ t → s ∉ S := by
  induction S using Finset.induction_on with
  | empty => exact ⟨ε₀, hε₀, le_rfl, fun s _ _ => Finset.notMem_empty s⟩
  | insert u S _ ih =>
    obtain ⟨ε, h0, h1, h2⟩ := ih
    rcases eq_or_ne u t with rfl | hu
    · exact ⟨ε, h0, h1, fun s hs hne h =>
        (Finset.mem_insert.1 h).elim hne (h2 s hs hne)⟩
    · refine ⟨min ε |u - t|, lt_min h0 (abs_pos.2 (sub_ne_zero.2 hu)), (min_le_left _ _).trans h1,
        fun s hs hne h => (Finset.mem_insert.1 h).elim (fun e => ?_)
          (h2 s (hs.trans_le (min_le_left _ _)) hne)⟩
      rw [e] at hs
      exact absurd (hs.trans_le (min_le_right _ _)) (lt_irrefl _)

/-- The time of the unit loop `j`: one, and for the last loop the remaining time. -/
noncomputable def tm (T : ℝ) (N j : ℕ) : ℝ := if j < N then 1 else T - N

lemma tm_mem {T : ℝ} {N : ℕ} (h1 : (N : ℝ) < T) (h2 : T ≤ N + 1) (j : ℕ) :
    tm T N j ∈ Icc (0 : ℝ) 1 := by
  unfold tm; split_ifs
  exacts [⟨zero_le_one, le_rfl⟩, ⟨by linarith, by linarith⟩]

lemma dv_mem {L : ℝ} (hL : 0 < L) {s : ℝ} (hs : s ∈ Icc 0 L) :
    s / L ∈ Icc (0 : ℝ) 1 ∧ L * (s / L) = s :=
  ⟨⟨div_nonneg hs.1 hL.le, (div_le_one hL).2 hs.2⟩, mul_div_cancel₀ _ hL.ne'⟩

lemma ml_mem {L : ℝ} (hL : 0 < L) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : L * s ∈ Icc 0 L :=
  ⟨mul_nonneg hL.le hs.1, mul_le_of_le_one_right hL.le hs.2⟩

lemma piece_mem {u v s : ℝ} (huv : u ≤ v) (hs : s ∈ Icc (0 : ℝ) 1) : u + s * (v - u) ∈ Icc u v :=
  ⟨by nlinarith [hs.1], by nlinarith [hs.2]⟩

lemma two_le_infty : (2 : WithTop ℕ∞) ≤ ((⊤ : ℕ∞) : WithTop ℕ∞) :=
  WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)

/-- The error of the linear approximation for times with the same sign. -/
lemma err_same {d κ δ K t a : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (hK : 0 ≤ K) (ht : 0 ≤ t) (ha : 0 ≤ a)
    (h1 : t ≤ δ) (h2 : t ≤ 1) (h3 : a ≤ δ) :
    2 * K * t ^ 2 * (d + κ) + K * a ^ 2 + a * (K * t) ≤ δ * (3 * K) * (d + (a + t * κ)) := by
  have hδ := ht.trans h1
  have b1 : t ^ 2 * (d + κ) ≤ δ * (d + t * κ) := by
    calc t ^ 2 * (d + κ) = t * (t * d + t * κ) := by ring
      _ ≤ δ * (1 * d + t * κ) := by gcongr
      _ = _ := by ring
  have b2 : a ^ 2 ≤ δ * a := by rw [pow_two]; gcongr
  have b3 : a * t ≤ δ * a := by rw [mul_comm]; gcongr
  have b4 : 0 ≤ δ * (d + t * κ) := by positivity
  calc _ = K * (2 * (t ^ 2 * (d + κ)) + a ^ 2 + a * t) := by ring
    _ ≤ K * (2 * (δ * (d + t * κ)) + δ * a + δ * a) := by gcongr
    _ ≤ K * (3 * (δ * (d + t * κ)) + 3 * (δ * a)) := by
        have : 0 ≤ δ * a := by positivity
        exact mul_le_mul_of_nonneg_left (by linarith) hK
    _ = _ := by ring

/-- A time with the same sign and a smaller size lies between `0` and the other time. -/
lemma mem_uIcc_of_sq {σ τ : ℝ} (h : τ ^ 2 ≤ σ * τ) : τ ∈ uIcc 0 σ := by
  rw [mem_uIcc]
  rcases lt_trichotomy τ 0 with h0 | h0 | h0
  · right; exact ⟨by nlinarith, h0.le⟩
  · rw [h0]; exact (le_total 0 σ).imp (fun h => ⟨le_rfl, h⟩) fun h => ⟨h, le_rfl⟩
  · left; exact ⟨h0.le, by nlinarith⟩

/-- The numerator, in terms of the values at the closest points. -/
lemma num_same {d κ K t a P Y Y' m : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (hK : 1 ≤ K) (ht : 0 ≤ t)
    (ha : 0 ≤ a) (t1 : t ≤ 1) (hm : m = d + κ * t)
    (hP : P ≤ 2 * (d * κ) + 8 * (2 * K) ^ 2 * (t * (d + κ) * (d + κ * t)))
    (hY : Y ≤ d + t * κ + 2 * K * t ^ 2 * (d + κ)) (hY' : Y' ≤ κ + 2 * K * t * (d + κ)) :
    12 * K ^ 3 * (P + a * Y + a ^ 2 * Y' + a ^ 3) ≤ 384 * K ^ 5 *
      (d * κ + t * (d + κ) * m + a * m + a ^ 2 * (d + κ) + a ^ 3) := by
  have hK0 : 0 ≤ K := by linarith
  have hm0 : 0 ≤ m := by rw [hm]; positivity
  have hdκ : t * (d + κ) ≤ m := by rw [hm]; nlinarith
  have k1 : 1 + 2 * K ≤ 32 * K ^ 2 := by nlinarith
  have k2 : (1 : ℝ) ≤ 32 * K ^ 2 := by nlinarith
  have k3 : (2 : ℝ) ≤ 32 * K ^ 2 := by nlinarith
  have y1 : Y ≤ 32 * K ^ 2 * m := by
    calc Y ≤ d + t * κ + 2 * K * t ^ 2 * (d + κ) := hY
      _ = m + 2 * K * t * (t * (d + κ)) := by rw [hm]; ring
      _ ≤ m + 2 * K * 1 * m := by gcongr
      _ = (1 + 2 * K) * m := by ring
      _ ≤ _ := by gcongr
  have y2 : Y' ≤ 32 * K ^ 2 * (d + κ) := by
    calc Y' ≤ κ + 2 * K * t * (d + κ) := hY'
      _ ≤ (d + κ) + 2 * K * 1 * (d + κ) := by gcongr; linarith
      _ = (1 + 2 * K) * (d + κ) := by ring
      _ ≤ _ := by gcongr
  have y3 : P ≤ 32 * K ^ 2 * (d * κ) + 32 * K ^ 2 * (t * (d + κ) * m) := by
    refine hP.trans (add_le_add (by gcongr) (le_of_eq (by rw [hm]; ring)))
  calc _ ≤ 12 * K ^ 3 * ((32 * K ^ 2 * (d * κ) + 32 * K ^ 2 * (t * (d + κ) * m)) +
        a * (32 * K ^ 2 * m) + a ^ 2 * (32 * K ^ 2 * (d + κ)) + 32 * K ^ 2 * a ^ 3) := by
        gcongr
        exact le_mul_of_one_le_left (by positivity) k2
    _ = _ := by ring

/-- The constant for the lower bound of the distance. -/
noncomputable def slope (c K : ℝ) : ℝ := 3 * K / c

/-- The largest time for which the estimates are used. -/
noncomputable def shortTime (c K : ℝ) : ℝ := c / (18 * K ^ 2)

lemma slope_spec {c K : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) : 1 ≤ slope c K ∧
    8 * K ^ 2 ≤ c ^ 2 * slope c K ^ 2 ∧ 2 * (shortTime c K * (3 * K) * slope c K) ≤ 1 ∧
      0 < shortTime c K ∧ shortTime c K ≤ 1 / 18 ∧ 4 * K * shortTime c K ≤ 1 := by
  have hK0 : 0 < K := by linarith
  have h5 : c / (18 * K ^ 2) ≤ 1 / 18 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  refine ⟨?_, ?_, ?_, ?_, h5, ?_⟩
  · rw [slope, le_div_iff₀ hc]; linarith
  · have : c ^ 2 * slope c K ^ 2 = 9 * K ^ 2 := by
      rw [slope]; linear_combination 9 * K ^ 2 * (c * c⁻¹ + 1) * mul_inv_cancel₀ hc.ne'
    rw [this]; nlinarith [sq_nonneg K]
  · have : 2 * (shortTime c K * (3 * K) * slope c K) = 1 := by
      rw [slope, shortTime]
      linear_combination (K * K⁻¹) ^ 2 * mul_inv_cancel₀ hc.ne' +
        (K * K⁻¹ + 1) * mul_inv_cancel₀ hK0.ne'
    exact this.le
  · rw [shortTime]; positivity
  · rw [shortTime, mul_div_assoc', div_le_one (by positivity)]
    nlinarith [mul_pos hK0 hK0]

end

end MathlibExt.KhesinClosed
