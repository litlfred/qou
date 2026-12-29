# Result: against, by the preregistered rule (2026-12-27)

Preregistration: `PREREGISTRATION.md` (commit becdc66c29b, before the run). Output: `result.json`. mpmath at 50 digits.

- Real pins: q_μ = 1.10997859564, q_p = 1.10997858275.
- **A complex pin exists**: q_c = 1.10997848858 + 0.000146379 i (and its conjugate). Both moduli equations hold to 10⁻⁴⁷. So with the modulus readout, a complex q₀ removes the muon–proton tension, with Im q₀ ≈ 1.46 × 10⁻⁴. This is a two-parameter fit to two numbers, as stated in advance.
- **The test on α**, relative miss of the tree value |q⁻¹/([9][10])| against CODATA 2022:

| Pin | Miss |
|---|---|
| q_p (real) | +1.55522 × 10⁻³ |
| q_μ (real) | +1.55514 × 10⁻³ |
| q_c (complex) | +1.55617 × 10⁻³ |

**Verdict: against.** The miss at q_c is larger than at both real pins.

**Caveat on power.** The complex pin moves α by about 10⁻⁶ relative, while the tree value already misses by 1.6 × 10⁻³ (the loop terms on main are left out here). So the test can only say that the complex shift does not help α; it cannot see a shift that small against a gap that large. A sharper third quantity would be one predicted to better than 10⁻⁶ at real q₀.

**Caveat on independence (added after the run).** /mnt/project-files/alpha-from-postulates-2026-12-24/why-nine-and-ten.md finds no reason in the paper for the 9 and 10: they are the crossing counts of the torus knots T(2,9) and T(3,5), selected through the genus hypothesis. If that selection was made at a real q₀, the real pins have a built-in advantage, and α is not an independent test of a complex q₀. Either way the verdict above cannot count as evidence for or against.

## Certified re-run, 2026-12-27

The root finds are replaced by exact methods; no number changed beyond the 40th digit. Every value in `result.json` is now an interval with a proof:
- Vol(4₁) is enclosed by its Bernoulli series with a proved tail bound.
- Each muon equation is solved in closed form (a square root or a quadratic).
- Each proton equation is enclosed by a certified sign-change bisection (intermediate value theorem).
- The complex solution, where this probe has one, is enclosed and proved unique in its box by the Krawczyk test.

The helpers are in `computations/probes/_certified.py`. The targets are still the measured values, as exact rationals, so this is a measured-inverse readout. It is certified arithmetic, not a derivation.
