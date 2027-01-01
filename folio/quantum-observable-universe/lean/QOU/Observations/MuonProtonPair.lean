import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# A charged pair: the turn, the momenta and the levels

Over a commutative ring `R`. `u` is the crossing of the charge line with itself, so charge `n`
has time `u^(n^2)` and one full turn of charge `m` round charge `n` is `u^(2mn)`.
Nothing here says that the charge line produces the Coulomb scale `κ`: that is an input.
-/

namespace QOU.Observations.MuonProtonPair

section Turn
variable {R : Type*} [CommRing R]

/-- Time of charge `n`. -/
def time (u : Rˣ) (n : ℤ) : Rˣ := u ^ (n ^ 2)
/-- Full turn of charge `m` round charge `n`. -/
def turn (u : Rˣ) (m n : ℤ) : Rˣ := u ^ (2 * m * n)

/-- The turn is the time of the pair, less the times of its parts. -/
theorem time_pair (u : Rˣ) (m n : ℤ) : time u (m + n) = time u m * time u n * turn u m n := by
  simp only [time, turn, ← zpow_add]; congr 1; ring

/-- In a neutral pair the turn undoes the two self times exactly, and the pair keeps no time. -/
theorem neutral_pair (u : Rˣ) (n : ℤ) :
    time u (-n + n) = 1 ∧ turn u (-n) n * (time u (-n) * time u n) = 1 := by
  constructor
  · simp [time]
  · simp only [time, turn, ← zpow_add]; rw [← zpow_zero u]; congr 1; ring

/-- Round three strands: only the total charge is seen. -/
theorem turn_three (u : Rˣ) (m a b c : ℤ) :
    turn u m a * turn u m b * turn u m c = turn u m (a + b + c) := by
  simp only [turn, ← zpow_add]; congr 1; ring

end Turn

section Doublets
variable {R : Type*} [CommRing R]

/-- The crossing of two doublet strands on (muon+proton, neutrino+neutron), `h = q - q⁻¹`. -/
def cross (h : R) (v : R × R) : R × R := (v.2, v.1 + h * v.2)

/-- It satisfies the quadratic relation, and its full turn mixes the two states by `h`. -/
theorem cross_turn (h a b : R) :
    cross h (cross h (a, b)) = (a + h * b, h * a + (1 + h ^ 2) * b) ∧
    cross h (cross h (a, b)) = h • cross h (a, b) + (a, b) := by
  constructor <;> ext <;> simp [cross] <;> ring

end Doublets

section Momenta
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Kinetic terms of two strands split into the motion of the whole and the relative motion, whose
coefficient is the SUM `τ₁ + τ₂`. -/
theorem kinetic_split (τ₁ τ₂ s : R) (hs : s * (τ₁ + τ₂) = 1) (p₁ p₂ : A) (h : p₁ * p₂ = p₂ * p₁) :
    τ₁ • (p₁ * p₁) + τ₂ • (p₂ * p₂)
      = (τ₁ + τ₂) • (((τ₁ * s) • p₁ - (τ₂ * s) • p₂) * ((τ₁ * s) • p₁ - (τ₂ * s) • p₂))
        + (τ₁ * τ₂ * s) • ((p₁ + p₂) * (p₁ + p₂)) := by
  simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, ← h]
  match_scalars
  · linear_combination (-(τ₁ ^ 2 * s) - τ₁) * hs
  · linear_combination (-(τ₂ ^ 2 * s) - τ₂) * hs
  · linear_combination (2 * τ₁ * τ₂ * s) * hs

/-- The relative momentum is conjugate to the separation, and the separation commutes with the
total momentum. -/
theorem canonical (τ₁ τ₂ s : R) (hs : s * (τ₁ + τ₂) = 1) (x₁ x₂ p₁ p₂ c : A)
    (h₁ : x₁ * p₁ - p₁ * x₁ = c) (h₂ : x₂ * p₂ - p₂ * x₂ = c)
    (h₁₂ : x₁ * p₂ = p₂ * x₁) (h₂₁ : x₂ * p₁ = p₁ * x₂) :
    (x₁ - x₂) * ((τ₁ * s) • p₁ - (τ₂ * s) • p₂) - ((τ₁ * s) • p₁ - (τ₂ * s) • p₂) * (x₁ - x₂) = c ∧
    (x₁ - x₂) * (p₁ + p₂) = (p₁ + p₂) * (x₁ - x₂) := by
  have e₁ : x₁ * p₁ = c + p₁ * x₁ := by rw [← h₁]; abel
  have e₂ : x₂ * p₂ = c + p₂ * x₂ := by rw [← h₂]; abel
  constructor
  · simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, e₁, e₂, h₁₂, h₂₁]
    match_scalars
    · linear_combination hs
    all_goals ring
  · simp only [sub_mul, mul_add, add_mul, mul_sub, e₁, e₂, h₁₂, h₂₁]; abel

end Momenta

section Levels
variable {R : Type*} [CommRing R]

/-- Two strands with `2 mᵢ τᵢ = ħ²` have `2 μ (τ₁ + τ₂) = ħ²`, `μ` the reduced mass. -/
theorem reduced_mass (m₁ m₂ μ τ₁ τ₂ ħ : R) (hM : IsUnit (m₁ + m₂)) (hμ : μ * (m₁ + m₂) = m₁ * m₂)
    (h₁ : 2 * m₁ * τ₁ = ħ ^ 2) (h₂ : 2 * m₂ * τ₂ = ħ ^ 2) : 2 * μ * (τ₁ + τ₂) = ħ ^ 2 := by
  apply hM.mul_left_cancel
  linear_combination 2 * (τ₁ + τ₂) * hμ + m₂ * h₁ + m₁ * h₂

/-- The level `n` of the pair, from the scale balance `4 (τ₁+τ₂) n² E = -κ²` with `κ = α ħ c`. -/
theorem pair_level (m₁ m₂ μ τ₁ τ₂ ħ α c E : R) (n : ℕ) (hM : IsUnit (m₁ + m₂)) (hħ : IsUnit ħ)
    (hμ : μ * (m₁ + m₂) = m₁ * m₂) (h₁ : 2 * m₁ * τ₁ = ħ ^ 2) (h₂ : 2 * m₂ * τ₂ = ħ ^ 2)
    (hE : 4 * (τ₁ + τ₂) * n ^ 2 * E = -(α * ħ * c) ^ 2) :
    2 * n ^ 2 * E = -(α ^ 2 * μ * c ^ 2) := by
  have h := reduced_mass m₁ m₂ μ τ₁ τ₂ ħ hM hμ h₁ h₂
  apply (hħ.pow 2).mul_left_cancel
  linear_combination μ * hE - 2 * n ^ 2 * E * h

/-- Levels of two pairs with the same charges are in the ratio of reduced masses, for every `n`. -/
theorem level_ratio (μ μ' α c E E' : R) (n : ℕ) (h2 : IsUnit (2 * (n : R) ^ 2))
    (h : 2 * n ^ 2 * E = -(α ^ 2 * μ * c ^ 2)) (h' : 2 * n ^ 2 * E' = -(α ^ 2 * μ' * c ^ 2)) :
    μ * E' = μ' * E := by
  apply h2.mul_left_cancel
  linear_combination μ * h' - μ' * h

end Levels
end QOU.Observations.MuonProtonPair
