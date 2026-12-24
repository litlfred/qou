import Mathlib.Tactic
import QOU.Core.IntegerStabilityAlgebra

/-!
# QOU.Archimedean.integer_stability_alpha_pos — convex-quadratic binding `E(p, A)`

The statement's own declaration is the chapter sibling
`QOU.Archimedean.integer_stability` (vertex inequality); this module keeps the
leading-coefficient positivity under its own name.

**Proposition** ([`prop:integer-stability`](../../../quantum-observable-universe/archimedean-universe/integer-stability.md)).

*At fixed mass number `A = Z + N`, the nuclear binding energy is a
convex quadratic in the proton number `p`:*

```
  E(p, A) = α(A) · p² − γ · p + δ(A),     where
  α(A) = a_C / A^{1/3} + a_A / A
  γ    = a_A
  a_C  = (q − q⁻¹) · λ_C        (Coulomb coefficient, `q`-deformed)
  a_A  = Pauli asymmetry coefficient.
```

*The Coulomb coefficient `a_C` is positive at `q > 1`, so `α(A) > 0`
and the parabola is convex; the unique integer optimum `p*(A)` is
the closest integer to the real minimiser.*

The Lean encoding records the quadratic shape + the convexity claim
(`α(A) > 0`) as a single proposition.  Concretising `a_C` and `a_A`
to the substrate-derived Coulomb/Pauli scales is downstream work.

-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/integer-stability.md
-/

namespace QOU.Archimedean

/-- The quadratic-leading coefficient `α(A) = a_C / A^{1/3} + a_A / A`. -/
noncomputable def alphaCoeff (ctx : IntegerStabilityContext) : ℝ :=
  alphaCoeffOf ctx ((ctx.A : ℝ) ^ ((1 : ℝ) / 3))

/-- The binding-energy function `E(p, A) = α(A)·p² − a_A·p + δ(A)`. -/
noncomputable def bindingEnergy (ctx : IntegerStabilityContext) (p : ℝ) : ℝ :=
  alphaCoeff ctx * p ^ 2 - ctx.a_A * p + ctx.δ_A

/-- **Convex-quadratic binding energy** ([`prop:integer-stability`]).

    The binding-energy function `E(p, A)` is a convex quadratic in
    `p`: its leading coefficient `α(A)` is strictly positive. -/
-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/integer-stability.md
theorem integer_stability_alpha_pos (ctx : IntegerStabilityContext) :
    0 < alphaCoeff ctx := by
  have h_A_pos : (0 : ℝ) < ctx.A := by exact_mod_cast ctx.A_pos
  exact alphaCoeffOf_pos ctx (Real.rpow_pos_of_pos h_A_pos _)

end QOU.Archimedean
