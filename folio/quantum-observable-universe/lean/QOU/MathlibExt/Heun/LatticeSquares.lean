import Mathlib.RingTheory.PowerSeries.Inverse
import QOU.MathlibExt.Heun.LatticeWalks
import QOU.MathlibExt.Heun.SymmetricSquare

/-!
# The generating functions of closed walks on the cubic lattices are squares of Heun functions

Guttmann 2010, §1.3, equations (20)–(23), as identities of formal power series over every
commutative `ℚ`-algebra:

* `sq_sc`: simple cubic, `∑ s(n) (X/36)ⁿ = F(9, 3/4; 1/4, 3/4, 1, 1/2; X)²`;
* `sq_bcc`: body-centred cubic, `∑ b(n) (X/64)ⁿ = ₂F₁(1/4, 1/4; 1; X)²`;
* `sq_fcc`: face-centred cubic, `∑ f(n) (X/12)ⁿ = F(−3, 0; 1/2, 1, 1, 1/2; X)²`;
* `sq_diamond`: diamond, `∑ d(n) (X/16)ⁿ = F(4, 1/2; 1/2, 1/2, 1, 1/2; X)²`.

`F(a, q; α, β, γ, δ; X)` is `heunSeries`, with the accessory term written `(αβX − q)`. The source
uses the opposite sign of `q` in (20) and (23). Two printed formulas are corrected: (22) has `δ = 1`
in place of `1/2`, which already fails at `X³` (`sq_fcc_as_printed_false`), and (21) has
`₂F₁(1/4, −1/4; 1)`, which already fails at `X` (its square starts `1 − X/8`, the walks give
`1 + X/8`).

Method: the square of a solution of a second-order equation satisfies Appell's third-order equation
(`appell`); its coefficient recurrence is the recurrence of the walks (`LatticeWalk`).
-/

namespace Heun

open PowerSeries LatticeWalk

/-- `a θ³G + b θ²G + c θG + d G`. -/
noncomputable def row (G : ℚ⟦X⟧) (a b c d : ℚ) : ℚ⟦X⟧ :=
  C a * euler ℚ (euler ℚ (euler ℚ G)) + C b * euler ℚ (euler ℚ G) + C c * euler ℚ G + C d * G

@[simp] theorem coeff_row (G : ℚ⟦X⟧) (a b c d : ℚ) (n : ℕ) :
    coeff n (row G a b c d) = (a * n ^ 3 + b * n ^ 2 + c * n + d) * coeff n G := by
  simp only [row, map_add, coeff_C_mul, coeff_euler]; ring

theorem C_half : 2 * (C (1 / 2 : ℚ) : ℚ⟦X⟧) = 1 := by
  rw [← map_ofNat (C (R := ℚ)) 2, ← map_mul]; norm_num

theorem C_sixteenth : 16 * (C (1 / 16 : ℚ) : ℚ⟦X⟧) = 1 := by
  rw [← map_ofNat (C (R := ℚ)) 16, ← map_mul]; norm_num

/-! ## Appell's equation in the four cases -/

/-- The Euler derivation of a quadratic polynomial. -/
theorem euler_quad (a b c : ℚ) : euler ℚ (C a * X ^ 2 + C b * X + C c : ℚ⟦X⟧) = C (2 * a) * X ^ 2 + C b * X := by
  simp only [Derivation.leibniz, Derivation.leibniz_pow, map_add, euler_X, euler_C, smul_eq_mul, nsmul_eq_mul, map_mul,
    map_ofNat]
  push_cast; ring

theorem fcc_ode {F : ℚ⟦X⟧} (h : IsHeun (-3) 0 (1 / 2) 1 1 (1 / 2) F) :
    row (F ^ 2) (-18) 0 0 0 + X * row (F ^ 2) 6 9 3 0 + X * (X * row (F ^ 2) 10 30 32 12)
      + X * (X * (X * row (F ^ 2) 2 9 13 6)) = 0 := by
  have e := h.euler
  have c := C_half
  simp only [show (1 / 2 : ℚ) + 1 + 1 - 1 - 1 / 2 = 1 by norm_num, map_neg, map_ofNat, map_one, map_zero, mul_one] at e
  have key := appell (euler ℚ) (w := X + 3) (v := 2 * X) (F := F) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]
      linear_combination e + (X ^ 2 - X) * euler ℚ F * c)
    (euler_quad 1 2 (-3)) (euler_quad (3 * (1 / 2)) (1 / 2) 0) (euler_quad (1 / 2) 0 0) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]
      linear_combination -2 * (X + 3) * (3 * X ^ 2 + X) * c)
  simp only [map_mul, map_neg, map_ofNat, map_zero, map_one] at key
  simp only [row, map_neg, map_ofNat, map_zero]
  linear_combination key - 3 * (X + 3) * (3 * X ^ 2 + X) * c * euler ℚ (euler ℚ (F ^ 2))
    - (13 * X ^ 3 + 32 * X ^ 2 + 3 * X) * c * euler ℚ (F ^ 2) - (6 * X ^ 3 + 12 * X ^ 2) * c * F ^ 2

theorem sc_ode {F : ℚ⟦X⟧} (h : IsHeun 9 (3 / 4) (1 / 4) (3 / 4) 1 (1 / 2) F) :
    row (F ^ 2) 36 0 0 0 + X * row (F ^ 2) (-40) (-60) (-32) (-6) + X * (X * row (F ^ 2) 4 12 11 3) = 0 := by
  have e := h.euler
  have c := C_sixteenth
  rw [show (1 / 4 : ℚ) + 3 / 4 + 1 - 1 - 1 / 2 = 1 / 2 by norm_num, show (1 / 4 : ℚ) * (3 / 4) = 3 * (1 / 16) by norm_num,
    show (3 / 4 : ℚ) = 12 * (1 / 16) by norm_num, show (1 / 2 : ℚ) = 8 * (1 / 16) by norm_num] at e
  simp only [map_mul, map_ofNat, map_one] at e
  have key := appell (euler ℚ) (w := 1) (v := 0) (F := F) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]
      linear_combination e - (X ^ 2 - 5 * X) * euler ℚ F * c)
    (euler_quad 1 (-10) 9) (euler_quad 1 (-5) 0) (euler_quad (3 * (1 / 16)) (-(12 * (1 / 16))) 0) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]; ring)
  simp only [map_mul, map_neg, map_ofNat, map_zero, map_one] at key
  simp only [row, map_neg, map_ofNat, map_zero]
  linear_combination 2 * key - (3 * X ^ 2 - 12 * X) * c * euler ℚ (F ^ 2) - (3 * X ^ 2 - 6 * X) * c * F ^ 2

theorem diamond_ode {F : ℚ⟦X⟧} (h : IsHeun 4 (1 / 2) (1 / 2) (1 / 2) 1 (1 / 2) F) :
    row (F ^ 2) 8 0 0 0 + X * row (F ^ 2) (-10) (-15) (-9) (-2) + X * (X * row (F ^ 2) 2 6 6 2) = 0 := by
  have e := h.euler
  have c := C_sixteenth
  rw [show (1 / 2 : ℚ) + 1 / 2 + 1 - 1 - 1 / 2 = 1 / 2 by norm_num, show (1 / 2 : ℚ) * (1 / 2) = 4 * (1 / 16) by norm_num,
    show (1 / 2 : ℚ) = 8 * (1 / 16) by norm_num] at e
  simp only [map_mul, map_ofNat, map_one] at e
  have key := appell (euler ℚ) (w := 1) (v := 0) (F := F) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]
      linear_combination e - X ^ 2 * euler ℚ F * c)
    (euler_quad 1 (-5) 4) (euler_quad 1 (-(40 * (1 / 16))) 0) (euler_quad (4 * (1 / 16)) (-(8 * (1 / 16))) 0) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]; linear_combination 10 * X * c)
  simp only [map_mul, map_neg, map_ofNat, map_zero, map_one] at key
  simp only [row, map_neg, map_ofNat, map_zero]
  linear_combination key + 15 * X * c * euler ℚ (euler ℚ (F ^ 2)) + (9 * X - 2 * X ^ 2) * c * euler ℚ (F ^ 2)
    + (2 * X - 2 * X ^ 2) * c * F ^ 2

theorem bcc_ode {F : ℚ⟦X⟧} (h : IsHeun (-1) (-1 / 16) (1 / 4) (1 / 4) 1 (1 / 2) F) :
    row (F ^ 2) (-8) 0 0 0 + X * row (F ^ 2) 8 12 6 1 = 0 := by
  have g : IsHeun (-1) (-1 * (1 / 4 * (1 / 4))) (1 / 4) (1 / 4) 1 (1 / 4 + 1 / 4 + 1 - 1) F := by
    convert h using 1 <;> norm_num
  have e := g.gauss (by norm_num)
  have c := C_sixteenth
  have e2 : euler ℚ (euler ℚ F) = X * (X * d⁄dX (d⁄dX F)) + X * d⁄dX F := by
    rw [euler_apply, euler_apply, Derivation.leibniz, derivative_X, smul_eq_mul, smul_eq_mul]; ring
  simp only [show (1 / 4 : ℚ) + 1 / 4 + 1 = 24 * (1 / 16) by norm_num, show (1 / 4 : ℚ) * (1 / 4) = 1 / 16 by norm_num,
    map_mul, map_ofNat, map_one] at e
  have key := appell (euler ℚ) (A := C 0 * X ^ 2 + C 1 * X + C (-1)) (B := C 0 * X ^ 2 + C (8 * (1 / 16)) * X + C 0)
    (C := C 0 * X ^ 2 + C (1 / 16) * X + C 0) (w := 1) (v := 0) (F := F) (by
      rw [e2, euler_apply]
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]
      linear_combination X * e - X ^ 2 * d⁄dX F * c)
    (euler_quad _ _ _) (euler_quad _ _ _) (euler_quad _ _ _) (by
      simp only [map_mul, map_neg, map_ofNat, map_zero, map_one]; linear_combination -2 * X * c)
  simp only [map_mul, map_neg, map_ofNat, map_zero, map_one] at key
  simp only [row, map_neg, map_ofNat, map_zero, map_one]
  linear_combination 4 * key - 12 * X * c * euler ℚ (euler ℚ (F ^ 2)) - 6 * X * c * euler ℚ (F ^ 2) - X * c * F ^ 2

/-! ## The squares -/

section Squares

variable {F : ℚ⟦X⟧} (h0 : coeff 0 F = 1)
include h0

theorem coeff_zero_sq : coeff 0 (F ^ 2) = 1 := by
  rw [coeff_zero_eq_constantCoeff_apply] at *; rw [map_pow, h0, one_pow]

theorem coeff_fcc (h : IsHeun (-3) 0 (1 / 2) 1 1 (1 / 2) F) (n : ℕ) : 12 ^ n * coeff n (F ^ 2) = (fccWalks n : ℚ) := by
  have o := fcc_ode h
  have o1 := congrArg (coeff (0 + 1)) o
  have o2 := congrArg (coeff (0 + 1 + 1)) o
  have o3 (n : ℕ) := congrArg (coeff (n + 1 + 1 + 1)) o
  simp only [map_add, coeff_succ_X_mul, coeff_zero_X_mul, coeff_row, map_zero] at o1 o2 o3
  have g0 := coeff_zero_sq h0
  suffices H : ∀ n, 12 ^ n * coeff n (F ^ 2) = (fccWalks n : ℚ) ∧ 12 ^ (n + 1) * coeff (n + 1) (F ^ 2) = (fccWalks (n + 1) : ℚ)
      ∧ 12 ^ (n + 2) * coeff (n + 2) (F ^ 2) = (fccWalks (n + 2) : ℚ) from (H n).1
  intro n
  induction n with
  | zero =>
    have a0 : fccWalks 0 = 1 := by decide
    have a1 : fccWalks 1 = 0 := by decide
    have a2 : fccWalks 2 = 12 := by decide
    rw [a0, a1, a2]
    push_cast at o1 o2 ⊢
    norm_num [g0] at o1 o2 ⊢
    refine ⟨o1, ?_⟩
    rw [o1] at o2; linarith
  | succ n ih =>
    refine ⟨ih.2.1, ih.2.2, ?_⟩
    have r : ((n : ℚ) + 3) ^ 3 * fccWalks (n + 3) = 2 * (n + 3) * (2 * n + 5) * (n + 2) * fccWalks (n + 2)
        + 16 * (n + 2) * (5 * (n + 3) ^ 2 - 10 * (n + 3) + 6) * fccWalks (n + 1)
        + 96 * (n + 2) * (n + 1) * (2 * n + 3) * fccWalks n := by exact_mod_cast fcc_rec n
    have hn : ((n : ℚ) + 3) ^ 3 ≠ 0 := by positivity
    refine mul_left_cancel₀ hn ?_
    have o := o3 n
    push_cast at o
    rw [show n + 1 + 2 = n + 3 from rfl, r, ← ih.1, ← ih.2.1, ← ih.2.2]
    linear_combination (-(12 : ℚ) ^ (n + 3) / 18) * o

theorem coeff_sc (h : IsHeun 9 (3 / 4) (1 / 4) (3 / 4) 1 (1 / 2) F) (n : ℕ) :
    36 ^ n * coeff n (F ^ 2) = (scWalks n : ℚ) := by
  have o := sc_ode h
  have o1 := congrArg (coeff (0 + 1)) o
  have o3 (n : ℕ) := congrArg (coeff (n + 1 + 1)) o
  simp only [map_add, coeff_succ_X_mul, coeff_zero_X_mul, coeff_row, map_zero] at o1 o3
  have g0 := coeff_zero_sq h0
  suffices H : ∀ n, 36 ^ n * coeff n (F ^ 2) = (scWalks n : ℚ) ∧ 36 ^ (n + 1) * coeff (n + 1) (F ^ 2) = (scWalks (n + 1) : ℚ)
      from (H n).1
  intro n
  induction n with
  | zero =>
    have a0 : scWalks 0 = 1 := by decide
    have a1 : scWalks 1 = 6 := by decide
    rw [a0, a1]
    push_cast at o1 ⊢
    norm_num [g0] at o1 ⊢
    linarith
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have r : ((n : ℚ) + 2) ^ 3 * scWalks (n + 2)
        = 2 * (2 * n + 3) * (10 * (n + 1) ^ 2 + 10 * (n + 1) + 3) * scWalks (n + 1)
          - 36 * (n + 1) * (2 * n + 1) * (2 * n + 3) * scWalks n := by exact_mod_cast sc_rec n
    have hn : ((n : ℚ) + 2) ^ 3 ≠ 0 := by positivity
    refine mul_left_cancel₀ hn ?_
    have o := o3 n
    push_cast at o
    rw [show n + 1 + 1 = n + 2 from rfl, r, ← ih.1, ← ih.2]
    linear_combination ((36 : ℚ) ^ (n + 1)) * o

theorem coeff_diamond (h : IsHeun 4 (1 / 2) (1 / 2) (1 / 2) 1 (1 / 2) F) (n : ℕ) :
    16 ^ n * coeff n (F ^ 2) = (diamondWalks n : ℚ) := by
  have o := diamond_ode h
  have o1 := congrArg (coeff (0 + 1)) o
  have o3 (n : ℕ) := congrArg (coeff (n + 1 + 1)) o
  simp only [map_add, coeff_succ_X_mul, coeff_zero_X_mul, coeff_row, map_zero] at o1 o3
  have g0 := coeff_zero_sq h0
  suffices H : ∀ n, 16 ^ n * coeff n (F ^ 2) = (diamondWalks n : ℚ)
      ∧ 16 ^ (n + 1) * coeff (n + 1) (F ^ 2) = (diamondWalks (n + 1) : ℚ) from (H n).1
  intro n
  induction n with
  | zero =>
    have a0 : diamondWalks 0 = 1 := by decide
    have a1 : diamondWalks 1 = 4 := by decide
    rw [a0, a1]
    push_cast at o1 ⊢
    norm_num [g0] at o1 ⊢
    linarith
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have r : ((n : ℚ) + 2) ^ 3 * diamondWalks (n + 2)
        = 2 * (2 * n + 3) * (5 * (n + 2) ^ 2 - 5 * (n + 2) + 2) * diamondWalks (n + 1)
          - 64 * (n + 1) ^ 3 * diamondWalks n := by exact_mod_cast diamond_rec n
    have hn : ((n : ℚ) + 2) ^ 3 ≠ 0 := by positivity
    refine mul_left_cancel₀ hn ?_
    have o := o3 n
    push_cast at o
    rw [show n + 1 + 1 = n + 2 from rfl, r, ← ih.1, ← ih.2]
    linear_combination ((16 : ℚ) ^ (n + 2) / 8) * o

theorem coeff_bcc (h : IsHeun (-1) (-1 / 16) (1 / 4) (1 / 4) 1 (1 / 2) F) (n : ℕ) :
    64 ^ n * coeff n (F ^ 2) = (bccWalks n : ℚ) := by
  have o3 (n : ℕ) := congrArg (coeff (n + 1)) (bcc_ode h)
  simp only [map_add, coeff_succ_X_mul, coeff_row, map_zero] at o3
  induction n with
  | zero => rw [coeff_zero_sq h0, show bccWalks 0 = 1 by decide]; norm_num
  | succ n ih =>
    have r : ((n : ℚ) + 1) ^ 3 * bccWalks (n + 1) = 8 * (2 * n + 1) ^ 3 * bccWalks n := by exact_mod_cast bcc_rec n
    have hn : ((n : ℚ) + 1) ^ 3 ≠ 0 := by positivity
    refine mul_left_cancel₀ hn ?_
    have o := o3 n
    push_cast at o
    rw [r, ← ih]
    linear_combination (-(64 : ℚ) ^ (n + 1) / 8) * o

end Squares

/-! ## Over every commutative `ℚ`-algebra -/

theorem isUnit_param (n : ℕ) : IsUnit (((n : ℚ) + 1) * (n + 1)) := by
  rw [isUnit_iff_ne_zero]; positivity

theorem coeff_zero_heunSeries {R : Type*} [CommRing R] (a q α β γ δ : R) : coeff 0 (heunSeries a q α β γ δ) = 1 := by
  simp [heunSeries, heunCoeff]

/-- Transfer of a formula for the square from `ℚ` to every commutative `ℚ`-algebra. -/
theorem IsHeun.sq_of_rat {a q α β δ : ℚ} (ha : a ≠ 0) {w : ℕ → ℚ}
    (hw : ∀ n, coeff n (heunSeries a q α β 1 δ ^ 2) = w n) {R : Type*} [CommRing R] [Algebra ℚ R] {F : R⟦X⟧}
    (h : IsHeun (algebraMap ℚ R a) (algebraMap ℚ R q) (algebraMap ℚ R α) (algebraMap ℚ R β) (algebraMap ℚ R 1)
      (algebraMap ℚ R δ) F) :
    F ^ 2 = C (coeff 0 F ^ 2) * mk fun n => algebraMap ℚ R (w n) := by
  have ha' : IsUnit a := isUnit_iff_ne_zero.2 ha
  have h1 := h.eq_smul (ha'.map _) (fun n => by simpa using (isUnit_param n).map (algebraMap ℚ R))
  rw [← map_heunSeries ha' isUnit_param] at h1
  have h2 : PowerSeries.map (algebraMap ℚ R) (heunSeries a q α β 1 δ) ^ 2 = mk fun n => algebraMap ℚ R (w n) := by
    rw [← map_pow]; ext n; rw [coeff_map, hw, coeff_mk]
  rw [← h2]
  conv_lhs => rw [h1]
  rw [mul_pow, map_pow]

theorem isHeun_rat {a : ℚ} (ha : a ≠ 0) (q α β δ : ℚ) : IsHeun a q α β 1 δ (heunSeries a q α β 1 δ) :=
  isHeun_heunSeries (isUnit_iff_ne_zero.2 ha) isUnit_param

theorem coeff_sq_fcc (n : ℕ) : coeff n (heunSeries (-3) 0 (1 / 2) 1 1 (1 / 2) ^ 2) = (fccWalks n : ℚ) / 12 ^ n := by
  rw [eq_div_iff (by positivity), mul_comm]
  exact coeff_fcc (coeff_zero_heunSeries _ _ _ _ _ _) (isHeun_rat (by norm_num) _ _ _ _) n

theorem coeff_sq_sc (n : ℕ) : coeff n (heunSeries 9 (3 / 4) (1 / 4) (3 / 4) 1 (1 / 2) ^ 2) = (scWalks n : ℚ) / 36 ^ n := by
  rw [eq_div_iff (by positivity), mul_comm]
  exact coeff_sc (coeff_zero_heunSeries _ _ _ _ _ _) (isHeun_rat (by norm_num) _ _ _ _) n

theorem coeff_sq_diamond (n : ℕ) :
    coeff n (heunSeries 4 (1 / 2) (1 / 2) (1 / 2) 1 (1 / 2) ^ 2) = (diamondWalks n : ℚ) / 16 ^ n := by
  rw [eq_div_iff (by positivity), mul_comm]
  exact coeff_diamond (coeff_zero_heunSeries _ _ _ _ _ _) (isHeun_rat (by norm_num) _ _ _ _) n

theorem coeff_sq_bcc (n : ℕ) :
    coeff n (heunSeries (-1) (-1 / 16) (1 / 4) (1 / 4) 1 (1 / 2) ^ 2) = (bccWalks n : ℚ) / 64 ^ n := by
  rw [eq_div_iff (by positivity), mul_comm]
  exact coeff_bcc (coeff_zero_heunSeries _ _ _ _ _ _) (isHeun_rat (by norm_num) _ _ _ _) n

section Algebra

variable {R : Type*} [CommRing R] [Algebra ℚ R] {F : R⟦X⟧}

/-- **Guttmann 2010, equation (22), corrected**: the generating function of the closed walks on the
face-centred cubic lattice is the square of the Heun function `F(−3, 0; 1/2, 1, 1, 1/2)`.

Cited result: arxiv-1004.1435v1#equation:22 (generating function; last parameter corrected from `1`
to `1/2`) -/
theorem sq_fcc (h : IsHeun (-3) 0 (algebraMap ℚ R (1 / 2)) 1 1 (algebraMap ℚ R (1 / 2)) F) :
    F ^ 2 = C (coeff 0 F ^ 2) * mk fun n => algebraMap ℚ R (fccWalks n / 12 ^ n) :=
  IsHeun.sq_of_rat (a := -3) (q := 0) (β := 1) (by norm_num) coeff_sq_fcc
    (by simpa only [map_neg, map_ofNat, map_zero, map_one] using h)

/-- Guttmann 2010, equation (20): the simple cubic lattice, `F(9, 3/4; 1/4, 3/4, 1, 1/2)`. -/
theorem sq_sc (h : IsHeun 9 (algebraMap ℚ R (3 / 4)) (algebraMap ℚ R (1 / 4)) (algebraMap ℚ R (3 / 4)) 1
      (algebraMap ℚ R (1 / 2)) F) :
    F ^ 2 = C (coeff 0 F ^ 2) * mk fun n => algebraMap ℚ R (scWalks n / 36 ^ n) :=
  IsHeun.sq_of_rat (a := 9) (by norm_num) coeff_sq_sc (by simpa only [map_ofNat, map_one] using h)

/-- Guttmann 2010, equation (23): the diamond lattice, `F(4, 1/2; 1/2, 1/2, 1, 1/2)`. -/
theorem sq_diamond (h : IsHeun 4 (algebraMap ℚ R (1 / 2)) (algebraMap ℚ R (1 / 2)) (algebraMap ℚ R (1 / 2)) 1
      (algebraMap ℚ R (1 / 2)) F) :
    F ^ 2 = C (coeff 0 F ^ 2) * mk fun n => algebraMap ℚ R (diamondWalks n / 16 ^ n) :=
  IsHeun.sq_of_rat (a := 4) (by norm_num) coeff_sq_diamond (by simpa only [map_ofNat, map_one] using h)

/-- Guttmann 2010, equation (21), corrected: the body-centred cubic lattice, `₂F₁(1/4, 1/4; 1)`,
written as the Heun function `F(−1, −1/16; 1/4, 1/4, 1, 1/2)`; see `IsHeun.gauss`. -/
theorem sq_bcc (h : IsHeun (-1) (algebraMap ℚ R (-1 / 16)) (algebraMap ℚ R (1 / 4)) (algebraMap ℚ R (1 / 4)) 1
      (algebraMap ℚ R (1 / 2)) F) :
    F ^ 2 = C (coeff 0 F ^ 2) * mk fun n => algebraMap ℚ R (bccWalks n / 64 ^ n) :=
  IsHeun.sq_of_rat (a := -1) (by norm_num) coeff_sq_bcc (by simpa only [map_neg, map_one] using h)

end Algebra

/-! ## The misprint in equation (22) -/

/-- With the last parameter `1`, as printed in (22), the coefficient of `X³` is `13/324`; the walks
give `48/12³ = 1/36`. -/
theorem sq_fcc_as_printed_false :
    coeff 3 (heunSeries (-3) 0 (1 / 2) 1 1 1 ^ 2) ≠ (fccWalks 3 : ℚ) / 12 ^ 3 := by
  have hf : fccWalks 3 = 48 := by decide
  rw [hf, pow_two, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, heunSeries, coeff_mk, heunCoeff, mid, Ring.inverse_eq_inv']
  have e0 : heunCoeff (-3 : ℚ) 0 (1 / 2) 1 1 1 0 = 1 := rfl
  have e1 : heunCoeff (-3 : ℚ) 0 (1 / 2) 1 1 1 1 = 0 := by
    show Ring.inverse ((-3 : ℚ) * 1) * 0 = 0
    rw [mul_zero]
  try rw [e0, e1]
  norm_num

end Heun
