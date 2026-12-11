import QOU.StandardModel.PhotonU1NeutralCut
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Defs

set_option autoImplicit false

/-!
# Photon vertex and weights from neutrality (attack on N1, N2)

Two statements, both sorry-free and free of any numerical value.

1. `neutral_one_letter`, `neutral_two_letter`: over the four letters `σ₀^{±1}`, `σ₁^{±1}` of
   `B₃`, no single crossing is U(1)-neutral, and a two-letter word with no adjacent inverse
   pair is neutral exactly when it is `σ_i^{ε}σ_j^{-ε}` with `i ≠ j`. These four words are
   `σ₀σ₁⁻¹ = V` and its images under crossing reversal, word reversal and the diagram flip
   `σ₀ ↔ σ₁`. So `V` is the shortest nontrivial neutral word, up to the symmetries of the
   corpus. This explains the choice of vertex; it does not choose among the four.

2. `weights_of_factorisation`: in a domain, the cubic relation of `V` factors `V³` as
   `(1 + aV)(1 + bV)` only for `a + b = h²`, `ab = -h²`, `h = q - q⁻¹`; the pair is then
   `{q h, -q⁻¹ h}`. The weights `±q^{±1}h` follow from the factorisation, as the register says.

Scope: what stays a choice is that the photon is the product of one crossing on each of two
adjacent strand pairs (N1) and that neutrality is imposed term by term (N2).

Ref: [leitner2026] `def:photon`; `QOU.PhotonU1NeutralCut`.
-/

namespace QOU.PhotonSupportAndMinimalNeutral

open QOU.PhotonU1NeutralCut

/-- The four crossings. -/
def letters : List Letter := [(0, 1), (0, -1), (1, 1), (1, -1)]

/-- No single crossing is neutral. -/
theorem neutral_one_letter : ∀ a ∈ letters, ¬ Neutral [a] := by decide

/-- A two-crossing word without an adjacent inverse pair is neutral exactly when it is
`σ_i^ε σ_j^{-ε}` with `i ≠ j`. -/
theorem neutral_two_letter :
    ∀ a ∈ letters, ∀ b ∈ letters, ¬ (a.1 = b.1 ∧ a.2 = -b.2) →
      (Neutral [a, b] ↔ (a.1 ≠ b.1 ∧ a.2 = -b.2)) := by decide

/-- `V = σ₀σ₁⁻¹` is one of them. -/
theorem V_is_minimal : Neutral V := by decide

section Weights

variable {R : Type*} [CommRing R] [NoZeroDivisors R]

/-- If `V³ = (1 + aV)(1 + bV)` forces `a + b = h²` and `ab = -h²` (`h = q - q⁻¹`, `q q⁻¹ = 1`),
then `{a, b} = {q h, -q⁻¹ h}`. -/
theorem weights_of_factorisation (q qi a b : R) (hq : q * qi = 1)
    (h1 : a + b = (q - qi) ^ 2) (h2 : a * b = -(q - qi) ^ 2) :
    (a = q * (q - qi) ∧ b = -qi * (q - qi)) ∨ (a = -qi * (q - qi) ∧ b = q * (q - qi)) := by
  have key : (a - q * (q - qi)) * (a + qi * (q - qi)) = 0 := by
    linear_combination a * h1 - h2 - (q - qi) ^ 2 * hq
  rcases mul_eq_zero.mp key with h | h
  · left
    have ha : a = q * (q - qi) := by linear_combination h
    refine ⟨ha, ?_⟩
    linear_combination h1 - ha
  · right
    have ha : a = -qi * (q - qi) := by linear_combination h
    refine ⟨ha, ?_⟩
    linear_combination h1 - ha

end Weights

end QOU.PhotonSupportAndMinimalNeutral
