/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.EightfoldWay.FlavourEvenPartLevel

/-!
# Nothing on main forces "no nontrivial invertible object" for flavour: the Ising counterexample

Question (Dec 26 2026): does anything on main force the flavour category to have no nontrivial
invertible simple object, the premise that, on the standing hypotheses of
`FlavourLevelSelection`, is equivalent to an odd twist order and forces conductor 7
(`FlavourOddConductorPremise`)? Audit: `docs/audits/2026-12-26-flavour-no-invertible-independence.md`.

**Answer: no.** Main's axioms constrain `V` and the colour fundamental `W`; flavour enters only
as the `B₃` representation of the standing hypotheses (3-dimensional, irreducible, finite
projective image, not projectively self-dual up to a character). The Ising modular data meet
all of them and have an invertible simple `ψ`:
* `ising_braid`: `σ₁ ↦ T = diag(1, ζ, −1)`, `σ₂ ↦ S T S` satisfy the braid relation, over any
  commutative ring with `ζ⁸ = −1` and `2h = 1` (`ζ = e^{2πi/16}`, `h = 1/2`,
  `S = h·[[1, r, 1], [r, 0, −r], [1, −r, 1]]`, `r = ζ² − ζ⁶ = √2`); `ising_S_sq`: `S² = 1`;
* `ising_commutant_scalar`: anything commuting with `T` and `S` is a scalar (irreducible);
* `ising_not_dual_up_to_character`: `T` is not isospectral to `μ·T⁻¹` for any `μ` (first two
  power sums), so the representation is not projectively self-dual up to a character of `B₃`;
* `ising_conductor_sixteen`: `ζ¹⁶ = 1` and `T⁸ = diag(1, −1, 1)` is not scalar: conductor 16,
  even, as `FlavourOddConductorPremise` predicts for the imprimitive case;
* `ising_psi_invertible`: `S_{𝟙ψ} = S_{𝟙𝟙}`, so `d_ψ = 1`: `ψ` is invertible.
* `ising_image_finite`: in the basis `e₀ ± e₂, r e₁` both generators are monomial with entries
  powers of `ζ`, so the image is finite (at most `6·16³`; numerically 3072, projectively 384).

Within hypothesis (E) (flavour = integer-spin part of `SU(2)_k`, rank 3) the level-4 case is a
second counterexample (`level_four_counterexample`): rank 3 with `L₄` invertible. It is excluded
exactly by asking the flavour category to be modular, since `L₄` is transparent there
(`level_four_top_transparent`, Müger centre non-trivial); main does not ask that. The colour
condensation clause puts colour at level 4 but does not forbid flavour from sharing that level.

Tier: proved (all statements above). No measured input; nothing adopted.
-/

namespace QOU.EightfoldWay.FlavourNoInvertibleIndependence

/-- A 3×3 array of ring elements, row-major (not Mathlib's `Matrix`). -/
@[ext] structure M3 (R : Type*) where
  a00 : R
  a01 : R
  a02 : R
  a10 : R
  a11 : R
  a12 : R
  a20 : R
  a21 : R
  a22 : R

variable {R : Type*} [CommRing R] (ζ h : R)

/-- Product of 3×3 arrays. -/
def mul (X Y : M3 R) : M3 R := ⟨X.a00 * Y.a00 + X.a01 * Y.a10 + X.a02 * Y.a20, X.a00 * Y.a01 + X.a01 * Y.a11 + X.a02 * Y.a21, X.a00 * Y.a02 + X.a01 * Y.a12 + X.a02 * Y.a22, X.a10 * Y.a00 + X.a11 * Y.a10 + X.a12 * Y.a20, X.a10 * Y.a01 + X.a11 * Y.a11 + X.a12 * Y.a21, X.a10 * Y.a02 + X.a11 * Y.a12 + X.a12 * Y.a22, X.a20 * Y.a00 + X.a21 * Y.a10 + X.a22 * Y.a20, X.a20 * Y.a01 + X.a21 * Y.a11 + X.a22 * Y.a21, X.a20 * Y.a02 + X.a21 * Y.a12 + X.a22 * Y.a22⟩

/-- The identity. -/
def one : M3 R := ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

/-- Ising twist `T = diag(1, θ_σ, θ_ψ) = diag(1, ζ, −1)`. -/
def Tm : M3 R := ⟨1, 0, 0, 0, ζ, 0, 0, 0, -1⟩

/-- Ising `S`-matrix with `h = 1/2`, `r = ζ² − ζ⁶ = √2`. -/
def Sm : M3 R :=
  ⟨h, h * (ζ ^ 2 - ζ ^ 6), h, h * (ζ ^ 2 - ζ ^ 6), 0, -(h * (ζ ^ 2 - ζ ^ 6)),
    h, -(h * (ζ ^ 2 - ζ ^ 6)), h⟩

/-- `σ₂ ↦ S T S`. -/
def sig2 : M3 R := mul (Sm ζ h) (mul (Tm ζ) (Sm ζ h))

variable {ζ h}

/-- **Braid relation.** -/
theorem ising_braid (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) :
    mul (mul (Tm ζ) (sig2 ζ h)) (Tm ζ) = mul (mul (sig2 ζ h) (Tm ζ)) (sig2 ζ h) := by
  ext
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (-4*h^4*ζ^5 + 8*h^4*ζ + h^2*ζ^5 - 2*h^2*ζ) * hz + (-4*h^3*ζ - 2*h^2*ζ) * hh
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (4*h^4*ζ^11 - 12*h^4*ζ^7 + 8*h^4*ζ^3) * hz + (4*h^3*ζ^7 - 4*h^3*ζ^3 + 2*h^2*ζ^7 - 2*h^2*ζ^3) * hh
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (-4*h^4*ζ^5 + 8*h^4*ζ + h^2*ζ^5 - 2*h^2*ζ) * hz + (-4*h^3*ζ - 2*h^2*ζ) * hh
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (4*h^4*ζ^11 - 12*h^4*ζ^7 + 8*h^4*ζ^3) * hz + (4*h^3*ζ^7 - 4*h^3*ζ^3 + 2*h^2*ζ^7 - 2*h^2*ζ^3) * hh
  · simp only [mul, Tm, Sm, sig2]
    ring
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (-4*h^4*ζ^11 + 12*h^4*ζ^7 - 8*h^4*ζ^3) * hz + (-4*h^3*ζ^7 + 4*h^3*ζ^3 - 2*h^2*ζ^7 + 2*h^2*ζ^3) * hh
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (-4*h^4*ζ^5 + 8*h^4*ζ + h^2*ζ^5 - 2*h^2*ζ) * hz + (-4*h^3*ζ - 2*h^2*ζ) * hh
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (-4*h^4*ζ^11 + 12*h^4*ζ^7 - 8*h^4*ζ^3) * hz + (-4*h^3*ζ^7 + 4*h^3*ζ^3 - 2*h^2*ζ^7 + 2*h^2*ζ^3) * hh
  · simp only [mul, Tm, Sm, sig2]
    linear_combination (-4*h^4*ζ^5 + 8*h^4*ζ + h^2*ζ^5 - 2*h^2*ζ) * hz + (-4*h^3*ζ - 2*h^2*ζ) * hh

/-- `S² = 1`. -/
theorem ising_S_sq (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) : mul (Sm ζ h) (Sm ζ h) = one := by
  ext
  · simp only [mul, Sm, one]
    linear_combination (h^2*ζ^4 - 2*h^2) * hz + (2*h + 1) * hh
  · simp only [mul, Sm, one]
    ring
  · simp only [mul, Sm, one]
    linear_combination (-h^2*ζ^4 + 2*h^2) * hz
  · simp only [mul, Sm, one]
    ring
  · simp only [mul, Sm, one]
    linear_combination (2*h^2*ζ^4 - 4*h^2) * hz + (2*h + 1) * hh
  · simp only [mul, Sm, one]
    ring
  · simp only [mul, Sm, one]
    linear_combination (-h^2*ζ^4 + 2*h^2) * hz
  · simp only [mul, Sm, one]
    ring
  · simp only [mul, Sm, one]
    linear_combination (h^2*ζ^4 - 2*h^2) * hz + (2*h + 1) * hh

/-- `ψ` is invertible: `S_{𝟙ψ} = S_{𝟙𝟙}`. -/
theorem ising_psi_invertible : (Sm ζ h).a02 = (Sm ζ h).a00 := rfl

/-- Conductor 16: `ζ¹⁶ = 1`, while `T⁸ = diag(1, ζ⁸, 1) = diag(1, −1, 1)` is not scalar. -/
theorem ising_conductor_sixteen [Nontrivial R] (hz : ζ ^ 8 = -1) (h2 : IsUnit (2 : R)) :
    ζ ^ 16 = 1 ∧ ζ ^ 8 ≠ 1 := by
  refine ⟨by linear_combination (ζ ^ 8 - 1) * hz, fun h1 => ?_⟩
  have : (2 : R) = 0 := by linear_combination -h1 + hz
  exact h2.ne_zero this

/-- **Not projectively self-dual up to a character.** A character `λ` of `B₃` sends `σ₁` to some
`μ`; `W* ≅ W ⊗ λ` would make `T` isospectral to `μ T⁻¹ = diag(μ, μζ¹⁵, −μ)`, so their first two
power sums would agree. They cannot. -/
theorem ising_not_dual_up_to_character [Nontrivial R] (hz : ζ ^ 8 = -1) (h2 : IsUnit (2 : R))
    (μ : R) :
    ¬ (μ * (1 + ζ ^ 15 + -1) = 1 + ζ + -1 ∧
        μ ^ 2 * (1 + ζ ^ 30 + 1) = 1 + ζ ^ 2 + 1) := by
  rintro ⟨h1, h2'⟩
  have hμ : μ = ζ ^ 2 := by linear_combination ζ * h1 - μ * (ζ ^ 8 - 1) * hz
  subst hμ
  have h4 : 2 * (ζ ^ 4 - 1) = 0 := by
    linear_combination h2' - ζ ^ 2 * (ζ ^ 8 - 1) * (ζ ^ 16 + 1) * hz
  have h4' : ζ ^ 4 - 1 = 0 := (h2.mul_right_eq_zero).mp h4
  have : (2 : R) = 0 := by linear_combination hz - (ζ ^ 4 + 1) * h4'
  exact h2.ne_zero this

/-- **Irreducible: the commutant is scalar.** -/
theorem ising_commutant_scalar (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) (X : M3 R)
    (hT : mul X (Tm ζ) = mul (Tm ζ) X) (hS : mul X (Sm ζ h) = mul (Sm ζ h) X) :
    X = ⟨X.a00, 0, 0, 0, X.a00, 0, 0, 0, X.a00⟩ := by
  have h2 : IsUnit (2 : R) := IsUnit.of_mul_eq_one (a := _) h hh
  have hhu : IsUnit h := IsUnit.of_mul_eq_one (a := _) 2 (by linear_combination hh)
  have u1 : IsUnit (ζ - 1) := isUnit_of_mul_isUnit_left (y := -(ζ^7 + ζ^6 + ζ^5 + ζ^4 + ζ^3 + ζ^2 + ζ + 1))
    (by rw [show (ζ - 1) * -(ζ^7 + ζ^6 + ζ^5 + ζ^4 + ζ^3 + ζ^2 + ζ + 1) = 2 by linear_combination (-1 : R) * hz]; exact h2)
  have u2 : IsUnit (ζ + 1) := isUnit_of_mul_isUnit_left (y := -ζ^7 + ζ^6 - ζ^5 + ζ^4 - ζ^3 + ζ^2 - ζ + 1)
    (by rw [show (ζ + 1) * (-ζ^7 + ζ^6 - ζ^5 + ζ^4 - ζ^3 + ζ^2 - ζ + 1) = 2 by linear_combination (-1 : R) * hz]; exact h2)
  have ur : IsUnit (ζ ^ 2 - ζ ^ 6) := isUnit_of_mul_isUnit_left (y := ζ ^ 2 - ζ ^ 6)
    (by rw [show (ζ ^ 2 - ζ ^ 6) * (ζ ^ 2 - ζ ^ 6) = 2 by linear_combination (ζ ^ 4 - 2) * hz]; exact h2)
  have t01 := congrArg M3.a01 hT; have t02 := congrArg M3.a02 hT; have t10 := congrArg M3.a10 hT
  have t12 := congrArg M3.a12 hT; have t20 := congrArg M3.a20 hT; have t21 := congrArg M3.a21 hT
  simp only [mul, Tm] at t01 t02 t10 t12 t20 t21
  have x01 : X.a01 = 0 := u1.mul_right_eq_zero.mp (by linear_combination t01)
  have x10 : X.a10 = 0 := u1.mul_right_eq_zero.mp (by linear_combination -t10)
  have x02 : X.a02 = 0 := h2.mul_right_eq_zero.mp (by linear_combination -t02)
  have x20 : X.a20 = 0 := h2.mul_right_eq_zero.mp (by linear_combination t20)
  have x12 : X.a12 = 0 := u2.mul_right_eq_zero.mp (by linear_combination -t12)
  have x21 : X.a21 = 0 := u2.mul_right_eq_zero.mp (by linear_combination t21)
  have s01 := congrArg M3.a01 hS; have s02 := congrArg M3.a02 hS
  simp only [mul, Sm, x01, x10, x02, x20, x12, x21] at s01 s02
  have hru : IsUnit (h * (ζ ^ 2 - ζ ^ 6)) := hhu.mul ur
  have d11 : X.a11 = X.a00 := by
    have := hru.mul_right_eq_zero.mp (show h * (ζ ^ 2 - ζ ^ 6) * (X.a11 - X.a00) = 0 by
      linear_combination -s01)
    linear_combination this
  have d22 : X.a22 = X.a00 := by
    have := hhu.mul_right_eq_zero.mp (show h * (X.a22 - X.a00) = 0 by linear_combination -s02)
    linear_combination this
  ext <;> simp [x01, x10, x02, x20, x12, x21, d11, d22]

/-- **Within (E), level 4 is a counterexample**: rank 3, and `L₄` is invertible. It is excluded only
by modularity (`FlavourEvenPartLevel.level_four_top_transparent`). -/
theorem level_four_counterexample :
    (FlavourEvenPartLevel.evenLabels 4).card = 3 ∧ FlavourEvenPartLevel.IsInvertible 4 4 :=
  ⟨by decide, FlavourEvenPartLevel.level_four_has_invertible⟩

/-! ## Finite image: a monomial basis

In the basis `f₁ = e₀ + e₂`, `f₂ = e₀ − e₂`, `f₃ = r e₁` both generators are monomial with entries in
`{1, ζ}`: `σ₁ ↦ [[0,1,0],[1,0,0],[0,0,ζ]]` and `σ₂ ↦ [[0,0,1],[0,ζ,0],[1,0,0]]`. Every word is then
`P · (monomial matrix with entries powers of ζ) · P⁻¹`, and there are at most `3! · 16³` of those. -/

theorem mul_assoc' (X Y Z : M3 R) : mul (mul X Y) Z = mul X (mul Y Z) := by
  ext <;> simp only [mul] <;> ring

variable (ζ h) in
/-- Change of basis, columns `f₁, f₂, f₃`. -/
def Pm : M3 R := ⟨1, 1, 0, 0, 0, ζ ^ 2 - ζ ^ 6, 1, -1, 0⟩

variable (ζ h) in
/-- Its inverse. -/
def Qm : M3 R := ⟨h, 0, h, h, 0, -h, 0, h * (ζ ^ 2 - ζ ^ 6), 0⟩

variable (ζ) in
/-- `σ₁` in the monomial basis. -/
def Am : M3 R := ⟨0, 1, 0, 1, 0, 0, 0, 0, ζ⟩

variable (ζ) in
/-- `σ₂` in the monomial basis. -/
def Bm : M3 R := ⟨0, 0, 1, 0, ζ, 0, 1, 0, 0⟩

theorem conj_T : mul (Tm ζ) (Pm ζ) = mul (Pm ζ) (Am ζ) := by
  ext <;> simp only [mul, Tm, Pm, Am] <;> ring

theorem conj_sig2 (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) :
    mul (sig2 ζ h) (Pm ζ) = mul (Pm ζ) (Bm ζ) := by
  ext
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    ring
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    linear_combination (2*h^2*ζ^5 - 4*h^2*ζ) * hz + (2*h*ζ + ζ) * hh
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    linear_combination (2*h^2*ζ^4 - 4*h^2) * hz + (2*h + 1) * hh
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    linear_combination (-2*h*ζ^6 + 2*h*ζ^2 - ζ^6 + ζ^2) * hh
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    ring
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    ring
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    ring
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    linear_combination (-2*h^2*ζ^5 + 4*h^2*ζ) * hz + (-2*h*ζ - ζ) * hh
  · simp only [sig2, mul, Tm, Sm, Pm, Bm]
    linear_combination (2*h^2*ζ^4 - 4*h^2) * hz + (2*h + 1) * hh

theorem P_mul_Q (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) : mul (Pm ζ) (Qm ζ h) = one := by
  ext
  · simp only [mul, Pm, Qm, one]
    linear_combination (1) * hh
  · simp only [mul, Pm, Qm, one]
    ring
  · simp only [mul, Pm, Qm, one]
    ring
  · simp only [mul, Pm, Qm, one]
    ring
  · simp only [mul, Pm, Qm, one]
    linear_combination (h*ζ^4 - 2*h) * hz + (1) * hh
  · simp only [mul, Pm, Qm, one]
    ring
  · simp only [mul, Pm, Qm, one]
    ring
  · simp only [mul, Pm, Qm, one]
    ring
  · simp only [mul, Pm, Qm, one]
    linear_combination (1) * hh

theorem mul_one' (X : M3 R) : mul X one = X := by
  ext <;> simp only [mul, one] <;> ring

variable (ζ h) in
/-- Positive braid words in `σ₁, σ₂` (`true ↦ σ₁`). Inverses are positive powers, since
`σ₁¹⁶ = σ₂¹⁶ = 1`, so these words exhaust the image. -/
def evalW : List Bool → M3 R
  | [] => one
  | b :: w => mul (if b then Tm ζ else sig2 ζ h) (evalW w)

variable (ζ) in
/-- The same words in the monomial basis. -/
def evalM : List Bool → M3 R
  | [] => one
  | b :: w => mul (if b then Am ζ else Bm ζ) (evalM w)

theorem one_mul' (X : M3 R) : mul one X = X := by
  ext <;> simp only [mul, one] <;> ring

theorem evalW_conj (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) (w : List Bool) :
    mul (evalW ζ h w) (Pm ζ) = mul (Pm ζ) (evalM ζ w) := by
  induction w with
  | nil => simp only [evalW, evalM, one_mul', mul_one']
  | cons b w ih =>
    simp only [evalW, evalM]
    rw [mul_assoc', ih, ← mul_assoc', ← mul_assoc']
    cases b
    · simp only [Bool.false_eq_true, if_false]; rw [conj_sig2 hz hh]
    · simp only [if_true]; rw [conj_T]

/-- Entry accessor. -/
def ent (X : M3 R) : Fin 3 → Fin 3 → R :=
  ![![X.a00, X.a01, X.a02], ![X.a10, X.a11, X.a12], ![X.a20, X.a21, X.a22]]

theorem ext_ent {X Y : M3 R} (hXY : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  M3.ext (hXY 0 0) (hXY 0 1) (hXY 0 2) (hXY 1 0) (hXY 1 1) (hXY 1 2) (hXY 2 0) (hXY 2 1) (hXY 2 2)

theorem ent_mul (X Y : M3 R) (i j : Fin 3) :
    ent (mul X Y) i j = ∑ k, ent X i k * ent Y k j := by
  fin_cases i <;> fin_cases j <;> simp [ent, mul, Fin.sum_univ_three]

variable (ζ) in
/-- The monomial matrix with permutation `π` and entries `ζ^(k i)`. -/
def mono (π : Equiv.Perm (Fin 3)) (k : Fin 3 → Fin 16) : M3 R :=
  ⟨if π 0 = 0 then ζ ^ (k 0 : ℕ) else 0, if π 0 = 1 then ζ ^ (k 0 : ℕ) else 0,
   if π 0 = 2 then ζ ^ (k 0 : ℕ) else 0, if π 1 = 0 then ζ ^ (k 1 : ℕ) else 0,
   if π 1 = 1 then ζ ^ (k 1 : ℕ) else 0, if π 1 = 2 then ζ ^ (k 1 : ℕ) else 0,
   if π 2 = 0 then ζ ^ (k 2 : ℕ) else 0, if π 2 = 1 then ζ ^ (k 2 : ℕ) else 0,
   if π 2 = 2 then ζ ^ (k 2 : ℕ) else 0⟩

theorem ent_mono (π : Equiv.Perm (Fin 3)) (k : Fin 3 → Fin 16) (i j : Fin 3) :
    ent (mono ζ π k) i j = if π i = j then ζ ^ (k i : ℕ) else 0 := by
  fin_cases i <;> fin_cases j <;> rfl

theorem pow_mod16 (hz : ζ ^ 8 = -1) (n : ℕ) : ζ ^ n = ζ ^ (n % 16) := by
  have h16 : ζ ^ 16 = 1 := by linear_combination (ζ ^ 8 - 1) * hz
  conv_lhs => rw [← Nat.div_add_mod n 16, pow_add, pow_mul, h16, one_pow, one_mul]

theorem mono_mul (hz : ζ ^ 8 = -1) (π ρ : Equiv.Perm (Fin 3)) (k l : Fin 3 → Fin 16) :
    mul (mono ζ π k) (mono ζ ρ l) = mono ζ (π.trans ρ) (fun i => k i + l (π i)) := by
  refine ext_ent fun i j => ?_
  rw [ent_mul, Finset.sum_eq_single (π i)
    (fun b _ hb => by rw [ent_mono, if_neg (Ne.symm hb), zero_mul]) (by simp)]
  rw [ent_mono, ent_mono, ent_mono, if_pos rfl, Equiv.trans_apply]
  split_ifs
  · rw [Fin.val_add, ← pow_mod16 hz, pow_add]
  · rw [mul_zero]

theorem Am_mono : Am ζ = mono ζ (Equiv.swap 0 1) ![0, 0, 1] := by
  ext <;> simp [Am, mono, Equiv.swap_apply_def]

theorem Bm_mono : Bm ζ = mono ζ (Equiv.swap 0 2) ![0, 1, 0] := by
  ext <;> simp [Bm, mono, Equiv.swap_apply_def]

theorem one_mono : (one : M3 R) = mono ζ 1 0 := by
  ext <;> simp [one, mono]

theorem evalM_mono (hz : ζ ^ 8 = -1) (w : List Bool) :
    ∃ π k, evalM ζ w = mono ζ π k := by
  induction w with
  | nil => exact ⟨1, 0, one_mono⟩
  | cons b w ih =>
    obtain ⟨π, k, hk⟩ := ih
    cases b
    · exact ⟨_, _, by simp only [evalM, Bool.false_eq_true, if_false]; rw [hk, Bm_mono, mono_mul hz]⟩
    · exact ⟨_, _, by simp only [evalM, if_true]; rw [hk, Am_mono, mono_mul hz]⟩

/-- **Finite image.** The Ising braid group image is finite (at most `6 · 16³` elements; the
exact order, 3072 with scalars and 384 projectively, is not needed). -/
theorem ising_image_finite (hz : ζ ^ 8 = -1) (hh : 2 * h = 1) :
    (Set.range (evalW ζ h)).Finite := by
  refine (Set.finite_range (fun pk : Equiv.Perm (Fin 3) × (Fin 3 → Fin 16) =>
    mul (mul (Pm ζ) (mono ζ pk.1 pk.2)) (Qm ζ h))).subset ?_
  rintro _ ⟨w, rfl⟩
  obtain ⟨π, k, hk⟩ := evalM_mono hz w
  refine ⟨(π, k), ?_⟩
  simp only
  rw [← hk, ← evalW_conj hz hh, mul_assoc', P_mul_Q hz hh, mul_one']

end QOU.EightfoldWay.FlavourNoInvertibleIndependence
