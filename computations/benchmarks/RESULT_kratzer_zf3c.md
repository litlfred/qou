# Result: Kratzer / scale-balance bond curve, bean qou-zf3c

Preregistration: `PREREGISTRATION_kratzer_zf3c.md` (committed before this script). Script `kratzer_zf3c.py`,
witness `kratzer-zf3c.witness.json`. Targets: NIST Chemistry WebBook SRD 69 (Huber & Herzberg 1979), comparison only.

## Verdict

- **O1 FAIL.** The derived shape fixes omega_e x_e / B_e = 3 for every diatomic. Observed ratios run from 1.99 (H2)
  to 12.6 (F2); the median |ratio/3 - 1| is 1.34 against the preregistered bar 0.50.
- **O2 PASS.** alpha_e > 0 for all ten molecules, as the expansion requires (Y11 proportional to 1 + a1 = -1).

| molecule | observed | predicted | rel. dev |
|---|---|---|---|
| H2 | 1.994 | 3 | -0.335 |
| HF | 4.289 | 3 | +0.430 |
| HCl | 4.986 | 3 | +0.662 |
| OH | 4.489 | 3 | +0.496 |
| CO | 6.881 | 3 | +1.294 |
| NO | 8.197 | 3 | +1.732 |
| N2 | 7.168 | 3 | +1.389 |
| O2 | 8.334 | 3 | +1.778 |
| F2 | 12.622 | 3 | +3.207 |
| Cl2 | 10.964 | 3 | +2.655 |

## Reading

The scale-balance curve has the right sign of anharmonicity, the right sign of alpha_e and the right 1/mu mass
scaling, and it is the right size for hydrides (2 to 5). It has no shape parameter, so it cannot follow the spread:
the observed ratio grows with bond length over range, (a r_e)^2 in Morse language, from about 2 to 13. A bond curve
from QOU needs one derived, bond-dependent shape number (a range in units of r_e). No alternative shape is tried
here, per the preregistration.
