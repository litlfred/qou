# Preregistration: S_cell trace test on all strands (A1-A3)

Written before any run. Not blind: the 3-strand result (PREREGISTRATION_TRACE.md, T1-T4) is known and negative.

Why: the T-test used H_3(q), one nucleon's 3 strands. The all-strands rule asks for the full 3A-strand network. The clocks (Layer I, gravity triple) carry no strand count; only the Markov trace test does.

Setup: convention D, z_D = q^3/(q^2+1), reading 3 (y_lambda = 0 for any shape with 3 or more rows, so only two-row irreps of H_n(q) contribute). Exact Fractions at q = 9/4 and 7/3. n = 3A for A = 1, 2 (n = 3, 6); electron = word on 3 strands is not defined in the corpus beyond the forces catalogue, so only named words (sigma_i, sigma_i sigma_{i+1}^-1, sigma_i^2, sigma_i^4, and the inter-nucleon sigma_3) are used.

Targets: S = hbar^2/q exactly (Fractions), and the product S_pair candidates S, S/2, 2S.

A1: tr over H_6 of each named word equals S (or S/2, 2S) exactly. Prediction: no hit.
A2: the Markov normalisation tr(1) = 1 and tr(w sigma_n) = z tr(w) fix the strand dependence; any word's trace is a rational function of z. Prediction: traces of two-body words are products of one-body traces times z-powers, so no new S appears at n = 6 beyond n = 3.
A3: electron/proton/neutron mass pair: compute (m/m_G)^2 for each under the candidate unit choices (m_G = (q-1)^2/q^(3/2) in q units, m in m_e units from the unit table), compare to S-derived pair coupling alpha_G = m^2 G. Prediction: the electron ratio 2.3e24 m_e per step mass is not reproduced by S within any simple factor; reported as scope (a) negative or as a comparison only. Measured masses are comparison inputs, never in a proof.
Backups: sign-character value and S = -e(1+e)^2 at n = 6.
