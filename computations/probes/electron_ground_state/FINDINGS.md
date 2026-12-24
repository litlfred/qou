# G2d findings (2026-12-05): ground-state family fails; state-based routes closed negative

Run: `python3 -I gs_probe.py` (output `probe.out.txt`), mpmath 40 dps, no empirical input.
Ground state: shape (2,1) for n=3, (2,2) for n=4. Judgement rule (preregistered): ratio within 5% of 1 at q0, 2 and 3.
Result: n=3 L3/L_U1 = 0.453, 26.9, 196.6 and L3/L_U2 = 2.56, 73.1, 725.3; n=4 sum/L_U1 =
0.522, 28.5, 179.9; L4 = 0 exactly in the (2,2) ground state. No target tracked, so FAIL.
(n=3 sum/L_U1 = 0.906 at q0 is a single-point value and fails at q=2, 3.)
With G2b (thermal, H_3), G2c (thermal, H_4, content on all strands) and this, the state-based routes to
the stiffness functional L (qou-2k68) are closed negative, scope (a): thermal one-parameter family
and the global ground state, content operators X_k, n = 3, 4. Not excluded: other position operators,
non-content states, n >= 5. Nothing wired; qou-2k68 stays open (the electron weight reading U-1 is untouched).
