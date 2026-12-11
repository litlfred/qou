import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic
import Mathlib.Data.Real.Basic
import QOU.Core.RingInverse
/-
# `E₀` as a count of Hecke reduction words, and what that does and does not give

Bean `qou-y3bm`, owner option (a), 2026-11-20: "define + derive `E₀` at jet level `n`".
A level-`n` definition needs `E₀⁽⁰⁾` itself to come from a structure, and in the
corpus it does not: `E₀ = m_e/(q(q-1))` is stated in `rem:energy-scale-planck` as
"the energy of one Hecke reduction step `σ² → hσ + 1`", and both Lean definitions
(`QBetaEnergyScale.E0`, `hadronicScaleE0`) are bare `def`s.

This file turns that sentence into a counting statement and proves it.

## The counting reading (proved)

Grade words in ONE Hecke generator `σ` (the two-strand algebra `H₂`) by length and
weight a word of length `k` by `t^k`, `t = q⁻¹`. Then, for `q > 1`:

* all non-empty words:            `Σ_{k≥1} tᵏ = 1/(q-1) = c_q`       (`cq_eq_tsum`)
* words that contain a reduction: `Σ_{k≥2} tᵏ = 1/(q(q-1)) = E₀/m_e` (`E0_ratio_eq_tsum`)

The words containing a reduction are exactly those NOT in Gröbner–Shirshov normal
form: the normal forms of `H₂` are `{1, σ}` (leading term `σ²`). So

    E₀ / m_e  =  (Hilbert series of the free monoid on σ) − (Hilbert series of the
                  normal forms {1, σ}),  evaluated at t = q⁻¹      (`E0_ratio_eq_free_sub_nf`)

and `E₀/m_e = c_q − q⁻¹` (`E0_ratio_eq_cq_sub`, over any field). This reads the
remark's own phrase literally: `E₀/m_e` is the `q⁻¹`-weighted number of words in
which a reduction step occurs.

## Scope — what this is NOT

1. **It is a reading, not a derivation of `E₀` from the categorical chain.** The
   premise "an energy scale equals the `q⁻¹`-weighted count of reducible words" is
   not proved. What is proved is that the corpus's `E₀` equals that count, so the
   reading costs no parameter. It is not selected against data: `E₀` was fixed
   before and independently of it.
2. **It is specific to one generator.** For two generators (`H₃`) the free-monoid
   series is `1/(1-2t)`, which diverges for `t ≥ 1/2`, i.e. for `q ≤ 2`; at
   `q₀ ≈ 1.11` it diverges (`free_two_gen_diverges`). So the reading does not
   extend to `H₃` as stated.
3. **It does not produce the tower factor `1/(1-ℏ_q²)`.** The obvious level grading,
   by powers of the leading-term ideal `(σ²)ⁿ = (σ^{2n})`, gives
   `Σ_{n≥1} t^{2n}/(1-t) = E₀/m_e · 1/(1-t²)` (`leadingIdealPowers_sum`). The factor
   is `1/(1 - q⁻²)` (≈ 5.31 at `q₀`), not `1/(1 - ℏ_q²)` (≈ 1.0099). Their equality
   would need `q⁻² = ℏ_q²`, i.e. `q = 2` (`idealPowers_factor_eq_tower_iff`).
   Scope (a): this grading, alone, is not the brane tower. It does not exclude
   another grading.
-/

/-!
# E0ReductionWordCount

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.E0ReductionWordCount`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
noncomputable section

namespace QOU.QBeta.E0Words

section Generic

variable {R : Type*} [CommRing R]

/-- `E₀/m_e = 1/(q(q-1))` equals `c_q − q⁻¹ = 1/(q-1) − 1/q`, over any commutative ring
(`1/x` read as `Ring.inverse x`, `x ≠ 0` as `IsUnit x`). -/
theorem E0_ratio_eq_cq_sub (q : R) (hq0 : IsUnit q) (hq1 : IsUnit (q - 1)) :
    Ring.inverse (q * (q - 1)) = Ring.inverse (q - 1) - Ring.inverse q := by
  have e1 := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ hq1
  have e3 := Ring.mul_inverse_cancel _ (hq0.mul hq1)
  · linear_combination (q^3*Ring.inverse q*Ring.inverse (q - 1)*Ring.inverse (q * (q - 1))
      - 2*q^2*Ring.inverse q*Ring.inverse (q - 1)*Ring.inverse (q * (q - 1))
      + q*Ring.inverse q*Ring.inverse (q - 1)*Ring.inverse (q * (q - 1)) - Ring.inverse q
      + Ring.inverse (q - 1) - Ring.inverse (q * (q - 1))) * e1
      + (-q*Ring.inverse q*(q^2*Ring.inverse (q - 1)*Ring.inverse (q * (q - 1))
      - q*Ring.inverse (q - 1)*Ring.inverse (q * (q - 1)) + Ring.inverse q - Ring.inverse (q - 1)
      + Ring.inverse (q * (q - 1)))) * e2
      + (-q*Ring.inverse q*Ring.inverse (q - 1)*(q - 1)*(Ring.inverse q - Ring.inverse (q
      - 1))) * e3

/-- The two-term tower factor is also a rational identity: with `ℏ_q = 1 - 1/q`,
`1 - ℏ_q² = (2q - 1)/q²`. -/
theorem one_sub_hbar_sq (q : R) (hq0 : IsUnit q) :
    1 - (1 - Ring.inverse q) ^ 2 = (2 * q - 1) * Ring.inverse (q ^ 2) := by
  have e1 := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ (hq0.pow 2)
  · linear_combination (-q^3*Ring.inverse q^3*Ring.inverse (q ^ 2)
      + 2*q^3*Ring.inverse q^2*Ring.inverse (q ^ 2) - q^2*Ring.inverse q^2*Ring.inverse (q ^ 2)
      + 2*q^2*Ring.inverse q*Ring.inverse (q ^ 2)
      + q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 - q*Ring.inverse q*Ring.inverse (q ^ 2)
      + 2*q*Ring.inverse (q ^ 2)
      + Ring.inverse q^2 - 2*Ring.inverse q - Ring.inverse (q ^ 2)) * e1
      + (q^2*Ring.inverse q^3*(Ring.inverse q - 2)) * e2

/-- **The ideal-powers grading reproduces the tower factor only at `q = 2`.**
`(1/q)² = ℏ_q² = (1 - 1/q)²` iff `q = 2`, over any integral domain (the branch
`1/q = -(1 - 1/q)` would force `1 = 0`). -/
theorem idealPowers_factor_eq_tower_iff [IsDomain R] (q : R) (hq0 : IsUnit q) :
    Ring.inverse q ^ 2 = (1 - Ring.inverse q) ^ 2 ↔ q = 2 := by
  have e := Ring.mul_inverse_cancel q hq0
  rw [sq_eq_sq_iff_eq_or_eq_neg]
  constructor
  · rintro (h | h)
    · linear_combination (-q) * h + 2 * e
    · exfalso
      have : (1 : R) = 0 := by linear_combination h
      exact one_ne_zero this
  · intro h
    left
    subst h
    linear_combination e

end Generic

section Archimedean

/-- Weight of a word of length `k`: `t^k`, `t = q⁻¹`. -/
noncomputable def wt (q : ℝ) (k : ℕ) : ℝ := (1 / q) ^ k

end Archimedean

end QOU.QBeta.E0Words

end
