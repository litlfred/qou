import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
import Mathlib.Tactic

/-!
# The reduced region of a torus

The points of a product of groups of positive real numbers whose coordinates are increasing up to a
constant, with a bound for the product of all of them.  In logarithmic coordinates a sum of positive
roots is a proper function on this region.

* `TorusIntegral.region`: the region.
* `TorusIntegral.sum_sub_two_mul_le`: the bound for the sum of the positive roots.
* `TorusIntegral.exists_log_le`: the bound for the logarithm of the integrand.
-/

namespace MathlibExt.TorusIntegral

open Set

/-- The linear form `∑ (n - 2 j) s j` on almost increasing sequences. -/
theorem sum_sub_two_mul_le {n : ℕ} {c : ℝ} (hc : 0 ≤ c) {s : Fin (n + 1) → ℝ}
    (hs : ∀ i j, i ≤ j → s i ≤ s j + c) :
    ∑ j, ((n : ℝ) - 2 * j) * s j ≤ n * (s 0 - s (Fin.last n)) + (n + 1) * n * c := by
  have h₁ : ∑ j : Fin (n + 1), ((n : ℝ) - 2 * j) * s j =
      ∑ j : Fin (n + 1), -((n : ℝ) - 2 * j) * s j.rev := by
    rw [← Equiv.sum_comp Fin.revPerm]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h : ((Fin.rev j : Fin (n + 1)) : ℝ) = n - j := by
      rw [Fin.val_rev, Nat.add_sub_add_right, Nat.cast_sub (Nat.lt_succ_iff.1 j.2)]
    rw [Fin.revPerm_apply, h]
    ring
  have hn : (0 : ℝ) ≤ n := n.cast_nonneg
  have h₂ (j : Fin (n + 1)) : ((n : ℝ) - 2 * j) * (s j - s j.rev) ≤ n * c +
      ((if j = 0 then n * (s 0 - s (Fin.last n)) else 0) +
        if j = Fin.last n then n * (s 0 - s (Fin.last n)) else 0) := by
    have hj : (j : ℝ) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 j.2
    have hj₀ : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    have hr : ((Fin.rev j : Fin (n + 1)) : ℕ) = n - j := by
      rw [Fin.val_rev, Nat.add_sub_add_right]
    have hnc := mul_nonneg hn hc
    by_cases h₀ : j = 0
    · subst h₀
      have hl : (if (0 : Fin (n + 1)) = Fin.last n then n * (s 0 - s (Fin.last n)) else 0) = 0 := by
        split_ifs with h
        · rw [← h, sub_self, mul_zero]
        · rfl
      rw [if_pos rfl, hl, Fin.rev_zero, Fin.val_zero]
      push_cast
      linarith
    · by_cases h₁ : j = Fin.last n
      · subst h₁
        rw [if_neg h₀, if_pos rfl, Fin.rev_last, Fin.val_last]
        nlinarith
      · rw [if_neg h₀, if_neg h₁, add_zero, add_zero]
        rcases le_total j j.rev with h | h
        · have h₂ := hs _ _ h
          have h₃ : (0 : ℝ) ≤ n - 2 * j := by
            have h₄ : (j : ℕ) ≤ n - j := hr ▸ Fin.le_def.1 h
            have h₅ : 2 * (j : ℕ) ≤ n := by omega
            have : (2 * (j : ℕ) : ℝ) ≤ n := by exact_mod_cast h₅
            linarith
          nlinarith
        · have h₂ := hs _ _ h
          have h₃ : (n : ℝ) - 2 * j ≤ 0 := by
            have h₄ : n - j ≤ (j : ℕ) := hr ▸ Fin.le_def.1 h
            have h₅ : n ≤ 2 * (j : ℕ) := by omega
            have : (n : ℝ) ≤ 2 * (j : ℕ) := by exact_mod_cast h₅
            linarith
          nlinarith
  have h₃ := Finset.sum_le_sum fun j (_ : j ∈ Finset.univ) => h₂ j
  simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_sub] at h₃
  have h₄ : ∑ j : Fin (n + 1), -((n : ℝ) - 2 * j) * s j.rev =
      -∑ j : Fin (n + 1), ((n : ℝ) - 2 * j) * s j.rev := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun j _ => neg_mul _ _
  rw [h₄] at h₁
  rw [Finset.sum_sub_distrib] at h₃
  push_cast at h₃
  have h₅ : 0 ≤ ((n : ℝ) + 1) * (n * c) := by positivity
  linarith

variable {W : Type*} [Fintype W]

/-- The torus coordinates of a Siegel set, at places indexed by `W`: all the quotients of an earlier
coordinate by a later one, at any two places, are at most `ρ`, and the product of all the
coordinates with the weights `e` is between `ρ⁻¹` and `ρ`. -/
def region (e : W → ℕ) (n : ℕ) (ρ : ℝ) : Set (W → Fin (n + 1) → ℝ) :=
  {r | (∀ w j, 0 < r w j) ∧ (∀ w w' i j, i ≤ j → r w i ≤ ρ * r w' j) ∧
    ∏ w, (∏ j, r w j) ^ e w ∈ Icc ρ⁻¹ ρ}

theorem measurableSet_region {e : W → ℕ} {n : ℕ} {ρ : ℝ} : MeasurableSet (region e n ρ) := by
  have h (w : W) (j : Fin (n + 1)) : Measurable fun r : W → Fin (n + 1) → ℝ => r w j :=
    (measurable_pi_apply j).comp (measurable_pi_apply w)
  refine MeasurableSet.inter ?_ (MeasurableSet.inter ?_ ?_)
  · change MeasurableSet {r : W → Fin (n + 1) → ℝ | ∀ w j, 0 < r w j}
    simp only [setOf_forall]
    exact .iInter fun w => .iInter fun j => measurableSet_lt measurable_const (h w j)
  · change MeasurableSet {r : W → Fin (n + 1) → ℝ | ∀ w w' i j, i ≤ j → r w i ≤ ρ * r w' j}
    simp only [setOf_forall]
    exact .iInter fun w => .iInter fun w' => .iInter fun i => .iInter fun j => .iInter fun _ =>
      measurableSet_le (h w i) ((h w' j).const_mul ρ)
  · exact measurableSet_Icc.preimage (Finset.measurable_prod _ fun w _ =>
      (Finset.measurable_prod _ fun j _ => h w j).pow_const _)

/-- The estimate in logarithmic coordinates. -/
theorem exists_log_le [Nonempty W] {e : W → ℕ} {n m : ℕ} (hm : m < n * ∑ w, e w)
    {c : ℝ} (hc : 0 ≤ c) (w₀ : W) : ∃ C : ℝ, ∀ s : W → Fin (n + 1) → ℝ,
      (∀ w w' i j, i ≤ j → s w i ≤ s w' j + c) → |∑ w, e w * ∑ j, s w j| ≤ c →
      m * (s w₀ (Fin.last n) - s w₀ 0) + ∑ w, ∑ j : Fin (n + 1), (e w * (2 * (n - j) + 1) : ℝ) * s w
          j ≤
        C - (Fintype.card (W × Fin (n + 1)) : ℝ)⁻¹ * ∑ w, ∑ j, |s w j| := by
  let E : ℝ := ∑ w, (e w : ℝ)
  have hE : 1 ≤ E := by
    have h₁ : ∑ w, e w ≠ 0 := by
      rintro h
      rw [h, mul_zero] at hm
      exact absurd hm (Nat.not_lt_zero m)
    simp only [E]
    exact_mod_cast Nat.one_le_iff_ne_zero.2 h₁
  let K : ℝ := (Fintype.card (W × Fin (n + 1)) : ℝ)
  have hK : 0 < K := Nat.cast_pos.2 Fintype.card_pos
  refine ⟨(n + 1) * c + E * (n * (2 * c) + (n + 1) * n * c) + n * E * c + 3 * c, fun s hs hsum =>
      ?_⟩
  let L := s w₀ (Fin.last n) - s w₀ 0
  have hL : -c ≤ L := by linarith [hs w₀ w₀ 0 (Fin.last n) (Fin.zero_le _)]
  -- every coordinate is bounded by `L`
  have hlo (w : W) (j : Fin (n + 1)) : s w₀ 0 - c ≤ s w j := by
    linarith [hs w₀ w 0 j (Fin.zero_le _)]
  have hhi (w : W) (j : Fin (n + 1)) : s w j ≤ s w₀ (Fin.last n) + c := hs w w₀ j _ (Fin.le_last _)
  have hN : (1 : ℝ) ≤ E * (n + 1) := by nlinarith [n.cast_nonneg (α := ℝ)]
  have hcard (x : ℝ) : ∑ w, (e w : ℝ) * ∑ _j : Fin (n + 1), x = E * (n + 1) * x := by
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [← Finset.sum_mul]
    push_cast
    ring
  have h₁ : E * (n + 1) * (s w₀ 0 - c) ≤ c := by
    rw [← hcard]
    refine (Finset.sum_le_sum fun w _ => mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun j _ =>
      hlo w j) (Nat.cast_nonneg _)).trans ((le_abs_self _).trans hsum)
  have h₂ : -c ≤ E * (n + 1) * (s w₀ (Fin.last n) + c) := by
    rw [← hcard]
    exact (neg_le_of_abs_le hsum).trans (Finset.sum_le_sum fun w _ => mul_le_mul_of_nonneg_left
      (Finset.sum_le_sum fun j _ => hhi w j) (Nat.cast_nonneg _))
  have h₁' : s w₀ 0 - c ≤ c := by
    by_contra h
    rw [not_le] at h
    nlinarith
  have h₂' : -c ≤ s w₀ (Fin.last n) + c := by
    by_contra h
    rw [not_le] at h
    nlinarith
  have habs (w : W) (j : Fin (n + 1)) : |s w j| ≤ L + 3 * c :=
    abs_le.2 ⟨by linarith [hlo w j], by linarith [hhi w j]⟩
  have h₃ : K⁻¹ * ∑ w, ∑ j, |s w j| ≤ L + 3 * c := by
    rw [inv_mul_le_iff₀ hK, ← Fintype.sum_prod_type']
    refine (Finset.sum_le_sum fun p _ => habs p.1 p.2).trans_eq ?_
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  -- the linear form
  have h₄ : ∑ w, ∑ j : Fin (n + 1), (e w * (2 * (n - j) + 1) : ℝ) * s w j =
      (n + 1) * ∑ w, e w * ∑ j, s w j + ∑ w, e w * ∑ j : Fin (n + 1), ((n : ℝ) - 2 * j) * s w
          j := by
    simp only [Finset.mul_sum]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  have h₅ : ∑ w, (e w : ℝ) * ∑ j : Fin (n + 1), ((n : ℝ) - 2 * j) * s w j ≤
      E * (-n * L + (n * (2 * c) + (n + 1) * n * c)) := by
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun w _ => mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
    refine (sum_sub_two_mul_le hc (hs w w)).trans ?_
    have h : s w 0 - s w (Fin.last n) ≤ -L + 2 * c := by
      linarith [hs w w₀ 0 0 le_rfl, hs w₀ w (Fin.last n) (Fin.last n) le_rfl]
    linarith [mul_le_mul_of_nonneg_left h (n.cast_nonneg (α := ℝ))]
  have h₆ : (n + 1 : ℝ) * ∑ w, e w * ∑ j, s w j ≤ (n + 1) * c :=
    mul_le_mul_of_nonneg_left ((le_abs_self _).trans hsum) (by positivity)
  have hm' : (m : ℝ) + 1 ≤ n * E := by
    simp only [E]
    exact_mod_cast hm
  have h₇ : (m : ℝ) * L - n * E * L ≤ -L + (n * E - m - 1) * c := by
    have h := mul_nonneg (sub_nonneg.2 hm') (neg_le_iff_add_nonneg.1 hL)
    linarith
  have h₈ : 0 ≤ (m : ℝ) * c := mul_nonneg m.cast_nonneg hc
  rw [h₄]
  change (m : ℝ) * L + _ ≤ _
  linarith

end MathlibExt.TorusIntegral
