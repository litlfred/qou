import QOU.Nuclear.PhibSaddleA1Formal
import QOU.Nuclear.PhibSaddleA1CommRing
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# QOU.QBeta.PhibSaddleA1Exact — the saddle 2-loop A₁ = 1/3 + (17√3/108)·i (exact)

The 2-loop coefficient of the potential `V(z) = Li₂(z) − Li₂(1/z)` at the geometric
saddle `z* = e^{iπ/3}` is

    A₁ = V⁗(z*)/(8·V''(z*)²) − 5·V'''(z*)²/(24·V''(z*)³).

The saddle derivatives are algebraic (all in `ℚ(√3, i)`), pinned to 50+ dps by the probe
`computations/qbeta/qbeta_phib_a1_vs_ohtsuki_kappa1.py` and confirmed symbolically (sympy):

    V''(z*)  = 3/2 − (√3/2)·i,
    V'''(z*) = 2 + 3√3·i,
    V''''(z*) = −39/2 + (3√3/2)·i.

This file certifies the **arithmetic**: given these algebraic derivative values, the 2-loop
coefficient is exactly `1/3 + (17√3/108)·i`. The derivative values themselves are the
numerically-established physical inputs (Li₂-derivative evaluation, outside Mathlib's current
reach); the division-free `[CommRing R]` core lives in `QOU.QBeta.PhibSaddleA1CommRing` and the
char-0 field specialization in `QOU.QBeta.PhibSaddleA1Formal`; this file performs the single
archimedean specialization at `s = √3`, `i = I`.

**Scope note (self-review, PR #3874).** `A₁` is the exact 2-loop of *this* potential; it is
**not** the 4₁ Ohtsuki 2-loop invariant `κ₁ = 11√3π/108` (they disagree — `A₁` is π-free,
`κ₁` real/π-bearing). So `V = Li₂(z) − Li₂(1/z)` is a Vol+torsion reconstruction, not the 4₁
state integral. This lemma records the exact value; it makes no physical b-dictionary claim.

Archimedean step: T3 A1_eq
-/

namespace QOU.QBeta.PhibSaddleA1Exact

open Complex

/-- `√3` as a real number, with its defining square. -/
noncomputable def s : ℝ := Real.sqrt 3

/-- The three exact saddle derivatives of `V = Li₂(z) − Li₂(1/z)` at `z* = e^{iπ/3}`,
as elements of `ℚ(√3, i) ⊂ ℂ`. -/
noncomputable def V2 : ℂ := PhibSaddleA1Formal.V2 (s : ℂ) I
noncomputable def V3 : ℂ := PhibSaddleA1Formal.V3 (s : ℂ) I
noncomputable def V4 : ℂ := PhibSaddleA1Formal.V4 (s : ℂ) I

/-- The exact 2-loop coefficient. -/
noncomputable def A1 : ℂ := PhibSaddleA1Formal.A1 (s : ℂ) I

/-- **Archimedean evaluation at `s = √3 ∈ ℝ`, `i = I ∈ ℂ`:** `0 < √3`, `(√3 : ℂ)² = 3`,
`V₂ ≠ 0`, `V₃ ≠ 0`, `3·V₄·V₂ − 5·V₃² = 24·V₂³·A₁`, and the 2-loop coefficient equals
`1/3 + (17√3/108)·i`. -/
theorem A1_eq :
    0 < Real.sqrt 3 ∧
      (s : ℂ) ^ 2 = 3 ∧
      V2 ≠ 0 ∧
      V3 ≠ 0 ∧
      3 * V4 * V2 - 5 * V3 ^ 2 = 24 * V2 ^ 3 * A1 ∧
      V4 / (8 * V2 ^ 2) - 5 * V3 ^ 2 / (24 * V2 ^ 3) = A1 := by
  have hs_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hs_real : s ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs_cpow : (s : ℂ) ^ 2 = 3 := by
    have h : ((s ^ 2 : ℝ) : ℂ) = ((3 : ℝ) : ℂ) := by rw [hs_real]
    push_cast at h ⊢
    linear_combination h
  refine ⟨hs_pos, hs_cpow,
    PhibSaddleA1Formal.V2_ne_zero hs_cpow Complex.I_sq,
    PhibSaddleA1Formal.V3_ne_zero hs_cpow Complex.I_sq,
    PhibSaddleA1Formal.a1_core_identity hs_cpow Complex.I_sq,
    PhibSaddleA1Formal.A1_eq hs_cpow Complex.I_sq⟩

end QOU.QBeta.PhibSaddleA1Exact
