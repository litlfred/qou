import Mathlib.Tactic
import Mathlib.Data.Int.Interval
import Mathlib.Analysis.Convex.Slope

/-!
# Steps between the letters of strands of any degrees

A strand of degree `a` has the letters with weights `a - 1, a - 3, …, -(a - 1)`. A line has degree 1.
For a family of strands with largest degree `t`, the steps between two letters lie between
`-2(t - 1)` and `2(t - 1)`. Every whole number there is a step exactly when `t = 1` or a strand of
degree `t - 1` is in the family, and then there are `4t - 3` steps.

The second part is the sum over linked loops of odd colours only.
-/

namespace QOU.Electromagnetism.StepsBetweenLetters

/-- `x` is the weight of a letter of a strand of degree `a`. -/
def Letter (a : ℕ) (x : ℤ) : Prop := ∃ i : ℕ, i < a ∧ x = a - 1 - 2 * i

/-- `d` is a step between two letters of strands with degrees in `D`. -/
def Step (D : Set ℕ) (d : ℤ) : Prop :=
  ∃ a ∈ D, ∃ b ∈ D, ∃ x y : ℤ, Letter a x ∧ Letter b y ∧ d = x - y

variable {D : Set ℕ} {t : ℕ}

theorem step_neg {d : ℤ} (h : Step D d) : Step D (-d) := by
  obtain ⟨a, ha, b, hb, x, y, hx, hy, rfl⟩ := h
  exact ⟨b, hb, a, ha, y, x, hy, hx, by ring⟩

/-- No step is longer than `2(t - 1)`. -/
theorem step_bound (hmax : ∀ a ∈ D, a ≤ t) {d : ℤ} (h : Step D d) :
    -(2 * ((t : ℤ) - 1)) ≤ d ∧ d ≤ 2 * ((t : ℤ) - 1) := by
  obtain ⟨a, ha, b, hb, x, y, ⟨i, hi, rfl⟩, ⟨j, hj, rfl⟩, rfl⟩ := h
  have := hmax a ha
  have := hmax b hb
  constructor <;> omega

/-- With strands of degrees `t` and `t - 1` every step from 0 to `2(t - 1)` occurs. -/
theorem step_of_nonneg (ht : t ∈ D) (h : t = 1 ∨ t - 1 ∈ D) (ht1 : 1 ≤ t) {d : ℤ}
    (h0 : 0 ≤ d) (hd : d ≤ 2 * ((t : ℤ) - 1)) : Step D d := by
  obtain ⟨e, he⟩ := Int.eq_ofNat_of_zero_le h0
  rcases Nat.even_or_odd' e with ⟨k, hk | hk⟩
  · exact ⟨t, ht, t, ht, (t : ℤ) - 1, (t : ℤ) - 1 - 2 * k, ⟨0, by omega, by simp⟩,
      ⟨k, by omega, rfl⟩, by omega⟩
  · rcases h with h | h
    · omega
    · exact ⟨t, ht, t - 1, h, (t : ℤ) - 1, ((t - 1 : ℕ) : ℤ) - 1 - 2 * k, ⟨0, by omega, by simp⟩,
        ⟨k, by omega, rfl⟩, by omega⟩

/-- **No gap.** Every whole number up to the largest step is a step exactly when `t = 1` or a strand
of degree `t - 1` is there. -/
theorem no_gap_iff (ht : t ∈ D) (hmax : ∀ a ∈ D, a ≤ t) (ht1 : 1 ≤ t) :
    (∀ d : ℤ, -(2 * ((t : ℤ) - 1)) ≤ d → d ≤ 2 * ((t : ℤ) - 1) → Step D d) ↔
      t = 1 ∨ t - 1 ∈ D := by
  constructor
  · intro h
    by_contra hc
    push Not at hc
    obtain ⟨h1, h2⟩ := hc
    obtain ⟨a, ha, b, hb, x, y, ⟨i, hi, rfl⟩, ⟨j, hj, rfl⟩, he⟩ :=
      h (2 * (t : ℤ) - 3) (by omega) (by omega)
    have hat := hmax a ha
    have hbt := hmax b hb
    have : a = t - 1 ∨ b = t - 1 := by omega
    rcases this with rfl | rfl
    · exact h2 ha
    · exact h2 hb
  · intro h d hl hu
    rcases le_total 0 d with h0 | h0
    · exact step_of_nonneg ht h ht1 h0 hu
    · have := step_neg (step_of_nonneg ht h ht1 (d := -d) (by omega) (by omega))
      simpa using this

/-- **The number of steps** is then `4t - 3`. -/
theorem steps_count (ht : t ∈ D) (hmax : ∀ a ∈ D, a ≤ t) (ht1 : 1 ≤ t) (h : t = 1 ∨ t - 1 ∈ D) :
    ∃ F : Finset ℤ, (∀ d, d ∈ F ↔ Step D d) ∧ F.card = 4 * t - 3 := by
  refine ⟨Finset.Icc (-(2 * ((t : ℤ) - 1))) (2 * ((t : ℤ) - 1)), fun d => ?_, ?_⟩
  · rw [Finset.mem_Icc]
    exact ⟨fun hd => (no_gap_iff ht hmax ht1).2 h d hd.1 hd.2, step_bound hmax⟩
  · rw [Int.card_Icc]; omega

/-- Example: lines and strands of degrees 2 and 3 have nine steps. -/
theorem nine_steps : ∃ F : Finset ℤ, (∀ d, d ∈ F ↔ Step {1, 2, 3} d) ∧ F.card = 9 := by
  have h := steps_count (D := {1, 2, 3}) (t := 3) (by simp)
    (by intro a ha; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha; omega)
    (by norm_num) (Or.inr (by simp))
  simpa using h

/-! ### The cheapest ladder

A ladder goes from the lowest to the highest letter through letters that are present, and a step `d`
costs `f d`. Only strict convexity of `f` and `f 0 = 0` are used. -/

/-- A strictly convex cost lies above its chord through 0 and 1, outside of 0 and 1. -/
theorem chord_lt {f : ℝ → ℝ} (hf : StrictConvexOn ℝ Set.univ f) (h0 : f 0 = 0) {d : ℤ}
    (hd0 : d ≠ 0) (hd1 : d ≠ 1) : (d : ℝ) * f 1 < f d := by
  rcases lt_or_gt_of_ne hd0 with h | h
  · have hd : (d : ℝ) < 0 := by exact_mod_cast h
    have := hf.slope_strict_mono_adjacent (Set.mem_univ (d : ℝ)) (Set.mem_univ 1) hd one_pos
    rw [h0, div_lt_div_iff₀ (by linarith) (by norm_num)] at this
    linarith
  · have hd : (1 : ℝ) < d := by exact_mod_cast (by omega : 1 < d)
    have := hf.slope_strict_mono_adjacent (Set.mem_univ 0) (Set.mem_univ (d : ℝ)) one_pos hd
    rw [h0, div_lt_div_iff₀ (by norm_num) (by linarith)] at this
    linarith

theorem chord_le {f : ℝ → ℝ} (hf : StrictConvexOn ℝ Set.univ f) (h0 : f 0 = 0) (d : ℤ) :
    (d : ℝ) * f 1 ≤ f d := by
  by_cases h : d = 0
  · simp [h, h0]
  by_cases h' : d = 1
  · simp [h']
  exact (chord_lt hf h0 h h').le

/-- The cost of the first `n` steps of `p`. -/
def cost (f : ℝ → ℝ) (p : ℕ → ℤ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, f ((p (i + 1) - p i : ℤ) : ℝ)

/-- **Lower bound.** No path is cheaper than its height times the cost of a unit step. -/
theorem cost_ge {f : ℝ → ℝ} (hf : StrictConvexOn ℝ Set.univ f) (h0 : f 0 = 0) (p : ℕ → ℤ)
    (n : ℕ) : ((p n - p 0 : ℤ) : ℝ) * f 1 ≤ cost f p n := by
  have h : ((p n - p 0 : ℤ) : ℝ) * f 1 =
      ∑ i ∈ Finset.range n, ((p (i + 1) - p i : ℤ) : ℝ) * f 1 := by
    rw [← Finset.sum_mul, ← Finset.sum_range_sub p n]; push_cast; rfl
  rw [h]
  exact Finset.sum_le_sum fun i _ => chord_le hf h0 _

/-- A path that reaches the bound has only steps 0 and 1. -/
theorem unit_steps {f : ℝ → ℝ} (hf : StrictConvexOn ℝ Set.univ f) (h0 : f 0 = 0) (p : ℕ → ℤ)
    (n : ℕ) (h : cost f p n = ((p n - p 0 : ℤ) : ℝ) * f 1) :
    ∀ i < n, p (i + 1) = p i ∨ p (i + 1) = p i + 1 := by
  have h' : ((p n - p 0 : ℤ) : ℝ) * f 1 =
      ∑ i ∈ Finset.range n, ((p (i + 1) - p i : ℤ) : ℝ) * f 1 := by
    rw [← Finset.sum_mul, ← Finset.sum_range_sub p n]; push_cast; rfl
  rw [h', cost, eq_comm, Finset.sum_eq_sum_iff_of_le fun i _ => chord_le hf h0 _] at h
  intro i hi
  by_contra hc
  push Not at hc
  have := chord_lt hf h0 (d := p (i + 1) - p i) (by omega) (by omega)
  exact this.ne (h i (Finset.mem_range.2 hi))

/-- A path with steps 0 and 1 passes every height in between. -/
theorem passes (p : ℕ → ℤ) (n : ℕ) (h : ∀ i < n, p (i + 1) = p i ∨ p (i + 1) = p i + 1)
    {x : ℤ} (hx : p 0 ≤ x) (hx' : x ≤ p n) : ∃ i ≤ n, p i = x := by
  induction n with
  | zero => exact ⟨0, le_rfl, le_antisymm hx hx'⟩
  | succ n ih =>
    by_cases hc : x ≤ p n
    · obtain ⟨i, hi, he⟩ := ih (fun i hi => h i (by omega)) hc
      exact ⟨i, by omega, he⟩
    · rcases h n (by omega) with h1 | h1 <;> exact ⟨n + 1, le_rfl, by omega⟩

/-- **The cheapest ladder.** The cost `2(t - 1) f 1` is reached through the letters that are present
exactly when `t = 1` or a strand of degree `t - 1` is there. -/
theorem least_cost_iff {f : ℝ → ℝ} (hf : StrictConvexOn ℝ Set.univ f) (h0 : f 0 = 0)
    (ht : t ∈ D) (hmax : ∀ a ∈ D, a ≤ t) (ht1 : 1 ≤ t) :
    (∃ (p : ℕ → ℤ) (n : ℕ), p 0 = -((t : ℤ) - 1) ∧ p n = (t : ℤ) - 1 ∧
      (∀ i ≤ n, ∃ a ∈ D, Letter a (p i)) ∧
      cost f p n = ((2 * ((t : ℤ) - 1) : ℤ) : ℝ) * f 1) ↔ t = 1 ∨ t - 1 ∈ D := by
  constructor
  · rintro ⟨p, n, hp0, hpn, hl, hc⟩
    by_cases h1 : t = 1
    · exact Or.inl h1
    right
    have hs := unit_steps hf h0 p n (by rw [hc, hp0, hpn]; congr 2; ring)
    obtain ⟨i, hi, he⟩ := passes p n hs (x := (t : ℤ) - 2) (by omega) (by omega)
    obtain ⟨a, ha, j, hj, hx⟩ := hl i hi
    have := hmax a ha
    have : a = t - 1 := by omega
    exact this ▸ ha
  · intro h
    refine ⟨fun i => -((t : ℤ) - 1) + i, 2 * (t - 1), by simp, by dsimp only; omega, ?_, ?_⟩
    · intro i hi
      rcases Nat.even_or_odd' i with ⟨k, hk | hk⟩
      · exact ⟨t, ht, t - 1 - k, by omega, by dsimp only; omega⟩
      · rcases h with h | h
        · omega
        · exact ⟨t - 1, h, t - 2 - k, by omega, by dsimp only; omega⟩
    · have hstep : ∀ i : ℕ, (-((t : ℤ) - 1) + ((i + 1 : ℕ) : ℤ)) - (-((t : ℤ) - 1) + (i : ℤ)) = 1 := by
        intro i; push_cast; ring
      simp only [cost, hstep, Finset.sum_const, Finset.card_range, nsmul_eq_mul, Int.cast_one]
      congr 1
      rw [Nat.cast_mul, Nat.cast_sub ht1]; push_cast; ring

/-- **Linked loops of odd colours only.** With `p = q²` and the bracket `{n} = q^n - q^(-n)`:
the sum of `{2(2j+1)}` over `j < m`, times `{2}`, is `{2m}²`. So the sum of `[2k]` over the odd
colours `k ≤ 2m - 1` is `[2m]² / [2]`, and not `[2m-1][2m]`. -/
theorem odd_colours_sum {R : Type*} [CommRing R] (p pi : R) (h : p * pi = 1) (m : ℕ) :
    (∑ j ∈ Finset.range m, (p ^ (2 * j + 1) - pi ^ (2 * j + 1))) * (p - pi) =
      (p ^ m - pi ^ m) ^ 2 := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hm : p ^ m * pi ^ m = 1 := by rw [← mul_pow, h, one_pow]
    rw [Finset.sum_range_succ, add_mul, ih]
    simp only [pow_succ, pow_mul']
    linear_combination (-(p ^ m * p ^ m) - pi ^ m * pi ^ m + 2 * (p ^ m * pi ^ m)) * h

end QOU.Electromagnetism.StepsBetweenLetters
