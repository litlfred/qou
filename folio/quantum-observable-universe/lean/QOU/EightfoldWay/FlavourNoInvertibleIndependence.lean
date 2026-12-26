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
Finite projective image (order 384) is cited from the #15641 probe, not formalised.

Within hypothesis (E) (flavour = integer-spin part of `SU(2)_k`, rank 3) the level-4 case is a
second counterexample (`level_four_counterexample`): rank 3 with `L₄` invertible. It is excluded
exactly by asking the flavour category to be modular, since `L₄` is transparent there
(`level_four_top_transparent`, Müger centre non-trivial); main does not ask that. The colour
condensation clause puts colour at level 4 but does not forbid flavour from sharing that level.

Tier: proved (all statements above except the finite image). No measured input; nothing adopted.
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
  have h2 : IsUnit (2 : R) := isUnit_of_mul_eq_one _ h hh
  have hhu : IsUnit h := isUnit_of_mul_eq_one _ 2 (by linear_combination hh)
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

end QOU.EightfoldWay.FlavourNoInvertibleIndependence
