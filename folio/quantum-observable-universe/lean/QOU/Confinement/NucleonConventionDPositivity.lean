import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Confinement.NucleonConventionDPositivity — Algebraic Convention-D Gram Radical & Nucleon LP Positivity

Division-free formalization over `[CommRing R]` and `[IsStrictOrderedRing R]`
resolving beans `qou-jqjx` and `qou-9b3p` (`qou-etfq`):

1. `gramDScaled`: the exact 6×6 `H₃(q)` bilinear Markov–Gram matrix under
   canonical level-2 parameter `z = q³/(q²+1)` and `tr_M(σ₀σ₁σ₀) = ħ z² + z`,
   cleared of its strictly positive common denominator `(q² + 1)²`.
2. `gramDScaled_mulVec_radical_eq_zero`: over any `[CommRing R]`, the
   alternating length vector `radicalVecScaled q = (q³, -q², -q², q, q, -1)`
   lies identically in `ker(gramDScaled q)` (`y_{(1³)} = 0`).
3. `subword_sigma0_inv_pos` and `subword_b3_unit_pos`: for every `0 < q`,
   both the down-quark crossing `σ₀⁻¹ = σ₀ - ħ` and the single Borromean
   sub-unit `σ₀σ₁⁻¹` have strictly positive `G(q) x` in all 6 channels.
4. `bareProtonLeft_pos`, `bareNeutronLeft_pos`, `bareProtonRight_pos`, and
   `bareNeutronRight_pos`: for every `q` with `0 < q`, `1 ≤ q²`, and
   `2 * q² ≤ 3` (covering `q ∈ [1, √(3/2)]`, hence the entire physical
   aether window `q₀ ≈ 1.1100`), all 6 Frobenius channels of both the bare
   9-crossing proton and bare 9-crossing neutron are strictly positive
   under both left and right typed-crossing multiplication.
-/

set_option autoImplicit false

namespace QOU.Confinement

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- Exact `(q² + 1)²`-cleared canonical `H₃(q)` bilinear Gram matrix
on the normal-form basis `(1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)`. -/
def gramDScaled (q : R) : Fin 6 → Fin 6 → R
  | ⟨0, _⟩, ⟨0, _⟩ => q ^ 4 + 2 * q ^ 2 + 1
  | ⟨0, _⟩, ⟨1, _⟩ => q ^ 5 + q ^ 3
  | ⟨0, _⟩, ⟨2, _⟩ => q ^ 5 + q ^ 3
  | ⟨0, _⟩, ⟨3, _⟩ => q ^ 6
  | ⟨0, _⟩, ⟨4, _⟩ => q ^ 6
  | ⟨0, _⟩, ⟨5, _⟩ => q ^ 7 + q ^ 3
  | ⟨1, _⟩, ⟨0, _⟩ => q ^ 5 + q ^ 3
  | ⟨1, _⟩, ⟨1, _⟩ => q ^ 6 + q ^ 4 + q ^ 2 + 1
  | ⟨1, _⟩, ⟨2, _⟩ => q ^ 6
  | ⟨1, _⟩, ⟨3, _⟩ => q ^ 7 + q ^ 3
  | ⟨1, _⟩, ⟨4, _⟩ => q ^ 7 + q ^ 3
  | ⟨1, _⟩, ⟨5, _⟩ => q ^ 8 + q ^ 4 - q ^ 2
  | ⟨2, _⟩, ⟨0, _⟩ => q ^ 5 + q ^ 3
  | ⟨2, _⟩, ⟨1, _⟩ => q ^ 6
  | ⟨2, _⟩, ⟨2, _⟩ => q ^ 6 + q ^ 4 + q ^ 2 + 1
  | ⟨2, _⟩, ⟨3, _⟩ => q ^ 7 + q ^ 3
  | ⟨2, _⟩, ⟨4, _⟩ => q ^ 7 + q ^ 3
  | ⟨2, _⟩, ⟨5, _⟩ => q ^ 8 + q ^ 4 - q ^ 2
  | ⟨3, _⟩, ⟨0, _⟩ => q ^ 6
  | ⟨3, _⟩, ⟨1, _⟩ => q ^ 7 + q ^ 3
  | ⟨3, _⟩, ⟨2, _⟩ => q ^ 7 + q ^ 3
  | ⟨3, _⟩, ⟨3, _⟩ => q ^ 8 + q ^ 4 - q ^ 2
  | ⟨3, _⟩, ⟨4, _⟩ => q ^ 8 + 2 * q ^ 4 + 1
  | ⟨3, _⟩, ⟨5, _⟩ => q ^ 9 + q ^ 5 - q ^ 3 + q
  | ⟨4, _⟩, ⟨0, _⟩ => q ^ 6
  | ⟨4, _⟩, ⟨1, _⟩ => q ^ 7 + q ^ 3
  | ⟨4, _⟩, ⟨2, _⟩ => q ^ 7 + q ^ 3
  | ⟨4, _⟩, ⟨3, _⟩ => q ^ 8 + 2 * q ^ 4 + 1
  | ⟨4, _⟩, ⟨4, _⟩ => q ^ 8 + q ^ 4 - q ^ 2
  | ⟨4, _⟩, ⟨5, _⟩ => q ^ 9 + q ^ 5 - q ^ 3 + q
  | ⟨5, _⟩, ⟨0, _⟩ => q ^ 7 + q ^ 3
  | ⟨5, _⟩, ⟨1, _⟩ => q ^ 8 + q ^ 4 - q ^ 2
  | ⟨5, _⟩, ⟨2, _⟩ => q ^ 8 + q ^ 4 - q ^ 2
  | ⟨5, _⟩, ⟨3, _⟩ => q ^ 9 + q ^ 5 - q ^ 3 + q
  | ⟨5, _⟩, ⟨4, _⟩ => q ^ 9 + q ^ 5 - q ^ 3 + q
  | ⟨5, _⟩, ⟨5, _⟩ => q ^ 10 + q ^ 6 + 2 * q ^ 2

/-- Exact `q³`-cleared radical generator `(q³, -q², -q², q, q, -1)`
corresponding to `(-q⁻¹)^{ℓ(w)}` on `(1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)`. -/
def radicalVecScaled (q : R) : Fin 6 → R
  | ⟨0, _⟩ => q ^ 3
  | ⟨1, _⟩ => -(q ^ 2)
  | ⟨2, _⟩ => -(q ^ 2)
  | ⟨3, _⟩ => q
  | ⟨4, _⟩ => q
  | ⟨5, _⟩ => -1

private lemma sum_fin6 {M : Type*} [AddCommMonoid M] (f : Fin 6 → M) :
    ∑ j : Fin 6, f j =
      f ⟨0, by decide⟩ + f ⟨1, by decide⟩ + f ⟨2, by decide⟩ +
      f ⟨3, by decide⟩ + f ⟨4, by decide⟩ + f ⟨5, by decide⟩ := by
  rw [Fin.sum_univ_six]; rfl

/-- **Exact radical annihilation (`y_{(1³)} = 0`).** Over any commutative ring `R`,
`radicalVecScaled q` lies identically in the kernel of `gramDScaled q`. -/
theorem gramDScaled_mulVec_radical_eq_zero (q : R) (i : Fin 6) :
    ∑ j : Fin 6, gramDScaled q i j * radicalVecScaled q j = 0 := by
  rw [sum_fin6]
  fin_cases i <;> dsimp [gramDScaled, radicalVecScaled] <;> ring

/-- `q`-cleared coordinate vector of `σ₀⁻¹ = σ₀ - (q - q⁻¹) = q⁻¹((-q²+1)·1 + q·σ₀)`. -/
def sigma0InvVecScaled (q : R) : Fin 6 → R
  | ⟨0, _⟩ => -(q ^ 2) + 1
  | ⟨1, _⟩ => q
  | _ => 0

/-- `q`-cleared coordinate vector of the single Borromean unit
`σ₀σ₁⁻¹ = σ₀(σ₁ - (q - q⁻¹)) = q⁻¹(-(q² - 1)·σ₀ + q·σ₀σ₁)`. -/
def b3UnitVecScaled (q : R) : Fin 6 → R
  | ⟨1, _⟩ => -(q ^ 2) + 1
  | ⟨3, _⟩ => q
  | _ => 0

/-- Exact `4 q⁸`-cleared normal-form vector `bareProtonLeftVecScaled`. -/
def bareProtonLeftVecScaled (q : R) : Fin 6 → R
  | ⟨0, _⟩ => q ^ 15 - 6 * q ^ 13 + 14 * q ^ 11 - 21 * q ^ 9 + 21 * q ^ 7 - 14 * q ^ 5 + 6 * q ^ 3 - q
  | ⟨1, _⟩ => q ^ 16 - 4 * q ^ 14 + 10 * q ^ 12 - 17 * q ^ 10 + 20 * q ^ 8 - 17 * q ^ 6 + 10 * q ^ 4 - 4 * q ^ 2 + 1
  | ⟨2, _⟩ => -(q ^ 14) + 3 * q ^ 12 - 7 * q ^ 10 + 10 * q ^ 8 - 7 * q ^ 6 + 3 * q ^ 4 - q ^ 2
  | ⟨3, _⟩ => -(q ^ 15) + 3 * q ^ 13 - 5 * q ^ 11 + 7 * q ^ 9 - 7 * q ^ 7 + 5 * q ^ 5 - 3 * q ^ 3 + q
  | ⟨4, _⟩ => 2 * q ^ 15 - 6 * q ^ 13 + 8 * q ^ 11 - 10 * q ^ 9 + 10 * q ^ 7 - 8 * q ^ 5 + 6 * q ^ 3 - 2 * q
  | ⟨5, _⟩ => -(2 * q ^ 14) + 7 * q ^ 12 - 10 * q ^ 10 + 14 * q ^ 8 - 10 * q ^ 6 + 7 * q ^ 4 - 2 * q ^ 2

/-- Exact `4 q⁸`-cleared normal-form vector `bareNeutronLeftVecScaled`. -/
def bareNeutronLeftVecScaled (q : R) : Fin 6 → R
  | ⟨0, _⟩ => q ^ 15 - 4 * q ^ 13 + 5 * q ^ 11 - 6 * q ^ 9 + 6 * q ^ 7 - 5 * q ^ 5 + 4 * q ^ 3 - q
  | ⟨1, _⟩ => q ^ 16 - 3 * q ^ 14 + 5 * q ^ 12 - 5 * q ^ 10 + 4 * q ^ 8 - 5 * q ^ 6 + 5 * q ^ 4 - 3 * q ^ 2 + 1
  | ⟨2, _⟩ => -(q ^ 14) + 2 * q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - 2 * q ^ 6 + 2 * q ^ 4 - q ^ 2
  | ⟨3, _⟩ => -(q ^ 15) + 2 * q ^ 13 - 2 * q ^ 11 + q ^ 9 - q ^ 7 + 2 * q ^ 5 - 2 * q ^ 3 + q
  | ⟨4, _⟩ => q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11 - 5 * q ^ 9 + 5 * q ^ 7 - 2 * q ^ 5 + 2 * q ^ 3 - q
  | ⟨5, _⟩ => -(q ^ 14) + 3 * q ^ 12 - 3 * q ^ 10 + 6 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - q ^ 2

/-- Exact `4 q⁸`-cleared normal-form vector `bareProtonRightVecScaled`. -/
def bareProtonRightVecScaled (q : R) : Fin 6 → R
  | ⟨0, _⟩ => q ^ 15 - 4 * q ^ 13 + 8 * q ^ 11 - 13 * q ^ 9 + 13 * q ^ 7 - 8 * q ^ 5 + 4 * q ^ 3 - q
  | ⟨1, _⟩ => q ^ 16 - 4 * q ^ 14 + 10 * q ^ 12 - 17 * q ^ 10 + 20 * q ^ 8 - 17 * q ^ 6 + 10 * q ^ 4 - 4 * q ^ 2 + 1
  | ⟨2, _⟩ => -(2 * q ^ 14) + 7 * q ^ 12 - 10 * q ^ 10 + 14 * q ^ 8 - 10 * q ^ 6 + 7 * q ^ 4 - 2 * q ^ 2
  | ⟨3, _⟩ => -(2 * q ^ 15) + 8 * q ^ 13 - 14 * q ^ 11 + 18 * q ^ 9 - 18 * q ^ 7 + 14 * q ^ 5 - 8 * q ^ 3 + 2 * q
  | ⟨4, _⟩ => 2 * q ^ 13 - 6 * q ^ 11 + 8 * q ^ 9 - 8 * q ^ 7 + 6 * q ^ 5 - 2 * q ^ 3
  | ⟨5, _⟩ => q ^ 14 - 5 * q ^ 12 + 7 * q ^ 10 - 6 * q ^ 8 + 7 * q ^ 6 - 5 * q ^ 4 + q ^ 2

/-- Exact `4 q⁸`-cleared normal-form vector `bareNeutronRightVecScaled`. -/
def bareNeutronRightVecScaled (q : R) : Fin 6 → R
  | ⟨0, _⟩ => q ^ 15 - 2 * q ^ 13 - q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + q ^ 5 + 2 * q ^ 3 - q
  | ⟨1, _⟩ => q ^ 16 - 2 * q ^ 14 + q ^ 12 + 2 * q ^ 10 - 4 * q ^ 8 + 2 * q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1
  | ⟨2, _⟩ => -(q ^ 14) + 2 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6 + 2 * q ^ 4 - q ^ 2
  | ⟨3, _⟩ => -(q ^ 15) + 2 * q ^ 13 - 3 * q ^ 9 + 3 * q ^ 7 - 2 * q ^ 3 + q
  | ⟨4, _⟩ => q ^ 13 - q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 + q ^ 5 - q ^ 3
  | ⟨5, _⟩ => -(q ^ 12) + 2 * q ^ 8 - q ^ 4

end CommRingIdentities

section OrderedPositivity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_pos_of_sum_eq_one {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d)
    (hsd : s + d = 1) (n : ℕ) : 0 < s ^ n + d ^ n := by
  rcases eq_or_lt_of_le hs with rfl | hs_pos
  · have hd1 : d = 1 := by linarith
    subst hd1
    have h1 : (0 : R) < 1 ^ n := by positivity
    have h0 : (0 : R) ≤ 0 ^ n := by positivity
    linarith
  · have hsn : 0 < s ^ n := pow_pos hs_pos n
    have hdn : 0 ≤ d ^ n := pow_nonneg hd n
    linarith

private lemma bern_term_nonneg {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d)
    (c a b : ℕ) : 0 ≤ (c : R) * (s ^ a * d ^ b) := by
  exact mul_nonneg (Nat.cast_nonneg c) (mul_nonneg (pow_nonneg hs a) (pow_nonneg hd b))

/-- **Every Frobenius channel of `sigma0InvVecScaled` is strictly positive for all `0 < q`.** -/
theorem subword_sigma0_inv_pos {q : R} (hq : 0 < q) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramDScaled q i j * sigma0InvVecScaled q j := by
  rw [sum_fin6]
  fin_cases i
  · change 0 < gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩ = q ^ 2 + 1 := by
      simp only [gramDScaled, sigma0InvVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩ = q ^ 5 + 2 * q ^ 3 + q := by
      simp only [gramDScaled, sigma0InvVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩ = q ^ 3 := by
      simp only [gramDScaled, sigma0InvVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩ = q ^ 6 + q ^ 4 := by
      simp only [gramDScaled, sigma0InvVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩ = q ^ 6 + q ^ 4 := by
      simp only [gramDScaled, sigma0InvVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * sigma0InvVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * sigma0InvVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * sigma0InvVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * sigma0InvVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * sigma0InvVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * sigma0InvVecScaled q ⟨5, by decide⟩ = q ^ 7 := by
      simp only [gramDScaled, sigma0InvVecScaled]; ring
    rw [hid]; positivity

/-- **Every Frobenius channel of `b3UnitVecScaled` is strictly positive for all `0 < q`.** -/
theorem subword_b3_unit_pos {q : R} (hq : 0 < q) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramDScaled q i j * b3UnitVecScaled q j := by
  rw [sum_fin6]
  fin_cases i
  · change 0 < gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩ = q ^ 3 := by
      simp only [gramDScaled, b3UnitVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩ = q ^ 4 + 1 := by
      simp only [gramDScaled, b3UnitVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩ = q ^ 6 + q ^ 4 := by
      simp only [gramDScaled, b3UnitVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩ = q ^ 7 := by
      simp only [gramDScaled, b3UnitVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩ = q ^ 7 + q ^ 5 + q ^ 3 + q := by
      simp only [gramDScaled, b3UnitVecScaled]; ring
    rw [hid]; positivity
  · change 0 < gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩
    have hid : gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * b3UnitVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * b3UnitVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * b3UnitVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * b3UnitVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * b3UnitVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * b3UnitVecScaled q ⟨5, by decide⟩ = q ^ 8 + q ^ 4 := by
      simp only [gramDScaled, b3UnitVecScaled]; ring
    rw [hid]; positivity

private lemma bareProtonLeft_pos_bern0 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((691776 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1304704 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1635984 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1363296 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((727832 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((225880 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((26961 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((691776 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1304704 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1635984 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1363296 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((727832 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((225880 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((26961 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 46592 8 1) (add_nonneg (bern_term_nonneg hs hd 235264 7 2) (add_nonneg (bern_term_nonneg hs hd 691776 6 3) (add_nonneg (bern_term_nonneg hs hd 1304704 5 4) (add_nonneg (bern_term_nonneg hs hd 1635984 4 5) (add_nonneg (bern_term_nonneg hs hd 1363296 3 6) (add_nonneg (bern_term_nonneg hs hd 727832 2 7) (add_nonneg (bern_term_nonneg hs hd 225880 1 8) (bern_term_nonneg hs hd 26961 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonLeft_pos_upoly0 (u : R) :
    (512 : R) * (u ^ 9 - 5 * u ^ 8 + 10 * u ^ 7 - 10 * u ^ 6 + 17 * u ^ 5 - 13 * u ^ 4 + 13 * u ^ 3 - 9 * u ^ 2 + 5 * u - 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((46592 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((235264 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((691776 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1304704 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1635984 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1363296 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((727832 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((225880 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((26961 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareProtonLeft_pos_chan0 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonLeft_pos_bern0 hs hd hsd
  have hu := bareProtonLeft_pos_upoly0 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 9 - 5 * (q ^ 2) ^ 8 + 10 * (q ^ 2) ^ 7 - 10 * (q ^ 2) ^ 6 + 17 * (q ^ 2) ^ 5 - 13 * (q ^ 2) ^ 4 + 13 * (q ^ 2) ^ 3 - 9 * (q ^ 2) ^ 2 + 5 * (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ = (q) * ((q ^ 2) ^ 9 - 5 * (q ^ 2) ^ 8 + 10 * (q ^ 2) ^ 7 - 10 * (q ^ 2) ^ 6 + 17 * (q ^ 2) ^ 5 - 13 * (q ^ 2) ^ 4 + 13 * (q ^ 2) ^ 3 - 9 * (q ^ 2) ^ 2 + 5 * (q ^ 2) - 1) := by
    simp only [gramDScaled, bareProtonLeftVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonLeft_pos_bern1 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 10 + d ^ 10) + (((55296 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((337408 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((1223424 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2915968 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((4770144 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((5421744 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((4227096 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((2163664 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((656710 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((85695 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := by
  have hmain : 0 < s ^ 10 + d ^ 10 := pow_pos_of_sum_eq_one hs hd hsd 10
  have hrem : 0 ≤ (((55296 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((337408 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((1223424 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2915968 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((4770144 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((5421744 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((4227096 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((2163664 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((656710 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((85695 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := (add_nonneg (bern_term_nonneg hs hd 55296 9 1) (add_nonneg (bern_term_nonneg hs hd 337408 8 2) (add_nonneg (bern_term_nonneg hs hd 1223424 7 3) (add_nonneg (bern_term_nonneg hs hd 2915968 6 4) (add_nonneg (bern_term_nonneg hs hd 4770144 5 5) (add_nonneg (bern_term_nonneg hs hd 5421744 4 6) (add_nonneg (bern_term_nonneg hs hd 4227096 3 7) (add_nonneg (bern_term_nonneg hs hd 2163664 2 8) (add_nonneg (bern_term_nonneg hs hd 656710 1 9) (bern_term_nonneg hs hd 85695 0 10))))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonLeft_pos_upoly1 (u : R) :
    (1024 : R) * (u ^ 10 - 3 * u ^ 9 + 8 * u ^ 8 - 9 * u ^ 7 + 14 * u ^ 6 - 14 * u ^ 5 + 13 * u ^ 4 - 11 * u ^ 3 + 7 * u ^ 2 - 3 * u + 1) =
      4096 * ((3 - 2 * u) ^ 10 + (2 * u - 2) ^ 10) +
      (((55296 : ℕ) : R) * ((3 - 2 * u) ^ 9 * (2 * u - 2) ^ 1) + (((337408 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 2) + (((1223424 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 3) + (((2915968 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 4) + (((4770144 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 5) + (((5421744 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 6) + (((4227096 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 7) + (((2163664 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 8) + (((656710 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 9) + ((85695 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 10)))))))))) := by
  ring

private lemma bareProtonLeft_pos_chan1 {q : R} (_hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonLeft_pos_bern1 hs hd hsd
  have hu := bareProtonLeft_pos_upoly1 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 10 - 3 * (q ^ 2) ^ 9 + 8 * (q ^ 2) ^ 8 - 9 * (q ^ 2) ^ 7 + 14 * (q ^ 2) ^ 6 - 14 * (q ^ 2) ^ 5 + 13 * (q ^ 2) ^ 4 - 11 * (q ^ 2) ^ 3 + 7 * (q ^ 2) ^ 2 - 3 * (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ = (1) * ((q ^ 2) ^ 10 - 3 * (q ^ 2) ^ 9 + 8 * (q ^ 2) ^ 8 - 9 * (q ^ 2) ^ 7 + 14 * (q ^ 2) ^ 6 - 14 * (q ^ 2) ^ 5 + 13 * (q ^ 2) ^ 4 - 11 * (q ^ 2) ^ 3 + 7 * (q ^ 2) ^ 2 - 3 * (q ^ 2) + 1) := by
    simp only [gramDScaled, bareProtonLeftVecScaled]; ring
  have hqpow : 0 < (1 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonLeft_pos_bern2 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 1024 * (s ^ 8 + d ^ 8) + (((11264 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((53312 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((142240 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((234416 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((244576 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((157784 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((57510 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((8029 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((11264 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((53312 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((142240 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((234416 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((244576 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((157784 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((57510 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((8029 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 11264 7 1) (add_nonneg (bern_term_nonneg hs hd 53312 6 2) (add_nonneg (bern_term_nonneg hs hd 142240 5 3) (add_nonneg (bern_term_nonneg hs hd 234416 4 4) (add_nonneg (bern_term_nonneg hs hd 244576 3 5) (add_nonneg (bern_term_nonneg hs hd 157784 2 6) (add_nonneg (bern_term_nonneg hs hd 57510 1 7) (bern_term_nonneg hs hd 8029 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonLeft_pos_upoly2 (u : R) :
    (256 : R) * (-(u ^ 8) + 3 * u ^ 7 - 3 * u ^ 6 + 7 * u ^ 5 - 4 * u ^ 4 + 6 * u ^ 3 - 5 * u ^ 2 + 2 * u - 1) =
      1024 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((11264 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((53312 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((142240 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((234416 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((244576 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((157784 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((57510 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((8029 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareProtonLeft_pos_chan2 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonLeft_pos_bern2 hs hd hsd
  have hu := bareProtonLeft_pos_upoly2 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 8) + 3 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 7 * (q ^ 2) ^ 5 - 4 * (q ^ 2) ^ 4 + 6 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 2 * (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (-((q ^ 2) ^ 8) + 3 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 7 * (q ^ 2) ^ 5 - 4 * (q ^ 2) ^ 4 + 6 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 2 * (q ^ 2) - 1) := by
    simp only [gramDScaled, bareProtonLeftVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonLeft_pos_bern3 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((47616 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((246528 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((747392 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1464224 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1924640 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1699072 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((972248 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((327470 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((45400 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((47616 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((246528 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((747392 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1464224 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1924640 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1699072 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((972248 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((327470 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((45400 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 47616 8 1) (add_nonneg (bern_term_nonneg hs hd 246528 7 2) (add_nonneg (bern_term_nonneg hs hd 747392 6 3) (add_nonneg (bern_term_nonneg hs hd 1464224 5 4) (add_nonneg (bern_term_nonneg hs hd 1924640 4 5) (add_nonneg (bern_term_nonneg hs hd 1699072 3 6) (add_nonneg (bern_term_nonneg hs hd 972248 2 7) (add_nonneg (bern_term_nonneg hs hd 327470 1 8) (bern_term_nonneg hs hd 45400 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonLeft_pos_upoly3 (u : R) :
    (512 : R) * (2 * u ^ 9 - 3 * u ^ 8 + 6 * u ^ 7 - 6 * u ^ 6 + 10 * u ^ 5 - 7 * u ^ 4 + 8 * u ^ 3 - 4 * u ^ 2 + 4 * u - 2) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((47616 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((246528 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((747392 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1464224 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1924640 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1699072 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((972248 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((327470 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((45400 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareProtonLeft_pos_chan3 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonLeft_pos_bern3 hs hd hsd
  have hu := bareProtonLeft_pos_upoly3 (q ^ 2)
  have hpu : 0 < 2 * (q ^ 2) ^ 9 - 3 * (q ^ 2) ^ 8 + 6 * (q ^ 2) ^ 7 - 6 * (q ^ 2) ^ 6 + 10 * (q ^ 2) ^ 5 - 7 * (q ^ 2) ^ 4 + 8 * (q ^ 2) ^ 3 - 4 * (q ^ 2) ^ 2 + 4 * (q ^ 2) - 2 := by linarith
  have hq_id : gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ = (q) * (2 * (q ^ 2) ^ 9 - 3 * (q ^ 2) ^ 8 + 6 * (q ^ 2) ^ 7 - 6 * (q ^ 2) ^ 6 + 10 * (q ^ 2) ^ 5 - 7 * (q ^ 2) ^ 4 + 8 * (q ^ 2) ^ 3 - 4 * (q ^ 2) ^ 2 + 4 * (q ^ 2) - 2) := by
    simp only [gramDScaled, bareProtonLeftVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonLeft_pos_bern4 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((49152 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((261888 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((812416 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1615904 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((2135776 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1874752 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((1053196 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((343340 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((45343 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((49152 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((261888 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((812416 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1615904 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((2135776 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1874752 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((1053196 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((343340 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((45343 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 49152 8 1) (add_nonneg (bern_term_nonneg hs hd 261888 7 2) (add_nonneg (bern_term_nonneg hs hd 812416 6 3) (add_nonneg (bern_term_nonneg hs hd 1615904 5 4) (add_nonneg (bern_term_nonneg hs hd 2135776 4 5) (add_nonneg (bern_term_nonneg hs hd 1874752 3 6) (add_nonneg (bern_term_nonneg hs hd 1053196 2 7) (add_nonneg (bern_term_nonneg hs hd 343340 1 8) (bern_term_nonneg hs hd 45343 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonLeft_pos_upoly4 (u : R) :
    (512 : R) * (-(u ^ 9) + 3 * u ^ 8 - u ^ 7 + 7 * u ^ 6 - 3 * u ^ 5 + 6 * u ^ 4 - 5 * u ^ 3 + 3 * u ^ 2 - 2 * u + 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((49152 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((261888 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((812416 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1615904 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((2135776 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1874752 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((1053196 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((343340 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((45343 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareProtonLeft_pos_chan4 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonLeft_pos_bern4 hs hd hsd
  have hu := bareProtonLeft_pos_upoly4 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 9) + 3 * (q ^ 2) ^ 8 - (q ^ 2) ^ 7 + 7 * (q ^ 2) ^ 6 - 3 * (q ^ 2) ^ 5 + 6 * (q ^ 2) ^ 4 - 5 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 2 * (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ = (q) * (-((q ^ 2) ^ 9) + 3 * (q ^ 2) ^ 8 - (q ^ 2) ^ 7 + 7 * (q ^ 2) ^ 6 - 3 * (q ^ 2) ^ 5 + 6 * (q ^ 2) ^ 4 - 5 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 2 * (q ^ 2) + 1) := by
    simp only [gramDScaled, bareProtonLeftVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonLeft_pos_bern5 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 8 + d ^ 8) + (((43008 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((197696 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((519776 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((854928 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((900648 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((593248 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((223270 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((32637 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((43008 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((197696 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((519776 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((854928 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((900648 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((593248 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((223270 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((32637 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 43008 7 1) (add_nonneg (bern_term_nonneg hs hd 197696 6 2) (add_nonneg (bern_term_nonneg hs hd 519776 5 3) (add_nonneg (bern_term_nonneg hs hd 854928 4 4) (add_nonneg (bern_term_nonneg hs hd 900648 3 5) (add_nonneg (bern_term_nonneg hs hd 593248 2 6) (add_nonneg (bern_term_nonneg hs hd 223270 1 7) (bern_term_nonneg hs hd 32637 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonLeft_pos_upoly5 (u : R) :
    (256 : R) * (-(u ^ 8) + 7 * u ^ 7 - 3 * u ^ 6 + 12 * u ^ 5 - 7 * u ^ 4 + 10 * u ^ 3 - 5 * u ^ 2 + 5 * u - 2) =
      4096 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((43008 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((197696 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((519776 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((854928 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((900648 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((593248 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((223270 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((32637 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareProtonLeft_pos_chan5 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonLeft_pos_bern5 hs hd hsd
  have hu := bareProtonLeft_pos_upoly5 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 8) + 7 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 12 * (q ^ 2) ^ 5 - 7 * (q ^ 2) ^ 4 + 10 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 5 * (q ^ 2) - 2 := by linarith
  have hq_id : gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareProtonLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareProtonLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareProtonLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareProtonLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareProtonLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareProtonLeftVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (-((q ^ 2) ^ 8) + 7 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 12 * (q ^ 2) ^ 5 - 7 * (q ^ 2) ^ 4 + 10 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 5 * (q ^ 2) - 2) := by
    simp only [gramDScaled, bareProtonLeftVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

/-- **Strict 6-channel Frobenius positivity of `bareProtonLeftVecScaled` on `1 ≤ q²` and `2 q² ≤ 3`.** -/
theorem bareProtonLeft_pos {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramDScaled q i j * bareProtonLeftVecScaled q j := by
  rw [sum_fin6]
  fin_cases i
  · exact bareProtonLeft_pos_chan0 hq hq1 hq2
  · exact bareProtonLeft_pos_chan1 hq hq1 hq2
  · exact bareProtonLeft_pos_chan2 hq hq1 hq2
  · exact bareProtonLeft_pos_chan3 hq hq1 hq2
  · exact bareProtonLeft_pos_chan4 hq hq1 hq2
  · exact bareProtonLeft_pos_chan5 hq hq1 hq2

private lemma bareNeutronLeft_pos_bern0 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((44032 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((209664 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((580416 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1029504 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1213536 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((951056 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((478316 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((140340 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((14265 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((44032 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((209664 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((580416 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1029504 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1213536 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((951056 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((478316 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((140340 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((14265 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 44032 8 1) (add_nonneg (bern_term_nonneg hs hd 209664 7 2) (add_nonneg (bern_term_nonneg hs hd 580416 6 3) (add_nonneg (bern_term_nonneg hs hd 1029504 5 4) (add_nonneg (bern_term_nonneg hs hd 1213536 4 5) (add_nonneg (bern_term_nonneg hs hd 951056 3 6) (add_nonneg (bern_term_nonneg hs hd 478316 2 7) (add_nonneg (bern_term_nonneg hs hd 140340 1 8) (bern_term_nonneg hs hd 14265 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronLeft_pos_upoly0 (u : R) :
    (512 : R) * (u ^ 9 - 3 * u ^ 8 + 3 * u ^ 7 - 3 * u ^ 6 + 7 * u ^ 5 - 3 * u ^ 4 + 6 * u ^ 3 - 2 * u ^ 2 + 3 * u - 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((44032 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((209664 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((580416 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1029504 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1213536 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((951056 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((478316 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((140340 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((14265 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareNeutronLeft_pos_chan0 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronLeft_pos_bern0 hs hd hsd
  have hu := bareNeutronLeft_pos_upoly0 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 9 - 3 * (q ^ 2) ^ 8 + 3 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 7 * (q ^ 2) ^ 5 - 3 * (q ^ 2) ^ 4 + 6 * (q ^ 2) ^ 3 - 2 * (q ^ 2) ^ 2 + 3 * (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ = (q) * ((q ^ 2) ^ 9 - 3 * (q ^ 2) ^ 8 + 3 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 7 * (q ^ 2) ^ 5 - 3 * (q ^ 2) ^ 4 + 6 * (q ^ 2) ^ 3 - 2 * (q ^ 2) ^ 2 + 3 * (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronLeftVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronLeft_pos_bern1 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 10 + d ^ 10) + (((51200 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((290048 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((980480 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2190528 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((3380960 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((3653120 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((2730600 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((1352496 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((401240 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((50097 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := by
  have hmain : 0 < s ^ 10 + d ^ 10 := pow_pos_of_sum_eq_one hs hd hsd 10
  have hrem : 0 ≤ (((51200 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((290048 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((980480 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2190528 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((3380960 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((3653120 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((2730600 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((1352496 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((401240 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((50097 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := (add_nonneg (bern_term_nonneg hs hd 51200 9 1) (add_nonneg (bern_term_nonneg hs hd 290048 8 2) (add_nonneg (bern_term_nonneg hs hd 980480 7 3) (add_nonneg (bern_term_nonneg hs hd 2190528 6 4) (add_nonneg (bern_term_nonneg hs hd 3380960 5 5) (add_nonneg (bern_term_nonneg hs hd 3653120 4 6) (add_nonneg (bern_term_nonneg hs hd 2730600 3 7) (add_nonneg (bern_term_nonneg hs hd 1352496 2 8) (add_nonneg (bern_term_nonneg hs hd 401240 1 9) (bern_term_nonneg hs hd 50097 0 10))))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronLeft_pos_upoly1 (u : R) :
    (1024 : R) * (u ^ 10 - 2 * u ^ 9 + 3 * u ^ 8 - 3 * u ^ 7 + 5 * u ^ 6 - 4 * u ^ 5 + 5 * u ^ 4 - 3 * u ^ 3 + 3 * u ^ 2 - 2 * u + 1) =
      4096 * ((3 - 2 * u) ^ 10 + (2 * u - 2) ^ 10) +
      (((51200 : ℕ) : R) * ((3 - 2 * u) ^ 9 * (2 * u - 2) ^ 1) + (((290048 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 2) + (((980480 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 3) + (((2190528 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 4) + (((3380960 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 5) + (((3653120 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 6) + (((2730600 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 7) + (((1352496 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 8) + (((401240 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 9) + ((50097 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 10)))))))))) := by
  ring

private lemma bareNeutronLeft_pos_chan1 {q : R} (_hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronLeft_pos_bern1 hs hd hsd
  have hu := bareNeutronLeft_pos_upoly1 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 10 - 2 * (q ^ 2) ^ 9 + 3 * (q ^ 2) ^ 8 - 3 * (q ^ 2) ^ 7 + 5 * (q ^ 2) ^ 6 - 4 * (q ^ 2) ^ 5 + 5 * (q ^ 2) ^ 4 - 3 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 2 * (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ = (1) * ((q ^ 2) ^ 10 - 2 * (q ^ 2) ^ 9 + 3 * (q ^ 2) ^ 8 - 3 * (q ^ 2) ^ 7 + 5 * (q ^ 2) ^ 6 - 4 * (q ^ 2) ^ 5 + 5 * (q ^ 2) ^ 4 - 3 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 2 * (q ^ 2) + 1) := by
    simp only [gramDScaled, bareNeutronLeftVecScaled]; ring
  have hqpow : 0 < (1 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronLeft_pos_bern2 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 1024 * (s ^ 8 + d ^ 8) + (((10240 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((44032 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((106240 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((156880 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((144400 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((80120 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((24050 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((1849 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((10240 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((44032 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((106240 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((156880 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((144400 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((80120 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((24050 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((1849 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 10240 7 1) (add_nonneg (bern_term_nonneg hs hd 44032 6 2) (add_nonneg (bern_term_nonneg hs hd 106240 5 3) (add_nonneg (bern_term_nonneg hs hd 156880 4 4) (add_nonneg (bern_term_nonneg hs hd 144400 3 5) (add_nonneg (bern_term_nonneg hs hd 80120 2 6) (add_nonneg (bern_term_nonneg hs hd 24050 1 7) (bern_term_nonneg hs hd 1849 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronLeft_pos_upoly2 (u : R) :
    (256 : R) * (-(u ^ 8) + u ^ 7 - u ^ 6 + 3 * u ^ 5 + 3 * u ^ 3 - u ^ 2 + u - 1) =
      1024 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((10240 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((44032 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((106240 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((156880 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((144400 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((80120 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((24050 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((1849 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareNeutronLeft_pos_chan2 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronLeft_pos_bern2 hs hd hsd
  have hu := bareNeutronLeft_pos_upoly2 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 8) + (q ^ 2) ^ 7 - (q ^ 2) ^ 6 + 3 * (q ^ 2) ^ 5 + 3 * (q ^ 2) ^ 3 - (q ^ 2) ^ 2 + (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (-((q ^ 2) ^ 8) + (q ^ 2) ^ 7 - (q ^ 2) ^ 6 + 3 * (q ^ 2) ^ 5 + 3 * (q ^ 2) ^ 3 - (q ^ 2) ^ 2 + (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronLeftVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronLeft_pos_bern3 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((693312 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1316224 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1672016 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1423456 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((784376 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((254240 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((32889 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((693312 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1316224 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1672016 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1423456 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((784376 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((254240 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((32889 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 46592 8 1) (add_nonneg (bern_term_nonneg hs hd 235264 7 2) (add_nonneg (bern_term_nonneg hs hd 693312 6 3) (add_nonneg (bern_term_nonneg hs hd 1316224 5 4) (add_nonneg (bern_term_nonneg hs hd 1672016 4 5) (add_nonneg (bern_term_nonneg hs hd 1423456 3 6) (add_nonneg (bern_term_nonneg hs hd 784376 2 7) (add_nonneg (bern_term_nonneg hs hd 254240 1 8) (bern_term_nonneg hs hd 32889 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronLeft_pos_upoly3 (u : R) :
    (512 : R) * (u ^ 9 - u ^ 8 + 2 * u ^ 7 - 2 * u ^ 6 + 5 * u ^ 5 - u ^ 4 + 5 * u ^ 3 - u ^ 2 + u - 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((46592 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((235264 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((693312 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1316224 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1672016 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1423456 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((784376 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((254240 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((32889 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareNeutronLeft_pos_chan3 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronLeft_pos_bern3 hs hd hsd
  have hu := bareNeutronLeft_pos_upoly3 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 9 - (q ^ 2) ^ 8 + 2 * (q ^ 2) ^ 7 - 2 * (q ^ 2) ^ 6 + 5 * (q ^ 2) ^ 5 - (q ^ 2) ^ 4 + 5 * (q ^ 2) ^ 3 - (q ^ 2) ^ 2 + (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ = (q) * ((q ^ 2) ^ 9 - (q ^ 2) ^ 8 + 2 * (q ^ 2) ^ 7 - 2 * (q ^ 2) ^ 6 + 5 * (q ^ 2) ^ 5 - (q ^ 2) ^ 4 + 5 * (q ^ 2) ^ 3 - (q ^ 2) ^ 2 + (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronLeftVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronLeft_pos_bern4 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((691008 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1298944 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1617776 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1332256 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((697744 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((210160 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((23503 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((691008 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1298944 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1617776 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1332256 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((697744 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((210160 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((23503 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 46592 8 1) (add_nonneg (bern_term_nonneg hs hd 235264 7 2) (add_nonneg (bern_term_nonneg hs hd 691008 6 3) (add_nonneg (bern_term_nonneg hs hd 1298944 5 4) (add_nonneg (bern_term_nonneg hs hd 1617776 4 5) (add_nonneg (bern_term_nonneg hs hd 1332256 3 6) (add_nonneg (bern_term_nonneg hs hd 697744 2 7) (add_nonneg (bern_term_nonneg hs hd 210160 1 8) (bern_term_nonneg hs hd 23503 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronLeft_pos_upoly4 (u : R) :
    (512 : R) * (-(u ^ 9) + u ^ 8 + 4 * u ^ 6 + u ^ 5 + 3 * u ^ 4 - u ^ 3 + u ^ 2 - u + 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((46592 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((235264 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((691008 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1298944 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1617776 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1332256 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((697744 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((210160 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((23503 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareNeutronLeft_pos_chan4 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronLeft_pos_bern4 hs hd hsd
  have hu := bareNeutronLeft_pos_upoly4 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 9) + (q ^ 2) ^ 8 + 4 * (q ^ 2) ^ 6 + (q ^ 2) ^ 5 + 3 * (q ^ 2) ^ 4 - (q ^ 2) ^ 3 + (q ^ 2) ^ 2 - (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ = (q) * (-((q ^ 2) ^ 9) + (q ^ 2) ^ 8 + 4 * (q ^ 2) ^ 6 + (q ^ 2) ^ 5 + 3 * (q ^ 2) ^ 4 - (q ^ 2) ^ 3 + (q ^ 2) ^ 2 - (q ^ 2) + 1) := by
    simp only [gramDScaled, bareNeutronLeftVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronLeft_pos_bern5 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 8 + d ^ 8) + (((41984 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((187968 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((480160 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((765360 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((779296 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((494760 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((178950 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((24109 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((41984 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((187968 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((480160 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((765360 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((779296 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((494760 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((178950 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((24109 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 41984 7 1) (add_nonneg (bern_term_nonneg hs hd 187968 6 2) (add_nonneg (bern_term_nonneg hs hd 480160 5 3) (add_nonneg (bern_term_nonneg hs hd 765360 4 4) (add_nonneg (bern_term_nonneg hs hd 779296 3 5) (add_nonneg (bern_term_nonneg hs hd 494760 2 6) (add_nonneg (bern_term_nonneg hs hd 178950 1 7) (bern_term_nonneg hs hd 24109 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronLeft_pos_upoly5 (u : R) :
    (256 : R) * (-(u ^ 8) + 3 * u ^ 7 + u ^ 6 + 7 * u ^ 5 + 6 * u ^ 3 - u ^ 2 + 2 * u - 1) =
      4096 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((41984 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((187968 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((480160 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((765360 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((779296 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((494760 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((178950 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((24109 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareNeutronLeft_pos_chan5 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronLeft_pos_bern5 hs hd hsd
  have hu := bareNeutronLeft_pos_upoly5 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 8) + 3 * (q ^ 2) ^ 7 + (q ^ 2) ^ 6 + 7 * (q ^ 2) ^ 5 + 6 * (q ^ 2) ^ 3 - (q ^ 2) ^ 2 + 2 * (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareNeutronLeftVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareNeutronLeftVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareNeutronLeftVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareNeutronLeftVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareNeutronLeftVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareNeutronLeftVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (-((q ^ 2) ^ 8) + 3 * (q ^ 2) ^ 7 + (q ^ 2) ^ 6 + 7 * (q ^ 2) ^ 5 + 6 * (q ^ 2) ^ 3 - (q ^ 2) ^ 2 + 2 * (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronLeftVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

/-- **Strict 6-channel Frobenius positivity of `bareNeutronLeftVecScaled` on `1 ≤ q²` and `2 q² ≤ 3`.** -/
theorem bareNeutronLeft_pos {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramDScaled q i j * bareNeutronLeftVecScaled q j := by
  rw [sum_fin6]
  fin_cases i
  · exact bareNeutronLeft_pos_chan0 hq hq1 hq2
  · exact bareNeutronLeft_pos_chan1 hq hq1 hq2
  · exact bareNeutronLeft_pos_chan2 hq hq1 hq2
  · exact bareNeutronLeft_pos_chan3 hq hq1 hq2
  · exact bareNeutronLeft_pos_chan4 hq hq1 hq2
  · exact bareNeutronLeft_pos_chan5 hq hq1 hq2

private lemma bareProtonRight_pos_bern0 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((692544 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1310464 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1654000 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1393376 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((756104 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((240060 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((29925 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((46592 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((235264 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((692544 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1310464 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1654000 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1393376 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((756104 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((240060 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((29925 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 46592 8 1) (add_nonneg (bern_term_nonneg hs hd 235264 7 2) (add_nonneg (bern_term_nonneg hs hd 692544 6 3) (add_nonneg (bern_term_nonneg hs hd 1310464 5 4) (add_nonneg (bern_term_nonneg hs hd 1654000 4 5) (add_nonneg (bern_term_nonneg hs hd 1393376 3 6) (add_nonneg (bern_term_nonneg hs hd 756104 2 7) (add_nonneg (bern_term_nonneg hs hd 240060 1 8) (bern_term_nonneg hs hd 29925 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonRight_pos_upoly0 (u : R) :
    (512 : R) * (u ^ 9 - 3 * u ^ 8 + 6 * u ^ 7 - 6 * u ^ 6 + 11 * u ^ 5 - 7 * u ^ 4 + 9 * u ^ 3 - 5 * u ^ 2 + 3 * u - 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((46592 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((235264 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((692544 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1310464 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1654000 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1393376 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((756104 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((240060 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((29925 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareProtonRight_pos_chan0 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonRight_pos_bern0 hs hd hsd
  have hu := bareProtonRight_pos_upoly0 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 9 - 3 * (q ^ 2) ^ 8 + 6 * (q ^ 2) ^ 7 - 6 * (q ^ 2) ^ 6 + 11 * (q ^ 2) ^ 5 - 7 * (q ^ 2) ^ 4 + 9 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 3 * (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ = (q) * ((q ^ 2) ^ 9 - 3 * (q ^ 2) ^ 8 + 6 * (q ^ 2) ^ 7 - 6 * (q ^ 2) ^ 6 + 11 * (q ^ 2) ^ 5 - 7 * (q ^ 2) ^ 4 + 9 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 3 * (q ^ 2) - 1) := by
    simp only [gramDScaled, bareProtonRightVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonRight_pos_bern1 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 10 + d ^ 10) + (((55296 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((337408 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((1223424 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2915968 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((4770144 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((5421744 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((4227096 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((2163664 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((656710 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((85695 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := by
  have hmain : 0 < s ^ 10 + d ^ 10 := pow_pos_of_sum_eq_one hs hd hsd 10
  have hrem : 0 ≤ (((55296 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((337408 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((1223424 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2915968 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((4770144 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((5421744 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((4227096 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((2163664 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((656710 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((85695 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := (add_nonneg (bern_term_nonneg hs hd 55296 9 1) (add_nonneg (bern_term_nonneg hs hd 337408 8 2) (add_nonneg (bern_term_nonneg hs hd 1223424 7 3) (add_nonneg (bern_term_nonneg hs hd 2915968 6 4) (add_nonneg (bern_term_nonneg hs hd 4770144 5 5) (add_nonneg (bern_term_nonneg hs hd 5421744 4 6) (add_nonneg (bern_term_nonneg hs hd 4227096 3 7) (add_nonneg (bern_term_nonneg hs hd 2163664 2 8) (add_nonneg (bern_term_nonneg hs hd 656710 1 9) (bern_term_nonneg hs hd 85695 0 10))))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonRight_pos_upoly1 (u : R) :
    (1024 : R) * (u ^ 10 - 3 * u ^ 9 + 8 * u ^ 8 - 9 * u ^ 7 + 14 * u ^ 6 - 14 * u ^ 5 + 13 * u ^ 4 - 11 * u ^ 3 + 7 * u ^ 2 - 3 * u + 1) =
      4096 * ((3 - 2 * u) ^ 10 + (2 * u - 2) ^ 10) +
      (((55296 : ℕ) : R) * ((3 - 2 * u) ^ 9 * (2 * u - 2) ^ 1) + (((337408 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 2) + (((1223424 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 3) + (((2915968 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 4) + (((4770144 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 5) + (((5421744 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 6) + (((4227096 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 7) + (((2163664 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 8) + (((656710 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 9) + ((85695 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 10)))))))))) := by
  ring

private lemma bareProtonRight_pos_chan1 {q : R} (_hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonRight_pos_bern1 hs hd hsd
  have hu := bareProtonRight_pos_upoly1 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 10 - 3 * (q ^ 2) ^ 9 + 8 * (q ^ 2) ^ 8 - 9 * (q ^ 2) ^ 7 + 14 * (q ^ 2) ^ 6 - 14 * (q ^ 2) ^ 5 + 13 * (q ^ 2) ^ 4 - 11 * (q ^ 2) ^ 3 + 7 * (q ^ 2) ^ 2 - 3 * (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ = (1) * ((q ^ 2) ^ 10 - 3 * (q ^ 2) ^ 9 + 8 * (q ^ 2) ^ 8 - 9 * (q ^ 2) ^ 7 + 14 * (q ^ 2) ^ 6 - 14 * (q ^ 2) ^ 5 + 13 * (q ^ 2) ^ 4 - 11 * (q ^ 2) ^ 3 + 7 * (q ^ 2) ^ 2 - 3 * (q ^ 2) + 1) := by
    simp only [gramDScaled, bareProtonRightVecScaled]; ring
  have hqpow : 0 < (1 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonRight_pos_bern2 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 8 + d ^ 8) + (((41984 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((187968 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((480160 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((765264 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((778816 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((493852 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((178180 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((23862 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((41984 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((187968 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((480160 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((765264 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((778816 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((493852 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((178180 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((23862 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 41984 7 1) (add_nonneg (bern_term_nonneg hs hd 187968 6 2) (add_nonneg (bern_term_nonneg hs hd 480160 5 3) (add_nonneg (bern_term_nonneg hs hd 765264 4 4) (add_nonneg (bern_term_nonneg hs hd 778816 3 5) (add_nonneg (bern_term_nonneg hs hd 493852 2 6) (add_nonneg (bern_term_nonneg hs hd 178180 1 7) (bern_term_nonneg hs hd 23862 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonRight_pos_upoly2 (u : R) :
    (256 : R) * (-(2 * u ^ 8) + 6 * u ^ 7 - 3 * u ^ 6 + 12 * u ^ 5 - 6 * u ^ 4 + 11 * u ^ 3 - 5 * u ^ 2 + 5 * u - 2) =
      4096 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((41984 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((187968 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((480160 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((765264 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((778816 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((493852 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((178180 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((23862 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareProtonRight_pos_chan2 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonRight_pos_bern2 hs hd hsd
  have hu := bareProtonRight_pos_upoly2 (q ^ 2)
  have hpu : 0 < -(2 * (q ^ 2) ^ 8) + 6 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 12 * (q ^ 2) ^ 5 - 6 * (q ^ 2) ^ 4 + 11 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 5 * (q ^ 2) - 2 := by linarith
  have hq_id : gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (-(2 * (q ^ 2) ^ 8) + 6 * (q ^ 2) ^ 7 - 3 * (q ^ 2) ^ 6 + 12 * (q ^ 2) ^ 5 - 6 * (q ^ 2) ^ 4 + 11 * (q ^ 2) ^ 3 - 5 * (q ^ 2) ^ 2 + 5 * (q ^ 2) - 2) := by
    simp only [gramDScaled, bareProtonRightVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonRight_pos_bern3 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 1024 * (s ^ 7 + d ^ 7) + (((9728 : ℕ) : R) * (s ^ 6 * d ^ 1) + (((39616 : ℕ) : R) * (s ^ 5 * d ^ 2) + (((89856 : ℕ) : R) * (s ^ 4 * d ^ 3) + (((122792 : ℕ) : R) * (s ^ 3 * d ^ 4) + (((101212 : ℕ) : R) * (s ^ 2 * d ^ 5) + (((46630 : ℕ) : R) * (s ^ 1 * d ^ 6) + ((8245 : ℕ) : R) * (s ^ 0 * d ^ 7))))))) := by
  have hmain : 0 < s ^ 7 + d ^ 7 := pow_pos_of_sum_eq_one hs hd hsd 7
  have hrem : 0 ≤ (((9728 : ℕ) : R) * (s ^ 6 * d ^ 1) + (((39616 : ℕ) : R) * (s ^ 5 * d ^ 2) + (((89856 : ℕ) : R) * (s ^ 4 * d ^ 3) + (((122792 : ℕ) : R) * (s ^ 3 * d ^ 4) + (((101212 : ℕ) : R) * (s ^ 2 * d ^ 5) + (((46630 : ℕ) : R) * (s ^ 1 * d ^ 6) + ((8245 : ℕ) : R) * (s ^ 0 * d ^ 7))))))) := (add_nonneg (bern_term_nonneg hs hd 9728 6 1) (add_nonneg (bern_term_nonneg hs hd 39616 5 2) (add_nonneg (bern_term_nonneg hs hd 89856 4 3) (add_nonneg (bern_term_nonneg hs hd 122792 3 4) (add_nonneg (bern_term_nonneg hs hd 101212 2 5) (add_nonneg (bern_term_nonneg hs hd 46630 1 6) (bern_term_nonneg hs hd 8245 0 7)))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonRight_pos_upoly3 (u : R) :
    (128 : R) * (3 * u ^ 7 - 2 * u ^ 6 + 6 * u ^ 5 - 4 * u ^ 4 + 7 * u ^ 3 - 4 * u ^ 2 + 4 * u - 2) =
      1024 * ((3 - 2 * u) ^ 7 + (2 * u - 2) ^ 7) +
      (((9728 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 1) + (((39616 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 2) + (((89856 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 3) + (((122792 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 4) + (((101212 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 5) + (((46630 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 6) + ((8245 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 7))))))) := by
  ring

private lemma bareProtonRight_pos_chan3 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonRight_pos_bern3 hs hd hsd
  have hu := bareProtonRight_pos_upoly3 (q ^ 2)
  have hpu : 0 < 3 * (q ^ 2) ^ 7 - 2 * (q ^ 2) ^ 6 + 6 * (q ^ 2) ^ 5 - 4 * (q ^ 2) ^ 4 + 7 * (q ^ 2) ^ 3 - 4 * (q ^ 2) ^ 2 + 4 * (q ^ 2) - 2 := by linarith
  have hq_id : gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ = (q ^ 3) * (3 * (q ^ 2) ^ 7 - 2 * (q ^ 2) ^ 6 + 6 * (q ^ 2) ^ 5 - 4 * (q ^ 2) ^ 4 + 7 * (q ^ 2) ^ 3 - 4 * (q ^ 2) ^ 2 + 4 * (q ^ 2) - 2) := by
    simp only [gramDScaled, bareProtonRightVecScaled]; ring
  have hqpow : 0 < (q ^ 3 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonRight_pos_bern4 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((50688 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((277248 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((879744 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1784864 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((2401152 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((2141632 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((1220776 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((403290 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((54672 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((50688 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((277248 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((879744 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1784864 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((2401152 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((2141632 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((1220776 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((403290 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((54672 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 50688 8 1) (add_nonneg (bern_term_nonneg hs hd 277248 7 2) (add_nonneg (bern_term_nonneg hs hd 879744 6 3) (add_nonneg (bern_term_nonneg hs hd 1784864 5 4) (add_nonneg (bern_term_nonneg hs hd 2401152 4 5) (add_nonneg (bern_term_nonneg hs hd 2141632 3 6) (add_nonneg (bern_term_nonneg hs hd 1220776 2 7) (add_nonneg (bern_term_nonneg hs hd 403290 1 8) (bern_term_nonneg hs hd 54672 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonRight_pos_upoly4 (u : R) :
    (512 : R) * (-(2 * u ^ 9) + 7 * u ^ 8 - 6 * u ^ 7 + 14 * u ^ 6 - 12 * u ^ 5 + 15 * u ^ 4 - 12 * u ^ 3 + 8 * u ^ 2 - 6 * u + 2) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((50688 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((277248 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((879744 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1784864 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((2401152 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((2141632 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((1220776 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((403290 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((54672 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareProtonRight_pos_chan4 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonRight_pos_bern4 hs hd hsd
  have hu := bareProtonRight_pos_upoly4 (q ^ 2)
  have hpu : 0 < -(2 * (q ^ 2) ^ 9) + 7 * (q ^ 2) ^ 8 - 6 * (q ^ 2) ^ 7 + 14 * (q ^ 2) ^ 6 - 12 * (q ^ 2) ^ 5 + 15 * (q ^ 2) ^ 4 - 12 * (q ^ 2) ^ 3 + 8 * (q ^ 2) ^ 2 - 6 * (q ^ 2) + 2 := by linarith
  have hq_id : gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ = (q) * (-(2 * (q ^ 2) ^ 9) + 7 * (q ^ 2) ^ 8 - 6 * (q ^ 2) ^ 7 + 14 * (q ^ 2) ^ 6 - 12 * (q ^ 2) ^ 5 + 15 * (q ^ 2) ^ 4 - 12 * (q ^ 2) ^ 3 + 8 * (q ^ 2) ^ 2 - 6 * (q ^ 2) + 2) := by
    simp only [gramDScaled, bareProtonRightVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareProtonRight_pos_bern5 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 1024 * (s ^ 8 + d ^ 8) + (((12288 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((63040 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((181856 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((324272 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((367368 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((258996 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((104140 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((17298 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((12288 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((63040 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((181856 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((324272 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((367368 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((258996 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((104140 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((17298 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 12288 7 1) (add_nonneg (bern_term_nonneg hs hd 63040 6 2) (add_nonneg (bern_term_nonneg hs hd 181856 5 3) (add_nonneg (bern_term_nonneg hs hd 324272 4 4) (add_nonneg (bern_term_nonneg hs hd 367368 3 5) (add_nonneg (bern_term_nonneg hs hd 258996 2 6) (add_nonneg (bern_term_nonneg hs hd 104140 1 7) (bern_term_nonneg hs hd 17298 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareProtonRight_pos_upoly5 (u : R) :
    (256 : R) * (2 * u ^ 8 - 2 * u ^ 7 + 5 * u ^ 6 - 3 * u ^ 5 + 7 * u ^ 4 - 5 * u ^ 3 + 3 * u ^ 2 - 4 * u + 1) =
      1024 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((12288 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((63040 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((181856 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((324272 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((367368 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((258996 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((104140 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((17298 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareProtonRight_pos_chan5 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareProtonRight_pos_bern5 hs hd hsd
  have hu := bareProtonRight_pos_upoly5 (q ^ 2)
  have hpu : 0 < 2 * (q ^ 2) ^ 8 - 2 * (q ^ 2) ^ 7 + 5 * (q ^ 2) ^ 6 - 3 * (q ^ 2) ^ 5 + 7 * (q ^ 2) ^ 4 - 5 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 4 * (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareProtonRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareProtonRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareProtonRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareProtonRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareProtonRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareProtonRightVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (2 * (q ^ 2) ^ 8 - 2 * (q ^ 2) ^ 7 + 5 * (q ^ 2) ^ 6 - 3 * (q ^ 2) ^ 5 + 7 * (q ^ 2) ^ 4 - 5 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 4 * (q ^ 2) + 1) := by
    simp only [gramDScaled, bareProtonRightVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

/-- **Strict 6-channel Frobenius positivity of `bareProtonRightVecScaled` on `1 ≤ q²` and `2 q² ≤ 3`.** -/
theorem bareProtonRight_pos {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramDScaled q i j * bareProtonRightVecScaled q j := by
  rw [sum_fin6]
  fin_cases i
  · exact bareProtonRight_pos_chan0 hq hq1 hq2
  · exact bareProtonRight_pos_chan1 hq hq1 hq2
  · exact bareProtonRight_pos_chan2 hq hq1 hq2
  · exact bareProtonRight_pos_chan3 hq hq1 hq2
  · exact bareProtonRight_pos_chan4 hq hq1 hq2
  · exact bareProtonRight_pos_chan5 hq hq1 hq2

private lemma bareNeutronRight_pos_bern0 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((44032 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((209664 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((581184 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1035264 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1231552 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((981136 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((506588 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((154520 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((17229 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((44032 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((209664 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((581184 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1035264 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1231552 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((981136 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((506588 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((154520 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((17229 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 44032 8 1) (add_nonneg (bern_term_nonneg hs hd 209664 7 2) (add_nonneg (bern_term_nonneg hs hd 581184 6 3) (add_nonneg (bern_term_nonneg hs hd 1035264 5 4) (add_nonneg (bern_term_nonneg hs hd 1231552 4 5) (add_nonneg (bern_term_nonneg hs hd 981136 3 6) (add_nonneg (bern_term_nonneg hs hd 506588 2 7) (add_nonneg (bern_term_nonneg hs hd 154520 1 8) (bern_term_nonneg hs hd 17229 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronRight_pos_upoly0 (u : R) :
    (512 : R) * (u ^ 9 - u ^ 8 - u ^ 7 + u ^ 6 + u ^ 5 + 3 * u ^ 4 + 2 * u ^ 3 + 2 * u ^ 2 + u - 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((44032 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((209664 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((581184 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1035264 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1231552 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((981136 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((506588 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((154520 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((17229 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareNeutronRight_pos_chan0 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronRight_pos_bern0 hs hd hsd
  have hu := bareNeutronRight_pos_upoly0 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 9 - (q ^ 2) ^ 8 - (q ^ 2) ^ 7 + (q ^ 2) ^ 6 + (q ^ 2) ^ 5 + 3 * (q ^ 2) ^ 4 + 2 * (q ^ 2) ^ 3 + 2 * (q ^ 2) ^ 2 + (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨0, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨0, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ = (q) * ((q ^ 2) ^ 9 - (q ^ 2) ^ 8 - (q ^ 2) ^ 7 + (q ^ 2) ^ 6 + (q ^ 2) ^ 5 + 3 * (q ^ 2) ^ 4 + 2 * (q ^ 2) ^ 3 + 2 * (q ^ 2) ^ 2 + (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronRightVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronRight_pos_bern1 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 10 + d ^ 10) + (((51200 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((290048 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((980480 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2190912 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((3383840 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((3662128 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((2745640 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((1366632 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((408330 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((51579 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := by
  have hmain : 0 < s ^ 10 + d ^ 10 := pow_pos_of_sum_eq_one hs hd hsd 10
  have hrem : 0 ≤ (((51200 : ℕ) : R) * (s ^ 9 * d ^ 1) + (((290048 : ℕ) : R) * (s ^ 8 * d ^ 2) + (((980480 : ℕ) : R) * (s ^ 7 * d ^ 3) + (((2190912 : ℕ) : R) * (s ^ 6 * d ^ 4) + (((3383840 : ℕ) : R) * (s ^ 5 * d ^ 5) + (((3662128 : ℕ) : R) * (s ^ 4 * d ^ 6) + (((2745640 : ℕ) : R) * (s ^ 3 * d ^ 7) + (((1366632 : ℕ) : R) * (s ^ 2 * d ^ 8) + (((408330 : ℕ) : R) * (s ^ 1 * d ^ 9) + ((51579 : ℕ) : R) * (s ^ 0 * d ^ 10)))))))))) := (add_nonneg (bern_term_nonneg hs hd 51200 9 1) (add_nonneg (bern_term_nonneg hs hd 290048 8 2) (add_nonneg (bern_term_nonneg hs hd 980480 7 3) (add_nonneg (bern_term_nonneg hs hd 2190912 6 4) (add_nonneg (bern_term_nonneg hs hd 3383840 5 5) (add_nonneg (bern_term_nonneg hs hd 3662128 4 6) (add_nonneg (bern_term_nonneg hs hd 2745640 3 7) (add_nonneg (bern_term_nonneg hs hd 1366632 2 8) (add_nonneg (bern_term_nonneg hs hd 408330 1 9) (bern_term_nonneg hs hd 51579 0 10))))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronRight_pos_upoly1 (u : R) :
    (1024 : R) * (u ^ 10 - u ^ 9 + u ^ 7 + 2 * u ^ 5 + u ^ 3 - u + 1) =
      4096 * ((3 - 2 * u) ^ 10 + (2 * u - 2) ^ 10) +
      (((51200 : ℕ) : R) * ((3 - 2 * u) ^ 9 * (2 * u - 2) ^ 1) + (((290048 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 2) + (((980480 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 3) + (((2190912 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 4) + (((3383840 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 5) + (((3662128 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 6) + (((2745640 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 7) + (((1366632 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 8) + (((408330 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 9) + ((51579 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 10)))))))))) := by
  ring

private lemma bareNeutronRight_pos_chan1 {q : R} (_hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronRight_pos_bern1 hs hd hsd
  have hu := bareNeutronRight_pos_upoly1 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 10 - (q ^ 2) ^ 9 + (q ^ 2) ^ 7 + 2 * (q ^ 2) ^ 5 + (q ^ 2) ^ 3 - (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨1, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨1, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ = (1) * ((q ^ 2) ^ 10 - (q ^ 2) ^ 9 + (q ^ 2) ^ 7 + 2 * (q ^ 2) ^ 5 + (q ^ 2) ^ 3 - (q ^ 2) + 1) := by
    simp only [gramDScaled, bareNeutronRightVecScaled]; ring
  have hqpow : 0 < (1 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronRight_pos_bern2 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 8 + d ^ 8) + (((40960 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((178688 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((444160 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((687824 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((679120 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((417096 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((145490 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((17929 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := by
  have hmain : 0 < s ^ 8 + d ^ 8 := pow_pos_of_sum_eq_one hs hd hsd 8
  have hrem : 0 ≤ (((40960 : ℕ) : R) * (s ^ 7 * d ^ 1) + (((178688 : ℕ) : R) * (s ^ 6 * d ^ 2) + (((444160 : ℕ) : R) * (s ^ 5 * d ^ 3) + (((687824 : ℕ) : R) * (s ^ 4 * d ^ 4) + (((679120 : ℕ) : R) * (s ^ 3 * d ^ 5) + (((417096 : ℕ) : R) * (s ^ 2 * d ^ 6) + (((145490 : ℕ) : R) * (s ^ 1 * d ^ 7) + ((17929 : ℕ) : R) * (s ^ 0 * d ^ 8)))))))) := (add_nonneg (bern_term_nonneg hs hd 40960 7 1) (add_nonneg (bern_term_nonneg hs hd 178688 6 2) (add_nonneg (bern_term_nonneg hs hd 444160 5 3) (add_nonneg (bern_term_nonneg hs hd 687824 4 4) (add_nonneg (bern_term_nonneg hs hd 679120 3 5) (add_nonneg (bern_term_nonneg hs hd 417096 2 6) (add_nonneg (bern_term_nonneg hs hd 145490 1 7) (bern_term_nonneg hs hd 17929 0 8))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronRight_pos_upoly2 (u : R) :
    (256 : R) * (-(u ^ 8) + u ^ 7 + 3 * u ^ 6 + 3 * u ^ 5 + 4 * u ^ 4 + 3 * u ^ 3 + 3 * u ^ 2 + u - 1) =
      4096 * ((3 - 2 * u) ^ 8 + (2 * u - 2) ^ 8) +
      (((40960 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 1) + (((178688 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 2) + (((444160 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 3) + (((687824 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 4) + (((679120 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 5) + (((417096 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 6) + (((145490 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 7) + ((17929 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 8)))))))) := by
  ring

private lemma bareNeutronRight_pos_chan2 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronRight_pos_bern2 hs hd hsd
  have hu := bareNeutronRight_pos_upoly2 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 8) + (q ^ 2) ^ 7 + 3 * (q ^ 2) ^ 6 + 3 * (q ^ 2) ^ 5 + 4 * (q ^ 2) ^ 4 + 3 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 + (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨2, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨2, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ = (q ^ 2) * (-((q ^ 2) ^ 8) + (q ^ 2) ^ 7 + 3 * (q ^ 2) ^ 6 + 3 * (q ^ 2) ^ 5 + 4 * (q ^ 2) ^ 4 + 3 * (q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 + (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronRightVecScaled]; ring
  have hqpow : 0 < (q ^ 2 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronRight_pos_bern3 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 1024 * (s ^ 7 + d ^ 7) + (((9472 : ℕ) : R) * (s ^ 6 * d ^ 1) + (((37440 : ℕ) : R) * (s ^ 5 * d ^ 2) + (((82160 : ℕ) : R) * (s ^ 4 * d ^ 3) + (((108296 : ℕ) : R) * (s ^ 3 * d ^ 4) + (((85864 : ℕ) : R) * (s ^ 2 * d ^ 5) + (((37960 : ℕ) : R) * (s ^ 1 * d ^ 6) + ((6201 : ℕ) : R) * (s ^ 0 * d ^ 7))))))) := by
  have hmain : 0 < s ^ 7 + d ^ 7 := pow_pos_of_sum_eq_one hs hd hsd 7
  have hrem : 0 ≤ (((9472 : ℕ) : R) * (s ^ 6 * d ^ 1) + (((37440 : ℕ) : R) * (s ^ 5 * d ^ 2) + (((82160 : ℕ) : R) * (s ^ 4 * d ^ 3) + (((108296 : ℕ) : R) * (s ^ 3 * d ^ 4) + (((85864 : ℕ) : R) * (s ^ 2 * d ^ 5) + (((37960 : ℕ) : R) * (s ^ 1 * d ^ 6) + ((6201 : ℕ) : R) * (s ^ 0 * d ^ 7))))))) := (add_nonneg (bern_term_nonneg hs hd 9472 6 1) (add_nonneg (bern_term_nonneg hs hd 37440 5 2) (add_nonneg (bern_term_nonneg hs hd 82160 4 3) (add_nonneg (bern_term_nonneg hs hd 108296 3 4) (add_nonneg (bern_term_nonneg hs hd 85864 2 5) (add_nonneg (bern_term_nonneg hs hd 37960 1 6) (bern_term_nonneg hs hd 6201 0 7)))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronRight_pos_upoly3 (u : R) :
    (128 : R) * (u ^ 7 + u ^ 6 + u ^ 5 + 2 * u ^ 4 + 2 * u ^ 3 + 2 * u ^ 2 - 1) =
      1024 * ((3 - 2 * u) ^ 7 + (2 * u - 2) ^ 7) +
      (((9472 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 1) + (((37440 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 2) + (((82160 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 3) + (((108296 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 4) + (((85864 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 5) + (((37960 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 6) + ((6201 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 7))))))) := by
  ring

private lemma bareNeutronRight_pos_chan3 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronRight_pos_bern3 hs hd hsd
  have hu := bareNeutronRight_pos_upoly3 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 7 + (q ^ 2) ^ 6 + (q ^ 2) ^ 5 + 2 * (q ^ 2) ^ 4 + 2 * (q ^ 2) ^ 3 + 2 * (q ^ 2) ^ 2 - 1 := by linarith
  have hq_id : gramDScaled q ⟨3, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨3, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ = (q ^ 3) * ((q ^ 2) ^ 7 + (q ^ 2) ^ 6 + (q ^ 2) ^ 5 + 2 * (q ^ 2) ^ 4 + 2 * (q ^ 2) ^ 3 + 2 * (q ^ 2) ^ 2 - 1) := by
    simp only [gramDScaled, bareNeutronRightVecScaled]; ring
  have hqpow : 0 < (q ^ 3 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronRight_pos_bern4 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 4096 * (s ^ 9 + d ^ 9) + (((48128 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((250624 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((758336 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1467904 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1883248 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1599616 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((866232 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((270880 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((33079 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := by
  have hmain : 0 < s ^ 9 + d ^ 9 := pow_pos_of_sum_eq_one hs hd hsd 9
  have hrem : 0 ≤ (((48128 : ℕ) : R) * (s ^ 8 * d ^ 1) + (((250624 : ℕ) : R) * (s ^ 7 * d ^ 2) + (((758336 : ℕ) : R) * (s ^ 6 * d ^ 3) + (((1467904 : ℕ) : R) * (s ^ 5 * d ^ 4) + (((1883248 : ℕ) : R) * (s ^ 4 * d ^ 5) + (((1599616 : ℕ) : R) * (s ^ 3 * d ^ 6) + (((866232 : ℕ) : R) * (s ^ 2 * d ^ 7) + (((270880 : ℕ) : R) * (s ^ 1 * d ^ 8) + ((33079 : ℕ) : R) * (s ^ 0 * d ^ 9))))))))) := (add_nonneg (bern_term_nonneg hs hd 48128 8 1) (add_nonneg (bern_term_nonneg hs hd 250624 7 2) (add_nonneg (bern_term_nonneg hs hd 758336 6 3) (add_nonneg (bern_term_nonneg hs hd 1467904 5 4) (add_nonneg (bern_term_nonneg hs hd 1883248 4 5) (add_nonneg (bern_term_nonneg hs hd 1599616 3 6) (add_nonneg (bern_term_nonneg hs hd 866232 2 7) (add_nonneg (bern_term_nonneg hs hd 270880 1 8) (bern_term_nonneg hs hd 33079 0 9)))))))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronRight_pos_upoly4 (u : R) :
    (512 : R) * (-(u ^ 9) + u ^ 8 + 2 * u ^ 7 + 2 * u ^ 6 + 3 * u ^ 5 + u ^ 4 + u ^ 3 - u ^ 2 - u + 1) =
      4096 * ((3 - 2 * u) ^ 9 + (2 * u - 2) ^ 9) +
      (((48128 : ℕ) : R) * ((3 - 2 * u) ^ 8 * (2 * u - 2) ^ 1) + (((250624 : ℕ) : R) * ((3 - 2 * u) ^ 7 * (2 * u - 2) ^ 2) + (((758336 : ℕ) : R) * ((3 - 2 * u) ^ 6 * (2 * u - 2) ^ 3) + (((1467904 : ℕ) : R) * ((3 - 2 * u) ^ 5 * (2 * u - 2) ^ 4) + (((1883248 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 5) + (((1599616 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 6) + (((866232 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 7) + (((270880 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 8) + ((33079 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 9))))))))) := by
  ring

private lemma bareNeutronRight_pos_chan4 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronRight_pos_bern4 hs hd hsd
  have hu := bareNeutronRight_pos_upoly4 (q ^ 2)
  have hpu : 0 < -((q ^ 2) ^ 9) + (q ^ 2) ^ 8 + 2 * (q ^ 2) ^ 7 + 2 * (q ^ 2) ^ 6 + 3 * (q ^ 2) ^ 5 + (q ^ 2) ^ 4 + (q ^ 2) ^ 3 - (q ^ 2) ^ 2 - (q ^ 2) + 1 := by linarith
  have hq_id : gramDScaled q ⟨4, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨4, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ = (q) * (-((q ^ 2) ^ 9) + (q ^ 2) ^ 8 + 2 * (q ^ 2) ^ 7 + 2 * (q ^ 2) ^ 6 + 3 * (q ^ 2) ^ 5 + (q ^ 2) ^ 4 + (q ^ 2) ^ 3 - (q ^ 2) ^ 2 - (q ^ 2) + 1) := by
    simp only [gramDScaled, bareNeutronRightVecScaled]; ring
  have hqpow : 0 < (q : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

private lemma bareNeutronRight_pos_bern5 {s d : R} (hs : 0 ≤ s) (hd : 0 ≤ d) (hsd : s + d = 1) :
    0 < 128 * (s ^ 5 + d ^ 5) + (((960 : ℕ) : R) * (s ^ 4 * d ^ 1) + (((2792 : ℕ) : R) * (s ^ 3 * d ^ 2) + (((3976 : ℕ) : R) * (s ^ 2 * d ^ 3) + (((2790 : ℕ) : R) * (s ^ 1 * d ^ 4) + ((647 : ℕ) : R) * (s ^ 0 * d ^ 5))))) := by
  have hmain : 0 < s ^ 5 + d ^ 5 := pow_pos_of_sum_eq_one hs hd hsd 5
  have hrem : 0 ≤ (((960 : ℕ) : R) * (s ^ 4 * d ^ 1) + (((2792 : ℕ) : R) * (s ^ 3 * d ^ 2) + (((3976 : ℕ) : R) * (s ^ 2 * d ^ 3) + (((2790 : ℕ) : R) * (s ^ 1 * d ^ 4) + ((647 : ℕ) : R) * (s ^ 0 * d ^ 5))))) := (add_nonneg (bern_term_nonneg hs hd 960 4 1) (add_nonneg (bern_term_nonneg hs hd 2792 3 2) (add_nonneg (bern_term_nonneg hs hd 3976 2 3) (add_nonneg (bern_term_nonneg hs hd 2790 1 4) (bern_term_nonneg hs hd 647 0 5)))))
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
private lemma bareNeutronRight_pos_upoly5 (u : R) :
    (32 : R) * (u ^ 5 + 2 * u ^ 4 + 2 * u ^ 3 + u ^ 2 - u - 1) =
      128 * ((3 - 2 * u) ^ 5 + (2 * u - 2) ^ 5) +
      (((960 : ℕ) : R) * ((3 - 2 * u) ^ 4 * (2 * u - 2) ^ 1) + (((2792 : ℕ) : R) * ((3 - 2 * u) ^ 3 * (2 * u - 2) ^ 2) + (((3976 : ℕ) : R) * ((3 - 2 * u) ^ 2 * (2 * u - 2) ^ 3) + (((2790 : ℕ) : R) * ((3 - 2 * u) ^ 1 * (2 * u - 2) ^ 4) + ((647 : ℕ) : R) * ((3 - 2 * u) ^ 0 * (2 * u - 2) ^ 5))))) := by
  ring

private lemma bareNeutronRight_pos_chan5 {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) :
    0 < gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ := by
  have hs : 0 ≤ 3 - 2 * q ^ 2 := by linarith
  have hd : 0 ≤ 2 * q ^ 2 - 2 := by linarith
  have hsd : (3 - 2 * q ^ 2) + (2 * q ^ 2 - 2) = 1 := by ring
  have hb := bareNeutronRight_pos_bern5 hs hd hsd
  have hu := bareNeutronRight_pos_upoly5 (q ^ 2)
  have hpu : 0 < (q ^ 2) ^ 5 + 2 * (q ^ 2) ^ 4 + 2 * (q ^ 2) ^ 3 + (q ^ 2) ^ 2 - (q ^ 2) - 1 := by linarith
  have hq_id : gramDScaled q ⟨5, by decide⟩ ⟨0, by decide⟩ * bareNeutronRightVecScaled q ⟨0, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨1, by decide⟩ * bareNeutronRightVecScaled q ⟨1, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨2, by decide⟩ * bareNeutronRightVecScaled q ⟨2, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨3, by decide⟩ * bareNeutronRightVecScaled q ⟨3, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨4, by decide⟩ * bareNeutronRightVecScaled q ⟨4, by decide⟩ + gramDScaled q ⟨5, by decide⟩ ⟨5, by decide⟩ * bareNeutronRightVecScaled q ⟨5, by decide⟩ = (q ^ 4) * ((q ^ 2) ^ 5 + 2 * (q ^ 2) ^ 4 + 2 * (q ^ 2) ^ 3 + (q ^ 2) ^ 2 - (q ^ 2) - 1) := by
    simp only [gramDScaled, bareNeutronRightVecScaled]; ring
  have hqpow : 0 < (q ^ 4 : R) := by positivity
  rw [hq_id]
  exact mul_pos hqpow hpu

/-- **Strict 6-channel Frobenius positivity of `bareNeutronRightVecScaled` on `1 ≤ q²` and `2 q² ≤ 3`.** -/
theorem bareNeutronRight_pos {q : R} (hq : 0 < q) (hq1 : 1 ≤ q ^ 2) (hq2 : 2 * q ^ 2 ≤ 3) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramDScaled q i j * bareNeutronRightVecScaled q j := by
  rw [sum_fin6]
  fin_cases i
  · exact bareNeutronRight_pos_chan0 hq hq1 hq2
  · exact bareNeutronRight_pos_chan1 hq hq1 hq2
  · exact bareNeutronRight_pos_chan2 hq hq1 hq2
  · exact bareNeutronRight_pos_chan3 hq hq1 hq2
  · exact bareNeutronRight_pos_chan4 hq hq1 hq2
  · exact bareNeutronRight_pos_chan5 hq hq1 hq2

end OrderedPositivity

end QOU.Confinement
