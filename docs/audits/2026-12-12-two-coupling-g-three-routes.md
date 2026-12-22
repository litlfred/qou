# Two-coupling g: Kron/series, Coulomb edge weight, SM-36 routes

Scope (a), comparison only, nothing wired, no Lean. Preregistration `computations/probes/two_coupling_g_routes/PREREGISTRATION.md` committed before the run; probe `probe.py`, output `out.txt`, `result.json`. Follows `2026-12-12-two-coupling-scale-g-demand.md`.

## Literature
Kron reduction (Kron 1939; Dorfler-Bullo 2013), fcc lattice Green function and Watson integral 1.34466 (Joyce 1998), PRs 13813, 13809, 13817 (not re-derived).

## Results
- R1 Kron/series. The reduced end-to-end conductance of an A-node path is kappa/(A-1): spread of g_needed*(A-1) over the four bands is 2.84, of g_needed*A is 2.76 (bar 1.3). FAIL. The series law reproduces the A^-1 row of the earlier A-law table; it does not make g a single scale. The complete-graph law (A/2) has the wrong sign of A-dependence (spread 18.9 for g/(A/2)).
- R3 Coulomb edge weight. G0 = W/12 = 0.1121, core ratio 0.355. Level test against 35 products: one hit in a 10 % window, 4(1+rho)/G0 = 63.76 versus mean g_needed/E0 = 63.23. Null expectation 0.53, null + 2 sigma = 1.99, so one hit is within the null: NOT a match. It carries no A-law, so even a real match would only fix the level.
- R2 SM-36 K[2] x pairing (Schur complement of a pair bond onto the A-4 core): not run; it needs a stated weight family, and none is derived. Row 34 (Euler elasticity) was already negative in PR 13817; row 35 (KMS) is unwired.

## Conclusion
None of the three routes derives g: the Kron/series law repeats the tested A^-1 law, the Coulomb edge weight is at a different scale (atomic) and gives only a level coincidence within the null, and the pair-Schur route has no weight family. g stays the U-1 premise (the pure number q(q-1) in m_e units). The single new lead: the Schur-complement route needs a derived weight family first, which is the Conditional class PR 13813 left without an instance.
