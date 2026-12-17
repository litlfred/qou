/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Root `N18`: the `(2,1)` mixed-cable cut, its forced recoupling weights, and the exact defect

Three spin-½ strands carry the hook `(2,1)` with a rank-two multiplicity space. A piece glued on
strands `(12)` is diagonal in the `((12)3)` basis, a piece glued on `(23)` in the `(1(23))` basis,
and the cleared change of basis is `F = [[-1, u₃], [1, 1]]` with `u₃ = δ² - 1` (`δ = [2]_q`,
`u₃ = [3]_q`), the spin-½ quantum `6j` matrix with denominators cleared.

1. **The weights are forced by the Temperley–Lieb relations** (`tl_recoupling_weights`): in any
   ring with `e₁² = δ e₁`, `e₁ e₂ e₁ = e₁`, the cleared complement `f₂ = δ - e₂` satisfies
   `e₁ f₂ e₁ = (δ² - 1) e₁`. Normalised, the transition weights are `1/[2]²` and `[3]/[2]²`.
   No channel is imposed to obtain them.
2. **`F` is a cleared involution** (`recoupling_sq`): `F² = δ² · 1`.
3. **The glued trace** (`glued_trace_eq`): for `A = diag(a₀, a₁)` and `B = diag(b₀, b₁)`,
   `Tr(A · F B F) = a₀ (b₀ + u₃ b₁) + a₁ (u₃ b₀ + b₁)`.
4. **Exact defect of the scalar cut** (`mixed_cable_defect`):
   `2 Tr(A F B F) - δ² Tr A · Tr B = -(δ² - 2) (a₀ - a₁) (b₀ - b₁)`.
5. **Characterisation** (`mixed_cable_multiplicative_iff`): without zero divisors and with
   `δ² ≠ 2`, the trace factorises across the `(2,1)` cable exactly when one of the two pieces is
   scalar on the multiplicity space.

So recoupling forces the transition weights but not extensivity: through a mixed cable the
normalised trace is multiplicative only on a piece that is scalar on the hook. `0 sorry`, no
custom axioms, no measured values.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N18Recoupling

/-- **Recoupling weights from the Temperley–Lieb relations.** With `e₁² = δ e₁` and
`e₁ e₂ e₁ = e₁`, the complement `δ - e₂` is cut by `e₁` to `(δ² - 1) e₁`. -/
theorem tl_recoupling_weights {H : Type*} [Ring H] (δ e₁ e₂ : H)
    (hδ : ∀ x : H, δ * x = x * δ) (h1 : e₁ * e₁ = δ * e₁) (h121 : e₁ * e₂ * e₁ = e₁) :
    e₁ * (δ - e₂) * e₁ = (δ * δ - 1) * e₁ := by
  have h : e₁ * δ * e₁ = δ * δ * e₁ := by
    rw [← hδ e₁, mul_assoc, h1, ← mul_assoc]
  rw [mul_sub, sub_mul, h, h121, sub_mul, one_mul]

section Cleared

variable {R : Type*} [CommRing R]

/-- Cleared spin-½ recoupling matrix `F = [[-1, u₃], [1, 1]]` applied to `(x₀, x₁)`. -/
def recoupling (u₃ : R) (x : R × R) : R × R :=
  (-x.1 + u₃ * x.2, x.1 + x.2)

/-- `F² = δ² · 1` when `u₃ = δ² - 1`. -/
theorem recoupling_sq (δ : R) (x : R × R) :
    recoupling (δ ^ 2 - 1) (recoupling (δ ^ 2 - 1) x) = (δ ^ 2 * x.1, δ ^ 2 * x.2) := by
  simp only [recoupling]
  ext <;> ring

/-- Diagonal entries of `F · diag(b₀, b₁) · F`, read off the two basis vectors. -/
def conjDiag (u₃ b₀ b₁ : R) : R × R :=
  let c₀ := recoupling u₃ (b₀ * (recoupling u₃ (1, 0)).1, b₁ * (recoupling u₃ (1, 0)).2)
  let c₁ := recoupling u₃ (b₀ * (recoupling u₃ (0, 1)).1, b₁ * (recoupling u₃ (0, 1)).2)
  (c₀.1, c₁.2)

/-- The glued trace `Tr(A · F B F)` for diagonal `A`, `B`. -/
def gluedTrace (u₃ a₀ a₁ b₀ b₁ : R) : R :=
  a₀ * (conjDiag u₃ b₀ b₁).1 + a₁ * (conjDiag u₃ b₀ b₁).2

theorem glued_trace_eq (u₃ a₀ a₁ b₀ b₁ : R) :
    gluedTrace u₃ a₀ a₁ b₀ b₁ = a₀ * (b₀ + u₃ * b₁) + a₁ * (u₃ * b₀ + b₁) := by
  simp only [gluedTrace, conjDiag, recoupling]
  ring

/-- **Exact defect of the scalar cut through the `(2,1)` cable.** -/
theorem mixed_cable_defect (δ a₀ a₁ b₀ b₁ : R) :
    2 * gluedTrace (δ ^ 2 - 1) a₀ a₁ b₀ b₁ - δ ^ 2 * ((a₀ + a₁) * (b₀ + b₁)) =
      -((δ ^ 2 - 2) * ((a₀ - a₁) * (b₀ - b₁))) := by
  rw [glued_trace_eq]
  ring

/-- **Characterisation.** Without zero divisors and with `δ² ≠ 2`, the trace factorises across the
mixed cable exactly when one piece is scalar on the multiplicity space. -/
theorem mixed_cable_multiplicative_iff [NoZeroDivisors R] (δ a₀ a₁ b₀ b₁ : R)
    (hδ : δ ^ 2 - 2 ≠ 0) :
    2 * gluedTrace (δ ^ 2 - 1) a₀ a₁ b₀ b₁ = δ ^ 2 * ((a₀ + a₁) * (b₀ + b₁)) ↔
      a₀ = a₁ ∨ b₀ = b₁ := by
  rw [← sub_eq_zero, mixed_cable_defect, neg_eq_zero]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h hδ
    · rcases mul_eq_zero.mp h with h | h
      · exact Or.inl (sub_eq_zero.mp h)
      · exact Or.inr (sub_eq_zero.mp h)
  · rintro (h | h)
    · rw [h, sub_self, zero_mul, mul_zero]
    · rw [h, sub_self, mul_zero, mul_zero]

/-- The one-row comparison: on a rank-one cut the trace factorises identically. -/
theorem scalar_cable_multiplicative (a b : R) : (a * b) * 1 = a * b := mul_one _

end Cleared

end QOU.StandardModel.N18Recoupling
