/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermComparison.GrowthConstPos

set_option autoImplicit false

/-!
# ThreeTermComparison: `compare_sum`
-/

namespace MathlibExt.ThreeTerm

/-- **Comparison with summable errors.** A solution of a slowly varying oscillating recurrence, with relative
errors `r n`, stays close to an approximate solution, up to the sum of the `r n`. -/
theorem compare_sum {κ C : ℝ} (hκ : κ < 1) (hC : 0 ≤ C) (η ε S : ℝ) (N : ℕ) (a u v r : ℕ → ℝ) :
    0 ≤ η → 0 ≤ ε → N * η ≤ C → S ≤ C → (∀ n ≤ N, |a n| ≤ κ) → (∀ n < N, |a (n + 1) - a n| ≤ C * η) →
    (∀ n, 0 ≤ r n) → (∀ n < N, r n ≤ 1 / 2) → ∑ i ∈ Finset.range N, r i ≤ S →
    (∀ n < N, |u (n + 2) - 2 * a (n + 1) * u (n + 1) + u n| ≤ r n * (|u (n + 2)| + |u (n + 1)| + |u n|)) →
    (∀ n < N, |v (n + 2) - 2 * a (n + 1) * v (n + 1) + v n| ≤ r n) → (∀ n ≤ N + 1, |v n| ≤ C) →
    |u 0 - v 0| ≤ ε → |u 1 - v 1| ≤ ε → ∀ n ≤ N, |u n - v n| ≤ growthConst κ C * (ε + S) := by
  have hd : 0 < 1 - κ := by linarith
  set l := (√(1 - κ))⁻¹ with hl
  have l0 : 0 < l := inv_pos.2 (Real.sqrt_pos.2 hd)
  set D := C / (1 - κ) with hD
  have D0 : 0 ≤ D := by positivity
  set B := 2 * (1 + 3 * C) with hB
  have B0 : 2 ≤ B := by rw [hB]; linarith
  intro hη hε hN hS ha hda hr0 hr hrS hu hv hvb h0 h1
  set e : ℕ → ℝ := fun n => u n - v n with he
  set w : ℕ → ℝ := fun n => √(form (a n) (e (n + 1)) (e n)) with hw
  have wn : ∀ n, 0 ≤ w n := fun n => Real.sqrt_nonneg _
  have low : ∀ n ≤ N, |e n| ≤ l * w n ∧ |e (n + 1)| ≤ l * w n := by
    intro n hn
    have k : ∀ z, z ^ 2 ≤ e (n + 1) ^ 2 + e n ^ 2 → |z| ≤ l * w n := by
      intro z hz
      rw [hl, inv_mul_eq_div, le_div_iff₀ (Real.sqrt_pos.2 hd), ← Real.sqrt_sq_eq_abs,
        ← Real.sqrt_mul (sq_nonneg _), hw]
      refine Real.sqrt_le_sqrt (le_trans ?_ (le_form (ha n hn)))
      rw [mul_comm]; exact mul_le_mul_of_nonneg_left hz hd.le
    exact ⟨k _ (by nlinarith [sq_nonneg (e (n + 1))]), k _ (by nlinarith [sq_nonneg (e n)])⟩
  have step : ∀ n < N, w (n + 1) ≤ (1 + (D * η + 10 * l * r n)) * w n + B * r n := by
    intro n hn
    obtain ⟨b0, b1⟩ := low n hn.le
    have w0 := wn n
    set g := e (n + 2) - (2 * a (n + 1) * e (n + 1) - e n) with hg
    have g1 : |g| ≤ r n * (1 + 3 * C + |e (n + 2)| + |e (n + 1)| + |e n|) := by
      have q1 := hu n hn
      have q2 := hv n hn
      have q3 : ∀ m ≤ N + 1, |u m| ≤ |e m| + C := fun m hm => by
        have : u m = e m + v m := by simp [he]
        rw [this]; exact (abs_add_le _ _).trans (by linarith [hvb m hm])
      have q4 : g = (u (n + 2) - 2 * a (n + 1) * u (n + 1) + u n) -
        (v (n + 2) - 2 * a (n + 1) * v (n + 1) + v n) := by simp only [hg, he]; ring
      rw [q4]
      refine (abs_sub _ _).trans ?_
      have q5 := mul_le_mul_of_nonneg_left
        (add_le_add (add_le_add (q3 (n + 2) (by omega)) (q3 (n + 1) (by omega))) (q3 n (by omega))) (hr0 n)
      linarith
    have a1 := ha (n + 1) hn
    have g2 : |e (n + 2)| ≤ 2 * |e (n + 1)| + |e n| + |g| := by
      have : e (n + 2) = 2 * a (n + 1) * e (n + 1) + (-e n) + g := by rw [hg]; ring
      rw [this]
      refine (abs_add_three _ _ _).trans ?_
      rw [abs_neg, abs_mul, abs_mul, abs_two]
      have := mul_le_mul_of_nonneg_right (a1.trans hκ.le) (abs_nonneg (e (n + 1)))
      linarith
    have g3 : |g| ≤ 2 * r n * (1 + 3 * C + 5 * (l * w n)) := by
      have q := mul_le_mul_of_nonneg_right (hr n hn) (abs_nonneg g)
      have q' := mul_le_mul_of_nonneg_left (show 1 + 3 * C + |e (n + 2)| + |e (n + 1)| + |e n| ≤
        1 + 3 * C + 5 * (l * w n) + |g| by linarith) (hr0 n)
      linarith
    have s1 := sqrt_form_add a1 hκ.le (2 * a (n + 1) * e (n + 1) - e n) (e (n + 1)) g
    rw [form_step, show 2 * a (n + 1) * e (n + 1) - e n + g = e (n + 2) by rw [hg]; ring] at s1
    have s2 := sqrt_form_change (x := e (n + 1)) (y := e n) (ha n hn.le) hκ (hda n hn)
    have s3 : w (n + 1) ≤ (1 + C * η / (1 - κ)) * w n + |g| := by
      simp only [hw]; linarith
    have s6 : (1 + (D * η + 10 * l * r n)) * w n + B * r n =
        (1 + C * η / (1 - κ)) * w n + 2 * r n * (1 + 3 * C + 5 * (l * w n)) := by rw [hD, hB]; ring
    rw [s6]; linarith
  have w0 : w 0 ≤ 2 * ε := by
    have := sqrt_form_add (ha 0 (Nat.zero_le _)) hκ.le 0 (e 0) (e 1)
    have h4 : form (a 0) 0 (e 0) = e 0 ^ 2 := by unfold form; ring
    rw [h4, Real.sqrt_sq_eq_abs, zero_add] at this
    simp only [hw, zero_add]; linarith
  have t0 : ∀ i, 0 ≤ D * η + 10 * l * r i := fun i => by have := hr0 i; positivity
  have grow : ∀ n ≤ N, w n ≤ Real.exp (∑ i ∈ Finset.range n, (D * η + 10 * l * r i)) *
      (B * (ε + ∑ i ∈ Finset.range n, r i)) := by
    intro n
    induction n with
    | zero => intro _; simp; nlinarith
    | succ n ih =>
      intro hn
      have ih := ih (by omega)
      rw [Finset.sum_range_succ, Finset.sum_range_succ, Real.exp_add]
      set X := Real.exp (∑ i ∈ Finset.range n, (D * η + 10 * l * r i))
      set T := ∑ i ∈ Finset.range n, r i
      have x1 : 1 ≤ X := Real.one_le_exp (Finset.sum_nonneg fun i _ => t0 i)
      have y1 : 1 + (D * η + 10 * l * r n) ≤ Real.exp (D * η + 10 * l * r n) := by
        linarith [Real.add_one_le_exp (D * η + 10 * l * r n)]
      have y2 : 1 ≤ Real.exp (D * η + 10 * l * r n) := Real.one_le_exp (t0 n)
      calc w (n + 1) ≤ (1 + (D * η + 10 * l * r n)) * w n + B * r n := step n hn
        _ ≤ Real.exp (D * η + 10 * l * r n) * (X * (B * (ε + T))) + X * Real.exp (D * η + 10 * l * r n) * (B * r n) := by
            refine add_le_add (mul_le_mul y1 ih (wn n) (by positivity)) ?_
            exact le_mul_of_one_le_left (mul_nonneg (by linarith) (hr0 n)) (one_le_mul_of_one_le_of_one_le x1 y2)
        _ = _ := by ring
  intro n hn
  have sub : ∑ i ∈ Finset.range n, r i ≤ S :=
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hn) fun i _ _ => hr0 i).trans hrS
  have p1 : ∑ i ∈ Finset.range n, (D * η + 10 * l * r i) ≤ D * C + 10 * l * C := by
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← Finset.mul_sum]
    have q1 : (n : ℝ) * η ≤ C := (mul_le_mul_of_nonneg_right (Nat.cast_le.2 hn) hη).trans hN
    have q2 := mul_le_mul_of_nonneg_left q1 D0
    have q3 := mul_le_mul_of_nonneg_left (sub.trans hS) (show 0 ≤ 10 * l by positivity)
    linarith
  have T0 : 0 ≤ ∑ i ∈ Finset.range n, r i := Finset.sum_nonneg fun i _ => hr0 i
  calc |u n - v n| ≤ l * w n := (low n hn).1
    _ ≤ l * (Real.exp (D * C + 10 * l * C) * (B * (ε + S))) := by
        refine mul_le_mul_of_nonneg_left ((grow n hn).trans ?_) l0.le
        have := Real.exp_le_exp.2 p1
        gcongr
    _ = _ := by simp only [growthConst, hB, hD, hl]; ring

end MathlibExt.ThreeTerm
