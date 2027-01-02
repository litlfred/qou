/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesTransport.NearBounds

set_option autoImplicit false

/-!
# The recurrence for isosceles tetrahedra, from a short edge on: `transport`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {K : Set IsoSpace} {y : IsoSpace}

variable {Φ : IsoSpace → ℝ}

/-- **Transport from a short edge.** -/
theorem transport (hK : IsCompact K) (hKU : K ⊆ isoDom)
    (hΦ : ∀ y ∈ isoDom, HasDerivAt (fun s => Φ (shift y s)) (arcAngle ic y) 0) (L : ℝ) :
    ∃ W : Set IsoSpace, IsOpen W ∧ K ⊆ W ∧ ∃ C > 0, ∃ δ > 0, ∀ (h ε : ℝ) (M N : ℕ) (p : ℝ × ℝ × ℝ) (U : ℕ → ℝ),
      0 < h → h < δ → 0 ≤ ε → 0 < M → 1 / (M : ℝ) < δ → N * h ≤ L → (∀ n ≤ N + 1, pt h p (M + n) ∈ W) →
      (∀ n < N, IRec h (pt h p (M + n + 1)) (U (M + n + 2)) (U (M + n + 1)) (U (M + n))) →
      |√(wt (pt h p M)) * U M - osc ic Φ h (pt h p M)| ≤ ε →
      |√(wt (pt h p (M + 1))) * U (M + 1) - osc ic Φ h (pt h p (M + 1))| ≤ ε →
      ∀ n ≤ N, |√(wt (pt h p (M + n))) * U (M + n) - osc ic Φ h (pt h p (M + n))| ≤ C * (ε + h + 1 / M) := by
  obtain ⟨κ, hκ, C₁, hC₁, δ₁, hδ₁, b⟩ := near_bounds hK hKU hΦ
  set C := |L| + C₁ * (|L| + 1) with hC
  have C0 : 0 ≤ C := by positivity
  have C1 : C₁ ≤ C := by nlinarith [abs_nonneg L, mul_nonneg hC₁ (abs_nonneg L)]
  have cmp := ThreeTerm.compare_sum hκ C0
  have hK' := ThreeTerm.growthConst_pos hκ C0
  set K' := ThreeTerm.growthConst κ C
  obtain ⟨W, hWo, hKW, hW⟩ := eventually_nhdsSet_iff_exists.1 b
  refine ⟨W, hWo, hKW, K' * (1 + C), by positivity, min δ₁ (min (1 / 2) (1 / (4 * C₁ + 1))), by positivity, ?_⟩
  intro h ε M N p U h0 hδ hε hM hMδ hN hyW hr s0 s1
  have err_le : ∀ {m : ℕ}, 0 < m → h ^ 2 / ((pt h p (m + 1)).1 * ((pt h p (m + 1)).1 - 2 * h)) ≤ 1 / (m : ℝ) - 1 / ((m + 1 : ℕ) : ℝ) := by
    intro m hm
    have m0 : (0 : ℝ) < m := Nat.cast_pos.2 hm
    simp only [pt]
    push_cast
    rw [show (2 * ((m : ℝ) + 1) + 1) * h * ((2 * (m + 1) + 1) * h - 2 * h) = (2 * m + 3) * (2 * m + 1) * h ^ 2 by ring,
      div_mul_eq_div_div_swap, div_self (by positivity), div_sub_div _ _ m0.ne' (by positivity),
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  simp only [lt_min_iff] at hδ hMδ
  obtain ⟨d1, d2, d3⟩ := hδ
  obtain ⟨-, -, m3⟩ := hMδ
  have M0 : (0 : ℝ) < M := Nat.cast_pos.2 hM
  have iM : 0 < 1 / (M : ℝ) := by positivity
  set r : ℕ → ℝ := fun n => C₁ * (h ^ 2 + (1 / ((M + n : ℕ) : ℝ) - 1 / ((M + n + 1 : ℕ) : ℝ))) with hrdef
  have pos : ∀ n : ℕ, (0 : ℝ) < ((M + n : ℕ) : ℝ) := fun n => Nat.cast_pos.2 (by omega)
  have dec : ∀ n : ℕ, 0 ≤ 1 / ((M + n : ℕ) : ℝ) - 1 / ((M + n + 1 : ℕ) : ℝ) := fun n => by
    refine sub_nonneg.2 (one_div_le_one_div_of_le (pos n) ?_); exact_mod_cast Nat.le_succ _
  have r0 : ∀ n, 0 ≤ r n := fun n => mul_nonneg hC₁ (add_nonneg (sq_nonneg h) (dec n))
  have r1 : ∀ n < N, r n ≤ 1 / 2 := by
    intro n _
    have q1 : 1 / ((M + n : ℕ) : ℝ) ≤ 1 / M := one_div_le_one_div_of_le M0 (by push_cast; linarith [Nat.cast_nonneg (α := ℝ) n])
    have q2 : 0 ≤ 1 / ((M + n + 1 : ℕ) : ℝ) := by positivity
    have q3 : h * (4 * C₁ + 1) ≤ 1 := by rw [← le_div_iff₀ (by positivity)]; exact d3.le
    have q4 : 1 / (M : ℝ) * (4 * C₁ + 1) ≤ 1 := by rw [← le_div_iff₀ (by positivity)]; exact m3.le
    have q5 : h ^ 2 ≤ h := by nlinarith
    have q6 : r n ≤ C₁ * (h + 1 / M) := mul_le_mul_of_nonneg_left (by linarith) hC₁
    linarith
  have rs : ∑ i ∈ Finset.range N, r i ≤ C₁ * (|L| * h + 1 / M) := by
    have tele := Finset.sum_range_sub' (fun i => 1 / ((M + i : ℕ) : ℝ)) N
    simp only [← add_assoc] at tele
    rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, tele]
    refine mul_le_mul_of_nonneg_left ?_ hC₁
    have q1 : (N : ℝ) * h ^ 2 ≤ |L| * h := by
      rw [pow_two, ← mul_assoc]; exact mul_le_mul_of_nonneg_right (hN.trans (le_abs_self L)) h0.le
    have q2 := pos N
    have q3 : 0 ≤ 1 / ((M + N : ℕ) : ℝ) := by positivity
    simp only [add_zero]
    linarith
  have M1 : 1 / (M : ℝ) ≤ 1 := by
    rw [div_le_one M0]; exact_mod_cast hM
  have SC : C₁ * (|L| * h + 1 / M) ≤ C := by
    have : |L| * h ≤ |L| := mul_le_of_le_one_right (abs_nonneg L) (by linarith)
    have := mul_le_mul_of_nonneg_left (show |L| * h + 1 / M ≤ |L| + 1 by linarith) hC₁
    linarith [abs_nonneg L]
  intro n hn
  have fin := cmp h ε (C₁ * (|L| * h + 1 / M)) N (fun n => ic (pt h p (M + n)))
    (fun n => √(wt (pt h p (M + n))) * U (M + n)) (fun n => osc ic Φ h (pt h p (M + n))) r h0.le hε
    (hN.trans ((le_abs_self L).trans (by rw [hC]; linarith [mul_nonneg hC₁ (add_nonneg (abs_nonneg L) zero_le_one)])))
    SC (fun n hn => (hW _ (hyW n (by omega)) h h0 d1).1) ?_ r0 r1 rs ?_ ?_ ?_ s0 s1 n hn
  · refine fin.trans ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hK'.le
    have a1 : C₁ * |L| * h ≤ C * h := mul_le_mul_of_nonneg_right (by rw [hC]; linarith [abs_nonneg L]) h0.le
    have a2 : C₁ * (1 / M) ≤ C * (1 / M) := mul_le_mul_of_nonneg_right C1 iM.le
    nlinarith [mul_nonneg C0 hε]
  · intro n hn
    have q := (hW _ (hyW n (by omega)) h h0 d1).2.2.1
    show |ic (pt h p (M + n + 1)) - ic (pt h p (M + n))| ≤ _
    rw [pt_succ]
    exact q.trans (mul_le_mul_of_nonneg_right C1 h0.le)
  · intro n hn
    have x0 : 0 < (pt h p (M + n + 1)).1 - 2 * h := by
      simp only [pt]; push_cast
      have : (0 : ℝ) ≤ M + n := by positivity
      nlinarith
    have q := (hW _ (hyW (n + 1) (by omega)) h h0 d1).2.2.2.1 _ _ _ x0 (hr n hn)
    have e := err_le (m := M + n) (by omega)
    show |√(wt (pt h p (M + n + 2))) * U (M + n + 2) - 2 * ic (pt h p (M + n + 1)) * (√(wt (pt h p (M + n + 1))) * U (M + n + 1)) +
      √(wt (pt h p (M + n))) * U (M + n)| ≤ r n * (|√(wt (pt h p (M + n + 2))) * U (M + n + 2)| +
        |√(wt (pt h p (M + n + 1))) * U (M + n + 1)| + |√(wt (pt h p (M + n))) * U (M + n)|)
    rw [show M + (n + 1) = M + n + 1 by ring, ← pt_succ, ← pt_pred] at q
    have q' := q.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (add_le_add_right e (h ^ 2)) hC₁)
      (by positivity))
    refine (le_of_eq ?_).trans (q'.trans (le_of_eq ?_))
    · congr 1; ring
    · ring
  · intro n hn
    have q := (hW _ (hyW (n + 1) (by omega)) h h0 d1).2.2.2.2
    show |osc ic Φ h (pt h p (M + n + 2)) - 2 * ic (pt h p (M + n + 1)) * osc ic Φ h (pt h p (M + n + 1)) +
      osc ic Φ h (pt h p (M + n))| ≤ _
    rw [show M + (n + 1) = M + n + 1 by ring, ← pt_succ, ← pt_pred] at q
    rw [show ∀ a b c : ℝ, a - b + c = a + c - b by intros; ring]
    exact q.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (dec n)) hC₁)
  · intro n hn
    exact ((hW _ (hyW n hn) h h0 d1).2.1).trans C1

end IsoSpace

end

end QOU.TaylorWoodward
