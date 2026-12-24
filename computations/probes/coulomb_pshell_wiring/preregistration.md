# Pre-registration: wire the derived p-shell Coulomb shape (5 ≤ A ≤ 16)

Written 2026-12-03, before any consumer was re-run. Owner chose this route on the
thread card ("Wire derived p-shell Coulomb").

## Change

`coulomb_energy.shape_factor(A, "derived", Z)` returns
- the 0s q-Hankel f = 0.520011 for A ≤ 4 (unchanged), and for any A when Z ≤ 2;
- the derived p-shell f(Z) of `coulomb_pshell_shape_probe.py` (primary n_p = 0,
  audit 2026-11-28) for 5 ≤ A ≤ 16 and 3 ≤ Z ≤ 8;
- the imported uniform ball (3/5)^{3/2} otherwise (A > 16, or Z > 8), still labelled
  an import.

Nothing is tuned. The alternates n_p = ±1 stay reported, never selected.
`shape="s_shell_then_ball"` reproduces the old derived value at every A.

## Expectations (computed by hand from the probe's f values, before running)

E1. A ≤ 4 is byte-unchanged: ³H mirror ΔE_C stays 0.948 MeV, Q(³H) stays −0.167 MeV.

E2. ¹⁴C → ¹⁴N: ΔE_C = E_C(7) − E_C(6) rises by the factor
    (0.50919·42 − 0.50971·30) / (0.46476·12) ≈ 1.093, i.e. 3.043 → about 3.33 MeV.
    Q(¹⁴C) moves from −0.698 to about −0.98 MeV. Further from AME +0.156. This is
    expected to make ¹⁴C WORSE, and it is reported as is.

E3. The four p-shell mirror pairs in the probe all get worse against AME
    (7Li/7Be 16.6 → 27.8 %, 11B/11C −0.6 → 8.7 %, 13C/13N 3.9 → 13.5 %,
    15N/15O −1.9 → 7.2 %), with the radius cell c = 1 that is still an open owner card.

E4. Consumers outside 5 ≤ A ≤ 16 do not move. Consumers that call
    `shape_factor(A, "derived")` without Z keep the ball above A = 4 (no Z, no shell).

A worse number from a derived shape outranks a better number from an imported one
(calibration-and-fitting). The real lever left is the radius cell c.
