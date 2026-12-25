# Preregistration: q-Bessel dispersion and q^k resonance as a length scale (issue 13867, PR 13868)

Scope (a), Conditional at most, nothing wired, no measured value enters a proof. In-sample only; the 27 blind molecules are not used.

## Literature and corpus first
- `braids-and-knots/pair-determines-dispersion-lit.md`: flat contraction gives Hahn-Exton q-Bessel functions with "a dilation symmetry that fixes no length"; compact pair gives little q-Jacobi with a hard edge at the end of the Jackson lattice. Classical: Koornwinder 1984/1990, Jackson 1905.
- `quantum-observable-universes/jackson-q-bessel-contiguity-recurrence.md`: Jackson coefficient recurrences "without fixing an archimedean binding scale".
- Units survey (PR 13841): Reeb pressure does not feed S_cell; energy per step reduces to the U-1 choice, not derived.
- Earlier here: second difference on x^s has eigenvalue P(q^s) = q^s+q^-s-2 (ReebPressureIterated, ReebPressureFusionGraph).

## Tests (pure numbers, q = proton pin 1.10997858275, P = q+1/q-2)
- T1 lattice dispersion: eigenfunctions q^{ik...} of the second difference give omega^2 = 4 sin^2(theta/2) with theta the phase per step. Reeb mode omega^2 = P gives theta = 2 asin(sqrt(P)/2) and a node spacing (half wavelength) N = pi/theta steps. Exact: sinh(ln q/2) = sqrt(P)/2, so theta = 2 asin(sinh(ln q/2)).
- T2 Hahn-Exton zeros j_m of J_nu^(3)(x; p=1/q) for nu = 0, 1/2, 1: ratios j_{m+1}/j_m and j_2/j_1.
- T3 compare resulting pure numbers with the in-sample period factor target f(p)=1+(p-1)/r, 1/r = 0.576, r^2 = q+1+1/q.

## Predictions (before running)
- PQ1: N = pi/theta equals pi/ln q to within 0.1 percent (about 30.0 steps); it is a large number set by ln q, not 1/r or any O(1) factor.
- PQ2: Hahn-Exton zeros are asymptotically geometric with ratio q (dilation symmetry), so no zero ratio matches 1+1/r within 10 percent for m >= 3, and zero spacings fix no length.
- PQ3: no scaling factor appears that is not a function of ln q or q alone; the unit stays the U-1 / CAL choice. Expected negative for the period factor.
Backups if PQ1-3 hold: report as narrowing only (a bond length cannot be a half wavelength in steps; it can only be a calibrated multiple).
