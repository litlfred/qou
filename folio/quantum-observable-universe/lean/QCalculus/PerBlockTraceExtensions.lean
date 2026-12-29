import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Tactic.LinearCombination
import QOU.MassTheory.Backing.H3MarkovWenzlWeights

/-!
# Extensions of the per-block closed forms: surrogate weights, canonical weights, and a three-term recursion

`per_block_extensions_every_item` states every claim of the page. The three block functions are multiplied by `4`, and
`[2]`-type denominators appear as inverses, so the identities hold over every commutative ring.
-/

namespace QCalculus.PerBlockTraceExtensions

open PowerSeries QOU.Machinery.H3 QOU.MassTheory.Backing.H3MarkovWenzlWeights

section ring
variable {R : Type*} [CommRing R]

/-- `4 χ_(3)`. -/
def X3 (q qi : R) : R := -(q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * qi

/-- `4 χ_(2,1)` for the word `(σ₀ σ₁⁻¹)³`. -/
def X21 (q qi : R) : R :=
  (q ^ 2 - 1) * (q ^ 4 + 1) * (2 * q ^ 12 - 5 * q ^ 10 + 5 * q ^ 8 - 5 * q ^ 6 + 5 * q ^ 4 - 5 * q ^ 2 + 2) * qi ^ 9

/-- `4 χ_(2,1)` for the word with the crossings grouped. -/
def X21g (q qi : R) : R := (q ^ 2 - 1) * (-q ^ 4 - 1) * qi ^ 3

/-- `4 χ_(1,1,1)`. -/
def X111 (q qi : R) : R := -(q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * qi ^ 5

/-- The numerator of the surrogate trace difference. -/
def N (q : R) : R :=
  2 * q ^ 17 - 2 * q ^ 16 - 5 * q ^ 15 + 4 * q ^ 14 + 8 * q ^ 13 - 9 * q ^ 12 - 8 * q ^ 11 + 9 * q ^ 10 + 11 * q ^ 9 -
    11 * q ^ 8 - 9 * q ^ 7 + 8 * q ^ 6 + 9 * q ^ 5 - 8 * q ^ 4 - 4 * q ^ 3 + 5 * q ^ 2 + 2 * q - 2

theorem surrogate {q qi s : R} (hq : q * qi = 1) (hs : (1 + q) * s = 1) (t : R) :
    (q ^ 2 * X3 q qi + q * X21 q qi + X111 q qi) * (s * t) = N q * qi ^ 8 * t := by
  have k : ∀ n m : ℕ, q ^ n * qi ^ (n + m) = qi ^ m := fun n m => by rw [pow_add, ← mul_assoc, ← mul_pow, hq, one_pow, one_mul]
  have e : q ^ 2 * X3 q qi + q * X21 q qi + X111 q qi = (1 + q) * N q * qi ^ 8 := by
    unfold X3 X21 X111 N
    have a1 := k 1 8
    have a7 := k 7 1
    have a3 := k 3 5
    norm_num at a1 a7 a3
    linear_combination -(q ^ 2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2) * -a7 + (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * a3 +
      (q ^ 2 - 1) * (q ^ 4 + 1) * (2 * q ^ 12 - 5 * q ^ 10 + 5 * q ^ 8 - 5 * q ^ 6 + 5 * q ^ 4 - 5 * q ^ 2 + 2) * a1
  rw [e]; linear_combination N q * qi ^ 8 * t * hs

/-- The three-term recursion. -/
def Rec (a : ℕ → R) : Prop :=
  ∀ n : ℕ, 4 * ((n : R) + 2) * a (n + 2) + 6 * ((n : R) + 1) * a (n + 1) + (2 * ((n : R) + 1) - 1) * a n = 0

/-- The recursion as a differential equation for the generating function. -/
theorem generating {a : ℕ → R} (h : Rec a) (h1 : a 1 = 0) :
    (4 + 6 * X + 2 * X ^ 2) * derivative R (mk a) + X * mk a = 0 := by
  have c : ∀ (r : R) (f : R⟦X⟧) (n : ℕ), coeff n (C r * f) = r * coeff n f := fun r f n => coeff_C_mul n f r
  have e : (4 + 6 * X + 2 * X ^ 2) * derivative R (mk a) + X * mk a =
      C 4 * derivative R (mk a) + X * (C 6 * derivative R (mk a) + X * (C 2 * derivative R (mk a)) + mk a) := by
    simp only [map_ofNat]; ring
  rw [e]
  ext n
  match n with
  | 0 => rw [map_add, c, coeff_zero_X_mul, coeff_derivative, coeff_mk]; simp [h1]
  | 1 =>
    rw [map_add, c, coeff_succ_X_mul, map_add, map_add, c, coeff_zero_X_mul, coeff_derivative, coeff_derivative]
    simp only [coeff_mk, map_zero]
    have := h 0
    push_cast at this ⊢
    linear_combination this
  | n + 2 =>
    rw [map_add, c, coeff_succ_X_mul, map_add, map_add, c, coeff_succ_X_mul, c, coeff_derivative, coeff_derivative, coeff_derivative]
    simp only [coeff_mk, map_zero]
    have := h (n + 1)
    push_cast at this ⊢
    linear_combination this

/-- The square of the generating function: `(2 + X)² A² = 1 + X`. -/
theorem square [IsDomain R] [CharZero R] {a : ℕ → R} (h : Rec a) (h0 : 2 * a 0 = 1) (h1 : a 1 = 0) :
    (2 + X) ^ 2 * mk a ^ 2 = 1 + X := by
  have g := generating h h1
  have d : (1 + X) * derivative R ((2 + X) ^ 2 * mk a ^ 2) = (2 + X) ^ 2 * mk a ^ 2 := by
    have d2 : derivative R (2 : R⟦X⟧) = 0 := by rw [show (2 : R⟦X⟧) = C 2 by rw [map_ofNat], derivative_C]
    rw [Derivation.leibniz, Derivation.leibniz_pow, Derivation.leibniz_pow, map_add, d2, derivative_X]
    simp only [smul_eq_mul, nsmul_eq_mul, Nat.add_one_sub_one, pow_one]
    push_cast
    linear_combination (2 + X) * mk a * g
  have z : constantCoeff ((2 + X) ^ 2 * mk a ^ 2) = 1 := by
    rw [map_mul, map_pow, map_pow, map_add, constantCoeff_X, map_ofNat, ← coeff_zero_eq_constantCoeff_apply, coeff_mk]
    linear_combination (2 * a 0 + 1) * h0
  generalize (2 + X) ^ 2 * mk a ^ 2 = H at d z
  have r : ∀ n : ℕ, ((n : R) + 1) * coeff (n + 1) H = (1 - n) * coeff n H := fun n => by
    have := congrArg (coeff n) d
    rw [add_mul, one_mul, map_add, coeff_derivative] at this
    cases n with
    | zero => rw [coeff_zero_X_mul] at this; push_cast at this ⊢; linear_combination this
    | succ n => rw [coeff_succ_X_mul, coeff_derivative] at this; push_cast at this ⊢; linear_combination this
  have H0 : coeff 0 H = 1 := by rw [coeff_zero_eq_constantCoeff_apply, z]
  have H1 : coeff 1 H = 1 := by have := r 0; rw [H0] at this; push_cast at this; linear_combination this
  have H2 : ∀ n, coeff (n + 2) H = 0 := fun n => by
    induction n with
    | zero => have := r 1; push_cast at this; exact (mul_eq_zero.1 (this.trans (by ring))).resolve_left (by norm_num)
    | succ n ih =>
      have := r (n + 2)
      rw [ih, mul_zero] at this
      exact (mul_eq_zero.1 this).resolve_left (by exact_mod_cast Nat.succ_ne_zero (n + 2))
  ext n
  match n with
  | 0 => rw [H0]; simp
  | 1 => rw [H1]; simp [coeff_one]
  | n + 2 => rw [H2]; simp [coeff_one, coeff_X]

/-- Existence and uniqueness of the solution. -/
theorem exists_unique [CharZero R] (hK : IsField R) : ∃! a : ℕ → R, 2 * a 0 = 1 ∧ a 1 = 0 ∧ Rec a := by
  haveI := hK.isDomain
  obtain ⟨e, he⟩ := hK.mul_inv_cancel (a := (2 : R)) two_ne_zero
  have ne : ∀ n : ℕ, (4 * ((n : R) + 2)) ≠ 0 := fun n => mul_ne_zero (by norm_num) (by exact_mod_cast Nat.succ_ne_zero (n + 1))
  choose i hi using fun n : ℕ => hK.mul_inv_cancel (ne n)
  let p : ℕ → R × R := fun n => Nat.rec (e, 0)
    (fun n v => (v.2, -(i n * (6 * ((n : R) + 1) * v.2 + (2 * ((n : R) + 1) - 1) * v.1)))) n
  refine ⟨fun n => (p n).1, ⟨he, rfl, fun n => ?_⟩, ?_⟩
  · have e1 : (p (n + 2)).1 = -(i n * (6 * ((n : R) + 1) * (p (n + 1)).1 + (2 * ((n : R) + 1) - 1) * (p n).1)) := rfl
    show 4 * ((n : R) + 2) * (p (n + 2)).1 + 6 * ((n : R) + 1) * (p (n + 1)).1 + (2 * ((n : R) + 1) - 1) * (p n).1 = 0
    rw [e1]; linear_combination -(6 * ((n : R) + 1) * (p (n + 1)).1 + (2 * ((n : R) + 1) - 1) * (p n).1) * hi n
  · rintro b ⟨b0, b1, hb⟩
    have q : ∀ n, b n = (p n).1 ∧ b (n + 1) = (p (n + 1)).1 := fun n => by
      induction n with
      | zero => exact ⟨mul_left_cancel₀ two_ne_zero (b0.trans he.symm), b1⟩
      | succ n ih =>
        refine ⟨ih.2, ?_⟩
        have e1 : (p (n + 2)).1 = -(i n * (6 * ((n : R) + 1) * (p (n + 1)).1 + (2 * ((n : R) + 1) - 1) * (p n).1)) := rfl
        show b (n + 2) = (p (n + 2)).1
        rw [e1, ← ih.1, ← ih.2]
        linear_combination i n * hb n - b (n + 2) * hi n
    exact funext fun n => (q n).1

/-- The first Taylor coefficients of the surrogate trace difference at `q = 1`. -/
theorem taylor [IsDomain R] [CharZero R] {f : R⟦X⟧} (h : 4 * (1 + X) ^ 8 * ((1 + X) ^ 2 + (1 + X) + 1) * f = N (1 + X)) :
    coeff 0 f = 0 ∧ 6 * coeff 1 f = -5 ∧ 6 * coeff 2 f = 5 ∧ 9 * coeff 3 f = -23 := by
  have hd : (4 * (1 + X) ^ 8 * ((1 + X) ^ 2 + (1 + X) + 1) : R⟦X⟧) = C 12 + X * (C 108 + X * (C 436 + X * (C 1040 + X *
      (1624 * X ^ 0 + 1736 * X ^ 1 + 1288 * X ^ 2 + 656 * X ^ 3 + 220 * X ^ 4 + 44 * X ^ 5 + 4 * X ^ 6)))) := by
    simp only [map_ofNat]; ring
  have hn : (N (1 + X) : R⟦X⟧) = X * (C (-10) + X * (C (-80) + X * (C (-304) + X *
      (-728 * X ^ 0 - 989 * X ^ 1 - 110 * X ^ 2 + 2908 * X ^ 3 + 7731 * X ^ 4 + 12124 * X ^ 5 + 13484 * X ^ 6 + 11155 * X ^ 7 +
        6920 * X ^ 8 + 3179 * X ^ 9 + 1049 * X ^ 10 + 235 * X ^ 11 + 32 * X ^ 12 + 2 * X ^ 13)))) := by
    simp only [map_ofNat, map_neg]; unfold N; ring
  rw [hd, hn] at h
  generalize (1624 * X ^ 0 + 1736 * X ^ 1 + 1288 * X ^ 2 + 656 * X ^ 3 + 220 * X ^ 4 + 44 * X ^ 5 + 4 * X ^ 6 : R⟦X⟧) = G at h
  generalize (-728 * X ^ 0 - 989 * X ^ 1 - 110 * X ^ 2 + 2908 * X ^ 3 + 7731 * X ^ 4 + 12124 * X ^ 5 + 13484 * X ^ 6 +
        11155 * X ^ 7 + 6920 * X ^ 8 + 3179 * X ^ 9 + 1049 * X ^ 10 + 235 * X ^ 11 + 32 * X ^ 12 + 2 * X ^ 13 : R⟦X⟧) = G' at h
  have h' : C 12 * f + X * (C 108 * f + X * (C 436 * f + X * (C 1040 * f + X * (G * f)))) =
      X * (C (-10) + X * (C (-80) + X * (C (-304) + X * G'))) := by rw [← h]; ring
  have c0 := congrArg (coeff 0) h'
  have c1 := congrArg (coeff 1) h'
  have c2 := congrArg (coeff 2) h'
  have c3 := congrArg (coeff 3) h'
  rw [show (3 : ℕ) = 0 + 1 + 1 + 1 from rfl] at c3
  rw [show (2 : ℕ) = 0 + 1 + 1 from rfl] at c2
  rw [show (1 : ℕ) = 0 + 1 from rfl] at c1
  simp only [map_add, coeff_succ_X_mul, coeff_zero_X_mul, coeff_C_mul, coeff_succ_C, coeff_zero_C] at c0 c1 c2 c3
  simp only [zero_add, Nat.reduceAdd, add_zero] at c0 c1 c2 c3
  have k : ∀ x : R, 12 * x = 0 → x = 0 := fun x hx => (mul_eq_zero.1 hx).resolve_left (by norm_num)
  have z0 := k _ c0
  rw [z0] at c1 c2 c3
  have z1 : 6 * coeff 1 f = -5 := sub_eq_zero.1 (k _ (by linear_combination 6 * c1))
  have z2 : 6 * coeff 2 f = 5 := sub_eq_zero.1 (k _ (by linear_combination 6 * c2 - 108 * z1))
  exact ⟨z0, z1, z2, sub_eq_zero.1 (k _ (by linear_combination 9 * c3 - 162 * z2 - 654 * z1))⟩
end ring

/-- **Extensions of the per-block closed forms.** -/
theorem per_block_extensions_every_item :
    -- the surrogate closed form for the word `(σ₀ σ₁⁻¹)³`, and the one for the grouped word
    (∀ (R : Type*) [CommRing R] (q qi s t : R), q * qi = 1 → (1 + q) * s = 1 →
      (q ^ 2 * X3 q qi + q * X21 q qi + X111 q qi) * (s * t) = N q * qi ^ 8 * t ∧
      (q ^ 2 * X3 q qi + q * X21g q qi + X111 q qi) * (s * t) =
        (-q ^ 11 + q ^ 10 - 2 * q ^ 9 + q ^ 8 + q ^ 6 - q ^ 5 - q ^ 3 + 2 * q ^ 2 - q + 1) * qi ^ 5 * t) ∧
    -- its Taylor coefficients at `q = 1`
    (∀ (R : Type*) [CommRing R] [IsDomain R] [CharZero R] (f : R⟦X⟧),
      4 * (1 + X) ^ 8 * ((1 + X) ^ 2 + (1 + X) + 1) * f = N (1 + X) →
        coeff 0 f = 0 ∧ 6 * coeff 1 f = -5 ∧ 6 * coeff 2 f = 5 ∧ 9 * coeff 3 f = -23) ∧
    -- any weights: every block function vanishes at `q = 1`, so the trace difference does
    (∀ (R : Type*) [CommRing R] (y3 y21 y111 : R), y3 * X3 (1 : R) 1 + y21 * X21 (1 : R) 1 + y111 * X111 (1 : R) 1 = 0) ∧
    -- the canonical weights: normalisation, the expansion of the Markov trace, and uniqueness
    (∀ (R : Type*) [CommRing R] (q qi p : R), q * qi = 1 → (q ^ 2 + 1) * p = 1 →
      (q ^ 4 + 1) + 2 * q ^ 2 = (q ^ 2 + 1) ^ 2 ∧ (q ^ 4 + 1) * p ^ 2 + 2 * (q ^ 2 * p ^ 2) + 0 = 1 ∧
      (∀ v, trM (q ^ 3 * p) (q - qi) v =
        (q ^ 4 + 1) * p ^ 2 * chi1 q v + q ^ 2 * p ^ 2 * (rho21 q qi (q * p) v).trace + 0 * chi1 (-qi) v) ∧
      ∀ t : R, (q ^ 2 + 1 + qi ^ 2) * t = 1 → ∀ a b c : R,
        (∀ v, trM (q ^ 3 * p) (q - qi) v = a * chi1 q v + b * (rho21 q qi (q * p) v).trace + c * chi1 (-qi) v) →
          a = (q ^ 4 + 1) * p ^ 2 ∧ b = q ^ 2 * p ^ 2 ∧ c = 0) ∧
    -- the recursion has exactly one solution, and its generating function squares to `(1 + X) / (2 + X)²`
    (∀ (K : Type*) [CommRing K] [CharZero K], IsField K → ∃! a : ℕ → K, 2 * a 0 = 1 ∧ a 1 = 0 ∧ Rec a) ∧
    (∀ (R : Type*) [CommRing R] [IsDomain R] [CharZero R] (a : ℕ → R), Rec a → 2 * a 0 = 1 → a 1 = 0 →
      (2 + X) ^ 2 * mk a ^ 2 = 1 + X) ∧
    -- the canonical parameter `z = q³ / (q² + 1)` has linear coefficient `1`, so it is not that solution
    (∀ (R : Type*) [CommRing R] [IsDomain R] [CharZero R] (z : R⟦X⟧), ((1 + X) ^ 2 + 1) * z = (1 + X) ^ 3 →
      2 * coeff 0 z = 1 ∧ coeff 1 z = 1) := by
  refine ⟨fun R _ q qi s t hq hs => ⟨surrogate hq hs t, ?_⟩, fun R _ _ _ f h => taylor h, fun R _ y3 y21 y111 => ?_,
    fun R _ q qi p hq hp => ⟨by ring, ?_, ?_⟩, fun K _ _ hK => exists_unique hK, fun R _ _ _ a h h0 h1 => square h h0 h1,
    fun R _ _ _ z h => ?_⟩
  · have k : ∀ n m : ℕ, q ^ n * qi ^ (n + m) = qi ^ m := fun n m => by rw [pow_add, ← mul_assoc, ← mul_pow, hq, one_pow, one_mul]
    have e : q ^ 2 * X3 q qi + q * X21g q qi + X111 q qi =
        (1 + q) * (-q ^ 11 + q ^ 10 - 2 * q ^ 9 + q ^ 8 + q ^ 6 - q ^ 5 - q ^ 3 + 2 * q ^ 2 - q + 1) * qi ^ 5 := by
      unfold X3 X21g X111
      have a4 := k 4 1
      have a2 := k 2 3
      norm_num at a4 a2
      linear_combination q ^ 2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * a4 - q * (q ^ 2 - 1) * (-q ^ 4 - 1) * a2
    rw [e]
    linear_combination (-q ^ 11 + q ^ 10 - 2 * q ^ 9 + q ^ 8 + q ^ 6 - q ^ 5 - q ^ 3 + 2 * q ^ 2 - q + 1) * qi ^ 5 * t * hs
  · unfold X3 X21 X111; ring
  · linear_combination ((q ^ 2 + 1) * p + 1) * hp
  · have hu : (q + qi) * (q * p) = 1 := by linear_combination hp + p * hq
    obtain ⟨h1, h2, -⟩ := h3_markov_wenzl_weights q qi (q * p) hq hu
    have z : q ^ 2 * (q * p) = q ^ 3 * p := by ring
    have w3 : (q ^ 3 + q + qi + qi ^ 3) * (q * p) ^ 3 = (q ^ 4 + 1) * p ^ 2 := by
      linear_combination (q ^ 4 + 1) * p ^ 2 * hp + p ^ 3 * (q ^ 2 + q ^ 2 * qi ^ 2 + q * qi + 1) * hq
    have w21 : (q * p) ^ 2 = q ^ 2 * p ^ 2 := by ring
    rw [z] at h1 h2
    rw [w3, w21] at h1 h2
    exact ⟨h1, h2⟩
  · have e : C 2 * z + X * (C 2 * z + X * z) = C 1 + X * (C 3 + X * (C 3 + X)) := by
      simp only [map_ofNat, map_one]; linear_combination h
    have c0 := congrArg (coeff 0) e
    have c1 := congrArg (coeff (0 + 1)) e
    simp only [map_add, coeff_succ_X_mul, coeff_zero_X_mul, coeff_C_mul, coeff_succ_C, coeff_zero_C, add_zero] at c0 c1
    simp only [zero_add] at c1
    refine ⟨c0, mul_left_cancel₀ (two_ne_zero (α := R)) ?_⟩
    linear_combination c1 - c0

end QCalculus.PerBlockTraceExtensions
