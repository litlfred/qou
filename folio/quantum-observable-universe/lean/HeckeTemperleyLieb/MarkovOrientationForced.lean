import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The Markov orientation of the level-2 quantum-trace weight is forced

Level-2 Jimbo braiding on `V ⊗ V`, `V = span(e₁, e₂)`, with `h = q - q⁻¹`:

  `Ř(eᵢ⊗eᵢ) = q eᵢ⊗eᵢ`, `Ř(e₁⊗e₂) = e₂⊗e₁`, `Ř(e₂⊗e₁) = e₁⊗e₂ + h e₂⊗e₁`,

and `Ř⁻¹ = Ř - h`. Let `K = diag(a, b)`. The partial trace `tr₂((1⊗K)Ř)` is diagonal with
entries `a q` (on `e₁`) and `a h + b q` (on `e₂`). For `Ř⁻¹` the entries are
`a q⁻¹ - b h` and `b q⁻¹`. The partial trace is a scalar (the Markov property) iff the two
entries agree.

This file proves that, for both crossings, the condition is the same: `a = b q²`.
With the normalisation `a b = 1` and `a > 0`, that gives `a = q`, i.e. `K = diag(q, q⁻¹)`.
The crossing sign therefore does not select the orientation of `K`.
No numerical value enters.
-/

namespace QOU.BraidsAndKnots.MarkovOrientationForced

variable {R : Type*} [CommRing R]

/-- Diagonal entries of `tr₂((1⊗K)Ř)` agree iff `a = b q²`. -/
theorem positive_crossing_markov_iff (q : Rˣ) (a b : R) :
    a * q = a * ((q : R) - ↑q⁻¹) + b * q ↔ a = b * (q : R) ^ 2 := by
  constructor <;> intro h
  · linear_combination (q : R) * h - a * q.mul_inv
  · linear_combination (↑q⁻¹ : R) * h + b * q * q.mul_inv

/-- Diagonal entries of `tr₂((1⊗K)Ř⁻¹)` agree iff `a = b q²` — the same condition. -/
theorem negative_crossing_markov_iff (q : Rˣ) (a b : R) :
    a * ↑q⁻¹ - b * ((q : R) - ↑q⁻¹) = b * ↑q⁻¹ ↔ a = b * (q : R) ^ 2 := by
  constructor <;> intro h
  · linear_combination (q : R) * h - a * q.mul_inv
  · linear_combination (↑q⁻¹ : R) * h + b * q * q.mul_inv

/-- Both crossing signs impose the same condition on `K`. -/
theorem same_condition_both_signs (q : Rˣ) (a b : R) :
    (a * q = a * ((q : R) - ↑q⁻¹) + b * q) ↔ (a * ↑q⁻¹ - b * ((q : R) - ↑q⁻¹) = b * ↑q⁻¹) := by
  rw [positive_crossing_markov_iff, negative_crossing_markov_iff]

/-- Level `N`: the `K = q^{2ρ}` weights of adjacent basis vectors `e_i, e_{i+1}` are
`q^{N-1-2i}` and `q^{N-3-2i}`; their ratio is `q²` for every `N` and `i`.
(This is the `K` half of the level-`N` weight-space ratio; the equality of the plain traces
on permuted weight spaces is not formalised here.) -/
theorem adjacent_weight_ratio (q : Rˣ) (m : ℤ) : q ^ (m + 2) = q ^ (2 : ℤ) * q ^ m := by
  rw [zpow_add, mul_comm]

end QOU.BraidsAndKnots.MarkovOrientationForced
