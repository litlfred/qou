# Do the postulates fix the nuclear spacing?

**Date:** 2026-12-24. **Bean:** qou-djv9. **Lean:** `QOU/Nuclear/SpacingFromOneOperator.lean`. No measured value is used or compared. No content changes.

**Question** (first-principles list, section 7): named choice N47 sets the spacing of two nucleons to three times the range `a` of the strand pair. Do the
postulates fix this ratio?

**Answer: no, not as they stand.** The postulates contain no distance. The paper has one place where a range and a step are tied by an
operator, and it leaves the spacing of two sources open.

## Literature and corpus

The lattice Green function and its pole are in `QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean`: with mass `m² = q + q⁻¹ - 2` per step the
solution of `-Δ G + m² G = 0` falls by `q⁻¹` per step. The earlier tries at N47 are in
[spacing principles](2026-12-19-spacing-principles.md). `QOU/Nuclear/SpacingRatioFree.lean` shows that one density does not fix the ratio. No new literature is
used.

## Proved

1. **The mass fixes the decay.** Two decays with the same mass per step are equal or inverse to each other, up to zero divisors
   (`mass_fixes_decay`). So range over step is one number, set by the mass.
2. **Every spacing is allowed.** Sources `k` steps apart see the decay `q⁻ᵏ`. It solves the same equation on the lattice of `k`-steps, with mass
   `qᵏ + q⁻ᵏ - 2` (`sublattice_mode`, `sublattice_value`). The operator does not single out a `k`.
3. **The attraction has no rest length.** `-g q⁻ⁿ` rises strictly with `n` (`attraction_increases`). The least energy is at the smallest separation
   allowed, and no larger separation is a minimum (`least_at_smallest`, `no_interior_minimum`).

## What follows

* With one attraction of this kind, exclusion alone decides the spacing: it is the smallest number of steps `k` between two nucleons. The
  spacing over the range is then `k · ln q`, so the free real number in N47 becomes a whole number.
* This needs two things the postulates do not give: that the nuclear bond is this Green function, with this mass, and the value of `k`.
* The value 3 of N47 is not of this form for a whole `k` when `q` is algebraic: `qᵏ = e³` is impossible because `e³` is transcendental (Hermite; cited, not
  used in the Lean file). For the calibrated `q` nothing is claimed.

## Limits

The operator is the one along one axis of the lattice. A repulsion or a second range could give a rest length, but
no postulate supplies one.

## Next statement needed

How many steps apart must two nucleons be? That is a question about how three-strand words share sites, and needs the two-body operator.
