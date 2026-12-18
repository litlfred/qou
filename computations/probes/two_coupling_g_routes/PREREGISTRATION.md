# Preregistration: three new routes to the two-coupling scale g (U-1)

Written before any run. Scope (a); comparison only; nothing wired. Target data: `computations/probes/two_coupling_scale_g/result.json` (T1 g_needed/E0 at A = 28, 65, 120, 200: 85.4, 80.2, 55.0, 32.3; spread 2.65). Prior audit: `docs/audits/2026-12-12-two-coupling-scale-g-demand.md`.

## Literature first
Kron reduction / series conductance (PR 13813, Kron 1939; Dorfler-Bullo 2013), lattice Green function of the fcc Laplacian with Watson integral W_fcc = 1.34466 (Joyce 1998; PR 13809 edge-weight note), SM-36 audit rows 30-35 (PR 13817; row 34 Euler elasticity already negative, row 35 KMS unwired, K[2] Schur complement x pairing is the one untried cell). Not re-derived.

## Arms
R1 (Kron/series). The Kron-reduced end-to-end conductance of an A-node strand path with unit edge conductance kappa is kappa/(A-1) and the reduced two-node value is kappa/2. Test: spread of g_needed*(A-1) and g_needed*A over the four bands (pass bar: spread <= 1.3, the bar of the earlier A-law tests). Also record the complete-graph value (A/2, increasing in A: wrong sign, excluded by sign, scope (a)).
R2 (SM-36 K[2] x pairing). Schur complement of a pair bond onto the A-4 core: not implementable without a stated weight family; recorded as untried, NO run.
R3 (Coulomb edge weight). Dimensionless numbers from the fcc Green function: G0 = W_fcc/12, 1/(8 pi), core ratio rho_c = 1/(8 pi G0) = 0.355. Test the LEVEL: is mean(g_needed/E0) = 63.3 within 10 % of any product of two of {1/G0, G0, 8 pi, 1/(8 pi), dim_q(27), q(q-1), 4(1+rho)} (rho from the earlier probe)? Report the null expectation of hits for the same family size (log-window method of the earlier probe) and claim a match only if hits exceed null + 2 sigma.

## Pass / fail
PASS for an arm: criterion above met with a corpus-origin law and no chosen constant. FAIL otherwise, reported as a scope-(a) negative. g stays U-1 unless an arm passes.
