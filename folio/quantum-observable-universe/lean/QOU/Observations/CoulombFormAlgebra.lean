import QOU.Observations.CoulombSturmian
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# QOU.Observations.CoulombFormAlgebra — the Coulomb form on polynomials

The algebra behind the Coulomb form domain, over a commutative ring. Functions are
`r^{ℓ+1} e^{−qr} P(r)` with `ν = ℓ + 1` and coupling `ν β`; only the polynomial `P` is seen.

* `hamPoly`: `H + c` with `c = β² + κ²`; `hamPoly_eq_dual`: it is `(D₀ + β)* (D₀ + β) + κ²`;
* `hamPoly_lag`: on the Laguerre polynomial `n` it is diagonal up to the mass term;
* `hamPoly_surjective`: without the `1/r` term it is onto, when `2q(n + ℓ + 1)` are units;
* `lag_induction`: the Laguerre polynomials generate all polynomials, when `2q` is a unit;
* `defect_ratio`: off the ladder the level defects are uniformly comparable to those without coupling;
* `ladder_pos`, `ladder_le`, `ladder_injective`: the scales `s n · (n + ν) = b` of the levels.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombFormAlgebra

open Polynomial QOU.Observations.CoulombRadialLadder

section Ring

variable {R : Type*} [CommRing R]

/-- `(D₀ + β)*` on `r^{ℓ+1} e^{−qr} Q`, read on polynomials. -/
noncomputable def dualPoly (ℓ : ℕ) (β q : R) (Q : R[X]) : R[X] :=
  X ^ ℓ * (-(X * derivative Q) + C (q + β) * (X * Q) - C (2 * ((ℓ : R) + 1)) * Q)

/-- `D₀ + β` on `r^{ℓ+1} e^{−qr} P`, read on polynomials, without the factor `r^{ℓ+1}`. -/
noncomputable def lowPoly (β q : R) (P : R[X]) : R[X] := derivative P + C (β - q) * P

/-- `H + c` on `r^{ℓ+1} e^{−pr} P`, `c = β² + κ²`, read on polynomials without the factor `r^ℓ`. -/
noncomputable def hamPoly (ℓ : ℕ) (β κ p : R) (P : R[X]) : R[X] :=
  -(X * derivative (derivative P)) - C (2 * ((ℓ : R) + 1)) * derivative P
    + C (2 * p) * (X * derivative P) + C (2 * ((ℓ : R) + 1) * (p - β)) * P
    + C (β ^ 2 + κ ^ 2 - p ^ 2) * (X * P)

/-- `H + c = (D₀ + β)* (D₀ + β) + κ²`. -/
theorem hamPoly_eq_dual (ℓ : ℕ) (β κ p : R) (P : R[X]) :
    X ^ ℓ * hamPoly ℓ β κ p P
      = dualPoly ℓ β p (lowPoly β p P) + C (κ ^ 2) * (X ^ (ℓ + 1) * P) := by
  simp only [hamPoly, dualPoly, lowPoly, derivative_add, derivative_mul, derivative_C]
  simp only [C_add, C_sub, C_mul, C_pow, C_1, map_ofNat]
  ring

/-- With `β = 0`, `κ = p` the operator `H + c` maps polynomials onto polynomials. -/
theorem hamPoly_surjective (ℓ : ℕ) {p : R} (hu : ∀ n : ℕ, IsUnit (2 * p * ((n : R) + ℓ + 1)))
    (Q : R[X]) : ∃ P, hamPoly ℓ 0 p p P = Q := by
  have hadd : ∀ P P' : R[X], hamPoly ℓ 0 p p (P + P') = hamPoly ℓ 0 p p P + hamPoly ℓ 0 p p P' := by
    intro P P'; simp only [hamPoly, derivative_add]; ring
  have hsm : ∀ (a : R) (P : R[X]), hamPoly ℓ 0 p p (C a * P) = C a * hamPoly ℓ 0 p p P := by
    intro a P
    simp only [hamPoly, derivative_mul, derivative_C, zero_mul, zero_add]; ring
  have hmon : ∀ n : ℕ, ∃ P, hamPoly ℓ 0 p p P = X ^ n := by
    intro n
    induction n with
    | zero =>
      obtain ⟨u, hu0⟩ := (hu 0).exists_left_inv
      refine ⟨C u, ?_⟩
      simp only [hamPoly, derivative_C, derivative_zero, sub_zero, pow_zero, mul_zero, neg_zero,
        zero_add, ← C_mul]
      rw [show (0 : R) ^ 2 + p ^ 2 - p ^ 2 = 0 by ring, C_0, zero_mul, add_zero, ← C_1]
      congr 1; rw [Nat.cast_zero] at hu0; linear_combination hu0
    | succ n ih =>
      obtain ⟨P, hP⟩ := ih
      obtain ⟨u, hu0⟩ := (hu (n + 1)).exists_left_inv
      refine ⟨C u * (X ^ (n + 1) + C (((n : R) + 1) * (n + 2 * ((ℓ : R) + 1))) * P), ?_⟩
      rw [hsm, hadd, hsm, hP]
      have e : hamPoly ℓ 0 p p (X ^ (n + 1))
          = C (2 * p * (((n + 1 : ℕ) : R) + ℓ + 1)) * X ^ (n + 1)
            - C (((n : R) + 1) * (n + 2 * ((ℓ : R) + 1))) * X ^ n := by
        simp only [hamPoly, derivative_X_pow, Nat.add_sub_cancel, derivative_mul, derivative_C]
        rw [show (0 : R) ^ 2 + p ^ 2 - p ^ 2 = 0 by ring]
        rcases n with _ | n
        · simp only [C_mul, C_add, C_1, C_0, Nat.cast_zero, map_natCast, map_ofNat, C_sub]
          push_cast; simp; ring
        · simp only [C_mul, C_add, C_1, C_0, C_sub, Nat.add_sub_cancel, map_natCast, map_ofNat,
            Nat.cast_add, Nat.cast_one]
          ring
      rw [e, sub_add_cancel, ← mul_assoc, ← C_mul, hu0, C_1, one_mul]
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ =>
    obtain ⟨P', h1⟩ := hP; obtain ⟨Q', h2⟩ := hQ
    exact ⟨P' + Q', by rw [hadd, h1, h2]⟩
  | monomial n a =>
    obtain ⟨P, hP⟩ := hmon n
    exact ⟨C a * P, by rw [hsm, hP, C_mul_X_pow_eq_monomial]⟩

/-- The Laguerre polynomial `n` of scale `q`, with `ν = ℓ + 1`. -/
noncomputable abbrev lg (ℓ : ℕ) (q : R) (n : ℕ) : R[X] := lag ((ℓ : R) + 1) q n

/-- The level defect `2 (q (n + ν) − ν β)`. -/
def defect (ℓ : ℕ) (β q : R) (n : ℕ) : R := 2 * (q * (n + ((ℓ : R) + 1)) - ((ℓ : R) + 1) * β)

/-- `H + c` on a Laguerre function. -/
theorem hamPoly_lag (ℓ : ℕ) (β κ q : R) (n : ℕ) :
    hamPoly ℓ β κ q (lg ℓ q n)
      = C (defect ℓ β q n) * lg ℓ q n + C (β ^ 2 + κ ^ 2 - q ^ 2) * (X * lg ℓ q n) := by
  have h := lag_ode ((ℓ : R) + 1) q n
  have h2 : (C (2 : R) : R[X]) = 2 := map_ofNat C 2
  simp only [hamPoly, defect, lg, C_mul, C_sub, C_add, h2] at h ⊢
  linear_combination -h

/-- **The Laguerre polynomials of one scale generate all polynomials.** -/
theorem lag_induction (ℓ : ℕ) {q : R} (hq : IsUnit (2 * q)) {M : R[X] → Prop} (h0 : M 0)
    (hadd : ∀ P Q, M P → M Q → M (P + Q)) (hC : ∀ (a : R) P, M P → M (C a * P))
    (hl : ∀ n, M (lg ℓ q n)) (Q : R[X]) : M Q := by
  have key : ∀ (n : ℕ) (Q : R[X]), Q.natDegree < n → M Q := by
    intro n
    induction n with
    | zero => intro Q hQ; exact absurd hQ (Nat.not_lt_zero _)
    | succ n ih =>
      intro Q hQ
      have hc : (lg ℓ q n).coeff n = (-(2 * q)) ^ n := by
        rw [lg, lag_eq_lagA, coeff_lagA, lagACoeff]; simp
      obtain ⟨u, hu⟩ := (hq.neg.pow n).exists_left_inv
      have hs : Q = (Q - C (Q.coeff n * u) * lg ℓ q n) + C (Q.coeff n * u) * lg ℓ q n := by ring
      have ht : (Q - C (Q.coeff n * u) * lg ℓ q n).coeff n = 0 := by
        rw [coeff_sub, coeff_C_mul, hc, mul_assoc, hu, mul_one, sub_self]
      have hd : ∀ k, n ≤ k → (Q - C (Q.coeff n * u) * lg ℓ q n).coeff k = 0 := by
        intro k hk
        rcases hk.eq_or_lt with rfl | hk
        · exact ht
        · rw [coeff_sub, coeff_C_mul, coeff_eq_zero_of_natDegree_lt (by omega),
            coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (natDegree_lag_le _ _ _) hk), mul_zero,
            sub_zero]
      rw [hs]
      refine hadd _ _ ?_ (hC _ _ (hl n))
      by_cases hz : Q - C (Q.coeff n * u) * lg ℓ q n = 0
      · rw [hz]; exact h0
      · refine ih _ (not_le.1 fun hk => hz ?_)
        exact leadingCoeff_eq_zero.1 (hd _ hk)
  exact key _ Q (Nat.lt_succ_self _)

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Off the ladder the defects are uniformly comparable to those without the `1/r` term.** -/
theorem defect_ratio [Archimedean R] {ℓ : ℕ} {β q : R} (hq : 0 < q)
    (hn : ∀ n : ℕ, q * (n + ((ℓ : R) + 1)) ≠ ((ℓ : R) + 1) * β) :
    ∃ ρ m : R, 0 < ρ ∧ 0 < m ∧ ∀ n, ρ * defect ℓ 0 q n ≤ m * |defect ℓ β q n| := by
  have h0 : ∀ n, 0 < defect ℓ 0 q n := fun n => by
    simp only [defect, mul_zero, sub_zero]; positivity
  have ha : ∀ n, 0 < |defect ℓ β q n| := fun n =>
    abs_pos.2 (mul_ne_zero two_ne_zero (sub_ne_zero.2 (hn n)))
  -- finitely many levels
  have hfin : ∀ N : ℕ, ∃ ρ m : R, 0 < ρ ∧ 0 < m ∧
      ∀ n < N, ρ * defect ℓ 0 q n ≤ m * |defect ℓ β q n| := by
    intro N
    induction N with
    | zero => exact ⟨1, 1, one_pos, one_pos, fun n hn => absurd hn (Nat.not_lt_zero _)⟩
    | succ N ih =>
      obtain ⟨ρ, m, hρ, hm, h⟩ := ih
      have a := ha N
      have b := h0 N
      refine ⟨ρ * |defect ℓ β q N|, m * |defect ℓ β q N| + ρ * defect ℓ 0 q N, by positivity,
        by positivity, fun n hnN => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hnN with h1 | rfl
      · have h2 := mul_le_mul_of_nonneg_left (h n h1) a.le
        have h3 : 0 ≤ ρ * defect ℓ 0 q N * |defect ℓ β q n| :=
          mul_nonneg (mul_nonneg hρ.le b.le) (ha n).le
        linarith
      · have h3 : 0 ≤ m * |defect ℓ β q n| * |defect ℓ β q n| :=
          mul_nonneg (mul_nonneg hm.le a.le) a.le
        linarith
  -- all large levels
  obtain ⟨N, hN⟩ := Archimedean.arch (2 * (((ℓ : R) + 1) * β)) hq
  rw [nsmul_eq_mul] at hN
  obtain ⟨ρ, m, hρ, hm, h⟩ := hfin N
  refine ⟨ρ, m + 2 * ρ, hρ, by positivity, fun n => ?_⟩
  rcases Nat.lt_or_ge n N with h1 | h1
  · have := h n h1
    have h3 : 0 ≤ 2 * ρ * |defect ℓ β q n| := by positivity
    linarith
  · have h2 : (N : R) * q ≤ n * q :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast h1) hq.le
    have h4 : 0 ≤ q * ((ℓ : R) + 1) := by positivity
    have h5 : defect ℓ 0 q n ≤ 2 * |defect ℓ β q n| := by
      refine le_trans ?_ (mul_le_mul_of_nonneg_left (le_abs_self _) zero_le_two)
      simp only [defect, mul_zero, sub_zero]; linarith
    have h6 := mul_le_mul_of_nonneg_left h5 hρ.le
    have h7 : 0 ≤ m * |defect ℓ β q n| := by positivity
    linarith

variable {ν β : R} {s : ℕ → R}

theorem ladder_pos (hν : 0 < ν) (hβ : 0 < β) (h : ∀ n, s n * (n + ν) = ν * β) (n : ℕ) :
    0 < s n := by
  have h1 : 0 < s n * (n + ν) := by rw [h]; positivity
  exact pos_of_mul_pos_left h1 (by positivity)

theorem ladder_le (hν : 0 < ν) (hβ : 0 < β) (h : ∀ n, s n * (n + ν) = ν * β) (n : ℕ) :
    s n ≤ β := by
  have h0 := ladder_pos hν hβ h n
  have h1 : 0 ≤ s n * n := by positivity
  refine le_of_mul_le_mul_right ?_ hν
  linarith [h n]

/-- The levels `−s²` stay above `−(β² + κ²)`. -/
theorem ladder_shift {κ : R} (hν : 0 < ν) (hβ : 0 < β) (h : ∀ n, s n * (n + ν) = ν * β)
    (hκ : κ ≠ 0) (n : ℕ) : 0 < -(s n) ^ 2 + (β ^ 2 + κ ^ 2) := by
  have h1 := pow_le_pow_left₀ (ladder_pos hν hβ h n).le (ladder_le hν hβ h n) 2
  have : 0 < κ ^ 2 := by positivity
  linarith

theorem ladder_injective (hν : 0 < ν) (hβ : 0 < β) (h : ∀ n, s n * (n + ν) = ν * β) :
    Function.Injective fun n => -(s n) ^ 2 := by
  intro m n hmn
  have h1 : s m = s n := (sq_eq_sq₀ (ladder_pos hν hβ h m).le (ladder_pos hν hβ h n).le).1
    (neg_injective hmn)
  have h2 := h m
  rw [h1, ← h n] at h2
  have h3 := mul_left_cancel₀ (ladder_pos hν hβ h n).ne' h2
  exact_mod_cast add_right_cancel h3

/-- The tent of height `1` at `t`, of half-width `1/n`. -/
def bump (t : R) (n : ℕ) (s : R) : R := max 0 (1 - n * |s - t|)

theorem bump_mem (t : R) (n : ℕ) (s : R) : 0 ≤ bump t n s ∧ bump t n s ≤ 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (by have : 0 ≤ (n : R) * |s - t| := by positivity
                                           linarith)⟩

end Ordered

end QOU.Observations.CoulombFormAlgebra
