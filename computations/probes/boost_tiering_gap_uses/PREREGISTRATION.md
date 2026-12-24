# Preregistration: where can the boost-factor identity and the tiering framing help? (written before the probe ran)

Scope (a). No fitting. No measured value enters any identity; measured values (F_req, AME errors, literature fractions) are used only as the comparison column. Conditional rows need a compiled Lean class and are never Derived. Nothing is wired.

## Literature and corpus first
- Boost identity (kept probe `computations/qbeta/qbeta_c3_boost_factor_normalization_probe.py`, bean qou-yh67): kappa_shape/kappa_pot = (sqrt3/2)/(sqrt3/4) = 2 exactly (Neumann-Zagier 1/2). Im V is quadratic in Re u, so a quadratic form gives A = 2, a rapidity rescaling gives c = sqrt 2, a linear coefficient gives sqrt 2 or 2 only if its mechanism is stated. Its measured A (old 2.054, now 67.6 on CODATA 2022) is retired; only the structural identity survives.
- Tiering (kept `qbeta_ck_truncation_order_analysis.py`): a ladder in a small parameter x gains log10(1/x) digits per rung, N >= log10(1/eps)/log10(1/x) - 1; report each row as proved / near-match / fitted, never wired-or-dropped.
- Corpus (read, not re-derived): PR 12419 `neutron_vertex_factor` (one-sided vertex, F_req = 0.824947, forms (1+o)^-2 etc., o = h/[2]); `edge_share_final_attempt` (x(q0) = ln2/ln(1/z_D) = sqrt2 (1+4.7e-4), called numerology); `shell-knot-and-dirac-ls` (premise (q0-1)/2 is half of kappa = q-1, factor 2 underived; Pieper-Wiringa fractions 0.50, 0.38, 0.34, 1.06); ACCURACY.md section 1b (B/Q amplification, required binding accuracy). No corpus hit for the word Doppler.
- Outside: relativistic Doppler factor for rapidity eta is e^eta = sqrt((1+tanh eta)/(1-tanh eta)); this is textbook and is used only as a restatement of an exact identity here.

## Candidate uses, predictions, decoys

U1 Rapidity reading of the one-sided weak vertex. Exact identity to check: with eta = ln q, o = tanh eta, (1+o)/(1-o) = q^2 and z_D = q(1+o)/2. Test: replace eta by c*eta in the eight framework forms (1-o_c)^k, (1+o_c)^-k, (1+o_c)^k, (1-o_c)^-k, k = 1, 2, for the boost constants c in {sqrt2, 1/sqrt2, 2, 1/2}. Target F_req = 0.824947, hit within 1 %. Decoy c set {sqrt3, 3/2, 5/4, 4/3, 1/sqrt3}. PREDICTION: no boost c beats c = 1 (best c = 1 form (1+o)^-2 misses by 0.54 %); hits for boost set not above decoy set.

U2 Edge-share exponent as boost. x(q) = ln2/ln(1/z_D) equals sqrt2 at q0 within 4.7e-4. Two readings: (R-a) exponent on the value, z_D^c = 1/2; (R-b) rapidity rescaling, z_D(q^c) = 1/2. Test both at c = sqrt2 and decoys; also the q* where x(q*) = sqrt2 exactly, compared with the proton-pin sigma on q0 (1.2e-9 relative, ACCURACY.md pin note). PREDICTION: R-a is a numerical near-match at 4.7e-4 only; q* differs from q0 by far more than the pin; R-b misses by more than 10 %. Verdict near-match, no mechanism.

U3 Shell spin-orbit factor 1/2. The boost identity can supply a 1/2 only for a coefficient quadratic in Re u. Test: the Dirac l.s/hbar-omega coefficient is -2 independent of q and kappa = q-1 is first order in eta (q-1 = eta + eta^2/2 + ...). Compute the ratio of the second-order part to the first-order part at q0 and check whether the premise (q0-1)/2 equals any of: eta^2/2 part, tanh(eta/2)*(q+1)/2, (q-1)/2. PREDICTION: only the reading-choice identity (q-1)/2 reproduces it, so no new evidence; the observable that could discriminate (Pieper-Wiringa fractions 0.50/0.38/0.34/1.06) is not universal, so a universal NZ 1/2 is disfavoured.

U4 Tiering and truncation order for the binding and beta gap. Compute, for expansion parameters x in {u = b*hbar_q^2 (0.00852, from corpus), h = q-1/q, q-1, ln q}, the rungs needed to go from the present binding error (production 6.11 % mean; 5.5 % anatomy) to the beta floors of ACCURACY.md section 1b (required binding accuracy per band), and the order k with x^k closest to 6.11 %. PREDICTION: some x^k lands within 25 % of 6.11 % by chance with probability about 0.5 over this family (family size 4 x 3 = 12), so no single match is evidence; the tiering table is useful only as bookkeeping.

U5 Tier table. Classify the gap items touched above by tier (derived / near-match / reading / free datum / fitted) from the corpus ledger, with the exact identity found (if any) as the only Derived entry.

## Stop rule
Report all five. If U1-U3 give no hit above the decoy rate, say so. Open an audit PR, wire nothing.
