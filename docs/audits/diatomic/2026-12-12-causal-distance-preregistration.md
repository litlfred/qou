# Causal distance as the length scale for r_e and kappa: preregistration (issue #13793, PR #13794)

Owner direction, 2026-12-12: QOU does have a distance (causal distance, from quantum pressure, the q-spiral and Huygens, plus Reeb tick, Planck length, Wick). Written and committed before scoring.

## Objects found in the corpus (read directly)
1. q-units of the causal frame: c_q = 1/(q-1) (limit speed), hbar_q = 1 - 1/q = (q-1)/q, c_q^2 = 82.7, with E0 = m_e c_q^2 (audit 2026-12-04-e0-scale-derivation, T1d; the dimension-consistent energy).
2. Two Planck times in the corpus: q/(q-1) = 10.09 and sqrt(q)(q-1) = 0.1159 (same audit, T1c: they disagree, scope (b) on 1 < q < 3/2). A Planck length is time x c_q, so there are two Planck lengths; I use neither as a free pick: both are tested below.
3. Reeb tick: the time step is the dilation phi_u with u = q (Reeb step, audit 2026-12-03-reeb-thermal-vs-charge-circle; Wick rotation = continuation u = e^{-t} to u = e^{i theta}). A tick is one factor q; a path of k ticks has causal length c_q * (q^k scale).
4. Q-spiral / Huygens: the facet is a q-triangle with side conductances 1, q, 1/q, cotangents q/r, 1/(qr), 1/r, r^2 = q + 1 + 1/q (audit 2026-12-04-facet-q-spiral-brocard-and-flip-window); Brocard spiral is shape-preserving with one common pitch; Huygens q-geodesics in folio ... huygens-q-geodesic-belt-folding-intro.md. These give length RATIOS in q, not an absolute length.
5. Quantum pressure Q = -q hbar_q^2 (Madelung factor, PR 11303), network effective resistance R_eff as a volume-free distance (audit 2026-12-03-quantum-pressure-network...; no canonical nuclear graph yet), bond range lambda-bar_pi / k (PR 13815; PR 11271), strand-pair range d = 3/2 lambda-bar_pi, and the contact+range reading (audits 2026-12-05-bond-length-d..., 2026-12-06-bond-length-outside-strand). All of these are NUCLEAR lengths (lambda-bar_pi = 1.41 fm), and the molecular scale a0 = 52918 fm is 3.7e4 times larger; link needs alpha.

## Map from causal distance to bond length (fixed now)
Unit conversion with measured alpha at the comparison boundary only (not in any proof): a0 = lambda_C / alpha, with lambda_C = hbar/(m_e c) the length of CAL-1. Dimensionless r_e/lambda_C = rho * alpha. Maps, each one choice of QOU number L_q with r_e = lambda_C * L_q * g, g the molecule factor:
- L1 = hbar_q^2 (= 0.009822), L2 = hbar_q = 0.0991, L3 = (q-1) = 0.1100, L4 = hbar_q^2 q^2 / ... NOT used. L4 = q hbar_q^2 = (q-1)^2/q (quantum pressure magnitude, 0.01090).
- g1 = 1 (one causal distance for every bond); g2 = (p1+p2)/2 with p the period of each atom (shell-depth proxy, one q-spiral step per shell); g3 = q^{(p1+p2)/2 - 1} (spiral growth one tick per shell).
Maps tried: 4 L x 3 g = 12 (all declared). No fit: nothing is tuned.

## Contamination
hbar_q^2/alpha = 1.346 against rho(H2) = 1.401 was noticed while writing this (-3.9%): any pass at H2 for L1 is seen. The molecule set is seen. Br2, I2 are the only out-of-sample, and only for g2, g3 chosen before they were read? No: Br2 and I2 were read before; the g forms are fixed by period count and not tuned, but this is still post-data.

## Predictions fixed now
P1: only L1 and L4 land H2 within 15% (+-3.9%, -3.0% hmm computed below by probe); L2 and L3 miss H2 by a factor of about 10 (they are nuclear-size-like numbers).
P2: g1 fails every molecule beyond H2 (rho spread is 3.6x).
P3: g2 passes at most H2, HCl, F2, Cl2 within 15% and fails N2, CO, O2, Br2, I2 (the period count ignores bond order).
P4: g3 is worse than g2 for I2 (q^4 = 1.5 against measured 3.6x).
P5: even where rho passes, the Coulomb curvature kappa_tilde = 2n/rho^3 on the mapped rho fails N2, CO and HCl by more than 40% (as with the measured rho).
Pass rule: 15% on rho (and on kappa for P5). Scope (a); nothing wired.

## Addendum (still before scoring): owner's two additions
Owner 13:46Z: "length is derivative of quantum pressure"; 13:47Z: "plus a scaling calibration CAL123". Read as: (i) the primary length map is the quantum-pressure magnitude |Q| = q hbar_q^2 = (q-1)^2/q (PR 11303: bulk Q = -q hbar_q^2, zero at q = 1), L4 above, so r_e = lambda_C * |Q| * g; the "derivative" reading adds L5 = 1/sqrt(|Q|) (length as inverse square root of the curvature Q, = sqrt(q)/(q-1) = 9.58 lambda_C), expected far too large (P6). (ii) The scale is carried by CAL-1 (lambda_C from m_e) with the dimensionless q from CAL-2; CAL-3 (lambda-bar_pi, ratio m_pi/m_e = 273.1) is tried as an alternative unit: r_e = lambda-bar_pi * L needs L about 5e4 for H2, a number no QOU object supplies. No per-molecule or fitted scale factor is introduced.
Predictions added: P6 L5 misses H2 by about 3 orders of magnitude (9.58 lambda_C is 0.07 a0). P7 with unit lambda-bar_pi no QOU number lands H2 (L needed about 5e4). P8 L4 (|Q|) lands H2 within 7% (seen after noticing); P1 to P5 otherwise as above.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
