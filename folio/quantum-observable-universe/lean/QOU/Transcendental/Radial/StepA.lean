import QOU.Transcendental.Radial.RowBoundary
import QOU.Transcendental.Radial.RowBox

/-!
# The FCC rows along one axis

The FCC sum `∑ max(R − |a|, 0)` over the even-sum points `a` of the box `|aᵢ| ≤ 2K`
(`2K ≥ R + 1`) differs from `(1/2)∫_{−R}^{R} ∑_{y} ∑_{x} max(R − √(y² + t² + x²), 0) dt` by at most
`(4K)²(4/(3R) + 4/(3T)) + 2(2T + 2)² + (K + R/2 + 6) + 16K` times the row bound of `full_row` (`q = s = 2`).
Over each `(x, y)` the `z`-row has step `2` and offset `ε = (x + y) mod 2`, and `row_box` applies with
`c = √(x² + y²)`; the origin row is compared with the row at `c = 1/2`. The boundary terms, split
by the parity of `x`, are four `full_row` sums along `x` for each `y`.

Archimedean step: T3 stepA
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial



set_option maxHeartbeats 16000000 in
/-- **Step A**: the FCC sum against the `z`-integrated profile. -/
theorem stepA (R η T : ℝ) (H K : ℕ) (hR : 1 ≤ R) (hη : 0 < η) (hη1 : η ≤ 1) (hT : 0 < T)
    (hK : R + 1 ≤ 2 * K) :
    |∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K),
        ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * K), (if (x + y + z) % 2 = 0 then
          max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) -
      (1 / 2) * (∫ t in -R..R, ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K),
        max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0)| ≤
      (4 * K) ^ 2 * (4 / (3 * R) + 4 / (3 * T)) + 2 * (2 * T + 2) ^ 2 + (K + R / 2 + 6) +
        4 * K * (4 * (2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (2 ^ 2 / (2 * R)) +
          1 / Real.sqrt (2 ^ 2 / (2 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)))) := by
  have bernoulliFun_two : ∀ (x : ℝ), bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
    intro x
    simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]
    ring
  have abs_Pk2_le : ∀ (x : ℝ), |Pk 2 x| ≤ 1 := by
    intro x
    have h0 := Int.fract_nonneg x; have h1 := Int.fract_lt_one x
    rw [Pk, bernoulliFun_two, abs_le]; constructor <;> nlinarith
  have Pk2_neg : ∀ (x : ℝ), Pk 2 (-x) = Pk 2 x := by
    intro x
    have hb : ∀ u : ℝ, bernoulliFun 2 u = u ^ 2 - u + 1 / 6 := fun u => by
      simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]; ring
    by_cases h : Int.fract x = 0
    · rw [Pk, Pk, Int.fract_neg_eq_zero.2 h, h]
    · rw [Pk, Pk, Int.fract_neg h, hb, hb]; ring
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
  have sum_Ioc_parity : ∀ (G : ℤ → ℝ) (A B : ℤ), ∑ x ∈ Ioc (2 * A) (2 * B), G x = ∑ m ∈ Ioc A B, G (2 * m) + ∑ m ∈ Ioc (A - 1) (B - 1), G (2 * m + 1) := by
    intro G A B
    rw [← sum_filter_add_sum_filter_not _ (fun x => x % 2 = 0)]
    congr 1
    · symm
      apply Finset.sum_nbij' (fun m => 2 * m) (fun x => x / 2)
      · intro m hm; simp at hm ⊢; omega
      · intro x hx; simp at hx ⊢; omega
      · intro m _; simp
      · intro x hx; simp at hx; omega
      · intro m _; rfl
    · symm
      apply Finset.sum_nbij' (fun m => 2 * m + 1) (fun x => x / 2)
      · intro m hm; simp at hm ⊢; omega
      · intro x hx; simp at hx ⊢; omega
      · intro m _; omega
      · intro x hx; simp at hx; omega
      · intro m _; rfl
  have lip_half : ∀ (R c v : ℝ) (hc : 0 ≤ c), |max (R - Real.sqrt (c ^ 2 + v ^ 2)) 0 - max (R - Real.sqrt (0 ^ 2 + v ^ 2)) 0| ≤ c := by
    intro R c v hc
    refine (abs_max_sub_max_le_abs _ _ _).trans ?_
    have h1 : Real.sqrt (0 ^ 2 + v ^ 2) ≤ Real.sqrt (c ^ 2 + v ^ 2) :=
      Real.sqrt_le_sqrt (by nlinarith)
    have h2 : Real.sqrt (c ^ 2 + v ^ 2) ≤ c + Real.sqrt (0 ^ 2 + v ^ 2) := by
      rw [show (0 : ℝ) ^ 2 + v ^ 2 = v ^ 2 by ring, Real.sqrt_sq_eq_abs]
      calc Real.sqrt (c ^ 2 + v ^ 2) ≤ Real.sqrt ((c + |v|) ^ 2) :=
            Real.sqrt_le_sqrt (by nlinarith [abs_nonneg v, sq_abs v])
        _ = c + |v| := Real.sqrt_sq (by positivity)
    rw [abs_le]; constructor <;> linarith
  have origin_row : ∀ (R : ℝ) (hR : 1 ≤ R) (A B : ℤ) (hAB : A ≤ B) (hA : A ≤ ⌊(-Real.sqrt (R ^ 2 - (1 / 2) ^ 2) - 0) / 2⌋) (hB : ⌊(Real.sqrt (R ^ 2 - (1 / 2) ^ 2) - 0) / 2⌋ ≤ B), |∑ n ∈ Ioc A B, max (R - Real.sqrt (0 ^ 2 + (2 * n + 0) ^ 2)) 0 - (1 / 2) * (∫ t in -R..R, max (R - Real.sqrt (0 ^ 2 + t ^ 2)) 0)| ≤ ((B : ℝ) - A) / 2 + R / 2 + 4 := by
    intro R hR A B hAB hA hB
    have hR0 : 0 < R := by linarith
    have key := row_box R (1 / 2) 2 0 A B (by norm_num) (by linarith) two_pos hA hB
    set X := Real.sqrt (R ^ 2 - (1 / 2) ^ 2) with hX
    set bd := 2 * X / (2 * R) * (Pk 2 ((X - 0) / 2) + Pk 2 ((-X - 0) / 2)) with hbd
    have hXR : X ≤ R := by
      calc X ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
        _ = R := Real.sqrt_sq hR0.le
    have hX0 : 0 ≤ X := Real.sqrt_nonneg _
    have hbd2 : |bd| ≤ 2 := by
      rw [hbd, abs_mul]
      have e1 : |2 * X / (2 * R)| ≤ 1 := by
        rw [abs_of_nonneg (by positivity), div_le_one (by positivity)]; linarith
      have e2 : |Pk 2 ((X - 0) / 2) + Pk 2 ((-X - 0) / 2)| ≤ 2 :=
        (abs_add_le _ _).trans (by linarith [abs_Pk2_le ((X - 0) / 2), abs_Pk2_le ((-X - 0) / 2)])
      calc _ ≤ 1 * 2 := mul_le_mul e1 e2 (abs_nonneg _) zero_le_one
        _ = 2 := by ring
    have hkey : |∑ n ∈ Ioc A B, max (R - Real.sqrt ((1 / 2) ^ 2 + (2 * n + 0) ^ 2)) 0 -
        (1 / 2) * (∫ t in -R..R, max (R - Real.sqrt ((1 / 2) ^ 2 + t ^ 2)) 0) + bd| ≤ 2 :=
      key.trans (min_le_right _ _)
    have hsum : |∑ n ∈ Ioc A B, max (R - Real.sqrt ((1 / 2) ^ 2 + (2 * n + 0) ^ 2)) 0 -
        ∑ n ∈ Ioc A B, max (R - Real.sqrt (0 ^ 2 + (2 * n + 0) ^ 2)) 0| ≤ ((B : ℝ) - A) / 2 := by
      rw [← sum_sub_distrib]
      refine (abs_sum_le_sum_abs _ _).trans ?_
      refine (sum_le_sum fun n _ => lip_half R (1 / 2) _ (by norm_num)).trans (le_of_eq ?_)
      rw [sum_const, Int.card_Ioc, nsmul_eq_mul]
      have : (((B - A).toNat : ℕ) : ℝ) = (B : ℝ) - A := by
        have := Int.toNat_of_nonneg (by omega : 0 ≤ B - A)
        exact_mod_cast this
      rw [this]; ring
    have hint : |(∫ t in -R..R, max (R - Real.sqrt ((1 / 2) ^ 2 + t ^ 2)) 0) -
        ∫ t in -R..R, max (R - Real.sqrt (0 ^ 2 + t ^ 2)) 0| ≤ R := by
      rw [← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _), ← Real.norm_eq_abs]
      refine (intervalIntegral.norm_integral_le_of_norm_le_const
        (fun t _ => (Real.norm_eq_abs _).symm ▸ lip_half R (1 / 2) t (by norm_num))).trans (le_of_eq ?_)
      rw [show R - -R = 2 * R by ring, abs_of_pos (by linarith)]; ring
    have e : ∑ n ∈ Ioc A B, max (R - Real.sqrt (0 ^ 2 + (2 * n + 0) ^ 2)) 0 -
        (1 / 2) * (∫ t in -R..R, max (R - Real.sqrt (0 ^ 2 + t ^ 2)) 0) =
        (∑ n ∈ Ioc A B, max (R - Real.sqrt ((1 / 2) ^ 2 + (2 * n + 0) ^ 2)) 0 -
          (1 / 2) * (∫ t in -R..R, max (R - Real.sqrt ((1 / 2) ^ 2 + t ^ 2)) 0) + bd) - bd -
        (∑ n ∈ Ioc A B, max (R - Real.sqrt ((1 / 2) ^ 2 + (2 * n + 0) ^ 2)) 0 -
          ∑ n ∈ Ioc A B, max (R - Real.sqrt (0 ^ 2 + (2 * n + 0) ^ 2)) 0) +
        (1 / 2) * ((∫ t in -R..R, max (R - Real.sqrt ((1 / 2) ^ 2 + t ^ 2)) 0) -
          ∫ t in -R..R, max (R - Real.sqrt (0 ^ 2 + t ^ 2)) 0) := by ring
    rw [e]
    have := abs_le.1 hkey; have := abs_le.1 hbd2; have := abs_le.1 hsum; have := abs_le.1 hint
    rw [abs_le]; constructor <;> linarith
  have zcell : ∀ (R T : ℝ) (x y : ℤ) (K : ℕ) (hR : 1 ≤ R) (hT : 0 < T) (hK : R + 1 ≤ 2 * K), |∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * K), (if (x + y + z) % 2 = 0 then max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) - (1 / 2) * (∫ t in -R..R, max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0) + Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2) / R * (Pk 2 ((((x + y) % 2 : ℤ) - Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2)) / 2) + Pk 2 ((-(((x + y) % 2 : ℤ) : ℝ) - Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2)) / 2))| ≤ 4 / (3 * R) + 4 / (3 * T) + 2 * ((if |(x : ℝ)| < T then (1 : ℝ) else 0) * (if |(y : ℝ)| < T then (1 : ℝ) else 0)) + ((if x = 0 then (1 : ℝ) else 0) * (if y = 0 then (1 : ℝ) else 0)) * (K + R / 2 + 6) := by
    intro R T x y K hR hT hK
    have hR0 : 0 < R := by linarith
    set c := Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2) with hc
    have hc2 : c ^ 2 = (x : ℝ) ^ 2 + (y : ℝ) ^ 2 := Real.sq_sqrt (by positivity)
    have hc0 : 0 ≤ c := Real.sqrt_nonneg _
    set ez : ℤ := (x + y) % 2 with hez
    have hez01 : ez = 0 ∨ ez = 1 := by omega
    rw [sum_Ioc_parity]
    have hrow : ∑ m ∈ Ioc (-(K : ℤ)) K, (if (x + y + 2 * m) % 2 = 0 then
          max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (((2 * m : ℤ)) : ℝ) ^ 2)) 0 else 0) +
        ∑ m ∈ Ioc (-(K : ℤ) - 1) (K - 1), (if (x + y + (2 * m + 1)) % 2 = 0 then
          max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (((2 * m + 1 : ℤ)) : ℝ) ^ 2)) 0 else 0) =
        ∑ n ∈ Ioc (-(K : ℤ) - ez) (K - ez), max (R - Real.sqrt (c ^ 2 + (2 * n + (ez : ℝ)) ^ 2)) 0 := by
      rcases hez01 with h | h
      · rw [sum_eq_zero (s := Ioc (-(K : ℤ) - 1) (K - 1)) (fun m _ => by rw [if_neg (by omega)]),
          add_zero, h, sub_zero, sub_zero]
        refine sum_congr rfl fun m _ => ?_
        rw [if_pos (by omega), hc2]; push_cast; ring_nf
      · rw [sum_eq_zero (s := Ioc (-(K : ℤ)) K) (fun m _ => by rw [if_neg (by omega)]), zero_add, h]
        refine sum_congr rfl fun m _ => ?_
        rw [if_pos (by omega), hc2]; push_cast; ring_nf
    rw [hrow]
    have hint : (∫ t in -R..R, max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0) =
        ∫ t in -R..R, max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 := by
      congr 1; ext t; rw [hc2]; ring_nf
    rw [hint]
    have hI1 : 0 ≤ (if |(x : ℝ)| < T then (1 : ℝ) else 0) * (if |(y : ℝ)| < T then (1 : ℝ) else 0) := by
      split_ifs <;> norm_num
    have hI2 : 0 ≤ (if x = 0 then (1 : ℝ) else 0) * (if y = 0 then (1 : ℝ) else 0) := by
      split_ifs <;> norm_num
    have hRT : 0 ≤ 4 / (3 * R) + 4 / (3 * T) := by positivity
    have hKR : (0 : ℝ) ≤ K + R / 2 + 6 := by positivity
    have hezr : (ez : ℝ) = 0 ∨ (ez : ℝ) = 1 := by rcases hez01 with h | h <;> simp [h]
    rcases eq_or_lt_of_le hc0 with h0 | hcpos
    · -- the origin
      have hx2 : (x : ℝ) ^ 2 + (y : ℝ) ^ 2 = 0 := by rw [← hc2, ← h0]; ring
      have hx : x = 0 := by
        have : (x : ℝ) = 0 := by nlinarith [sq_nonneg (x : ℝ), sq_nonneg (y : ℝ)]
        exact_mod_cast this
      have hy : y = 0 := by
        have : (y : ℝ) = 0 := by nlinarith [sq_nonneg (x : ℝ), sq_nonneg (y : ℝ)]
        exact_mod_cast this
      subst hx hy
      have hez0 : ez = 0 := by rw [hez]; rfl
      rw [hez0, ← h0]
      simp only [Int.cast_zero, sub_zero, add_zero, neg_zero, zero_sub, if_true, mul_one, one_mul]
      have hX1 : Real.sqrt (R ^ 2 - (1 / 2) ^ 2) ≤ R := by
        calc _ ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
          _ = R := Real.sqrt_sq hR0.le
      have hA : -(K : ℤ) ≤ ⌊(-Real.sqrt (R ^ 2 - (1 / 2) ^ 2) - 0) / 2⌋ := by
        rw [Int.le_floor]; push_cast
        have := Real.sqrt_nonneg (R ^ 2 - (1 / 2) ^ 2); linarith
      have hB : ⌊(Real.sqrt (R ^ 2 - (1 / 2) ^ 2) - 0) / 2⌋ ≤ (K : ℤ) := by
        rw [Int.floor_le_iff]; push_cast; linarith
      have ho := origin_row R hR (-(K : ℤ)) K (by omega) hA hB
      have e1 : ∑ n ∈ Ioc (-(K : ℤ)) K, max (R - Real.sqrt (0 ^ 2 + (2 * (n : ℝ) + 0) ^ 2)) 0 =
          ∑ n ∈ Ioc (-(K : ℤ)) K, max (R - Real.sqrt (0 ^ 2 + (2 * (n : ℝ)) ^ 2)) 0 := by
        simp only [add_zero]
      have hbd : |Real.sqrt (Real.sqrt (R ^ 2 - 0 ^ 2) ^ 2 - 0 ^ 2) / R *
          (Pk 2 (-Real.sqrt (Real.sqrt (R ^ 2 - 0 ^ 2) ^ 2 - 0 ^ 2) / 2) +
           Pk 2 (-Real.sqrt (Real.sqrt (R ^ 2 - 0 ^ 2) ^ 2 - 0 ^ 2) / 2))| ≤ 2 := by
        rw [abs_mul]
        have e1 : |Real.sqrt (Real.sqrt (R ^ 2 - 0 ^ 2) ^ 2 - 0 ^ 2) / R| ≤ 1 := by
          rw [abs_of_nonneg (by positivity), div_le_one hR0]
          calc _ ≤ Real.sqrt (Real.sqrt (R ^ 2 - 0 ^ 2) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
            _ = Real.sqrt (R ^ 2 - 0 ^ 2) := Real.sqrt_sq (Real.sqrt_nonneg _)
            _ = R := by rw [show R ^ 2 - 0 ^ 2 = R ^ 2 by ring]; exact Real.sqrt_sq hR0.le
        have e2 := abs_Pk2_le (-Real.sqrt (Real.sqrt (R ^ 2 - 0 ^ 2) ^ 2 - 0 ^ 2) / 2)
        calc _ ≤ 1 * 2 := mul_le_mul e1 ((abs_add_le _ _).trans (by linarith)) (abs_nonneg _) zero_le_one
          _ = 2 := by ring
      simp only [add_zero] at ho
      push_cast at ho
      have h3 : 0 ≤ 2 * ((if |(0:ℝ)| < T then (1:ℝ) else 0) * (if |(0:ℝ)| < T then 1 else 0)) := by
        split_ifs <;> norm_num
      refine (abs_add_le _ _).trans ?_
      refine (add_le_add (ho.trans (le_of_eq (show ((K : ℝ) - -(K : ℝ)) / 2 + R / 2 + 4 =
        K + R / 2 + 4 by ring))) hbd).trans ?_
      have h0T : |(0:ℝ)| < T := by simpa using hT
      simp only [h0T, if_true, mul_one]
      linarith
    · have hxc : |(x : ℝ)| ≤ c := by
        rw [hc, ← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (y : ℝ)])
      have hyc : |(y : ℝ)| ≤ c := by
        rw [hc, ← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (x : ℝ)])
      have hez0 : (0 : ℝ) ≤ ez := by rcases hezr with h | h <;> rw [h] <;> norm_num
      have hez1 : (ez : ℝ) ≤ 1 := by rcases hezr with h | h <;> rw [h] <;> norm_num
      rcases lt_or_ge c R with hcR | hcR
      · have hy2 : (y : ℝ) ^ 2 ≤ R ^ 2 := by
          rw [← sq_abs (y : ℝ)]; exact pow_le_pow_left₀ (abs_nonneg _) (by linarith) 2
        have hXb : Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2 = R ^ 2 - c ^ 2 := by
          rw [Real.sq_sqrt (by linarith), hc2]; ring
        rw [hXb]
        set X := Real.sqrt (R ^ 2 - c ^ 2) with hX
        have hXR : X ≤ R := by
          calc X ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
            _ = R := Real.sqrt_sq hR0.le
        have hX0 : 0 ≤ X := Real.sqrt_nonneg _
        have hA : -(K : ℤ) - ez ≤ ⌊(-X - ez) / 2⌋ := by
          rw [Int.le_floor]; push_cast; linarith
        have hB : ⌊(X - ez) / 2⌋ ≤ (K : ℤ) - ez := by
          rw [Int.floor_le_iff]; push_cast; linarith
        have key := row_box R c 2 ez (-(K : ℤ) - ez) (K - ez) hcpos hcR two_pos hA hB
        have e2 : 2 * X / (2 * R) * (Pk 2 ((X - ez) / 2) + Pk 2 ((-X - ez) / 2)) =
            X / R * (Pk 2 ((ez - X) / 2) + Pk 2 ((-(ez : ℝ) - X) / 2)) := by
          rw [show (X - ez) / 2 = -((ez - X) / 2) by ring, Pk2_neg,
            show (-X - ez) / 2 = (-(ez : ℝ) - X) / 2 by ring]
          field_simp
        rw [e2] at key
        refine key.trans ?_
        rcases le_or_gt T c with hTc | hTc
        · refine (min_le_left _ _).trans ?_
          have : 2 ^ 2 / (3 * c) ≤ 4 / (3 * T) := by
            rw [show (2 : ℝ) ^ 2 = 4 by norm_num]
            exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith)
          have h2 : (2 : ℝ) ^ 2 / (3 * R) = 4 / (3 * R) := by norm_num
          have := mul_nonneg hI2 hKR
          linarith
        · refine (min_le_right _ _).trans ?_
          have := mul_nonneg hI2 hKR
          rw [if_pos (lt_of_le_of_lt hxc hTc), if_pos (lt_of_le_of_lt hyc hTc)] at *
          linarith
      · have hz : ∀ v : ℝ, max (R - Real.sqrt (c ^ 2 + v ^ 2)) 0 = 0 := by
          intro v; apply max_eq_right; rw [sub_nonpos]
          calc R ≤ c := hcR
            _ = Real.sqrt (c ^ 2) := (Real.sqrt_sq hc0).symm
            _ ≤ _ := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg v])
        have hXb : Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2) = 0 := by
          apply Real.sqrt_eq_zero'.2
          rcases le_or_gt 0 (R ^ 2 - (y : ℝ) ^ 2) with h | h
          · rw [Real.sq_sqrt h]; nlinarith
          · rw [Real.sqrt_eq_zero'.2 h.le]; nlinarith [sq_nonneg (x : ℝ)]
        simp only [hz, hXb, sum_const_zero, intervalIntegral.integral_zero, mul_zero, zero_div,
          zero_mul, sub_zero, add_zero, abs_zero]
        positivity
  have xbd_row : ∀ (R η : ℝ) (H K : ℕ) (y : ℤ) (hR : 1 ≤ R) (hη : 0 < η) (hη1 : η ≤ 1) (hK : R + 1 ≤ 2 * K), |∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K), Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2) / R * (Pk 2 ((((x + y) % 2 : ℤ) - Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2)) / 2) + Pk 2 ((-(((x + y) % 2 : ℤ) : ℝ) - Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2)) / 2))| ≤ 4 * (2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (2 ^ 2 / (2 * R)) + 1 / Real.sqrt (2 ^ 2 / (2 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2))) := by
    intro R η H K y hR hη hη1 hK
    have hR0 : 0 < R := by linarith
    set Y := Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) with hYdef
    set FR := 2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (2 ^ 2 / (2 * R)) +
          1 / Real.sqrt (2 ^ 2 / (2 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)) with hFR
    have hFR0 : 0 ≤ FR := by positivity
    set Tm : ℝ → ℝ → ℤ → ℝ := fun κ p m => Real.sqrt (Y ^ 2 - (2 * (m : ℝ) + p) ^ 2) / R *
      Pk 2 ((κ - Real.sqrt (Y ^ 2 - (2 * (m : ℝ) + p) ^ 2)) / 2) with hTm
    rw [sum_Ioc_parity]
    have e0 : ∀ m : ℤ, Real.sqrt (Y ^ 2 - (((2 * m : ℤ)) : ℝ) ^ 2) / R *
          (Pk 2 ((((2 * m + y) % 2 : ℤ) - Real.sqrt (Y ^ 2 - (((2 * m : ℤ)) : ℝ) ^ 2)) / 2) +
           Pk 2 ((-(((2 * m + y) % 2 : ℤ) : ℝ) - Real.sqrt (Y ^ 2 - (((2 * m : ℤ)) : ℝ) ^ 2)) / 2)) =
        Tm ((y % 2 : ℤ) : ℝ) 0 m + Tm (-((y % 2 : ℤ) : ℝ)) 0 m := by
      intro m
      have : (2 * m + y) % 2 = y % 2 := by omega
      simp only [hTm, this]; push_cast; ring_nf
    have e1 : ∀ m : ℤ, Real.sqrt (Y ^ 2 - (((2 * m + 1 : ℤ)) : ℝ) ^ 2) / R *
          (Pk 2 ((((2 * m + 1 + y) % 2 : ℤ) - Real.sqrt (Y ^ 2 - (((2 * m + 1 : ℤ)) : ℝ) ^ 2)) / 2) +
           Pk 2 ((-(((2 * m + 1 + y) % 2 : ℤ) : ℝ) -
             Real.sqrt (Y ^ 2 - (((2 * m + 1 : ℤ)) : ℝ) ^ 2)) / 2)) =
        Tm (((y + 1) % 2 : ℤ) : ℝ) 1 m + Tm (-(((y + 1) % 2 : ℤ) : ℝ)) 1 m := by
      intro m
      have : (2 * m + 1 + y) % 2 = (y + 1) % 2 := by omega
      simp only [hTm, this]; push_cast; ring_nf
    rw [sum_congr rfl fun m _ => e0 m, sum_congr rfl fun m _ => e1 m, sum_add_distrib, sum_add_distrib]
    rcases lt_or_ge |(y : ℝ)| R with hy | hy
    · have hY : 0 < Y := Real.sqrt_pos.2 (by
        have : (y : ℝ) ^ 2 < R ^ 2 := by
          rw [← sq_abs (y : ℝ)]; exact pow_lt_pow_left₀ hy (abs_nonneg _) two_ne_zero
        linarith)
      have hYR : Y ≤ R := by
        calc Y ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (y : ℝ)])
          _ = R := Real.sqrt_sq hR0.le
      have row : ∀ (κ p : ℝ) (A B : ℤ), 2 * (A : ℝ) + p ≤ -Y → Y ≤ 2 * (B : ℝ) + p →
          |∑ m ∈ Ioc A B, Tm κ p m| ≤ FR := fun κ p A B hA hB =>
        full_row Y R η κ 2 2 p H A B hR0 hY hYR hη hη1 two_pos one_le_two hA hB
      have r1 := row ((y % 2 : ℤ) : ℝ) 0 (-(K : ℤ)) K (by push_cast; linarith) (by push_cast; linarith)
      have r2 := row (-((y % 2 : ℤ) : ℝ)) 0 (-(K : ℤ)) K (by push_cast; linarith) (by push_cast; linarith)
      have r3 := row (((y + 1) % 2 : ℤ) : ℝ) 1 (-(K : ℤ) - 1) (K - 1)
        (by push_cast; linarith) (by push_cast; linarith)
      have r4 := row (-(((y + 1) % 2 : ℤ) : ℝ)) 1 (-(K : ℤ) - 1) (K - 1)
        (by push_cast; linarith) (by push_cast; linarith)
      calc _ ≤ |∑ m ∈ Ioc (-(K : ℤ)) K, Tm ((y % 2 : ℤ) : ℝ) 0 m| +
            |∑ m ∈ Ioc (-(K : ℤ)) K, Tm (-((y % 2 : ℤ) : ℝ)) 0 m| +
            (|∑ m ∈ Ioc (-(K : ℤ) - 1) (K - 1), Tm (((y + 1) % 2 : ℤ) : ℝ) 1 m| +
            |∑ m ∈ Ioc (-(K : ℤ) - 1) (K - 1), Tm (-(((y + 1) % 2 : ℤ) : ℝ)) 1 m|) :=
            (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) (abs_add_le _ _))
        _ ≤ _ := by linarith
    · have hY0 : Y = 0 := Real.sqrt_eq_zero'.2 (by
        have : R ^ 2 ≤ (y : ℝ) ^ 2 := by
          rw [← sq_abs (y : ℝ)]; exact pow_le_pow_left₀ hR0.le hy 2
        linarith)
      have hz : ∀ κ p m, Tm κ p m = 0 := by
        intro κ p m
        simp only [hTm, hY0]
        rw [Real.sqrt_eq_zero'.2 (by nlinarith [sq_nonneg (2 * (m : ℝ) + p)])]; simp
      simp only [hz, sum_const_zero, add_zero, abs_zero]
      positivity
  set bx := Ioc (2 * -(K : ℤ)) (2 * K) with hbx
  have hbx' : bx = Ioc (-((2 * K : ℕ) : ℤ)) ((2 * K : ℕ) : ℤ) := by
    rw [hbx]; push_cast; ring_nf
  have hcard : (bx.card : ℝ) = 4 * K := by
    rw [hbx, Int.card_Ioc]
    have : (2 * (K : ℤ) - 2 * -(K : ℤ)).toNat = 4 * K := by omega
    rw [this]; push_cast; ring
  set f : ℤ → ℤ → ℝ → ℝ := fun x y t => max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0
    with hf
  have hfc : ∀ x y, Continuous (f x y) := by intro x y; simp only [hf]; fun_prop
  have hswap : (1 / 2) * (∫ t in -R..R, ∑ y ∈ bx, ∑ x ∈ bx, f x y t) =
      ∑ x ∈ bx, ∑ y ∈ bx, (1 / 2) * ∫ t in -R..R, f x y t := by
    rw [intervalIntegral.integral_finset_sum (fun y _ =>
      (continuous_finset_sum _ fun x _ => hfc x y).intervalIntegrable _ _)]
    simp_rw [intervalIntegral.integral_finset_sum (fun x _ => (hfc x _).intervalIntegrable _ _)]
    rw [mul_sum, sum_comm]; simp_rw [mul_sum]
  rw [hswap, ← sum_sub_distrib]
  simp_rw [← sum_sub_distrib]
  set G : ℤ → ℤ → ℝ := fun x y => ∑ z ∈ bx, (if (x + y + z) % 2 = 0 then
          max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) with hG
  set bd : ℤ → ℤ → ℝ := fun x y =>
      Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2) / R *
        (Pk 2 ((((x + y) % 2 : ℤ) - Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2)) / 2) +
         Pk 2 ((-(((x + y) % 2 : ℤ) : ℝ) -
           Real.sqrt (Real.sqrt (R ^ 2 - (y : ℝ) ^ 2) ^ 2 - (x : ℝ) ^ 2)) / 2)) with hbd
  set I : ℤ → ℝ := fun x => if |(x : ℝ)| < T then (1 : ℝ) else 0 with hI
  set δ : ℤ → ℝ := fun x => if x = 0 then (1 : ℝ) else 0 with hδ
  have hcell : ∀ x y, |G x y - (1 / 2) * (∫ t in -R..R, f x y t) + bd x y| ≤
      4 / (3 * R) + 4 / (3 * T) + 2 * (I x * I y) + (δ x * δ y) * (K + R / 2 + 6) :=
    fun x y => zcell R T x y K hR hT hK
  have hsplit : ∑ x ∈ bx, ∑ y ∈ bx, (G x y - (1 / 2) * ∫ t in -R..R, f x y t) =
      ∑ x ∈ bx, ∑ y ∈ bx, (G x y - (1 / 2) * (∫ t in -R..R, f x y t) + bd x y) -
      ∑ y ∈ bx, ∑ x ∈ bx, bd x y := by
    have hc : ∑ y ∈ bx, ∑ x ∈ bx, bd x y = ∑ x ∈ bx, ∑ y ∈ bx, bd x y := sum_comm
    rw [hc, ← sum_sub_distrib]; refine sum_congr rfl fun x _ => ?_
    rw [← sum_sub_distrib]; refine sum_congr rfl fun y _ => ?_; ring
  rw [hsplit]
  have hIs : ∑ x ∈ bx, I x ≤ 2 * T + 2 := by rw [hbx']; exact card_small T hT (2 * K)
  have hIs0 : 0 ≤ ∑ x ∈ bx, I x := sum_nonneg fun x _ => by simp only [hI]; split_ifs <;> norm_num
  have hδs : ∑ x ∈ bx, δ x = 1 := by
    have hK1 : 1 ≤ K := by
      have : (1 : ℝ) ≤ K := by linarith
      exact_mod_cast this
    have h0 : (0 : ℤ) ∈ bx := by rw [hbx, mem_Ioc]; omega
    simp only [hδ, sum_ite_eq', if_pos h0]
  have hA : |∑ x ∈ bx, ∑ y ∈ bx, (G x y - (1 / 2) * (∫ t in -R..R, f x y t) + bd x y)| ≤
      (4 * K) ^ 2 * (4 / (3 * R) + 4 / (3 * T)) + 2 * (2 * T + 2) ^ 2 + (K + R / 2 + 6) := by
    refine (abs_sum_le_sum_abs _ _).trans ?_
    refine (sum_le_sum fun x _ => abs_sum_le_sum_abs _ _).trans ?_
    refine (sum_le_sum fun x _ => sum_le_sum fun y _ => hcell x y).trans ?_
    have e : ∑ x ∈ bx, ∑ y ∈ bx, (4 / (3 * R) + 4 / (3 * T) + 2 * (I x * I y) +
        (δ x * δ y) * (K + R / 2 + 6)) =
        (bx.card : ℝ) * (bx.card : ℝ) * (4 / (3 * R) + 4 / (3 * T)) +
          2 * ((∑ x ∈ bx, I x) * (∑ y ∈ bx, I y)) +
          ((∑ x ∈ bx, δ x) * (∑ y ∈ bx, δ y)) * (K + R / 2 + 6) := by
      have inner : ∀ x, ∑ y ∈ bx, (4 / (3 * R) + 4 / (3 * T) + 2 * (I x * I y) +
          (δ x * δ y) * (K + R / 2 + 6)) = (bx.card : ℝ) * (4 / (3 * R) + 4 / (3 * T)) +
          2 * (I x * ∑ y ∈ bx, I y) + (δ x * ∑ y ∈ bx, δ y) * (K + R / 2 + 6) := by
        intro x
        rw [sum_add_distrib, sum_add_distrib, sum_const, nsmul_eq_mul, ← mul_sum, ← mul_sum,
          ← sum_mul, ← mul_sum]
      rw [sum_congr rfl fun x _ => inner x, sum_add_distrib, sum_add_distrib, sum_const, nsmul_eq_mul,
        ← mul_sum, ← sum_mul, ← sum_mul, ← sum_mul]
      ring
    rw [e, hcard, hδs]
    have : (∑ x ∈ bx, I x) * (∑ y ∈ bx, I y) ≤ (2 * T + 2) ^ 2 := by
      rw [sq]; exact mul_le_mul hIs hIs hIs0 (by linarith)
    nlinarith
  have hB : |∑ y ∈ bx, ∑ x ∈ bx, bd x y| ≤
      4 * K * (4 * (2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (2 ^ 2 / (2 * R)) +
          1 / Real.sqrt (2 ^ 2 / (2 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)))) := by
    refine (abs_sum_le_sum_abs _ _).trans ?_
    refine (sum_le_sum fun y _ => xbd_row R η H K y hR hη hη1 hK).trans (le_of_eq ?_)
    rw [sum_const, nsmul_eq_mul, hcard]
  refine (abs_sub _ _).trans ?_
  linarith

end QOU.Radial
