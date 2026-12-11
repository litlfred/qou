import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.DwNstep

/-!
# Whitehead window Taylor bound (vdV Lemma 2a, signed form) — bean qou-vy77

Second-order Taylor control of `log(2 sin θ)` on `[π/6, 5π/6]`.

The earlier steps of this file are a chain of modules under `WhiteheadWindowTaylor/`, one
archimedean step each (issue #12834).

Archimedean step: T3 Dw_window
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem abs_sub_le_steps_of_le (f : ℕ → ℝ) (a : ℕ) (ε : ℝ) :
    ∀ d : ℕ, (∀ i, a ≤ i → i < a + d → |f (i + 1) - f i| ≤ ε) → |f (a + d) - f a| ≤ ε * d := by
  intro d
  induction d with
  | zero => intro _; simp
  | succ d ih =>
    intro hs
    have h1 := ih (fun i hi1 hi2 => hs i hi1 (by omega))
    have h2 := hs (a + d) (by omega) (by omega)
    have htri : |f (a + (d + 1)) - f a| ≤ |f (a + d + 1) - f (a + d)| + |f (a + d) - f a| := by
      rw [show a + (d + 1) = a + d + 1 by ring]
      exact abs_sub_le _ _ _
    push_cast
    linarith

/-- **Telescoping brick.** -/
theorem abs_sub_le_steps (f : ℕ → ℝ) (a b : ℕ) (ε : ℝ)
    (hs : ∀ i, min a b ≤ i → i < max a b → |f (i + 1) - f i| ≤ ε) :
    |f b - f a| ≤ ε * |(b : ℝ) - a| := by
  rcases le_total a b with hab | hab
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
    have := abs_sub_le_steps_of_le f a ε d
      (fun i h1 h2 => hs i (by rw [min_eq_left hab]; exact h1) (by rw [max_eq_right hab]; exact h2))
    push_cast
    rwa [show (a : ℝ) + d - a = d by ring, abs_of_nonneg (Nat.cast_nonneg (α := ℝ) d)]
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
    have := abs_sub_le_steps_of_le f b ε d
      (fun i h1 h2 => hs i (by rw [min_eq_right hab]; exact h1) (by rw [max_eq_left hab]; exact h2))
    rw [abs_sub_comm]
    push_cast
    rwa [show (b : ℝ) - (b + d) = -d by ring, abs_neg, abs_of_nonneg (Nat.cast_nonneg (α := ℝ) d)]

theorem abs_div_four_sub_le (N : ℕ) : |((N / 4 : ℕ) : ℝ) - N / 4| ≤ 1 := by
  have h1 : (N / 4) * 4 ≤ N := Nat.div_mul_le_self N 4
  have h2 : N < (N / 4 + 1) * 4 := by omega
  have h1' : ((N / 4 : ℕ) : ℝ) * 4 ≤ N := by exact_mod_cast h1
  have h2' : (N : ℝ) < (((N / 4 : ℕ) : ℝ) + 1) * 4 := by exact_mod_cast h2
  rw [abs_le]; constructor <;> linarith

theorem abs_div_two_sub_le (N : ℕ) : |((N / 2 : ℕ) : ℝ) - N / 2| ≤ 1 := by
  have h1 : (N / 2) * 2 ≤ N := Nat.div_mul_le_self N 2
  have h2 : N < (N / 2 + 1) * 2 := by omega
  have h1' : ((N / 2 : ℕ) : ℝ) * 2 ≤ N := by exact_mod_cast h1
  have h2' : (N : ℝ) < (((N / 2 : ℕ) : ℝ) + 1) * 2 := by exact_mod_cast h2
  rw [abs_le]; constructor <;> linarith

theorem stepErr_nonneg (N : ℕ) (ρ : ℝ) : 0 ≤ stepErr N ρ := by
  unfold stepErr; have := Real.pi_pos; positivity

/-- Points between `a` and `b` stay within `max(|a−c|,|b−c|)` of a centre `c`. -/
theorem abs_between_le {a b i : ℕ} {c M : ℝ} (ha : |(a : ℝ) - c| ≤ M) (hb : |(b : ℝ) - c| ≤ M)
    (h1 : min a b ≤ i) (h2 : i ≤ max a b) : |(i : ℝ) - c| ≤ M := by
  have h1' : ((min a b : ℕ) : ℝ) ≤ i := by exact_mod_cast h1
  have h2' : (i : ℝ) ≤ ((max a b : ℕ) : ℝ) := by exact_mod_cast h2
  push_cast at h1' h2'
  obtain ⟨ha1, ha2⟩ := abs_le.mp ha
  obtain ⟨hb1, hb2⟩ := abs_le.mp hb
  rw [abs_le]
  constructor
  · rcases le_total (a : ℝ) b with h | h
    · rw [min_eq_left h] at h1'; linarith
    · rw [min_eq_right h] at h1'; linarith
  · rcases le_total (a : ℝ) b with h | h
    · rw [max_eq_right h] at h2'; linarith
    · rw [max_eq_left h] at h2'; linarith

/-- **Window brick (vdV Lemma 2a, signed, quantitative).**  On the window
`|n − N/2| ≤ R`, `|k − N/4| ≤ R` with `24(R+2) ≤ N`,
`|D(n,k) − D(⌊N/2⌋,⌊N/4⌋)| ≤ (2R+2)·(2π/N + 40π²(R+2)²/N²)`. -/
theorem Dw_window {N n k : ℕ} {R : ℝ} (hN : 0 < N) (hR : 0 ≤ R) (hRN : 24 * (R + 2) ≤ N)
    (hx : |(n : ℝ) - N / 2| ≤ R) (hy : |(k : ℝ) - N / 4| ≤ R) :
    |Dw N n k - Dw N (N / 2) (N / 4)| ≤ stepErr N (R + 2) * (2 * R + 2) := by
  have hε := stepErr_nonneg N (R + 2)
  have hk0 := abs_div_four_sub_le N
  have hn0 := abs_div_two_sub_le N
  -- k-leg at row n
  have hK : |Dw N n k - Dw N n (N / 4)| ≤ stepErr N (R + 2) * |(k : ℝ) - ((N / 4 : ℕ) : ℝ)| := by
    refine abs_sub_le_steps (fun i => Dw N n i) (N / 4) k _ (fun i h1 h2 => ?_)
    refine Dw_kstep hN hRN (by linarith) ?_
    exact abs_between_le (by linarith) (by linarith) h1 h2.le
  -- n-leg at column ⌊N/4⌋
  have hNl : |Dw N n (N / 4) - Dw N (N / 2) (N / 4)|
      ≤ stepErr N (R + 2) * |(n : ℝ) - ((N / 2 : ℕ) : ℝ)| := by
    refine abs_sub_le_steps (fun i => Dw N i (N / 4)) (N / 2) n _ (fun i h1 h2 => ?_)
    refine Dw_nstep hN hRN ?_ (by linarith)
    exact abs_between_le (by linarith) (by linarith) h1 h2.le
  have hdk : |(k : ℝ) - ((N / 4 : ℕ) : ℝ)| ≤ R + 1 := by
    calc |(k : ℝ) - ((N / 4 : ℕ) : ℝ)| = |((k : ℝ) - N / 4) - (((N / 4 : ℕ) : ℝ) - N / 4)| := by
          congr 1; ring
      _ ≤ |(k : ℝ) - N / 4| + |((N / 4 : ℕ) : ℝ) - N / 4| := abs_sub _ _
      _ ≤ R + 1 := by linarith
  have hdn : |(n : ℝ) - ((N / 2 : ℕ) : ℝ)| ≤ R + 1 := by
    calc |(n : ℝ) - ((N / 2 : ℕ) : ℝ)| = |((n : ℝ) - N / 2) - (((N / 2 : ℕ) : ℝ) - N / 2)| := by
          congr 1; ring
      _ ≤ |(n : ℝ) - N / 2| + |((N / 2 : ℕ) : ℝ) - N / 2| := abs_sub _ _
      _ ≤ R + 1 := by linarith
  have h1 := mul_le_mul_of_nonneg_left hdk hε
  have h2 := mul_le_mul_of_nonneg_left hdn hε
  calc |Dw N n k - Dw N (N / 2) (N / 4)|
      ≤ |Dw N n k - Dw N n (N / 4)| + |Dw N n (N / 4) - Dw N (N / 2) (N / 4)| := abs_sub_le _ _ _
    _ ≤ stepErr N (R + 2) * (R + 1) + stepErr N (R + 2) * (R + 1) := by linarith
    _ = stepErr N (R + 2) * (2 * R + 2) := by ring

end QOU.Knot.WhiteheadInner
