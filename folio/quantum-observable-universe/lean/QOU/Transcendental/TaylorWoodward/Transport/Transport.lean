/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Transport.NearBounds

set_option autoImplicit false

/-!
# Transport: `transport`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace}

/-- **Transport along one edge.** Near a compact set of nondegenerate tetrahedra, a solution of the
recurrence that starts close to the oscillating function stays close to it, for `L / h` steps. -/
theorem transport (hK : IsCompact K) (hKU : K ⊆ edgeDom) {Φ : EdgeSpace → ℝ}
    (hΦ : ∀ y ∈ edgeDom, HasDerivAt (fun s => Φ (shift y s)) (edgeAngle y) 0) (L : ℝ) :
    ∃ W : Set EdgeSpace, IsOpen W ∧ K ⊆ W ∧ ∃ C > 0, ∃ δ > 0, ∀ (h ε : ℝ) (N : ℕ) (σ : ℝ) (y : ℕ → EdgeSpace)
      (U : ℕ → ℝ), 0 < h → h < δ → 0 ≤ ε → N * h ≤ L → (σ = 1 ∨ σ = -1) →
      (∀ n, y (n + 1) = shift (y n) (σ * (2 * h))) → (∀ n ≤ N + 1, y n ∈ W) →
      (∀ n < N, Rec h (y (n + 1)) (if σ = 1 then U (n + 2) else U n) (U (n + 1)) (if σ = 1 then U n else U (n + 2))) →
      |√(gg (y 0)) * U 0 - osc Φ h (y 0)| ≤ ε → |√(gg (y 1)) * U 1 - osc Φ h (y 1)| ≤ ε →
      ∀ n ≤ N, |√(gg (y n)) * U n - osc Φ h (y n)| ≤ C * (ε + h) := by
  obtain ⟨κ, hκ, C₁, hC₁, δ₁, hδ₁, b⟩ := near_bounds hK hKU hΦ
  have C0 : 0 ≤ |L| + C₁ := by positivity
  have C1 : C₁ ≤ |L| + C₁ := by linarith [abs_nonneg L]
  obtain ⟨η₀, hη₀, cmp⟩ := ThreeTerm.compare hκ C0
  have hK' : 0 < ThreeTerm.growthConst κ (|L| + C₁ + (|L| + C₁) ^ 2) * (1 + (|L| + C₁) ^ 2) :=
    mul_pos (ThreeTerm.growthConst_pos hκ (by positivity)) (by positivity)
  set K' := ThreeTerm.growthConst κ (|L| + C₁ + (|L| + C₁) ^ 2) * (1 + (|L| + C₁) ^ 2)
  obtain ⟨W, hWo, hKW, hW⟩ := eventually_nhdsSet_iff_exists.1 b
  refine ⟨W, hWo, hKW, K', hK', min η₀ δ₁, by positivity, ?_⟩
  intro h ε N σ y U h0 hδ hε hN hσ hy hyW hr s0 s1
  have d0 := hδ.trans_le (min_le_left _ _)
  have d1 := hδ.trans_le (min_le_right _ _)
  have back : ∀ n, y n = shift (y (n + 1)) (-(σ * (2 * h))) := fun n => by
    rw [hy n, shift_shift, add_neg_cancel, shift_zero]
  -- the two neighbours, in both directions
  have nb : ∀ n, (σ = 1 ∧ y (n + 2) = shift (y (n + 1)) (2 * h) ∧ y n = shift (y (n + 1)) (-(2 * h))) ∨
      (σ = -1 ∧ y (n + 2) = shift (y (n + 1)) (-(2 * h)) ∧ y n = shift (y (n + 1)) (2 * h)) := by
    intro n
    rcases hσ with e | e
    · exact .inl ⟨e, by rw [hy (n + 1), e, one_mul], by rw [back n, e, one_mul]⟩
    · exact .inr ⟨e, by rw [hy (n + 1), e, neg_one_mul], by rw [back n, e, neg_one_mul, neg_neg]⟩
  refine cmp h ε N (fun n => edgeCos (y n)) (fun n => √(gg (y n)) * U n) (fun n => osc Φ h (y n)) h0 d0.le hε
    (hN.trans ((le_abs_self L).trans (by linarith))) (fun n hn => (hW _ (hyW n (by omega)) h h0 d1).1) ?_ ?_ ?_ ?_ s0 s1
  · intro n hn
    have q := (hW _ (hyW n (by omega)) h h0 d1).2.2.1 (σ * (2 * h))
      (by rcases hσ with rfl | rfl <;> simp [abs_mul, abs_of_pos h0])
    show |edgeCos (y (n + 1)) - edgeCos (y n)| ≤ _
    rw [hy n]
    exact q.trans (mul_le_mul_of_nonneg_right C1 h0.le)
  · intro n hn
    have q := (hW _ (hyW (n + 1) (by omega)) h h0 d1).2.2.2.1 _ _ _ (hr n hn)
    show |√(gg (y (n + 2))) * U (n + 2) - 2 * edgeCos (y (n + 1)) * (√(gg (y (n + 1))) * U (n + 1)) + √(gg (y n)) * U n| ≤
      _ * (|√(gg (y (n + 2))) * U (n + 2)| + |√(gg (y (n + 1))) * U (n + 1)| + |√(gg (y n)) * U n|)
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right C1 (sq_nonneg h)) (by positivity))
    rcases nb n with ⟨e, e1, e2⟩ | ⟨e, e1, e2⟩
    · rw [if_pos e, if_pos e, ← e1, ← e2] at q
      rw [show ∀ a b c : ℝ, a - b + c = a + c - b by intros; ring, add_right_comm]; exact q
    · have e' : ¬σ = 1 := by rw [e]; norm_num
      rw [if_neg e', if_neg e', ← e1, ← e2] at q
      rw [show ∀ a b c : ℝ, a - b + c = c + a - b by intros; ring,
        show ∀ a b c : ℝ, a + b + c = c + a + b by intros; ring]; exact q
  · intro n hn
    have q := (hW _ (hyW (n + 1) (by omega)) h h0 d1).2.2.2.2
    show |osc Φ h (y (n + 2)) - 2 * edgeCos (y (n + 1)) * osc Φ h (y (n + 1)) + osc Φ h (y n)| ≤ _
    refine le_trans ?_ (mul_le_mul_of_nonneg_right C1 (sq_nonneg h))
    rcases nb n with ⟨-, e1, e2⟩ | ⟨-, e1, e2⟩
    · rw [← e1, ← e2] at q
      rw [show ∀ a b c : ℝ, a - b + c = a + c - b by intros; ring]; exact q
    · rw [← e1, ← e2] at q
      rw [show ∀ a b c : ℝ, a - b + c = c + a - b by intros; ring]; exact q
  · intro n hn
    exact ((hW _ (hyW n hn) h h0 d1).2.1).trans C1

end EdgeSpace

end

end QOU.TaylorWoodward
