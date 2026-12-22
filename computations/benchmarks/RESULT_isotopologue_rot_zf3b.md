# Result: isotopologue rotational-constant ratios (bean qou-zf3b)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/isotopologue_rot_zf3b.py`,
witness `computations/benchmarks/isotopologue-rot-zf3b.witness.json`. Hypothesis BO (Born-Oppenheimer), Conditional.
**R1 fails O1 as predicted; R2 passes O1; both routes pass O2.**

| Route | Observable | QOU | Target | Relative residual | Verdict |
|---|---|---|---|---|---|
| R1 constituent | B(H2)/B(D2) | 2.000815 | 1.998877 | +9.70e-4 | fail (bar 5.45e-4) |
| R1 | A(H2O)/A(D2O) | 1.80065 | 1.80785 | -0.40 % | pass (bar 3 %) |
| R1 | B(H2O)/B(D2O) | 2.00082 | 1.99534 | +0.27 % | pass |
| R1 | C(H2O)/C(D2O) | 1.93159 | 1.91629 | +0.80 % | pass |
| R2 production binding | B(H2)/B(D2) | 1.999602 | 1.998877 | +3.63e-4 | pass (bar 5.45e-4) |
| R2 | A(H2O)/A(D2O) | 1.79852 | 1.80785 | -0.52 % | pass |
| R2 | B(H2O)/B(D2O) | 1.99960 | 1.99534 | +0.21 % | pass |
| R2 | C(H2O)/C(D2O) | 1.93009 | 1.91629 | +0.72 % | pass |

Inputs: theta(H2O) = 104.71946 deg (Table 3.3b), constituent masses from `master-atlas-80dps.witness.json`, production
binding B_pred(2H) = 1.139140 MeV and B_pred(16O) = 117.685407 MeV from `mass-table-comprehensive.witness.json`.
Targets: NIST Chemistry WebBook (SRD 69), B_e of H2 (60.8530) and D2 (30.4436) cm-1; NIST CCCBDB (SRD 101, Release 22)
experimental A, B, C of H2O (27.877, 14.512, 9.285) and D2O (15.41996, 7.27296, 4.84530) cm-1. Accessed 2026-12-19.

## Reading

- R1 is high by 9.7e-4. The preregistration expected about +1.2e-3 from the missing deuteron binding; the observed
  B_e ratio also carries BO-breakdown terms of order 1e-4, which accounts for the difference.
- R2 passes, but it does not test the nuclear masses well: the production deuteron binding misses AME by -48.8 %, which
  leaves M(D) 1.085 MeV (5.8e-4 relative) heavy. The pass means that leftover plus the BO terms fits inside the
  5.45e-4 bar. A correct deuteron binding would move R2 lower by about 5.8e-4, to about -2e-4, still inside the bar.
- O2: the C2v ratios do not depend on the bond length, and A and B do not depend on the angle either (A ratio is
  m_D M_H/(m_H M_D), B ratio m_D/m_H). Only C carries theta. All residuals are under 1 %, within the 3 % envelope
  for v = 0 vibrational averaging.

## Deviations from the preregistration

None. The O2 rotational constants are ground-state (B_0) values, as the preregistration stated.
