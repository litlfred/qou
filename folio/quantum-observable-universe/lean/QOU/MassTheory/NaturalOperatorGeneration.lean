/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# What an operator that commutes with braids sees of the lepton generation

An energy operator `H` reads a braid word `β` through a number such as `Tr (H β)`. This is linear in
`β`. If `H` commutes with every braid it also satisfies `φ (x y) = φ (y x)`. This file finds
everything such a functional `φ` can say about the three charged lepton words
`σ₀σ₁σ₀`, `σ₀⁴σ₁⁻¹`, `σ₀⁶σ₁⁻¹`. Nothing else about `H` is used, and no measured value.

`p` is the inverse of `q`. The strands act through cup-caps `e`, `f` with `e² = (q + p) e`,
`e f e = e`, and `σ₀ = q - e`, `σ₁ = q - f`, `σ₁⁻¹ = p - f`.

* `twist_step`: for every linear functional, two more twists on the same strands obey
  `M (g+2) = (q² + p²) M (g+1) - M g`, whatever the rest `y` of the word is.
* `muon_eq`, `tau_eq`: for a linear class function the muon and the tau differ from the electron
  only through the one number `φ (e f)`.
* `one_relation`: so the three values satisfy one linear relation in which `φ` does not occur.
* `normalised_relation`: the same for expectation values `φ β / ψ β`, cleared of denominators.
* `ratio_gt_half`: with the Markov trace as `ψ`, the muon-electron difference is more than half of
  the tau-electron difference, for every `q > 0` and every such operator.
* `ladder_value`: the closed form for `σ₀^(2g) σ₁⁻¹`; `axis_leading`, `axis_leading_at_one`: for the
  closed strand around the word, every generation has the same leading term at `q = 1`.
* `strand_changes`, `stable_is_constant`: the value changes when a strand is added, and only a
  constant operator does not change.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NaturalOperatorGeneration

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- A number (or an element) read off linearly from the elements of an algebra: additive, and
  scalars
of the vacuum ring come out. -/
structure LinearReading (S : Type*) {A C : Type*} [CommRing S] [Ring A] [Algebra S A] [Ring C]
    [Algebra S C] (φ : A → C) : Prop where
  add : ∀ x y, φ (x + y) = φ x + φ y
  smul : ∀ (c : S) x, φ (c • x) = c • φ x

theorem LinearReading.sub {S A C : Type*} [CommRing S] [Ring A] [Algebra S A] [Ring C] [Algebra S C]
    {φ : A → C} (h : LinearReading S φ) (x y : A) : φ (x - y) = φ x - φ y := by
  rw [eq_sub_iff_add_eq, ← h.add, sub_add_cancel]

/-- A crossing `q - e`. -/
def pos (q : R) (e : A) : A := algebraMap R A q - e

theorem sq_pos {q p : R} {e : A} (he : e * e = (q + p) • e) :
    pos q e ^ 2 = algebraMap R A (q ^ 2) + (p - q) • e := by
  rw [pow_two, pos, sub_mul, mul_sub, mul_sub, he, ← Algebra.commutes q e, ← map_mul,
    ← Algebra.smul_def, pow_two, Algebra.algebraMap_eq_smul_one]
  module

/-- The full twist satisfies `t² = (q² + p²) t - 1`. -/
theorem twist_quadratic {q p : R} (hq : q * p = 1) {e : A} (he : e * e = (q + p) • e) :
    pos q e ^ 4 = (q ^ 2 + p ^ 2) • pos q e ^ 2 - 1 := by
  rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, sq_pos he, pow_two, add_mul, mul_add, mul_add,
    ← Algebra.commutes (q ^ 2) ((p - q) • e), ← Algebra.smul_def, ← Algebra.smul_def,
    smul_mul_smul_comm, he, Algebra.algebraMap_eq_smul_one, ← sub_eq_zero]
  have h1 : q ^ 2 * q ^ 2 - (q ^ 2 + p ^ 2) * q ^ 2 + 1 = 0 := by
    linear_combination (-(q * p) - 1) * hq
  have h2 : 2 * (q ^ 2 * (p - q)) + (p - q) * (p - q) * (q + p) - (q ^ 2 + p ^ 2) * (p - q) = 0 :=
    by
    ring
  have key : (q ^ 2 * q ^ 2 - (q ^ 2 + p ^ 2) * q ^ 2 + 1) • (1 : A) +
      (2 * (q ^ 2 * (p - q)) + (p - q) * (p - q) * (q + p) - (q ^ 2 + p ^ 2) * (p - q)) • e = 0 :=
        by
    rw [h1, h2, zero_smul, zero_smul, add_zero]
  rw [← key]
  module

/-- **Every linear reading of a twist ladder obeys one recurrence**, for any rest `y` of the word.
  -/
theorem twist_step {q p : R} (hq : q * p = 1) {e : A} (he : e * e = (q + p) • e)
    {φ : A → R} (hφ : LinearReading R φ) (y : A) (g : ℕ) :
    φ (pos q e ^ (2 * (g + 2)) * y) =
      (q ^ 2 + p ^ 2) * φ (pos q e ^ (2 * (g + 1)) * y) - φ (pos q e ^ (2 * g) * y) := by
  have h : pos q e ^ (2 * (g + 2)) * y =
      (q ^ 2 + p ^ 2) • (pos q e ^ (2 * (g + 1)) * y) - pos q e ^ (2 * g) * y := by
    rw [show 2 * (g + 2) = 2 * g + 4 by ring, show 2 * (g + 1) = 2 * g + 2 by ring, pow_add,
      twist_quadratic hq he, pow_add, mul_sub, mul_one, sub_mul, mul_smul_comm, smul_mul_assoc]
  rw [h, hφ.sub, hφ.smul, smul_eq_mul]

/-- Strands `0, 1, 2` acting through cup-caps, and a linear class function. -/
structure Reading (q p : R) (e f : A) (φ : A → R) : Prop where
  lin : LinearReading R φ
  inv : q * p = 1
  ee : e * e = (q + p) • e
  ff : f * f = (q + p) • f
  efe : e * f * e = e
  fef : f * e * f = f
  cyc : ∀ x y, φ (x * y) = φ (y * x)

section
variable {q p : R} {e f : A} {φ ψ : A → R}

theorem Reading.val_e (H : Reading q p e f φ) : φ e = (q + p) * φ (e * f) := by
  conv_lhs => rw [← H.efe, H.cyc, ← mul_assoc, H.ee, smul_mul_assoc, H.lin.smul, smul_eq_mul]

theorem Reading.val_f (H : Reading q p e f φ) : φ f = (q + p) * φ (e * f) := by
  conv_lhs => rw [← H.fef, H.cyc, ← mul_assoc, H.ff, smul_mul_assoc, H.lin.smul, smul_eq_mul, H.cyc]

/-- The electron word `σ₀σ₁σ₀`. -/
def electron (q : R) (e f : A) : A := pos q e * pos q f * pos q e
/-- The muon word `σ₀⁴σ₁⁻¹`. -/
def muon (q p : R) (e f : A) : A := pos q e ^ 4 * pos p f
/-- The tau word `σ₀⁶σ₁⁻¹`. -/
def tau (q p : R) (e f : A) : A := pos q e ^ 6 * pos p f

theorem inverse_crossing (H : Reading q p e f φ) : pos q f * pos p f = 1 := by
  rw [pos, pos, sub_mul, mul_sub, mul_sub, H.ff, ← Algebra.commutes p f, ← map_mul, H.inv, map_one,
    ← Algebra.smul_def, ← Algebra.smul_def]
  module

private theorem word_val (H : Reading q p e f φ) (a b c : R) :
    φ ((algebraMap R A a + b • e) * pos c f) =
      a * c * φ 1 + (b * c * (q + p) - a * (q + p) - b) * φ (e * f) := by
  have : (algebraMap R A a + b • e) * pos c f =
      (a * c) • (1 : A) + (b * c) • e - a • f - b • (e * f) := by
    rw [pos, mul_sub, add_mul, add_mul, ← map_mul, Algebra.algebraMap_eq_smul_one,
      ← Algebra.smul_def, ← Algebra.commutes c (b • e), ← Algebra.smul_def, smul_mul_assoc]
    module
  rw [this]
  simp only [H.lin.sub, H.lin.add, H.lin.smul, smul_eq_mul, H.val_e, H.val_f]
  ring

theorem ladder_zero (H : Reading q p e f φ) :
    φ (pos q e ^ (2 * 0) * pos p f) = p * φ 1 - (q + p) * φ (e * f) := by
  have := word_val H 1 0 p
  rw [map_one, zero_smul, add_zero] at this
  rw [Nat.mul_zero, pow_zero, this]; ring

theorem ladder_one (H : Reading q p e f φ) :
    φ (pos q e ^ (2 * (0 + 1)) * pos p f) =
      q ^ 2 * p * φ 1 + ((p - q) * p * (q + p) - q ^ 2 * (q + p) - (p - q)) * φ (e * f) := by
  rw [show 2 * (0 + 1) = 2 from rfl, sq_pos H.ee, word_val H]

theorem electron_eq (H : Reading q p e f φ) :
    φ (electron q e f) = q ^ 3 * (φ 1 - 2 * φ (e * f)) := by
  rw [electron, H.cyc, ← mul_assoc, ← pow_two, sq_pos H.ee, word_val H]
  linear_combination (φ (e * f) * (p - q)) * H.inv

/-- **The muon differs from the electron only through `φ (e f)`.** -/
theorem muon_eq (H : Reading q p e f φ) :
    φ (muon q p e f) = φ (electron q e f) - (q - p) * (q ^ 4 + 1 + p ^ 4) * φ (e * f) := by
  have h2 := twist_step H.inv H.ee H.lin (pos p f) 0
  rw [ladder_one H, ladder_zero H] at h2
  rw [muon, show 4 = 2 * (0 + 2) from rfl, h2, electron_eq H]
  linear_combination (φ 1*p^2*q + φ 1*p + φ 1*q^3 + φ (e * f)*p^3 - φ (e * f)*p^2*q - φ (e *
    f)*p*q^2 - 3*φ (e * f)*q^3 - 2*φ (e * f)*q) * H.inv

/-- **So does the tau, next to `q²` times the electron.** -/
theorem tau_eq (H : Reading q p e f φ) :
    φ (tau q p e f) =
      q ^ 2 * φ (electron q e f) - (q - p) * (q ^ 6 + q ^ 2 + p ^ 2 + p ^ 6) * φ (e * f) := by
  have h2 := twist_step H.inv H.ee H.lin (pos p f) 0
  have h3 := twist_step H.inv H.ee H.lin (pos p f) 1
  rw [ladder_one H, ladder_zero H] at h2
  rw [show 2 * (1 + 1) = 2 * (0 + 2) from rfl, h2, show 2 * 1 = 2 * (0 + 1) from rfl,
    ladder_one H] at h3
  rw [tau, show 6 = 2 * (1 + 2) from rfl, h3, electron_eq H]
  linear_combination (φ 1*p^4*q + φ 1*p^3 + 2*φ 1*p^2*q^3 + 2*φ 1*p*q^2 + φ 1*q^5 + φ (e * f)*p^5
    - φ (e * f)*p^3*q^2 + φ (e * f)*p^3 - 3*φ (e * f)*p^2*q^3 - 3*φ (e * f)*p^2*q - 2*φ (e *
    f)*p*q^4 - φ (e * f)*p*q^2 - φ (e * f)*p - 3*φ (e * f)*q^5 - 3*φ (e * f)*q^3 + φ (e * f)*q) *
    H.inv

/-- **One relation, the same for every operator that commutes with braids.** -/
theorem one_relation (H : Reading q p e f φ) :
    (q ^ 4 + 1 + p ^ 4) * (φ (tau q p e f) - q ^ 2 * φ (electron q e f)) =
      (q ^ 6 + q ^ 2 + p ^ 2 + p ^ 6) * (φ (muon q p e f) - φ (electron q e f)) := by
  rw [muon_eq H, tau_eq H]; ring

/-- The same for expectation values: `φ` reads the operator and `ψ` the norm. -/
theorem normalised_relation (H : Reading q p e f φ) (K : Reading q p e f ψ) :
    (q ^ 4 + 1 + p ^ 4) *
        (φ (tau q p e f) * ψ (electron q e f) - φ (electron q e f) * ψ (tau q p e f)) =
      (q ^ 6 + q ^ 2 + p ^ 2 + p ^ 6) *
        (φ (muon q p e f) * ψ (electron q e f) - φ (electron q e f) * ψ (muon q p e f)) := by
  rw [muon_eq H, tau_eq H, muon_eq K, tau_eq K]; ring

/-- The trace of `σ₀^(2g) σ₁⁻¹`. -/
def ladderTrace (q p : R) (g : ℕ) : R := q ^ (2 * g) * (1 + p ^ 2 + p ^ 4) + p ^ (2 * g + 2)

/-- The part of that trace on total spin `3/2`. -/
def ladderTop (q p : R) (g : ℕ) : R := q ^ (2 * g) * (p ^ 4 + p ^ 2 + 1 + q ^ 2)

/-- **An operator with value `hi` on total spin `3/2` and `lo` on `1/2`, closed with the word of
generation `g`.** Divided by `ladderTrace` this is `lo + w (hi - lo)` with
`w = ladderTop / ladderTrace`. -/
theorem ladder_value (H : Reading q p e f φ) {hi lo : R}
    (h1 : φ 1 = hi * ((q + p) ^ 3 - 2 * (q + p)) + 2 * lo * (q + p))
    (h2 : φ (e * f) = lo * (q + p)) (g : ℕ) :
    φ (pos q e ^ (2 * g) * pos p f) =
      lo * ladderTrace q p g + (hi - lo) * ladderTop q p g := by
  induction g using Nat.twoStepInduction with
  | zero =>
    rw [ladder_zero H, h1, h2]; simp only [ladderTrace, ladderTop]
    linear_combination (3*hi*p^2 + 3*hi*p*q + hi*q^2 + hi) * H.inv
  | one =>
    rw [show 2 * 1 = 2 * (0 + 1) from rfl, ladder_one H, h1, h2]
    simp only [ladderTrace, ladderTop]
    linear_combination (3*hi*p^2*q^2 + 3*hi*p*q^3 + hi*q^4 + hi*q^2 + lo*p^2 - lo*q^2) * H.inv
  | more g ih0 ih1 =>
    rw [twist_step H.inv H.ee H.lin, ih0, ih1]
    simp only [ladderTrace, ladderTop]
    have e1 : q ^ (2 * (g + 2)) = q ^ (2 * g) * q ^ 4 := by ring
    have e2 : q ^ (2 * (g + 1)) = q ^ (2 * g) * q ^ 2 := by ring
    have e3 : p ^ (2 * (g + 2) + 2) = p ^ (2 * g) * p ^ 6 := by ring
    have e4 : p ^ (2 * (g + 1) + 2) = p ^ (2 * g) * p ^ 4 := by ring
    have e5 : p ^ (2 * g + 2) = p ^ (2 * g) * p ^ 2 := by ring
    rw [e1, e2, e3, e4, e5]
    generalize q ^ (2 * g) = X
    generalize p ^ (2 * g) = Y
    linear_combination (X*hi*p^5*q + X*hi*p^4 + X*hi*p^3*q + X*hi*p^2 + X*hi*p*q^3 + X*hi*p*q +
      X*hi*q^2 + X*hi - X*lo*p*q^3 - X*lo*q^2 + Y*lo*p^3*q + Y*lo*p^2) * H.inv

/-- The value of the closed strand around total spin `n/2`, minus the loop. -/
def axis (q p : R) (n : ℕ) : R := q ^ (n + 1) + p ^ (n + 1) - q - p

/-- **All generations have the same leading term.** The value of the axis operator is `(q - 1)²`
times a factor that equals `15` times the trace at `q = 1`, for every `g`. -/
theorem axis_leading (hq : q * p = 1) (g : ℕ) :
    axis q p 1 * ladderTrace q p g + (axis q p 3 - axis q p 1) * ladderTop q p g =
      (q - 1) ^ 2 * (p ^ 2 * (q ^ 2 + q + 1) * ladderTrace q p g +
        p ^ 4 * (q + 1) * (q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2 + q + 1) * ladderTop q p g) := by
  have a1 : axis q p 1 = (q - 1) ^ 2 * (p ^ 2 * (q ^ 2 + q + 1)) := by
    simp only [axis]; linear_combination (-p*q^3 + p*q^2 + p - q^2 + q) * hq
  have a3 : axis q p 3 - axis q p 1 =
      (q - 1) ^ 2 * (p ^ 4 * (q + 1) * (q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2 + q + 1)) := by
    simp only [axis]; linear_combination (-p^3*q^7 + p^3*q^5 + p^3*q - p^2*q^6 + p^2*q^4 + p^2 -
      p*q^5 + p*q^3 - q^4 + q^2) * hq
  rw [a3, a1]; ring

theorem axis_leading_at_one (g : ℕ) :
    (1 : R) ^ 2 * (1 ^ 2 + 1 + 1) * ladderTrace 1 1 g +
        1 ^ 4 * (1 + 1) * (1 ^ 5 + 1 ^ 4 + 1 ^ 3 + 1 ^ 2 + 1 + 1) * ladderTop 1 1 g =
      15 * ladderTrace (1 : R) 1 g := by
  simp only [ladderTrace, ladderTop, one_pow]; norm_num

end

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The generation ratio is bounded for every `q > 0`.** By `normalised_relation` the quotient of
the muon-electron and the tau-electron difference is `[6] t₃ / ([8] t₂)`. It is above `1/2`. -/
theorem ratio_gt_half {q p : K} (hq : q * p = 1) (h0 : 0 < q) :
    (q ^ 6 + q ^ 2 + p ^ 2 + p ^ 6) * ladderTrace q p 2 <
      2 * ((q ^ 4 + 1 + p ^ 4) * ladderTrace q p 3) := by
  have hp : 0 < p := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos h0.le (not_lt.mp h)
    rw [hq] at this; exact absurd this (not_le.mpr one_pos)
  rw [← sub_pos]
  have key : 2 * ((q ^ 4 + 1 + p ^ 4) * ladderTrace q p 3) -
      (q ^ 6 + q ^ 2 + p ^ 2 + p ^ 6) * ladderTrace q p 2 =
      p^12 + q^10 + q^8 + 2*q^6 + q^4 + q^2 + (q ^ 2 + p ^ 8 - p ^ 6) := by
    simp only [ladderTrace]; linear_combination (-p^9*q^3 - p^8*q^2 + 2*p^7*q^5 + p^7*q^3 - p^7*q
      + 2*p^6*q^4 + p^6*q^2 - p^6 + p^5*q^5 + p^4*q^4 + p^3*q^9 + 3*p^3*q^5 + p^2*q^8 + 3*p^2*q^4
      + p*q^9 + p*q^7 + p*q^5 + 2*p*q^3 + q^8 + q^6 + q^4 + 2*q^2) * hq
  have hc : p ^ 6 < q ^ 2 + p ^ 8 := by
    rcases le_total p 1 with h | h
    · have hq1 : 1 ≤ q := by
        by_contra hlt
        have := mul_lt_mul'' (not_le.mp hlt) (lt_of_le_of_ne h ?_) h0.le hp.le
        · rw [hq, one_mul] at this; exact lt_irrefl _ this
        · rintro rfl; rw [mul_one] at hq; exact hlt hq.ge
      have a := pow_le_one₀ (n := 6) hp.le h
      have b := one_le_pow₀ (n := 2) hq1
      have c : 0 < p ^ 8 := by positivity
      linarith
    · have a := pow_le_pow_right₀ h (show 6 ≤ 8 by norm_num)
      have b : 0 < q ^ 2 := by positivity
      linarith
  have hb : 0 < p^12 + q^10 + q^8 + 2*q^6 + q^4 + q^2 := by positivity
  rw [key]; linarith

/-- **Adding a strand changes the value.** `σ₀²` on two strands has trace `q²[3] + p²`, of which
`q²[3]` on total spin 1. Its value stays below the value `axis 3` of `σ₀σ₁σ₀` on three strands. -/
theorem strand_changes {q p : K} (hq : q * p = 1) (h1 : 1 < q) :
    axis q p 2 * (q ^ 2 * (q ^ 2 + 1 + p ^ 2)) <
      axis q p 3 * (q ^ 2 * (q ^ 2 + 1 + p ^ 2) + p ^ 2) := by
  have h0 : 0 < q := one_pos.trans h1
  have hp : 0 < p := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos h0.le (not_lt.mp h)
    rw [hq] at this; exact absurd this (not_le.mpr one_pos)
  have d1 : 0 < q - 1 := sub_pos.mpr h1
  have a2 : axis q p 2 = (q - 1) ^ 2 * (p ^ 3 * (q + 1) * (q ^ 3 + q ^ 2 + q + 1)) := by
    simp only [axis]; linear_combination (-p^2*q^5 + p^2*q^3 + p^2*q - p*q^4 + p*q^2 + p - q^3 +
      q) * hq
  have a32 : axis q p 3 - axis q p 2 =
      (q - 1) ^ 2 * (p ^ 4 * (q ^ 6 + q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2 + q + 1)) := by
    simp only [axis]; linear_combination (-p^3*q^7 + p^3*q^6 + p^3 - p^2*q^6 + p^2*q^5 - p*q^5 +
      p*q^4 - q^4 + q^3) * hq
  have p2 : 0 < axis q p 2 := by rw [a2]; positivity
  have p32 : 0 < axis q p 3 - axis q p 2 := by rw [a32]; positivity
  have hs : 0 < q ^ 2 * (q ^ 2 + 1 + p ^ 2) := by positivity
  have h2 : 0 < p ^ 2 := by positivity
  linarith [mul_pos p32 hs, mul_pos (add_pos p2 p32) h2]

end Ordered

section Strand

variable {B : Type*} [Ring B] [Algebra R B]

/-- **No operator that is natural for the cup survives both stabilisations, except a constant.**
`E` closes the last strand and `e` is the cup-cap on the last two. `z'`, `z` are the operator on
`n + 1` and `n` strands and `z₀` the one on `n - 1` strands with a free strand added. Naturality for
the cup is `e z' = e z₀`; closing gives `E (e z₀) = z₀`. If the closed value does not change when a
strand is added with either crossing, the operator does not see the last strand: `z = z₀`. -/
theorem stable_is_constant {q p : R} (hq : q * p = 1) {E : B → B} (hE : LinearReading R E)
    {e z z' z₀ : B}
    (hreg : ∀ x y : B, (q - p) • x = (q - p) • y → x = y)
    (cup : e * z' = e * z₀) (cl : E (e * z₀) = z₀)
    (hp : E (pos q e * z') = q ^ 2 • z) (hn : E (pos p e * z') = p ^ 2 • z) : z = z₀ := by
  have ex : ∀ c : R, E (pos c e * z') = c • E z' - z₀ := fun c => by
    rw [pos, sub_mul, cup, hE.sub, cl, ← Algebra.smul_def, hE.smul]
  rw [ex] at hp hn
  apply hreg
  have h1 : (q * p ^ 2 - p * q ^ 2) • z = (p - q) • z₀ := by
    have : (q * p ^ 2 - p * q ^ 2) • z = q • (p ^ 2 • z) - p • (q ^ 2 • z) := by module
    rw [this, ← hp, ← hn]; module
  have h2 : q * p ^ 2 - p * q ^ 2 = p - q := by linear_combination (p - q) * hq
  rw [h2] at h1
  have : (q - p) • z = -((p - q) • z) := by module
  rw [this, h1]; module

end Strand

end QOU.MassTheory.NaturalOperatorGeneration
