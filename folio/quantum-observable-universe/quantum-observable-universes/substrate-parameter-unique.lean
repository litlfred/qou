import QOU.Core.AetherParameterAlgebra
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith

/-!
# Uniqueness of the aether deformation parameter

Content block `thm:aether-parameter-unique`: for real nonzero `q`, exactly one
of the Hecke eigenvalues `q`, `−q⁻¹` is positive, so asking for `q > 0` leaves
no choice. The theorem is `QOU.AetherParameterAlgebra.aether_parameter_unique`
in `QOU.Core.AetherParameterAlgebra`, restated here.
-/

namespace QOU.AetherParameterAlgebra

/-- **Uniqueness.** For real nonzero `q`, exactly one of the Hecke eigenvalues
`q`, `−q⁻¹` is positive. -/
theorem exactly_one_positive {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : q ≠ 0) :
    (0 < q ↔ ¬ 0 < -q⁻¹) := by
  constructor
  · intro h h'; have := inv_pos.mpr h; linarith
  · intro h
    by_contra h'
    have hneg : q < 0 := lt_of_le_of_ne (not_lt.mp h') hq
    exact h (by simpa using inv_lt_zero.mpr hneg)

/-- **The positive eigenvalue is canonical.** If `p` is a positive element of
`{q, −q⁻¹}` and `q > 0`, then `p = q`. -/
theorem aether_parameter_unique {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q p : K} (hq : 0 < q)
    (hp : p = q ∨ p = -q⁻¹) (hpos : 0 < p) : p = q := by
  rcases hp with rfl | rfl
  · rfl
  · exact absurd hpos ((exactly_one_positive hq.ne').mp hq)

/-- **Aether deformation parameter is unique.** Exactly one Hecke eigenvalue is positive,
and a positive element of `{q, −q⁻¹}` with `q > 0` is `q`. -/
theorem aether_parameter_unique' {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) :
    (0 < q ↔ ¬ 0 < -q⁻¹) ∧ ∀ p : K, (p = q ∨ p = -q⁻¹) → 0 < p → p = q :=
  ⟨exactly_one_positive hq.ne', fun _ hp hpos => aether_parameter_unique hq hp hpos⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/substrate-parameter-unique.ts
end QOU.AetherParameterAlgebra
