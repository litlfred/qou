# Preregistration, part 2: handedness of the mass unit (2026-12-07)

Owner card 18:03Z, *"Draft PR, then derive the unit"*. Follows part 1 (commit 3586dbf7a), whose T7 found the
R2 cell's only first-order handed piece is the unit's `q⁻¹`.

## Units tested (all already in the corpus; none new)

| id | unit (× m_e) | source |
|---|---|---|
| U0 | `1/(q(q−1))` (E₀ order zero) | ruling 2026-11-20, U-1 |
| U1 | `1/f`, `f = q²(q²−1)/(q⁴+1)` (current, Λ_f) | `E0BraidClassUnit`, T12 of `2026-12-04-e0-pole-in-decay.md` |
| U2 | `1/(a h)`, `a = q⁻²`, `h = q − q⁻¹` (representative-independent) | T11 of the same audit |
| U3 | `1/m_rw`, `m_rw = [2]·a·h` (the rewrite channel's class mass) | T12b (`electron_mass_split`) |

Each is used with and without the tower `q²/(2q−1)`. For each: the handedness `k` (the power of `q` that
makes the R2 cell bar-invariant, if one does), the value at `q = 1`, and the value at q₀.

## Predictions (fixed before the run)

* P1: U1 gives `k = −1` (part 1). U2 and U3 give `k = +2`. U0 is not homogeneous (no single `k`).
* P2: classical values: U0 and U1 give 2. U2 gives 1. U3 gives 1/2.
* P3: no unit is within 1 % of the comparison target 1.29333205 MeV.

## Disclosure

The handedness of U2 and its classical value 1 were worked out by hand from the T11/T12 formulas before this file
was written. Part 1's needed handedness is `+1.97`. So U2 is known to have the needed handedness and the wrong
classical value. No unit is proposed as a fix here: choosing a unit is the owner's call, and the 2026-12-04
audit records two principles that pick two different units.
