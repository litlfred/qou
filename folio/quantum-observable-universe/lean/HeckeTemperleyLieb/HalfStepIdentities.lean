import BraidKnotOctonion.PhotonTLKernel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Identities in `h = q - q⁻¹` and `[2] = q + q⁻¹`

The half step `h = (u - u⁻¹)(u + u⁻¹)` with `q = u²`, the off-diagonal coupling of the two-dimensional
representation of the three-strand Hecke algebra, and the Markov weight of the shape `(2,1)`. Everything is
over a commutative ring. Bean `qou-elyd`.
-/

namespace QOU.HalfStepIdentities

open QOU.SchurWeyl QOU.PhotonInaudibleTL
open scoped nonZeroDivisors

variable {R : Type*} [CommRing R]

/-- The matrices `diag(q, -q⁻¹)` and `(a, b; c, d)` satisfy the braid relation and the quadratic relation of the
Hecke algebra of three strands: the eight scalar equations. -/
def IsHeckePair (q qi a b c d : R) : Prop :=
  (q * a * q = a * q * a - b * qi * c ∧ -(q * b * qi) = a * q * b - b * qi * d ∧
    -(qi * c * q) = c * q * a - d * qi * c ∧ qi * d * qi = c * q * b - d * qi * d) ∧
  (a * a + b * c = (q - qi) * a + 1 ∧ a * b + b * d = (q - qi) * b ∧
    c * a + d * c = (q - qi) * c ∧ c * b + d * d = (q - qi) * d + 1)

theorem isHeckePair_iff {q qi w a b c d : R} (hq : q * qi = 1) (hw : (q + qi) * w = 1) (hb : b ∈ R⁰) :
    IsHeckePair q qi a b c d ↔ a = -(qi ^ 2 * w) ∧ d = q ^ 2 * w ∧ b * c = 1 - w ^ 2 := by
  constructor
  · rintro ⟨⟨-, h2, -, -⟩, h5, h6, -, -⟩
    have e1 : a + d = q - qi := (mul_cancel_left_mem_nonZeroDivisors hb).1 (by linear_combination h6)
    have e2 : q * a - qi * d = -1 := (mul_cancel_left_mem_nonZeroDivisors hb).1 (by linear_combination -h2 - b * hq)
    have ea : a = -(qi ^ 2 * w) := by linear_combination w * (e2 + qi * e1 + hq) - a * hw
    have ed : d = q ^ 2 * w := by linear_combination w * (q * e1 - e2 - hq) - d * hw
    refine ⟨ea, ed, ?_⟩
    have e3 : a * d = -w ^ 2 := by rw [ea, ed]; linear_combination -w ^ 2 * (q * qi + 1) * hq
    linear_combination h5 - a * e1 + e3
  · rintro ⟨rfl, rfl, h⟩
    have hs : q ^ 2 * w - qi ^ 2 * w = q - qi := by linear_combination (q - qi) * hw
    have hp : qi ^ 2 * w * (q ^ 2 * w) = w ^ 2 := by linear_combination w ^ 2 * (q * qi + 1) * hq
    have hc : c * b = 1 - w ^ 2 := by rw [mul_comm, h]
    have k1 : q * (qi ^ 2 * w) = qi * w := by linear_combination qi * w * hq
    have k2 : qi * (q ^ 2 * w) = q * w := by linear_combination q * w * hq
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
    · linear_combination qi * h + (-w * (q * qi + 1) - qi ^ 3 * w ^ 2 + qi * w ^ 2 + w) * hq + (-(qi ^ 2 * w) - qi) * hw
    · linear_combination -b * hq + b * k1 + b * k2 + b * hw
    · linear_combination -c * hq + c * k1 + c * k2 + c * hw
    · linear_combination -q * hc - (-w * (q * qi + 1) - q ^ 3 * w ^ 2 + q * w ^ 2 + w) * hq + (q ^ 2 * w + q) * hw
    · linear_combination h - qi ^ 2 * w * hs + hp
    · linear_combination b * hs
    · linear_combination c * hs
    · linear_combination hc + q ^ 2 * w * hs + hp

/-- **Identities in `h` and `[2]`, every item.** -/
theorem half_step_identities_every_item :
    -- HALF STEP: `h = (u - u⁻¹)(u + u⁻¹)` for `q = u²`; the inversion `u ↦ u⁻¹` changes the sign of the first factor and fixes the second
    (∀ {R : Type*} [CommRing R] (u : Rˣ), ((u ^ 2 : Rˣ) : R) - ↑(u ^ 2)⁻¹ = ((u : R) - ↑u⁻¹) * ((u : R) + ↑u⁻¹) ∧
      ((u⁻¹ : Rˣ) : R) - ↑(u⁻¹)⁻¹ = -((u : R) - ↑u⁻¹) ∧ ((u⁻¹ : Rˣ) : R) + ↑(u⁻¹)⁻¹ = (u : R) + ↑u⁻¹) ∧
    -- for real `u > 0` the second factor is the reciprocal `[2]/q²` of the Markov parameter only at `u = 1`
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (u : Kˣ), 0 < (u : K) →
      ((u : K) + ↑u⁻¹ = (((u ^ 2 : Kˣ) : K) + ↑(u ^ 2)⁻¹) * ↑((u ^ 2) ^ 2)⁻¹ ↔ u = 1)) ∧
    ∀ {R : Type*} [CommRing R] {q qi w z : R}, q * qi = 1 → (q + qi) * w = 1 → z * (q + qi) = q ^ 2 →
      -- `[2]² = h² + 4`, and `z⁻¹ = [2]/q²`
      (q + qi) ^ 2 = (q - qi) ^ 2 + 4 ∧ z * ((q + qi) * qi ^ 2) = 1 ∧
      -- THE COUPLING: the two-dimensional representation has off-diagonal product `b² = 1 - 1/[2]²`, and diagonal
      -- entries `-q⁻²/[2]`, `q²/[2]`
      (∀ {a b c d : R}, b ∈ R⁰ → (IsHeckePair q qi a b c d ↔ a = -(qi ^ 2 * w) ∧ d = q ^ 2 * w ∧ b * c = 1 - w ^ 2)) ∧
      -- `-b² - 1/2 = -3/2 + 1/[2]² = -3/2 + 1/(h² + 4)`, and `[2]` and `h²` are fixed by `q ↦ q⁻¹`
      (∀ half : R, 2 * half = 1 → -(1 - w ^ 2) - half = -(3 * half) + w ^ 2 ∧ w ^ 2 * ((q - qi) ^ 2 + 4) = 1) ∧
      (qi + q) * w = 1 ∧ (qi - q) ^ 2 = (q - qi) ^ 2 ∧
      -- at `q = 1` the value is `-5/4`
      (q = 1 → 4 * (-(1 - w ^ 2) * 2 - 1) = -(5 * 2)) ∧
      -- THE WEIGHTS of the two-row Markov trace in the characters of `(3)`, `(2,1)`, `(1³)`: `1 - 2/[2]²`, `1/[2]²`, `0`
      ∀ t : Hecke R q qi 2 →ₗ[R] R, IsTwoRow q qi z t → ∀ y₃ y₂₁ y₁₁₁ : R, q ^ 2 + 1 + qi ^ 2 ∈ R⁰ →
        ((t 1 = y₃ + 2 * y₂₁ + y₁₁₁ ∧ t (Hecke.σ R q qi 2 0) = q * y₃ + (q - qi) * y₂₁ - qi * y₁₁₁ ∧
            t (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = q ^ 2 * y₃ - y₂₁ + qi ^ 2 * y₁₁₁ ∧
            t (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0) = q ^ 3 * y₃ - qi ^ 3 * y₁₁₁) ↔
          y₃ = 1 - 2 * w ^ 2 ∧ y₂₁ = w ^ 2 ∧ y₁₁₁ = 0) := by
  refine ⟨fun u => ⟨?_, by simp, by simp [add_comm]⟩, fun {K} _ _ _ u hu => ?_, fun {R} _ {q qi w z} hq hw hz => ?_⟩
  · have h := Units.mul_inv u
    push_cast [← inv_pow]; ring
  · set v : K := ((u⁻¹ : Kˣ) : K) with hv
    have h : (u : K) * v = 1 := Units.mul_inv u
    have e1 : (((u ^ 2)⁻¹ : Kˣ) : K) = v ^ 2 := by rw [← inv_pow, Units.val_pow_eq_pow_val]
    have e2 : ((((u ^ 2) ^ 2)⁻¹ : Kˣ) : K) = v ^ 4 := by rw [← pow_mul, ← inv_pow, Units.val_pow_eq_pow_val]
    rw [e1, e2, Units.val_pow_eq_pow_val]
    constructor
    · intro H
      have k : ((u : K) - 1) * ((u : K) ^ 6 + u ^ 5 + 2 * u ^ 4 + u ^ 3 + u ^ 2 + u + 1) = 0 := by
        linear_combination u ^ 6 * H + (-u ^ 5 + u ^ 4 * ((u * v) ^ 3 + (u * v) ^ 2 + u * v + 1) +
          ((u * v) ^ 5 + (u * v) ^ 4 + (u * v) ^ 3 + (u * v) ^ 2 + u * v + 1)) * h
      have p : 0 < (u : K) ^ 6 + u ^ 5 + 2 * u ^ 4 + u ^ 3 + u ^ 2 + u + 1 := by positivity
      rcases mul_eq_zero.1 k with k | k
      · exact Units.ext (by rw [Units.val_one]; exact sub_eq_zero.1 k)
      · exact absurd k p.ne'
    · rintro rfl
      simp [hv]
  · have hz' : z = q ^ 2 * w := by linear_combination w * hz - z * hw
    refine ⟨by linear_combination 4 * hq, by linear_combination qi ^ 2 * hz + (q * qi + 1) * hq, fun hb => isHeckePair_iff hq hw hb,
      fun half hh => ⟨by linear_combination hh, ?_⟩, by rw [add_comm]; exact hw, by ring, fun h1 => ?_, fun t ht y₃ y₂₁ y₁₁₁ h3 => ?_⟩
    · linear_combination ((q + qi) * w + 1) * hw - 4 * w ^ 2 * hq
    · subst h1
      rw [one_mul] at hq
      subst hq
      linear_combination 2 * (2 * w + 1) * hw
    · have hg : (q ^ 2 + 1) * w - q = 0 := by linear_combination q * hw - w * hq
      set g : R := (q ^ 2 + 1) * w - q with hgd
      rw [ht.one, ht.σ0, ht.σ01, ht.σ010, hz']
      constructor
      · rintro ⟨h1, h2, h4, -⟩
        have s : y₂₁ + y₁₁₁ = w ^ 2 := by linear_combination -w * (q * h1 - h2) - (y₂₁ + y₁₁₁) * hw - w * q * hw + w ^ 2 * hq
        have y0 : y₁₁₁ = 0 := (mul_cancel_left_mem_nonZeroDivisors h3).1
          (by linear_combination -h4 + q ^ 2 * h1 + (2 * q ^ 2 + 1) * s + (2 * q + g) * hg)
        exact ⟨by linear_combination -h1 - 2 * s + y0, by linear_combination s - y0, y0⟩
      · rintro ⟨rfl, rfl, rfl⟩
        refine ⟨by ring, ?_, ?_, ?_⟩
        · linear_combination hg + w * hw
        · linear_combination (2 * q + g) * hg
        · linear_combination (q ^ 3 * w + q ^ 2) * hg - q ^ 3 * w ^ 2 * hq

end QOU.HalfStepIdentities
