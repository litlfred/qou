# The scalar lattice operator cannot replace the choice of nuclear spacing

**Date:** 2026-12-24. **Bean:** qou-djv9. **Lean:** `QOU/Nuclear/SpacingFromOneOperator.lean`. No measured value is used or compared. No content changes.

## Which operator, and what is given

* The nuclear spacing is **given** by named choice N47: `d = (3/2) λ_π`, with strand-pair range `a = λ_π/2`. This note does not change it.
* The nucleon bond is `e = q - σ` (ruling of 2026-12-07). The kinetic operator is the twisted categorical Dirac operator of the frame coaction (ruling of
  2026-12-21). **Neither is the operator of this note.**
* The operator here is the scalar lattice Helmholtz operator `-Δ + m²`, `m² = q + q⁻¹ - 2`, along one axis, from
  `QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean`. It is the one place found in the repository that ties a range to a lattice step.

**Question.** Could that scalar operator supply the ratio `d/a`, so that N47 would no longer be a choice? **No.**

## Literature and corpus

`QOU/Nuclear/SpacingRatioFree.lean` shows that one nuclear density does not fix the ratio; the earlier tries are in
[spacing principles](2026-12-19-spacing-principles.md). No new literature is used.

## Proved

1. Two decays with the same mass per step are equal or inverse to each other, up to zero divisors (`mass_fixes_decay`).
2. Sources `k` steps apart see the decay `q⁻ᵏ`, which solves the same equation on the lattice of `k`-steps, for every `k` (`sublattice_mode`,
   `sublattice_value`). The operator does not single out a `k`.
3. An attraction `-g q⁻ⁿ` rises strictly with `n`, so it has no rest length (`attraction_increases`, `least_at_smallest`, `no_interior_minimum`).

## What it does not say

* Nothing about the bond `e` or the twisted Dirac operator. Whether they fix a spacing is not studied here.
* It does not say that N47 is wrong or missing. It is a stated choice of the paper, and this route does not derive it.
* Item 3 uses a test function. No statement says that nucleons attract each other in this way.
