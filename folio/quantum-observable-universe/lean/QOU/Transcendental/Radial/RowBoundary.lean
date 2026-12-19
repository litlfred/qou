import QOU.Transcendental.ExpSum.RowEquidistribution
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.MeanValue


/-!
# The boundary terms of a row

For the row of points `t = d m + p` (`d ≥ 1`) across the chord `|t| ≤ Y` (`0 < Y ≤ R`), the
sum of `√(Y² − t²)/R · P₂((κ − √(Y² − t²))/s)` is at most
`2·(10(H+1)(η⁻³ R √λ + 1/√λ) + 2R/(π²(H+1)) + ηR + 2)`, `λ = q²/(sR)`, for every `0 < η ≤ 1`
and `H`. Split at `t = 0` (the summand depends on `t²` only, so the left half is the right half
reflected). On each half the points with `√(Y² − t²) ≥ ηR` form a run on which
`u = (κ − √(Y² − t²))/s` has second differences in `[λ, η⁻³λ]` (from `f'' = −Y²/(Y² − t²)^{3/2}`
by the mean value theorem twice) and the weight decreases, so `row_P2` (van der Corput plus
the Fourier truncation of `P₂`) applies; the remaining at most `ηR + 2` points have weight
at most `1`.

Archimedean step: T3 full_row
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial



set_option maxHeartbeats 8000000 in
/-- **A whole row of boundary terms.** The row `t = d m + p`, `A < m ≤ B`, covering the chord
`|t| ≤ Y`: both halves by `half_full`, the left one reflected (the summand depends on `t²`). -/
theorem full_row (Y R η κ s d p : ℝ) (H : ℕ) (A B : ℤ) (hR : 0 < R) (hY : 0 < Y) (hYR : Y ≤ R)
    (hη : 0 < η) (hη1 : η ≤ 1) (hs : 0 < s) (hq : 1 ≤ d)
    (hA : d * A + p ≤ -Y) (hB : Y ≤ d * B + p) :
    |∑ m ∈ Ioc A B, Real.sqrt (Y ^ 2 - (d * m + p) ^ 2) / R *
        Pk 2 ((κ - Real.sqrt (Y ^ 2 - (d * m + p) ^ 2)) / s)| ≤
      2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (d ^ 2 / (s * R)) +
        1 / Real.sqrt (d ^ 2 / (s * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)) := by
  have bernoulliFun_two : ∀ (x : ℝ), bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
    intro x
    simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]
    ring
  have abs_Pk2_le : ∀ (x : ℝ), |Pk 2 x| ≤ 1 := by
    intro x
    have h0 := Int.fract_nonneg x; have h1 := Int.fract_lt_one x
    rw [Pk, bernoulliFun_two, abs_le]; constructor <;> nlinarith
  have second_diff : ∀ (f f' f'' : ℝ → ℝ) (x h m M : ℝ) (hh : 0 < h) (hf : ∀ t ∈ Set.Icc (x - h) (x + h), HasDerivAt f (f' t) t) (hf' : ∀ t ∈ Set.Icc (x - h) (x + h), HasDerivAt f' (f'' t) t) (hb : ∀ t ∈ Set.Icc (x - h) (x + h), m ≤ f'' t ∧ f'' t ≤ M), h ^ 2 * m ≤ f (x + h) - 2 * f x + f (x - h) ∧ f (x + h) - 2 * f x + f (x - h) ≤ h ^ 2 * M := by
    intro f f' f'' x h m M hh hf hf' hb
    have f'c : ContinuousOn f' (Set.Icc (x - h) (x + h)) := fun t ht =>
      (hf' t ht).continuousAt.continuousWithinAt
    have hmem : ∀ t ∈ Set.Icc (0 : ℝ) h, x + t ∈ Set.Icc (x - h) (x + h) ∧
        x - t ∈ Set.Icc (x - h) (x + h) := fun t ht =>
      ⟨⟨by linarith [ht.1], by linarith [ht.2]⟩, ⟨by linarith [ht.2], by linarith [ht.1]⟩⟩
    have hF : ∀ t ∈ Set.uIcc 0 h, HasDerivAt (fun t => f (x + t) + f (x - t))
        (f' (x + t) - f' (x - t)) t := by
      intro t ht
      rw [Set.uIcc_of_le hh.le] at ht
      have h1 := (hf (x + t) (hmem t ht).1).comp t ((hasDerivAt_id t).const_add x)
      have h2 := (hf (x - t) (hmem t ht).2).comp t ((hasDerivAt_id t).const_sub x)
      convert h1.add h2 using 1
      all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply]) <;> ring)
      (try simp); ring
    have hc3 : ContinuousOn (fun t => f' (x + t) - f' (x - t)) (Set.uIcc 0 h) := by
      rw [Set.uIcc_of_le hh.le]
      refine (f'c.comp (by fun_prop) fun t ht => (hmem t ht).1).sub
        (f'c.comp (by fun_prop) fun t ht => (hmem t ht).2)
    have hi3 : IntervalIntegrable (fun t => f' (x + t) - f' (x - t)) volume 0 h :=
      hc3.intervalIntegrable
    have hI : ∫ t in (0 : ℝ)..h, (f' (x + t) - f' (x - t)) = f (x + h) - 2 * f x + f (x - h) := by
      rw [integral_eq_sub_of_hasDerivAt hF hi3]; simp; ring
    have hmv : ∀ t ∈ Set.Icc (0 : ℝ) h, 2 * t * m ≤ f' (x + t) - f' (x - t) ∧
        f' (x + t) - f' (x - t) ≤ 2 * t * M := by
      intro t ht
      rcases eq_or_lt_of_le ht.1 with h0 | hpos
      · subst h0; simp
      have hsub : Set.Icc (x - t) (x + t) ⊆ Set.Icc (x - h) (x + h) := fun y hy =>
        ⟨by linarith [hy.1, ht.2], by linarith [hy.2, ht.2]⟩
      obtain ⟨ξ, hξ, hd⟩ := exists_hasDerivAt_eq_slope f' f'' (show x - t < x + t by linarith)
        (f'c.mono hsub) (fun y hy => hf' y (hsub (Set.Ioo_subset_Icc_self hy)))
      have hξI : ξ ∈ Set.Icc (x - h) (x + h) := hsub (Set.Ioo_subset_Icc_self hξ)
      have ht0 : (2 : ℝ) * t ≠ 0 := by positivity
      have he : f' (x + t) - f' (x - t) = f'' ξ * (2 * t) := by
        rw [hd, show x + t - (x - t) = 2 * t by ring, div_mul_cancel₀ _ ht0]
      rw [he]; constructor <;> nlinarith [(hb ξ hξI).1, (hb ξ hξI).2]
    have hc1 : IntervalIntegrable (fun t => 2 * t * m) volume 0 h :=
      (by fun_prop : Continuous fun t : ℝ => 2 * t * m).intervalIntegrable _ _
    have hc2 : IntervalIntegrable (fun t => 2 * t * M) volume 0 h :=
      (by fun_prop : Continuous fun t : ℝ => 2 * t * M).intervalIntegrable _ _
    have l1 := integral_mono_on hh.le hc1 hi3 (fun t ht => (hmv t ht).1)
    have l2 := integral_mono_on hh.le hi3 hc2 (fun t ht => (hmv t ht).2)
    have hid : ∫ t in (0 : ℝ)..h, t = h ^ 2 / 2 := by
      rw [integral_eq_sub_of_hasDerivAt (f := fun t : ℝ => t ^ 2 / 2) (f' := fun t : ℝ => t)
        (fun t _ => by convert (hasDerivAt_pow 2 t).div_const 2 using 1; ring)
        (continuous_id.intervalIntegrable _ _)]; ring
    have e1 : ∫ t in (0 : ℝ)..h, 2 * t * m = h ^ 2 * m := by
      rw [show (fun t : ℝ => 2 * t * m) = fun t => (2 * m) * t by ext; ring,
        intervalIntegral.integral_const_mul, hid]; ring
    have e2 : ∫ t in (0 : ℝ)..h, 2 * t * M = h ^ 2 * M := by
      rw [show (fun t : ℝ => 2 * t * M) = fun t => (2 * M) * t by ext; ring,
        intervalIntegral.integral_const_mul, hid]; ring
    rw [hI, e1] at l1; rw [hI, e2] at l2
    exact ⟨l1, l2⟩
  have circ_derivs : ∀ (Y x : ℝ) (hx : 0 < Y ^ 2 - x ^ 2), HasDerivAt (fun x => Real.sqrt (Y ^ 2 - x ^ 2)) (-x / Real.sqrt (Y ^ 2 - x ^ 2)) x ∧ HasDerivAt (fun x => -x / Real.sqrt (Y ^ 2 - x ^ 2)) (-(Y ^ 2) / (Real.sqrt (Y ^ 2 - x ^ 2) ^ 3)) x := by
    intro Y x hx
    have hq : HasDerivAt (fun x : ℝ => Y ^ 2 - x ^ 2) (-(2 * x)) x := by
      convert (hasDerivAt_pow 2 x).const_sub (Y ^ 2) using 1; ring
    have hs := hq.sqrt hx.ne'
    have hS := Real.sqrt_pos.2 hx
    have hSS := Real.sq_sqrt hx.le
    refine ⟨?_, ?_⟩
    · convert hs using 1; field_simp
    · have := ((hasDerivAt_id x).neg).div hs hS.ne'
      convert this using 1
      all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply]) <;> ring)
      field_simp
      try simp only [Pi.neg_apply, id]
      linear_combination hSS
  have half_row : ∀ (Y R η κ s d x₀ : ℝ) (H N : ℕ) (hR : 0 < R) (hY : 0 < Y) (hYR : Y ≤ R) (hη : 0 < η) (hη1 : η ≤ 1) (hs : 0 < s) (hq : 1 ≤ d) (hx0 : 0 ≤ x₀) (hN : 0 < N) (hgood : (x₀ + d * (N : ℝ)) ^ 2 ≤ Y ^ 2 - η ^ 2 * R ^ 2), |∑ j ∈ range N, Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2) / R * Pk 2 ((κ - Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2)) / s)| ≤ 10 * 1 * (H + 1) * (1 / η ^ 3 * N * Real.sqrt (d ^ 2 / (s * R)) + 1 / Real.sqrt (d ^ 2 / (s * R))) + 2 * N * 1 / (π ^ 2 * (H + 1)) := by
    intro Y R η κ s d x₀ H N hR hY hYR hη hη1 hs hq hx0 hN hgood
    set X : ℝ → ℝ := fun x => Real.sqrt (Y ^ 2 - x ^ 2) with hXdef
    set lam := d ^ 2 / (s * R) with hlam
    have hl : 0 < lam := by positivity
    have hq0 : 0 < d := by linarith
    have hηR : 0 < η * R := by positivity
    set xN := x₀ + d * (N : ℝ)
    have hxN : x₀ ≤ xN := by
      have : (0 : ℝ) ≤ N := Nat.cast_nonneg N
      simp only [xN]; nlinarith
    -- the region
    have hreg : ∀ x, 0 ≤ x → x ≤ xN → η * R ≤ X x ∧ X x ≤ Y ∧ 0 < Y ^ 2 - x ^ 2 := by
      intro x h0 h1
      have hx2 : x ^ 2 ≤ xN ^ 2 := by nlinarith
      have hpos : η ^ 2 * R ^ 2 ≤ Y ^ 2 - x ^ 2 := by linarith
      have h3 : 0 < Y ^ 2 - x ^ 2 := by have := mul_pos (pow_pos hη 2) (pow_pos hR 2); linarith
      refine ⟨?_, ?_, h3⟩
      · simp only [hXdef]
        rw [show η * R = Real.sqrt ((η * R) ^ 2) from (Real.sqrt_sq hηR.le).symm]
        exact Real.sqrt_le_sqrt (by nlinarith)
      · simp only [hXdef]
        exact (Real.sqrt_le_sqrt (by nlinarith : Y ^ 2 - x ^ 2 ≤ Y ^ 2)).trans
          (Real.sqrt_sq hY.le).le
    have hxj : ∀ j : ℕ, j ≤ N → 0 ≤ x₀ + d * j ∧ x₀ + d * j ≤ xN := by
      intro j hj
      have : (j : ℝ) ≤ (N : ℝ) := by exact_mod_cast hj
      exact ⟨by positivity, by simp only [xN]; nlinarith⟩
    set u : ℕ → ℝ := fun j => (κ - X (x₀ + d * j)) / s with hu
    set w : ℕ → ℝ := fun j => X (x₀ + d * j) / R with hw
    have hD : ∀ n, n + 1 < N → lam ≤ (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) ∧
        (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) ≤ 1 / η ^ 3 * lam := by
      intro n hn
      set x := x₀ + d * ((n + 1 : ℕ) : ℝ)
      have hn0 := hxj n (by omega)
      have hn2 := hxj (n + 2) (by omega)
      have hxm : x - d = x₀ + d * (n : ℝ) := by simp only [x]; push_cast; ring
      have hxp : x + d = x₀ + d * ((n + 2 : ℕ) : ℝ) := by simp only [x]; push_cast; ring
      have hI : ∀ t ∈ Set.Icc (x - d) (x + d), 0 ≤ t ∧ t ≤ xN := fun t ht =>
        ⟨by rw [hxm] at ht; linarith [ht.1, hn0.1], by rw [hxp] at ht; linarith [ht.2, hn2.2]⟩
      have hsd := second_diff X (fun x => -x / Real.sqrt (Y ^ 2 - x ^ 2))
        (fun x => -(Y ^ 2) / (Real.sqrt (Y ^ 2 - x ^ 2) ^ 3)) x d (-(Y ^ 2) / (η * R) ^ 3) (-(1 / Y))
        hq0
        (fun t ht => (circ_derivs Y t (hreg t (hI t ht).1 (hI t ht).2).2.2).1)
        (fun t ht => (circ_derivs Y t (hreg t (hI t ht).1 (hI t ht).2).2.2).2)
        (fun t ht => by
          obtain ⟨h1, h2, h3⟩ := hreg t (hI t ht).1 (hI t ht).2
          have hX0 : 0 < X t := lt_of_lt_of_le hηR h1
          change η * R ≤ Real.sqrt (Y ^ 2 - t ^ 2) at h1
          change Real.sqrt (Y ^ 2 - t ^ 2) ≤ Y at h2
          change 0 < Real.sqrt (Y ^ 2 - t ^ 2) at hX0
          have hY2 : 0 ≤ Y ^ 2 := sq_nonneg Y
          constructor
          · have : Y ^ 2 / Real.sqrt (Y ^ 2 - t ^ 2) ^ 3 ≤ Y ^ 2 / (η * R) ^ 3 :=
              div_le_div_of_nonneg_left hY2 (by positivity) (pow_le_pow_left₀ hηR.le h1 3)
            show -(Y ^ 2) / (η * R) ^ 3 ≤ -(Y ^ 2) / Real.sqrt (Y ^ 2 - t ^ 2) ^ 3
            rw [neg_div, neg_div]; linarith
          · have : Y ^ 2 / Y ^ 3 ≤ Y ^ 2 / Real.sqrt (Y ^ 2 - t ^ 2) ^ 3 :=
              div_le_div_of_nonneg_left hY2 (by positivity) (pow_le_pow_left₀ hX0.le h2 3)
            rw [show Y ^ 2 / Y ^ 3 = 1 / Y by field_simp] at this
            show -(Y ^ 2) / Real.sqrt (Y ^ 2 - t ^ 2) ^ 3 ≤ -(1 / Y)
            rw [neg_div]; linarith)
      obtain ⟨hlo, hhi⟩ := hsd
      have hexp : (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) =
          -(X (x + d) - 2 * X x + X (x - d)) / s := by
        rw [hxp, hxm]; simp only [hu, x]; push_cast; ring
      have hYinv : d ^ 2 / R ≤ d ^ 2 / Y := div_le_div_of_nonneg_left (sq_nonneg d) hY hYR
      have hup : d ^ 2 * (Y ^ 2 / (η * R) ^ 3) ≤ 1 / η ^ 3 * (d ^ 2 / R) := by
        rw [show 1 / η ^ 3 * (d ^ 2 / R) = d ^ 2 * (R ^ 2 / (η * R) ^ 3) by
          field_simp]
        gcongr
      rw [hexp]
      constructor
      · rw [show lam = (d ^ 2 / R) / s by rw [hlam]; field_simp]
        apply div_le_div_of_nonneg_right _ hs.le
        have : d ^ 2 * -(1 / Y) = -(d ^ 2 / Y) := by ring
        linarith
      · rw [show 1 / η ^ 3 * lam = (1 / η ^ 3 * (d ^ 2 / R)) / s by rw [hlam]; field_simp]
        apply div_le_div_of_nonneg_right _ hs.le
        have : d ^ 2 * (-(Y ^ 2) / (η * R) ^ 3) = -(d ^ 2 * (Y ^ 2 / (η * R) ^ 3)) := by ring
        linarith
    have hw0 : ∀ m < N, 0 ≤ w m := fun m _ => div_nonneg (Real.sqrt_nonneg _) hR.le
    have hanti : ∀ m, m + 1 < N → w (m + 1) ≤ w m := by
      intro m hm
      have h1 := hxj m (by omega)
      have h2 := hxj (m + 1) (by omega)
      have hle : x₀ + d * (m : ℝ) ≤ x₀ + d * ((m + 1 : ℕ) : ℝ) := by push_cast; nlinarith
      apply div_le_div_of_nonneg_right _ hR.le
      exact Real.sqrt_le_sqrt (by nlinarith)
    have hW : w 0 ≤ 1 := by
      have h := (hreg x₀ hx0 hxN).2.1
      show X (x₀ + d * ((0 : ℕ) : ℝ)) / R ≤ 1
      rw [div_le_one hR]
      simp only [Nat.cast_zero, mul_zero, add_zero]
      linarith
    have hK : (1 : ℝ) ≤ 1 / η ^ 3 := by
      rw [le_div_iff₀ (by positivity), one_mul]; exact pow_le_one₀ hη.le hη1
    exact QOU.RowSum.row_P2 u w N H lam (1 / η ^ 3) 1 hl hK hN hD hw0 hanti hW
  have half_full : ∀ (Y R η κ s d x₀ : ℝ) (H K : ℕ) (hR : 0 < R) (hY : 0 < Y) (hYR : Y ≤ R) (hη : 0 < η) (hη1 : η ≤ 1) (hs : 0 < s) (hq : 1 ≤ d) (hx0 : 0 ≤ x₀) (hK : Y ≤ x₀ + d * K), |∑ j ∈ range K, Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2) / R * Pk 2 ((κ - Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2)) / s)| ≤ 10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (d ^ 2 / (s * R)) + 1 / Real.sqrt (d ^ 2 / (s * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2) := by
    intro Y R η κ s d x₀ H K hR hY hYR hη hη1 hs hq hx0 hK
    set F : ℕ → ℝ := fun j => Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2) / R *
      Pk 2 ((κ - Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2)) / s) with hF
    have hq0 : 0 < d := by linarith
    set b := Real.sqrt (Y ^ 2 - η ^ 2 * R ^ 2) with hb
    have hb0 : 0 ≤ b := Real.sqrt_nonneg _
    have hbY : b ≤ Y := (Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (η * R)] :
      Y ^ 2 - η ^ 2 * R ^ 2 ≤ Y ^ 2)).trans (Real.sqrt_sq hY.le).le
    have hYb : Y - b ≤ η * R := by
      rcases le_or_gt 0 (Y ^ 2 - η ^ 2 * R ^ 2) with h | h
      · have hb2 : b ^ 2 = Y ^ 2 - η ^ 2 * R ^ 2 := Real.sq_sqrt h
        nlinarith [mul_pos hη hR]
      · have : b = 0 := Real.sqrt_eq_zero'.2 h.le
        nlinarith [mul_pos hη hR]
    set N := ⌊(b - x₀) / d⌋₊ with hNdef
    have hNlt : (b - x₀) / d < N + 1 := Nat.lt_floor_add_one _
    have hNpos : 0 < N → 1 ≤ (b - x₀) / d ∧ (N : ℝ) ≤ (b - x₀) / d := fun h =>
      ⟨Nat.floor_pos.1 h, Nat.floor_le (by linarith [(Nat.floor_pos.1 h : (1:ℝ) ≤ (b - x₀) / d)])⟩
    have hbq : (b - x₀) / d ≤ b := (div_le_div_of_nonneg_right (by linarith) hq0.le).trans
      (div_le_self hb0 hq)
    have hNR : (N : ℝ) ≤ R := by
      rcases Nat.eq_zero_or_pos N with h | h
      · rw [h]; simpa using hR.le
      · linarith [(hNpos h).2]
    have hNK : N ≤ K := by
      have : (N : ℝ) ≤ K := by
        rcases Nat.eq_zero_or_pos N with h | h
        · rw [h]; simp
        · have h2 : (b - x₀) / d ≤ K := by
            rw [div_le_iff₀ hq0]; nlinarith
          linarith [(hNpos h).2]
      exact_mod_cast this
    rw [← Finset.sum_range_add_sum_Ico F hNK]
    have hA : |∑ j ∈ range N, F j| ≤ 10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (d ^ 2 / (s * R)) +
          1 / Real.sqrt (d ^ 2 / (s * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) := by
      rcases Nat.eq_zero_or_pos N with h | h
      · rw [h]; simp only [range_zero, sum_empty, abs_zero]; positivity
      · obtain ⟨h1, h2⟩ := hNpos h
        have hbpos : 0 < b := by
          have : x₀ < b := by
            have : 0 < b - x₀ := by
              have := (div_pos_iff.1 (by linarith : (0:ℝ) < (b - x₀) / d))
              rcases this with h | h
              · exact h.1
              · linarith [h.2]
            linarith
          linarith
        have hb2 : b ^ 2 = Y ^ 2 - η ^ 2 * R ^ 2 :=
          Real.sq_sqrt (le_of_lt (Real.sqrt_pos.1 hbpos))
        have hxN : x₀ + d * N ≤ b := by
          have := (le_div_iff₀ hq0).1 h2; linarith
        have hgood : (x₀ + d * (N : ℝ)) ^ 2 ≤ Y ^ 2 - η ^ 2 * R ^ 2 := by
          rw [← hb2]; have : 0 ≤ x₀ + d * (N : ℝ) := by positivity
          nlinarith
        have key := half_row Y R η κ s d x₀ H N hR hY hYR hη hη1 hs hq hx0 h hgood
        refine key.trans ?_
        have hlam : 0 ≤ Real.sqrt (d ^ 2 / (s * R)) := Real.sqrt_nonneg _
        have hpi : 0 < π ^ 2 * (H + 1) := by positivity
        gcongr
    have hFj : ∀ j : ℕ, |F j| ≤ if x₀ + d * j < Y then 1 else 0 := by
      intro j
      split_ifs with h
      · simp only [hF]
        rw [abs_mul]
        have h1 : |Real.sqrt (Y ^ 2 - (x₀ + d * j) ^ 2) / R| ≤ 1 := by
          rw [abs_of_nonneg (div_nonneg (Real.sqrt_nonneg _) hR.le), div_le_one hR]
          exact ((Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (x₀ + d * j)] :
            Y ^ 2 - (x₀ + d * j) ^ 2 ≤ Y ^ 2)).trans (Real.sqrt_sq hY.le).le).trans hYR
        calc _ ≤ 1 * 1 := mul_le_mul h1 (abs_Pk2_le _) (abs_nonneg _) zero_le_one
          _ = 1 := one_mul 1
      · push_neg at h
        have h0 : Y ^ 2 - (x₀ + d * j) ^ 2 ≤ 0 := by nlinarith
        simp [hF, Real.sqrt_eq_zero'.2 h0]
    set C := ⌈(Y - x₀) / d⌉₊ with hC
    have hB : |∑ j ∈ Ico N K, F j| ≤ η * R + 2 := by
      calc |∑ j ∈ Ico N K, F j| ≤ ∑ j ∈ Ico N K, |F j| := abs_sum_le_sum_abs _ _
        _ ≤ ∑ j ∈ Ico N K, (if x₀ + d * j < Y then (1 : ℝ) else 0) := sum_le_sum fun j _ => hFj j
        _ = (((Ico N K).filter (fun j : ℕ => x₀ + d * j < Y)).card : ℝ) := by
          rw [Finset.sum_boole]
        _ ≤ ((Ico N C).card : ℝ) := by
          gcongr
          intro j hj
          simp only [Finset.mem_filter, Finset.mem_Ico] at hj ⊢
          refine ⟨hj.1.1, Nat.lt_ceil.2 ?_⟩
          rw [lt_div_iff₀ hq0]; linarith [hj.2]
        _ ≤ η * R + 2 := by
          rw [Nat.card_Ico]
          rcases le_or_gt C N with h | h
          · rw [Nat.sub_eq_zero_of_le h]; simp; positivity
          · rw [Nat.cast_sub h.le]
            have hCp : 0 < (Y - x₀) / d := Nat.ceil_pos.1 (by omega)
            have hC1 : (C : ℝ) < (Y - x₀) / d + 1 := Nat.ceil_lt_add_one hCp.le
            have hsub : (Y - x₀) / d - (b - x₀) / d = (Y - b) / d := by ring
            have hYbq : (Y - b) / d ≤ Y - b := div_le_self (by linarith) hq
            linarith
    calc |∑ j ∈ range N, F j + ∑ j ∈ Ico N K, F j|
        ≤ |∑ j ∈ range N, F j| + |∑ j ∈ Ico N K, F j| := abs_add_le _ _
      _ ≤ _ := add_le_add hA hB
  have sum_Ico_shift : ∀ (f : ℤ → ℝ) (a : ℤ) (n : ℕ), ∑ m ∈ Ico a (a + n), f m = ∑ j ∈ range n, f (a + j) := by
    intro f a n
    symm
    apply Finset.sum_nbij' (fun j : ℕ => a + j) (fun m => (m - a).toNat)
    · intro j hj; simp at hj ⊢; omega
    · intro m hm; simp at hm ⊢; omega
    · intro j _; simp
    · intro m hm; simp at hm ⊢; omega
    · intro j _; rfl
  have sum_Ioc_refl : ∀ (f : ℤ → ℝ) (b : ℤ) (n : ℕ), ∑ m ∈ Ioc (b - n) b, f m = ∑ j ∈ range n, f (b - j) := by
    intro f b n
    symm
    apply Finset.sum_nbij' (fun j : ℕ => b - j) (fun m => (b - m).toNat)
    · intro j hj; simp at hj ⊢; omega
    · intro m hm; simp at hm ⊢; omega
    · intro j _; simp
    · intro m hm; simp at hm ⊢; omega
    · intro j _; rfl
  set G : ℤ → ℝ := fun m => Real.sqrt (Y ^ 2 - (d * m + p) ^ 2) / R *
        Pk 2 ((κ - Real.sqrt (Y ^ 2 - (d * m + p) ^ 2)) / s) with hG
  have hq0 : 0 < d := by linarith
  set m₀ := ⌈-p / d⌉ with hm₀
  have h1 : 0 ≤ d * m₀ + p := by
    have := Int.le_ceil (-p / d); rw [div_le_iff₀ hq0] at this; linarith
  have h2 : d * ((m₀ - 1 : ℤ) : ℝ) + p < 0 := by
    have := Int.ceil_lt_add_one (-p / d)
    have h3 : ((m₀ - 1 : ℤ) : ℝ) < -p / d := by push_cast; linarith
    rw [lt_div_iff₀ hq0] at h3; linarith
  have hAm : A ≤ m₀ - 1 := by
    have : (A : ℝ) < m₀ := by
      by_contra hc; push_neg at hc; nlinarith
    have : A < m₀ := by exact_mod_cast this
    omega
  have hmB : m₀ - 1 ≤ B := by
    have : ((m₀ - 1 : ℤ) : ℝ) < B := by
      by_contra hc; push_neg at hc; nlinarith
    exact_mod_cast this.le
  have hsplit : Ioc A B = Ioc A (m₀ - 1) ∪ Ioc (m₀ - 1) B := by
    ext m; simp only [mem_Ioc, mem_union]; omega
  have hdisj : Disjoint (Ioc A (m₀ - 1)) (Ioc (m₀ - 1) B) :=
    Finset.disjoint_left.2 (by intro m h1 h2; simp only [mem_Ioc] at h1 h2; omega)
  rw [hsplit, sum_union hdisj]
  set K := (B + 1 - m₀).toNat with hK
  set K' := (m₀ - 1 - A).toNat with hK'
  have hKc : ((K : ℤ) : ℝ) = (B : ℝ) + 1 - m₀ := by
    rw [hK, Int.toNat_of_nonneg (by omega)]; push_cast; ring
  have hK'c : ((K' : ℤ) : ℝ) = (m₀ : ℝ) - 1 - A := by
    rw [hK', Int.toNat_of_nonneg (by omega)]; push_cast; ring
  have hR1 : Ioc (m₀ - 1) B = Ico m₀ (m₀ + K) := by
    ext m; simp only [mem_Ioc, mem_Ico, hK]; omega
  have hL1 : Ioc A (m₀ - 1) = Ioc ((m₀ - 1) - K') (m₀ - 1) := by
    ext m; simp only [mem_Ioc, hK']; omega
  rw [hR1, hL1, sum_Ico_shift, sum_Ioc_refl]
  have eR : ∑ j ∈ range K, G (m₀ + j) = ∑ j ∈ range K,
      (Real.sqrt (Y ^ 2 - ((d * m₀ + p) + d * j) ^ 2) / R *
        Pk 2 ((κ - Real.sqrt (Y ^ 2 - ((d * m₀ + p) + d * j) ^ 2)) / s)) := by
    refine sum_congr rfl fun j _ => ?_
    simp only [hG]; push_cast; ring_nf
  have eL : ∑ j ∈ range K', G (m₀ - 1 - j) = ∑ j ∈ range K',
      (Real.sqrt (Y ^ 2 - ((-(d * ((m₀ - 1 : ℤ) : ℝ) + p)) + d * j) ^ 2) / R *
        Pk 2 ((κ - Real.sqrt (Y ^ 2 - ((-(d * ((m₀ - 1 : ℤ) : ℝ) + p)) + d * j) ^ 2)) / s)) := by
    refine sum_congr rfl fun j _ => ?_
    simp only [hG]; push_cast; ring_nf
  rw [eR, eL]
  have hKR : Y ≤ (d * m₀ + p) + d * (K : ℝ) := by
    have : (K : ℝ) = (B : ℝ) + 1 - m₀ := by rw [← hKc]; simp
    rw [this]; nlinarith
  have hKL : Y ≤ (-(d * ((m₀ - 1 : ℤ) : ℝ) + p)) + d * (K' : ℝ) := by
    have : (K' : ℝ) = (m₀ : ℝ) - 1 - A := by rw [← hK'c]; simp
    rw [this]; push_cast; nlinarith
  have bR := half_full Y R η κ s d (d * m₀ + p) H K hR hY hYR hη hη1 hs hq h1 hKR
  have bL := half_full Y R η κ s d (-(d * ((m₀ - 1 : ℤ) : ℝ) + p)) H K' hR hY hYR hη hη1 hs hq
    (by linarith) hKL
  refine (abs_add_le _ _).trans ?_
  linarith

end QOU.Radial
