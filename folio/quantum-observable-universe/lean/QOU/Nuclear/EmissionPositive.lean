import MathlibExt.FourStrandBlocks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A nucleon core that emits one gluon passes the positivity test

The word is `(σ₀σ₁⁻¹)³ σ₂²` on four strands: the core on three quarks, then the third quark once round one
strand of a pair that was inactive. The blocks of four strands that are tested are `(4)`, `(3,1)`, `(2,2)`
for isospin and `(2,1,1)` for the whole being colourless.

* `chi22_eq`: on `(2,2)` the character is `(h² + 2)(1 - 3h⁴ - h⁶)`, `h = q - q⁻¹`, over a commutative ring.
* `chi22_nonneg_iff`: so it is nonnegative exactly when `3h⁴ + h⁶ ≤ 1`, the condition under which the first
  gluon does not lower the action of the core.
* `emission_positive`: all four characters are positive for `1 ≤ q ≤ 7/5`.

The blocks and their relations are in `MathlibExt.FourStrandBlocks`. That they are the
blocks named by the partitions is standard and is not proved here. No measured value is used.
-/

namespace QOU.EmissionPositive
open MathlibExt.FourStrandBlocks

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **On `(2,2)` the test is `3h⁴ + h⁶ ≤ 1`.** -/
theorem chi22_nonneg_iff {q p : R} (h : q * p = 1) :
    0 ≤ chi22 q p ↔ 3 * (q - p) ^ 4 + (q - p) ^ 6 ≤ 1 := by
  rw [chi22_eq h, mul_nonneg_iff_of_pos_left (by positivity)]
  constructor <;> intro H <;> linarith

theorem small {q p : R} (h : q * p = 1) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) :
    3 * (q - p) ^ 4 + (q - p) ^ 6 < 1 := by
  have hq0 : 0 < q := by linarith
  have hp0 : 0 < p := pos_of_mul_pos_right (by rw [h]; exact one_pos) hq0.le
  have hp1 : p ≤ 1 := by nlinarith
  have hp7 : 5 ≤ 7 * p := by nlinarith
  have x1 : 1225 * (q - p) ^ 2 ≤ 576 := by nlinarith
  have x0 : 0 ≤ (q - p) ^ 2 := sq_nonneg _
  have y : 4 * (q - p) ^ 4 ≤ 1 := by nlinarith
  have z : 8 * (q - p) ^ 6 ≤ 1 := by
    have : (q - p) ^ 6 = (q - p) ^ 2 * (q - p) ^ 4 := by ring
    have h4 : 0 ≤ (q - p) ^ 4 := by positivity
    nlinarith
  linarith

theorem chi31_pos {q p : R} (h : q * p = 1) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) : 0 < chi31 q p := by
  have hq0 : 0 < q := by linarith
  obtain ⟨a, ha⟩ : ∃ a, a = 7 - 5 * q := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = q - 1 := ⟨_, rfl⟩
  have a0 : 0 ≤ a := by linarith
  have b0 : 0 ≤ b := by linarith
  have key : 0 < 3*a^16 + 292*a^15*b + 13320*a^14*b^2 + 377980*a^13*b^3 + 7467148*a^12*b^4 + 108873508*a^11*b^5 + 1211535720*a^10*b^6 + 10491387164*a^9*b^7 + 71406277850*a^8*b^8 + 382941559436*a^7*b^9 + 1610999481816*a^6*b^10 + 5252735274772*a^5*b^11 + 12986276365852*a^4*b^12 + 23466595497772*a^3*b^13 + 29109932615736*a^2*b^14 + 22010295801172*a*b^15 + 7565773570299*b^16 := by
    rcases b0.eq_or_lt with hz | hz
    · have : 0 < a := by linarith
      positivity
    · positivity
  have e : 3*a^16 + 292*a^15*b + 13320*a^14*b^2 + 377980*a^13*b^3 + 7467148*a^12*b^4 + 108873508*a^11*b^5 + 1211535720*a^10*b^6 + 10491387164*a^9*b^7 + 71406277850*a^8*b^8 + 382941559436*a^7*b^9 + 1610999481816*a^6*b^10 + 5252735274772*a^5*b^11 + 12986276365852*a^4*b^12 + 23466595497772*a^3*b^13 + 29109932615736*a^2*b^14 + 22010295801172*a*b^15 + 7565773570299*b^16 =
      2 ^ 16 * (q ^ 8 * chi31 q p) := by
    rw [chi31_eq h, ha, hb]
    linear_combination (-2 ^ 16 * (-p^3*q^7 - p^2*q^6 + 5*p*q^7 - p*q^5 + 5*q^6 - q^4)) * h
  rw [e] at key
  exact pos_of_mul_pos_right (pos_of_mul_pos_right key (by positivity)) (by positivity)

theorem chi211_pos {q p : R} (h : q * p = 1) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) : 0 < chi211 q p := by
  have hq0 : 0 < q := by linarith
  obtain ⟨a, ha⟩ : ∃ a, a = 7 - 5 * q := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = q - 1 := ⟨_, rfl⟩
  have a0 : 0 ≤ a := by linarith
  have b0 : 0 ≤ b := by linarith
  have key : 0 < 3*a^12 + 224*a^11*b + 7670*a^10*b^2 + 159280*a^9*b^3 + 2234053*a^8*b^4 + 22289472*a^7*b^5 + 162130580*a^6*b^6 + 865733856*a^5*b^7 + 3365163613*a^4*b^8 + 9276058720*a^3*b^9 + 17187508886*a^2*b^10 + 19185916784*a*b^11 + 9734458299*b^12 := by
    rcases b0.eq_or_lt with hz | hz
    · have : 0 < a := by linarith
      positivity
    · positivity
  have e : 3*a^12 + 224*a^11*b + 7670*a^10*b^2 + 159280*a^9*b^3 + 2234053*a^8*b^4 + 22289472*a^7*b^5 + 162130580*a^6*b^6 + 865733856*a^5*b^7 + 3365163613*a^4*b^8 + 9276058720*a^3*b^9 + 17187508886*a^2*b^10 + 19185916784*a*b^11 + 9734458299*b^12 =
      2 ^ 12 * (q ^ 8 * chi211 q p) := by
    rw [chi211_eq h, ha, hb]
    linear_combination (-2 ^ 12 * (-p^7*q^7 - p^6*q^6 + 4*p^5*q^7 - p^5*q^5 + 4*p^4*q^6 - p^4*q^4 - 7*p^3*q^7 + 4*p^3*q^5 - p^3*q^3 - 7*p^2*q^6 + 4*p^2*q^4 - p^2*q^2 + 10*p*q^7 - 7*p*q^5 + 4*p*q^3 - p*q + 10*q^6 - 7*q^4 + 4*q^2 - 1)) * h
  rw [e] at key
  exact pos_of_mul_pos_right (pos_of_mul_pos_right key (by positivity)) (by positivity)

/-- **The emitting word passes on every block for `1 ≤ q ≤ 7/5`.** The first entry is the block `(4)`. -/
theorem emission_positive {q p : R} (h : q * p = 1) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) :
    0 < (q * p) ^ 3 * q ^ 2 ∧ 0 < chi31 q p ∧ 0 < chi22 q p ∧ 0 < chi211 q p := by
  have hq0 : 0 < q := by linarith
  refine ⟨by rw [h]; positivity, chi31_pos h h1 h2, ?_, chi211_pos h h1 h2⟩
  rw [chi22_eq h]
  exact mul_pos (by positivity) (by linarith [small h h1 h2])

/-- **The test on the emitting word, both parts.** -/
theorem emission_test {q p : R} (h : q * p = 1) :
    chi22 q p = ((q - p) ^ 2 + 2) * (1 - 3 * (q - p) ^ 4 - (q - p) ^ 6) ∧
      (0 ≤ chi22 q p ↔ 3 * (q - p) ^ 4 + (q - p) ^ 6 ≤ 1) ∧
      (1 ≤ q → 5 * q ≤ 7 → 0 < (q * p) ^ 3 * q ^ 2 ∧ 0 < chi31 q p ∧ 0 < chi22 q p ∧ 0 < chi211 q p) :=
  ⟨chi22_eq h, chi22_nonneg_iff h, emission_positive h⟩

end QOU.EmissionPositive
