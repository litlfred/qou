import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Normalisation of the lepton strands (issue #8833, front 1)

Within normalisations `[2]^(-(α n + β c))`, (N1) and (N3) force `α = 0`, `β = 1`, and (N2)
then holds (`normExponent_forced`, `spectator_of_forced`). Cleared of `[2] = q + q⁻¹` over any
nontrivial commutative ring `R` with unit `q : Rˣ`, a lepton strand restricted to one weight
sector has `q ≠ 1 · (q + q⁻¹)` and `q⁻¹ ≠ 1 · (q + q⁻¹)` (`sector_idle_ne_one`,
`sector_idle_inv_ne_one`), whereas summing both sectors gives `q + q⁻¹ = 1 · (q + q⁻¹)`
(`summed_idle_eq_one`).
-/

namespace QOU.QBeta.LeptonStrandNormalisation

/-- The exponent of `[2]` in a normalisation `[2]^(-(α n + β c))`. -/
def normExponent (α β : ℤ) (n c : ℤ) : ℤ := α * n + β * c

/-- (N1) and (N3) force the per-component normalisation: `α = 0`, `β = 1`. -/
theorem normExponent_forced (α β : ℤ)
    (hN1 : normExponent α β 3 3 = 3)
    (hN3 : ∀ n c : ℤ, normExponent α β (n + 1) c = normExponent α β n c) :
    α = 0 ∧ β = 1 := by
  have h := hN3 0 0
  simp only [normExponent] at h hN1
  constructor <;> omega

/-- With `α = 0`, `β = 1`, adding one strand that is one more component (an idle unknot)
raises the exponent by exactly one, matching the factor `[2]` its summed trace contributes. -/
theorem spectator_of_forced (n c : ℤ) :
    normExponent 0 1 (n + 1) (c + 1) = normExponent 0 1 n c + 1 := by
  simp only [normExponent]; ring

variable {R : Type*} [CommRing R]

/-- Summed over both weights, an idle strand matches `[2] = 1 · (q + q⁻¹)`. -/
theorem summed_idle_eq_one (q : Rˣ) :
    (q : R) + ((q⁻¹ : Rˣ) : R) = 1 * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  ring

/-- Restricted to the weight-`q` sector, `q ≠ 1 · (q + q⁻¹)` over any nontrivial commutative ring. -/
theorem sector_idle_ne_one [Nontrivial R] (q : Rˣ) :
    (q : R) ≠ 1 * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  intro h
  have hqi : ((q⁻¹ : Rˣ) : R) = 0 := by linear_combination -h
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [hqi, mul_zero] at hmul
  exact zero_ne_one hmul

/-- Restricted to the weight-`q⁻¹` sector, `q⁻¹ ≠ 1 · (q + q⁻¹)` over any nontrivial commutative ring. -/
theorem sector_idle_inv_ne_one [Nontrivial R] (q : Rˣ) :
    ((q⁻¹ : Rˣ) : R) ≠ 1 * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  intro h
  have hq0 : (q : R) = 0 := by linear_combination -h
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [hq0, zero_mul] at hmul
  exact zero_ne_one hmul

end QOU.QBeta.LeptonStrandNormalisation
