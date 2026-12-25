import QOU.Core.HyperbolicVolume.HermAct
import Mathlib.Tactic.FieldSimp

set_option autoImplicit false

/-!
# Pairings of null and timelike Hermitian matrices

A future null vector `u` of `ℝ × ℂ × ℝ` is an ideal point of `H³` with a horoball, the set of unit
timelike vectors `y` with `2 ⟨u, y⟩ < 1`. This module has the polynomial facts used for horoballs: the
pairing is bilinear, symmetric, invariant under `SL₂(ℂ)`, and positive for a causal vector other than
zero and a timelike one.
-/

namespace QOU.HyperbolicVolume

theorem Bf_comm (X Y : ℝ × ℂ × ℝ) : Bf X Y = Bf Y X := by simp only [Bf]; ring

theorem Bf_self (X : ℝ × ℂ × ℝ) : Bf X X = Q X := by simp only [Bf, Q_eq]; ring

theorem Bf_lin (X Y Z : ℝ × ℂ × ℝ) (r s : ℝ) :
    Bf Z (r • X + s • Y) = r * Bf Z X + s * Bf Z Y := by
  simp only [Bf, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

theorem Bf_smul_right (X Z : ℝ × ℂ × ℝ) (r : ℝ) : Bf Z (r • X) = r * Bf Z X := by
  simpa using Bf_smul 1 r Z X

theorem Bf_smul_left (X Z : ℝ × ℂ × ℝ) (r : ℝ) : Bf (r • Z) X = r * Bf Z X := by
  simpa using Bf_smul r 1 Z X

theorem Bf_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) (X : ι → ℝ × ℂ × ℝ) (Z : ℝ × ℂ × ℝ) :
    Bf Z (∑ i ∈ s, f i • X i) = ∑ i ∈ s, f i * Bf Z (X i) := by
  induction s using Finset.cons_induction with
  | empty => simp [Bf]
  | cons a s ha ih =>
    rw [Finset.sum_cons, Finset.sum_cons, ← ih]
    simpa using Bf_lin (X a) (∑ i ∈ s, f i • X i) Z (f a) 1

/-- A causal vector other than zero pairs positively with a timelike one. -/
theorem Bf_pos {u y : ℝ × ℂ × ℝ} (hu : Causal u) (h0 : u ≠ 0) (hy : Causal y) (hQ : 0 < Q y) :
    0 < Bf u y := by
  obtain ⟨ha', hc'⟩ := pos_of_Q_pos hy hQ
  obtain ⟨hq, ha, hc⟩ := hu
  rw [Q_eq] at hq hQ
  have hne : 0 < u.1 ∨ 0 < u.2.2 := by
    by_contra hn
    rw [not_or, not_lt, not_lt] at hn
    have h1 : u.1 = 0 := le_antisymm hn.1 ha
    have h2 : u.2.2 = 0 := le_antisymm hn.2 hc
    rw [h1, h2] at hq
    have h3 : u.2.1.re = 0 := by nlinarith [sq_nonneg u.2.1.re, sq_nonneg u.2.1.im]
    have h4 : u.2.1.im = 0 := by nlinarith [sq_nonneg u.2.1.re, sq_nonneg u.2.1.im]
    exact h0 (Prod.ext h1 (Prod.ext (Complex.ext h3 h4) h2))
  set a := u.1; set c := u.2.2; set x := u.2.1.re; set z := u.2.1.im
  set a' := y.1; set c' := y.2.2; set x' := y.2.1.re; set z' := y.2.1.im
  show 0 < (a * c' + a' * c) / 2 - (x * x' + z * z')
  have hs : 0 < (a * c' + a' * c) / 2 := by
    rcases hne with h | h
    · have := mul_pos h hc'; have := mul_nonneg ha'.le hc; linarith
    · have := mul_pos ha' h; have := mul_nonneg ha hc'.le; linarith
  have h1 : (x * x' + z * z') ^ 2 ≤ (x ^ 2 + z ^ 2) * (x' ^ 2 + z' ^ 2) := by
    nlinarith [sq_nonneg (x * z' - z * x')]
  have h2 : (x ^ 2 + z ^ 2) * (x' ^ 2 + z' ^ 2) ≤ (a * c) * (x' ^ 2 + z' ^ 2) :=
    mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  have h3 : (x * x' + z * z') ^ 2 < ((a * c' + a' * c) / 2) ^ 2 := by
    rcases (mul_nonneg ha hc).lt_or_eq with h | h
    · have := mul_lt_mul_of_pos_left (show x' ^ 2 + z' ^ 2 < a' * c' by linarith) h
      nlinarith [sq_nonneg (a * c' - a' * c)]
    · rw [← h, zero_mul] at h2
      have := pow_pos hs 2
      linarith
  linarith [(abs_lt_of_sq_lt_sq' h3 hs.le).2]

/-- A vector with `Q ≥ 0` that pairs positively with a future timelike vector is future causal. -/
theorem causal_of_Bf_pos {w y : ℝ × ℂ × ℝ} (hw : 0 ≤ Q w) (hy : Causal y) (h : 0 < Bf w y) :
    Causal w := by
  have h1 : 0 ≤ w.1 * w.2.2 := by
    rw [Q] at hw; linarith [Complex.normSq_nonneg w.2.1]
  rcases mul_nonneg_iff.1 h1 with h2 | h2
  · exact ⟨hw, h2⟩
  · have hc : Causal ((-1 : ℝ) • w) := ⟨by rw [Q_smul]; simpa using hw, by simpa using h2.1,
      by simpa using h2.2⟩
    have := Bf_nonneg hc hy
    rw [Bf_smul_left] at this
    linarith

end QOU.HyperbolicVolume
