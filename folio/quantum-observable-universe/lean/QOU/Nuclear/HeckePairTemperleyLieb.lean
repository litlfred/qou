import MathlibExt.QuantumSixJ.SpinHalfHook

/-!
# A Hecke pair that kills the `q`-antisymmetriser is a Temperley–Lieb pair

Let `A` be an algebra over a commutative ring `R`, and `x y : R` with `x * y = 1` (so `x = q`,
`y = q⁻¹`).  Two elements `T₁ T₂ : A` form a *Hecke pair with vanishing antisymmetriser* when

* `Tᵢ² = (x - y) Tᵢ + 1` (the Hecke quadratic relation, eigenvalues `x` and `-y`), and
* `T₁T₂T₁ - x (T₁T₂ + T₂T₁) + x² (T₁ + T₂) - x³ = 0`, and the same with `T₂T₁T₂`.

The second relation says that the `q`-antisymmetriser on three strands acts by zero, which is the
defining relation of the Temperley–Lieb quotient of the Hecke algebra `H₃` (Jimbo 1986; Jones 1987,
§11; Goodman–de la Harpe–Jones 1989, §2.11).  Then `eᵢ = x - Tᵢ` is a Temperley–Lieb pair with loop
value `x + y`, so every lemma of `MathlibExt.QuantumSixJ.IsTLPair` (the cleared Jones–Wenzl and hook
idempotents) applies.

No division, no matrix, no real number: the statement is an identity in `A`.

-- Ref: jimbo1986 (Lett. Math. Phys. 11, 247–252); jones1987 (Ann. of Math. 126, §11)
-/

set_option autoImplicit false

namespace QOU.Nuclear

open MathlibExt.QuantumSixJ

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- A pair of Hecke generators on which the three-strand `q`-antisymmetriser vanishes.
`x` plays the role of `q` and `y` of `q⁻¹`. -/
structure IsHeckePairAntisymmZero (x y : R) (T₁ T₂ : A) : Prop where
  /-- `x y = 1`. -/
  unit : x * y = 1
  /-- `T₁² = (x - y) T₁ + 1`. -/
  quad₁ : T₁ * T₁ = (x - y) • T₁ + 1
  /-- `T₂² = (x - y) T₂ + 1`. -/
  quad₂ : T₂ * T₂ = (x - y) • T₂ + 1
  /-- The antisymmetriser written with `T₁T₂T₁` vanishes. -/
  antisymm₁ : T₁ * T₂ * T₁ - x • (T₁ * T₂ + T₂ * T₁) + (x * x) • (T₁ + T₂) - (x * x * x) • (1 : A) = 0
  /-- The antisymmetriser written with `T₂T₁T₂` vanishes. -/
  antisymm₂ : T₂ * T₁ * T₂ - x • (T₁ * T₂ + T₂ * T₁) + (x * x) • (T₁ + T₂) - (x * x * x) • (1 : A) = 0

namespace IsHeckePairAntisymmZero

variable {x y : R} {T₁ T₂ : A}

/-- The braid relation follows: both triple products equal the same expression. -/
theorem braid (h : IsHeckePairAntisymmZero x y T₁ T₂) : T₁ * T₂ * T₁ = T₂ * T₁ * T₂ := by
  have h₁ := h.antisymm₁
  have h₂ := h.antisymm₂
  have : T₁ * T₂ * T₁ - T₂ * T₁ * T₂ = 0 := by
    have := congrArg₂ (· - ·) h₁ h₂
    simp only [sub_zero] at this
    rw [← this]; abel
  exact sub_eq_zero.mp this

private theorem sq_aux (hxy : x * y = 1) {T : A} (hT : T * T = (x - y) • T + 1) :
    (x • (1 : A) - T) * (x • (1 : A) - T) = (x + y) • (x • (1 : A) - T) := by
  have e : (x • (1 : A) - T) * (x • (1 : A) - T)
      = (x * x) • (1 : A) - (2 * x) • T + T * T := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  have hA : (x * y) • (1 : A) = (1 : A) := by rw [hxy, one_smul]
  rw [e, hT]
  have k : (x * x) • (1 : A) - (2 * x) • T + ((x - y) • T + 1) - (x + y) • (x • (1 : A) - T)
      = (1 : A) - (x * y) • (1 : A) := by module
  rw [hA, sub_self] at k
  exact sub_eq_zero.mp k

private theorem triple_aux (hxy : x * y = 1) {S T : A} (hS : S * S = (x - y) • S + 1)
    (hz : S * T * S - x • (S * T + T * S) + (x * x) • (S + T) - (x * x * x) • (1 : A) = 0) :
    (x • (1 : A) - S) * (x • (1 : A) - T) * (x • (1 : A) - S) = x • (1 : A) - S := by
  have e : (x • (1 : A) - S) * (x • (1 : A) - T) * (x • (1 : A) - S)
      = (x * x * x) • (1 : A) - (2 * (x * x)) • S - (x * x) • T + x • (S * T + T * S)
        + x • (S * S) - S * T * S := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, mul_assoc]
    module
  have hA : (x * y) • S = S := by rw [hxy, one_smul]
  rw [e, hS]
  have k : (x * x * x) • (1 : A) - (2 * (x * x)) • S - (x * x) • T + x • (S * T + T * S)
        + x • ((x - y) • S + 1) - S * T * S - (x • (1 : A) - S)
      = -(S * T * S - x • (S * T + T * S) + (x * x) • (S + T) - (x * x * x) • (1 : A))
        - ((x * y) • S - S) := by module
  rw [hz, hA, sub_self, neg_zero, sub_zero] at k
  exact sub_eq_zero.mp k

/-- **Hecke to Temperley–Lieb.**  `eᵢ = x - Tᵢ` is a Temperley–Lieb pair with loop value `x + y`. -/
theorem isTLPair (h : IsHeckePairAntisymmZero x y T₁ T₂) :
    IsTLPair (x + y) (x • (1 : A) - T₁) (x • (1 : A) - T₂) where
  sq₁ := sq_aux h.unit h.quad₁
  sq₂ := sq_aux h.unit h.quad₂
  mul₁ := triple_aux h.unit h.quad₁ h.antisymm₁
  mul₂ := triple_aux h.unit h.quad₂ (by
    have := h.antisymm₂
    rw [← this]; simp only [add_comm (T₂ * T₁) (T₁ * T₂), add_comm T₂ T₁])

end IsHeckePairAntisymmZero

end QOU.Nuclear
