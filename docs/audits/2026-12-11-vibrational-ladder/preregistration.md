# Preregistration: anharmonic vibrational ladder (bean qou-zf3c)

Committed 2026-12-11 ~19:25Z, before any comparison script was run.
Rules: zero fit; measured values only in the comparison script; every route below is reported; none is chosen by its miss.

## Observables (dimensionless, one molecule at a time)
Write E_v for the J=0 vibrational level v of the X state, and the second difference
  D2(v) = E_{v+2} - 2 E_{v+1} + E_v.
- O1 (sign): sign of D2(0). Harmonic = 0; "overtones below harmonic" = negative.
- O2 (shape): S = D2(1) / D2(0). Independent of any scale and of the depth parameter at leading order.
- O3 (isotopologue, Conditional on the Born-Oppenheimer hypothesis "isotopologues share one potential"):
  D2_0(D2) / D2_0(H2) and nu_1(D2)/nu_1(H2), predicted mu(H2)/mu(D2) and sqrt(mu(H2)/mu(D2)) at leading Dunham order.
- O4 (water, blocked): nu(3nu1+nu3)/nu3 ~ 3.68. Only the sign (< 4) is tested here; the value needs a depth parameter that no route derives.

## Routes (all reported)
- R1  Biedenharn-Macfarlane q-oscillator at the production q0 (real, ~1.10998): E_v ∝ [v]_q + [v+1]_q.
- R1b Chebyshev crossing coefficients c_n at q0 (def:chebyshev-torus-coefficients, Lean recurrence) read as a ladder E_v ∝ c_{v+1}.
- R2  Same q-oscillator with q = e^{i theta} on the unit circle (theta free, algebraic at roots of unity): E_v ∝ sin((v+1/2) theta).
- R3  Finite su(2) irrep ladder (vibron / Morse dynamical algebra, Alhassid-Iachello-Levine): E_v ∝ j^2 - (j-v)^2, any j.
Status: all four are Selected readings (no QOU derivation picks any of them); R2/R3 depth (theta, j) is not derived.

## Pass tests (fixed now)
- O1: sign of D2(0) matches observed. Prediction: R1, R1b positive for every real q>1 (convexity); R2, R3 negative.
- O2: |S_route - S_obs| < 0.10. R3 predicts S = 1 exactly. R2 predicts S -> 5/3 as theta -> 0 (reported over theta in (0, pi/10]).
- O3: relative miss < 2 % (leading Dunham order; nonadiabatic and higher terms expected at the 1 % level). Masses: QOU mass table m_p, deuteron m_d; at this tolerance the result tests the BO hypothesis, not QOU masses.
- O4: R3 local-mode (two equivalent OH Morse bonds, (4,0) vs (1,0) state): ratio (4 - 20 r)/(1 - 2 r) with r = 1/(2j+1); passes sign iff < 4 for every j.

## Dataset
H2 and D2 X-state J=0 levels: Komasa et al., J. Chem. Theory Comput. 7, 3105 (2011), Tables 1-2 (D0(v,J=0), v=0..6). These are complete ab initio values that agree with measured transitions at ~1e-3 cm^-1; flagged as theory-computed reference, to be swapped for HITRAN2024 measured lines in qou-zfe3.
Dunham constants for isotopologues: Huber-Herzberg via NIST WebBook (H2, HD, D2).

## Addendum A (committed ~19:15Z, after the R1-R3 run, before any R4 number was computed)
Coordinator pointed to the spectral relations across Hecke <-> U_q(sl2) duality (PRs 11693/11729/11761,
docs/audits/2026-12-05-spectral-relations-across-duality.md). Level k = number of boxes in the second row of the
two-row block (n-k, k) of V^{(x)n}, i.e. spin block L(m), m = n - 2k, k = 0..floor(n/2). New routes, all reported:
- R4a twist ladder: E_k ∝ -(log of ribbon twist exponent) = -m(m+2)/2 (jmProd_twist; integer exponent, q-independent).
- R4b Casimir / JM power-sum ladder at real q0: E_k ∝ -cas(n-2k) = -(q0^(m+1) + q0^-(m+1)) (jmPow_spectral, k=1).
- R4c same Casimir ladder at q = e^{i theta}: E_k ∝ -2 cos((m+1) theta) read with the sign that makes E increase with k.
Observables and pass tests unchanged (O1 sign, O2 |S - S_obs| < 0.10). Depth n is not derived: results are reported
for every n = 4..40 (k = 2 needs n >= 4); no n is picked by its miss. Also reported per n: D2(0)/(E1-E0)
(obs H2 -0.0566) as information only, no pass test, because n is free.
