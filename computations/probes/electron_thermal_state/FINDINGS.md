# G2b findings (2026-12-05): thermal state outside the electron word is a scope-(a) negative

Run: `python3 -I thermal_probe.py` (output in `probe.out.txt`), mpmath 40 dps, no empirical input.
At q0 the L/L_U2 ratios are 0.146 (beta = ln q), 0.318 (2 ln q), 1.794 (beta = 1);
L/L_U1 is 0.026, 0.056, 0.317. At q = 2, 3 the ratios are 12-707, so no tested beta tracks
either target as a function of q. P1 holds (L at q ~ 1 is 1.05, finite, so L_U1 is excluded)
and P2 holds (no tested beta gives L_U2).
The beta=1 ratio 1.79 at q0 is a single-point coincidence of order one with no q-uniformity;
reporting it as a hit would be selection against the target.
Scope (a): this one-parameter thermal family with H = -(e1+e2) and X = content of strand 3.
It does not exclude other states or other X. No Hecke-side temperature is fixed by the corpus,
so qou-2k68 stays open. Nothing wired.
