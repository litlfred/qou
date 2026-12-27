import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The gravitational coupling is a scale in contact dimension 3

Lean sibling of `prop:gravitational-coupling-scale`.

Rescale a contact form by a constant, `θ ↦ μ θ`, where `μ μ' = 1`.  The Webster
scalar curvature `R` and the size `F = |f|` of the horizontal curvature
coefficient both pick up `μ'`, the integral `E` of the curvature picks up `μ`,
the integral `B` of `F³` picks up `μ'`, and the integral `S₀` of `F²` does not
change.  Those rules are the geometric input.  This file proves what follows:

1. `traceEquation_rescale_iff`: `θ` solves `R = κ F³` iff `μ θ` solves it with
   `μ² κ` in place of `κ`;
2. `action_rescale`: the action with weight `1 + c F` keeps its value when
   `(κ, c)` becomes `(μ κ, μ c)`;
3. `coupling_is_scale`: both facts together, with the invariance of `κ / c`.

Everything is over a commutative ring; inverses are given as elements.

Ref: [jerison-lee1987]
-/

namespace QOU.GravitySpacetime.CouplingScale

variable {K : Type*} [CommRing K]

/-- `R = κ F³` on `M` iff the rescaled fields satisfy it with coupling `μ² κ`. -/
-- Ref: [jerison-lee1987]
theorem traceEquation_rescale_iff {M : Type*} (R F : M → K) (κ μ μ' : K)
    (hμ : μ * μ' = 1) :
    (∀ p, μ' * R p = (μ ^ 2 * κ) * (μ' * F p) ^ 3) ↔ ∀ p, R p = κ * F p ^ 3 := by
  refine forall_congr' fun p => ⟨fun h => ?_, fun h => ?_⟩
  · linear_combination μ * h
      + (κ * F p ^ 3 * (μ ^ 2 * μ' ^ 2 + μ * μ' + 1) - R p) * hμ
  · rw [h]
    linear_combination -(μ' * κ * F p ^ 3 * (μ * μ' + 1)) * hμ

/-- The action `κ⁻¹ E + S₀ + c B` is unchanged when `E ↦ μ E`, `B ↦ μ⁻¹ B`,
`κ ↦ μ κ` and `c ↦ μ c`.  Here `κ'` is the inverse of `κ`. -/
theorem action_rescale (κ' c E S₀ B μ μ' : K) (hμ : μ * μ' = 1) :
    (μ' * κ') * (μ * E) + S₀ + (μ * c) * (μ' * B) = κ' * E + S₀ + c * B := by
  linear_combination (κ' * E + c * B) * hμ

/-- **The coupling is a scale.**  For `μ` invertible: solutions of the trace
equation with coupling `κ` correspond to solutions with coupling `μ² κ`; the
action keeps its value under `(κ, c) ↦ (μ κ, μ c)`; and `κ c⁻¹` does not change. -/
theorem coupling_is_scale {M : Type*} (R F : M → K) (κ κ' c c' E S₀ B μ μ' : K)
    (hμ : μ * μ' = 1) :
    ((∀ p, μ' * R p = (μ ^ 2 * κ) * (μ' * F p) ^ 3) ↔ ∀ p, R p = κ * F p ^ 3) ∧
      (μ' * κ') * (μ * E) + S₀ + (μ * c) * (μ' * B) = κ' * E + S₀ + c * B ∧
      (μ * κ) * (μ' * c') = κ * c' :=
  ⟨traceEquation_rescale_iff R F κ μ μ' hμ, action_rescale κ' c E S₀ B μ μ' hμ, by
    linear_combination κ * c' * hμ⟩

end QOU.GravitySpacetime.CouplingScale
