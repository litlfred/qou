# d is a wall, not a stationary point: no algebraic repulsion balances the strand-pair bond (bean `qou-mbfv`)

**Date:** 2026-12-06 · follows [2026-12-06-bond-length-outside-strand-expansion](2026-12-06-bond-length-outside-strand-expansion.md) (PR #12349) · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_length_wall_not_stationary/PREREGISTRATION.md) (committed alone first) · **Probe:** `wall_probe.py`, witness `wall.witness.json` (exact Fractions + mpmath 40 dps). Scope (a) for the numerics; L1 is a cited classical theorem. Nothing wired, nothing Derived.

## Literature first
Lindemann–Weierstrass (Baker's form): for distinct algebraic b_i the numbers e^{b_i} are linearly independent over the algebraic numbers. Skyrme t3 / Brueckner three-body forces: a ρ² repulsion is the usual saturation mechanism; AV18/Reid cores are fitted. No held paper derives a nuclear contact length (2026-12-05 coulomb-bond literature review).

## Results
1. **L1/L2 (exact theorem, applied).** Take any energy E(d) = Σ P_i(d) e^{a_i d} with algebraic polynomials P_i and distinct algebraic a_i (one a_i = 0 allowed): every two-, three- or many-body strand term is of this form, and so is a ball-overlap repulsion (polynomial in d). For algebraic d ≠ 0, E′(d) = Σ (P_i′(d) + a_i P_i(d)) e^{a_i d} = 0 forces every coefficient to vanish separately, so **no genuine balance gives a stationary point at an algebraic d**, whatever the body order. A stationary d must be transcendental. (Applies when the coefficients are algebraic; if q₀ itself is transcendental, q₀-valued coefficients are not covered. Not decided here.)
2. **Consequence.** An algebraic d such as 3/2 can be an equilibrium only as a **wall** (hard-constraint) minimum. This is a scope-(b) exclusion for stationary equilibria, with the invariant cited above.
3. **L3 held (exact).** With contact-ball radius R = 3/4 λ̄_π, the overlap volume (π/12)(4R + d)(2R − d)² and its derivative both equal 0 at d = 3/2 = 2R, and V′ < 0 for d < 3/2. So a soft overlap repulsion turns on smoothly at contact; against the monotone attraction the minimum sits inside (d < 3/2) and is stationary only at a transcendental d; the point 3/2 is a wall.
4. **L4 held, comparison only.** R_N = 3/4 λ̄_π = 1.0604 fm gives a uniform-ball rms radius 0.8214 fm, −2.3 % from the proton 0.8409 fm. One number, one comparison: a selection hazard, not evidence.
5. **L5 failed.** I predicted ≥ 10 % of corpus-natural numbers q₀^a·p/r (a = −8…8, 1 ≤ p, r ≤ 6) land within 1.7 % of 3/2. Measured: **7 of 391 distinct values (1.8 %)**. So the near-coincidences found earlier (q₀⁴ 1.518, d* 1.4746) are less automatic than assumed in a bounded family of this size, but with the dozens of candidate formulas tried across threads the expected number of hits is still of order one. This is a calibration, not a result.

## Reading
- The repulsive scale asked for is one datum, **the wall position: the nucleon diameter 2R_N in units of λ̄_π** (equivalent to the cell datum c, see audit `bond-length-cell-from-fixed-d`). Both extra candidate partners tested so far (Pauli kinetic energy, PR 12349; algebraic many-body or overlap terms, here) cannot supply it as a stationary balance.
- The split d = 1 + 1/2 stays a structural reading (diameter-one strand plus half-range), with no derivation of why the wall lies at 3/2.
- ε unchanged: U-1.

## Not established
Whether q₀-valued coefficients escape L1; whether the wall position follows from a contact condition on the Lean ball geometry (`NucleonContactBall` has no instance). Next: derive R_N (3/4 λ̄) from the contact-ball class and the three-in-one strand radius (`r_s = (2√3 − 3) R_N`), i.e. test whether the strand tube radius fixes R_N.
