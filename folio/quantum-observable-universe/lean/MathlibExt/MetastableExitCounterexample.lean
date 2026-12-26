/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleChainPotential
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# A three-state chain that violates the published metastable exit time formula

Theorem 1.3 of [bovier-eckhoff-gayrard-klein2002] gives, for every metastable point `x`, the mean
time from `x` to the set `M(x)` of the metastable points of larger weight as
`T_{x, M(x)} / R_x` up to a factor that tends to one, and an eigenvalue of `1 - P` that is the
inverse of this mean time up to such a factor. Both fail for the chain below.

The states are `0`, `1`, `2` with weights `t : 10 t : 10`, and `t` tends to zero. From `1` the
chain moves to `2` with probability `t` and to `0` with probability `t³`; the way back from `0` has
probability `10 t³`. All three states are metastable, every valley is one point, and the hypotheses
of the theorem hold with errors of order `t` (`escape_le`, `generic`, `weight_le`, `valley`). The
published value for the mean time `E` from `1` to `2` is `1 / e`, where `e = t` is the probability
of reaching `2` before returning to `1`. But `e E = 11 / 10` for every `t`
(`ten_mul_escape_mul_meanTime`): the chain rarely visits `0`, but stays there long enough to add
one tenth. Every eigenvalue `λ` of `1 - P` has `10 λ E ≤ 11 t` or `10 λ E ≥ 11` (`eigenvalue_gap`),
so none is close to `1 / E`.

The state `0` is lighter than `1`, so it is not in `M(1)`, yet it is harder to leave. The formula
holds when no such state exists: see `mean_exit_time` in `MathlibExt/MetastableExitTime.lean`.

-- Ref: [bovier-eckhoff-gayrard-klein2002] A. Bovier, M. Eckhoff, V. Gayrard, M. Klein,
--      Metastability and low lying spectra in reversible Markov chains, Commun. Math. Phys. 228
--      (2002), 219–255,
--      Definitions 1.1 and 1.2, Theorem 1.3.
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleChain.Counterexample

open Finset

variable {R : Type*} [CommRing R]

/-- The transition probabilities. -/
def trans (t : R) : Fin 3 → Fin 3 → R :=
  ![![1 - 10 * t ^ 3, 10 * t ^ 3, 0], ![t ^ 3, 1 - t - t ^ 3, t], ![0, t ^ 2, 1 - t ^ 2]]

/-- The invariant weights. -/
def weight (t : R) : Fin 3 → R := ![t, 10 * t, 10]

variable {t : R}

theorem step_zero (f : Fin 3 → R) :
    step (trans t) f 0 = (1 - 10 * t ^ 3) * f 0 + 10 * t ^ 3 * f 1 := by
  simp [step, trans, Fin.sum_univ_three]

theorem step_one (f : Fin 3 → R) :
    step (trans t) f 1 = t ^ 3 * f 0 + (1 - t - t ^ 3) * f 1 + t * f 2 := by
  simp [step, trans, Fin.sum_univ_three]

theorem step_two (f : Fin 3 → R) :
    step (trans t) f 2 = t ^ 2 * f 1 + (1 - t ^ 2) * f 2 := by
  simp [step, trans, Fin.sum_univ_three]

variable [LinearOrder R] [IsStrictOrderedRing R]

section

variable (ht : 0 < t) (ht1 : 10 * t ≤ 1)
include ht ht1

theorem ten_mul_sq_le : 10 * t ^ 2 ≤ t := by nlinarith

omit ht in
theorem ten_mul_cube_le : 10 * t ^ 3 ≤ t ^ 2 := by nlinarith [sq_nonneg t]

/-- The chain is irreducible. -/
theorem isChain : IsChain (trans t) where
  nonneg x y := by
    have h2 := ten_mul_sq_le ht ht1
    have h3 := ten_mul_cube_le ht1
    have p2 := pow_pos ht 2
    have p3 := pow_pos ht 3
    fin_cases x <;> fin_cases y <;>
      simp [trans, -sq_le_one_iff_abs_le_one] <;> linarith
  sum_eq_one x := by
    fin_cases x <;> simp [trans, Fin.sum_univ_three]
  irreducible S hS hne := by
    have p2 := pow_pos ht 2
    have p3 := pow_pos ht 3
    by_contra hc
    push_neg at hc
    have h01 : (0 : Fin 3) ∈ S → (1 : Fin 3) ∈ S := fun h => by
      by_contra h'
      have := hc 0 h 1 h'
      simp [trans] at this; linarith
    have h10 : (1 : Fin 3) ∈ S → (0 : Fin 3) ∈ S := fun h => by
      by_contra h'
      have := hc 1 h 0 h'
      simp [trans] at this; linarith
    have h12 : (1 : Fin 3) ∈ S → (2 : Fin 3) ∈ S := fun h => by
      by_contra h'
      have := hc 1 h 2 h'
      simp [trans] at this; linarith
    have h21 : (2 : Fin 3) ∈ S → (1 : Fin 3) ∈ S := fun h => by
      by_contra h'
      have := hc 2 h 1 h'
      simp [trans] at this; linarith
    have h1 : (1 : Fin 3) ∈ S := by
      obtain ⟨x, hx⟩ := hS
      fin_cases x
      exacts [h01 hx, hx, h21 hx]
    refine hne (eq_univ_of_forall fun x => ?_)
    fin_cases x
    exacts [h10 h1, h1, h12 h1]

omit ht1 in
/-- The chain is reversible. -/
theorem isReversible : IsReversible (trans t) (weight t) where
  pos x := by fin_cases x <;> simp [weight] <;> linarith
  symm x y := by fin_cases x <;> fin_cases y <;> simp [weight, trans] <;> ring

/-- **Metastability** (Definition 1.1 (ii)): from each state another one is reached before returning
with probability at most `t`. As all states are metastable, part (i) is empty. -/
theorem escape_le {x y : Fin 3} (hxy : x ≠ y) {g : Fin 3 → R}
    (hg : IsPotential (trans t) {y} {x} g) : step (trans t) g x ≤ t := by
  have h1 := hg.le_one (isChain ht ht1) ⟨y, by simp⟩
  have h2 := ten_mul_sq_le ht ht1
  have h3 := ten_mul_cube_le ht1
  have p2 := pow_pos ht 2
  have p3 := pow_pos ht 3
  have hx := hg.zero x (mem_singleton_self x)
  have key : ∀ {a b : R}, 0 < a → b ≤ 1 → a * b ≤ a := fun ha hb => mul_le_of_le_one_right ha.le hb
  fin_cases x
  · simp only [Fin.zero_eta] at hx ⊢
    rw [step_zero, hx]
    linarith [key (a := 10 * t ^ 3) (by linarith) (h1 1)]
  · simp only [Fin.mk_one] at hx ⊢
    rw [step_one, hx]
    fin_cases y
    · have h0 := hg.harmonic 2 (by simp) (by simp)
      rw [step_two] at h0
      rw [hx] at h0
      have h4 : t ^ 2 * g 2 = 0 := by linear_combination h0
      have h5 : g 2 = 0 := (mul_eq_zero.1 h4).resolve_left p2.ne'
      rw [h5]
      linarith [key p3 (h1 0)]
    · exact absurd rfl hxy
    · have h0 := hg.harmonic 0 (by simp) (by simp)
      rw [step_zero] at h0
      rw [hx] at h0
      have h4 : 10 * t ^ 3 * g 0 = 0 := by linear_combination h0
      have h5 : g 0 = 0 := (mul_eq_zero.1 h4).resolve_left (by linarith)
      rw [h5]
      linarith [key ht (h1 2)]
  · simp only [Fin.reduceFinMk] at hx ⊢
    rw [step_two, hx]
    linarith [key p2 (h1 1)]

omit [LinearOrder R] [IsStrictOrderedRing R] ht ht1 in
theorem escape_zero_one {f : Fin 3 → R} (hf : IsPotential (trans t) {1} {0} f) :
    step (trans t) f 0 = 10 * t ^ 3 := by
  rw [step_zero, hf.zero 0 (by simp), hf.one 1 (by simp)]; ring

theorem escape_zero_two {f : Fin 3 → R} (hf : IsPotential (trans t) {2} {0} f) :
    step (trans t) f 0 ≤ 10 * t ^ 3 := by
  rw [step_zero, hf.zero 0 (by simp)]
  have h1 := hf.le_one (isChain ht ht1) ⟨2, by simp⟩ 1
  have p3 := pow_pos ht 3
  linarith [mul_le_of_le_one_right (by linarith : 0 ≤ 10 * t ^ 3) h1]

omit ht1 in
theorem escape_one_zero {f : Fin 3 → R} (hf : IsPotential (trans t) {0} {1} f) :
    step (trans t) f 1 = t ^ 3 := by
  have h2 := hf.harmonic 2 (by simp) (by simp)
  rw [step_two, hf.zero 1 (by simp)] at h2
  have h2' : f 2 = 0 := (mul_eq_zero.1 (by linear_combination h2 : t ^ 2 * f 2 = 0)).resolve_left
    (pow_pos ht 2).ne'
  rw [step_one, hf.zero 1 (by simp), hf.one 0 (by simp), h2']; ring

omit ht1 in
theorem escape_one_two {f : Fin 3 → R} (hf : IsPotential (trans t) {2} {1} f) :
    step (trans t) f 1 = t := by
  have h0 := hf.harmonic 0 (by simp) (by simp)
  rw [step_zero, hf.zero 1 (by simp)] at h0
  have h0' : 10 * f 0 = 0 := (mul_eq_zero.1
    (by linear_combination h0 : t ^ 3 * (10 * f 0) = 0)).resolve_left (pow_pos ht 3).ne'
  rw [step_one, hf.zero 1 (by simp), hf.one 2 (by simp), show f 0 = 0 by linarith]; ring

theorem escape_two_zero {f : Fin 3 → R} (hf : IsPotential (trans t) {0} {2} f) :
    step (trans t) f 2 ≤ t ^ 4 := by
  have h1 := hf.harmonic 1 (by simp) (by simp)
  rw [step_one, hf.one 0 (by simp), hf.zero 2 (by simp)] at h1
  have h1' : f 1 * (1 + t ^ 2) = t ^ 2 :=
    mul_left_cancel₀ ht.ne' (by linear_combination h1)
  have h0 := hf.nonneg (isChain ht ht1) ⟨0, by simp⟩ 1
  have h2 : f 1 ≤ t ^ 2 := by linarith [mul_nonneg h0 (pow_pos ht 2).le]
  rw [step_two, hf.zero 2 (by simp)]
  linarith [mul_le_mul_of_nonneg_left h2 (pow_pos ht 2).le, (by ring : t ^ 2 * t ^ 2 = t ^ 4)]

omit [LinearOrder R] [IsStrictOrderedRing R] ht ht1 in
theorem escape_two_one {f : Fin 3 → R} (hf : IsPotential (trans t) {1} {2} f) :
    step (trans t) f 2 = t ^ 2 := by
  rw [step_two, hf.zero 2 (by simp), hf.one 1 (by simp)]; ring

/-- **Genericity** (Definition 1.2 (i)): the probabilities with which two states reach the third one
before returning differ by a factor of at least `1 / (10 t)`. -/
theorem generic {x y z : Fin 3} (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) {f g : Fin 3 → R}
    (hf : IsPotential (trans t) {z} {x} f) (hg : IsPotential (trans t) {z} {y} g) :
    step (trans t) f x ≤ 10 * t * step (trans t) g y ∨
      step (trans t) g y ≤ 10 * t * step (trans t) f x := by
  have h3 := ten_mul_cube_le ht1
  have p2 := pow_pos ht 2
  have p4 := pow_pos ht 4
  have e3 : 10 * t * t ^ 2 = 10 * t ^ 3 := by ring
  have e4 : 10 * t * t ^ 3 = 10 * t ^ 4 := by ring
  have e2 : 10 * t * t = 10 * t ^ 2 := by ring
  -- the three pairs
  have c0 : ∀ {f g : Fin 3 → R}, IsPotential (trans t) {0} {2} f → IsPotential (trans t) {0} {1} g →
      step (trans t) f 2 ≤ 10 * t * step (trans t) g 1 := fun hf hg => by
    rw [escape_one_zero ht hg, e4]; linarith [escape_two_zero ht ht1 hf]
  have c1 : ∀ {f g : Fin 3 → R}, IsPotential (trans t) {1} {0} f → IsPotential (trans t) {1} {2} g →
      step (trans t) f 0 ≤ 10 * t * step (trans t) g 2 := fun hf hg => by
    rw [escape_two_one hg, e3, escape_zero_one hf]
  have c2 : ∀ {f g : Fin 3 → R}, IsPotential (trans t) {2} {0} f → IsPotential (trans t) {2} {1} g →
      step (trans t) f 0 ≤ 10 * t * step (trans t) g 1 := fun hf hg => by
    rw [escape_one_two ht hg, e2]; linarith [escape_zero_two ht ht1 hf]
  fin_cases z <;> fin_cases x <;> fin_cases y <;>
    first
    | exact absurd rfl hxy
    | exact absurd rfl hxz
    | exact absurd rfl hyz
    | exact Or.inl (c0 hf hg)
    | exact Or.inr (c0 hg hf)
    | exact Or.inl (c1 hf hg)
    | exact Or.inr (c1 hg hf)
    | exact Or.inl (c2 hf hg)
    | exact Or.inr (c2 hg hf)

omit ht1 in
/-- **Genericity** (Definition 1.2 (ii)): the state `2` carries almost all the weight. -/
theorem weight_le {x : Fin 3} (hx : x ≠ 2) : weight t x ≤ t * weight t 2 := by
  fin_cases x
  · simp [weight]; linarith
  · simp [weight]; linarith
  · exact absurd rfl hx

/-- **Every valley is one point**: the next state is most likely the present one. So the ratios
`R_x` of the theorem are all one. -/
theorem valley {x z : Fin 3} (hxz : x ≠ z) : trans t z x < trans t z z := by
  have h2 := ten_mul_sq_le ht ht1
  have h3 := ten_mul_cube_le ht1
  have p2 := pow_pos ht 2
  have p3 := pow_pos ht 3
  fin_cases x <;> fin_cases z <;>
    simp [trans, -sq_lt_one_iff_abs_lt_one] at hxz ⊢ <;> linarith

omit ht1 in
/-- **The published formula fails**: the mean time from `1` to `2` times the probability of reaching
`2` before returning to `1` is `11 / 10`, not close to one. -/
theorem ten_mul_escape_mul_meanTime {h w : Fin 3 → R} (hh : IsPotential (trans t) {1} {2} h)
    (hw : IsMeanTime (trans t) {2} w) : 10 * ((1 - step (trans t) h 1) * w 1) = 11 := by
  have p3 : (10 * t ^ 3 : R) ≠ 0 := by have := pow_pos ht 3; linarith
  have h1 := hh.one 1 (by simp)
  have h2 := hh.zero 2 (by simp)
  have h0 := hh.harmonic 0 (by simp) (by simp)
  rw [step_zero, h1] at h0
  have h0' : h 0 = 1 := by
    have : 10 * t ^ 3 * (h 0 - 1) = 0 := by linear_combination h0
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left p3)
  have w2 := hw.zero 2 (by simp)
  have w0 := hw.first_step 0 (by simp)
  have w1 := hw.first_step 1 (by simp)
  rw [step_zero] at w0
  rw [step_one, w2] at w1
  rw [step_one, h0', h1, h2]
  linear_combination w0 + 10 * w1

/-- **No eigenvalue is the inverse of the mean exit time**: an eigenvalue `ev` of `1 - P` satisfies
`10 ev E ≤ 11 t` or `10 ev E ≥ 11`, where `E` is the mean time from `1` to `2`. -/
theorem eigenvalue_gap {φ w : Fin 3 → R} {ev : R} (hφ : φ ≠ 0)
    (hev : ∀ x, φ x - step (trans t) φ x = ev * φ x) (hw : IsMeanTime (trans t) {2} w) :
    10 * (ev * w 1) ≤ 11 * t ∨ 11 ≤ 10 * (ev * w 1) := by
  have h3 := ten_mul_cube_le ht1
  have p2 := pow_pos ht 2
  have p3 := pow_pos ht 3
  have hE : 10 * (t * w 1) = 11 := by
    have w2 := hw.zero 2 (by simp)
    have w0 := hw.first_step 0 (by simp)
    have w1 := hw.first_step 1 (by simp)
    rw [step_zero] at w0
    rw [step_one, w2] at w1
    linear_combination w0 + 10 * w1
  have hw0 : 0 ≤ w 1 := hw.nonneg (isChain ht ht1) ⟨2, by simp⟩ 1
  rcases le_or_gt ev (t ^ 2) with h | h
  · left
    have := mul_le_mul_of_nonneg_right h hw0
    calc 10 * (ev * w 1) ≤ 10 * (t ^ 2 * w 1) := by linarith
      _ = 11 * t := by linear_combination t * hE
  rcases le_or_gt t ev with h' | h'
  · right
    have := mul_le_mul_of_nonneg_right h' hw0
    linarith
  exfalso
  have e0 := hev 0
  have e1 := hev 1
  have e2 := hev 2
  rw [step_zero] at e0
  rw [step_one] at e1
  rw [step_two] at e2
  have ha : 0 < ev - 10 * t ^ 3 := by linarith
  have hc : 0 < ev - t ^ 2 := by linarith
  have hb : 0 < t ^ 3 + t - ev := by linarith
  have hpos : 0 < (t ^ 3 + t - ev) * ((ev - 10 * t ^ 3) * (ev - t ^ 2)) +
      10 * t ^ 6 * (ev - t ^ 2) + t ^ 3 * (ev - 10 * t ^ 3) := by positivity
  have h1 : φ 1 = 0 := by
    refine (mul_eq_zero.1 (?_ : ((t ^ 3 + t - ev) * ((ev - 10 * t ^ 3) * (ev - t ^ 2)) +
      10 * t ^ 6 * (ev - t ^ 2) + t ^ 3 * (ev - 10 * t ^ 3)) * φ 1 = 0)).resolve_left hpos.ne'
    linear_combination (ev - 10 * t ^ 3) * (ev - t ^ 2) * e1 - t ^ 3 * (ev - t ^ 2) * e0 -
      t * (ev - 10 * t ^ 3) * e2
  have h0 : φ 0 = 0 := by
    refine (mul_eq_zero.1 (?_ : (ev - 10 * t ^ 3) * φ 0 = 0)).resolve_left ha.ne'
    rw [h1] at e0; linear_combination -e0
  have h2 : φ 2 = 0 := by
    refine (mul_eq_zero.1 (?_ : (ev - t ^ 2) * φ 2 = 0)).resolve_left hc.ne'
    rw [h1] at e2; linear_combination -e2
  exact hφ (funext fun x => by fin_cases x <;> assumption)

end

end MathlibExt.ReversibleChain.Counterexample
