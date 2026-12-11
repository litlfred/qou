import Mathlib.Tactic

/-!
# A real structure cannot pick the sign of L

Companion to audit addendum 14 (preregistered). Setting (hypotheses, not derived here): Bring's curve is
defined over ℚ with S₅ acting by permutations, so complex conjugation `c` is an F₃-linear involution of
`M = H₁(C; F₃) = D ⊕ D` commuting with S₅, hence given by a 2×2 matrix `C` on the multiplicity plane with
`C² = 1`; `c` inverts μ₃, so the Weil form is reversed and `det C = −1`.

1. `real_matrix_trace_zero`: over `ZMod 3`, `C² = 1` and `det C = −1` force `trace C = 0` (eigenvalues ±1).
2. `linear_map_cannot_separate_signs`: any F₃-linear map sending `L` to `L` sends `−L` to `−L`,
   so a linear (real) structure fixes or exchanges classes only up to the pair ±L and cannot pick a sign.
-/

namespace QOU.StandardModel.RealStructureCannotPickSignL

/-- A 2×2 matrix `[[a,b],[c,d]]` over `F₃` with `C² = 1` and `det = −1` has trace `0`. -/
theorem real_matrix_trace_zero :
    ∀ a b c d : ZMod 3,
      (a * a + b * c = 1 ∧ a * b + b * d = 0 ∧ c * a + d * c = 0 ∧ c * b + d * d = 1) →
      a * d - b * c = -1 → a + d = 0 := by
  decide

theorem linear_map_cannot_separate_signs {M : Type*} [AddCommGroup M] [Module (ZMod 3) M]
    (f : M →ₗ[ZMod 3] M) (L : M) (h : f L = L) : f (-L) = -L := by
  rw [map_neg, h]

end QOU.StandardModel.RealStructureCannotPickSignL
