# Taking apart the neutron mass: where the +0.166 MeV comes from (2026-12-06)

Scope (a), diagnostic. Nothing wired, nothing Derived, no Lean class (no conjecture is proposed; a class would restate a numerical gap).
Preregistration (committed before the run): `computations/probes/neutron_mass_decomposition/PREREGISTRATION.md`. Probe, output and result:
`computations/probes/neutron_mass_decomposition/{probe.py,probe_out.txt,result.json}`. mpmath, 40 digits, proton-pin q0 = 1.10997858275138.
The CODATA table enters only as the comparison target `Q_target = m_n - m_p - m_e = 0.7823334 MeV`; it feeds no formula.

## Literature and corpus first
No external paper computes this quantity; the neutron-proton split is the framework's own Q_beta cell. Read before the run:
PR 12414 audit (`2026-12-06-binding-to-mass-propagation.md`), `2026-12-05-qbeta-excess-e0-form-cannot-carry.md`, `2026-12-06-qbeta-sqrt5-premise-test.md`,
`2026-12-05-yE-dynamics-and-U1.md` (Y(E) is shape only, its unit is U-1), `2026-12-05-time-step-average-and-the-half.md` (forward/backward/centred steps),
`2026-12-03-closed-loop-self-energy` (PR 10978: framing cancels, a vortex loop needs a core), the n-p EM series (PRs 10962, 11052, 11085),
`2026-12-03-bound-neutron-qbeta-error-budget.md`, and the `q-step` block. Standard background: the observed n-p split is a strong (u-d) part plus an electromagnetic
part of opposite sign; the corpus scored cell does not separate them (see 5 below).

## 1. The neutron mass, exactly (P0, P1 held)
The production neutron is `m_n = m_p + m_e + Q`, with `m_p = 2(m_mu F_Bor - 6 m_e)` a round trip at the pin (residual -2.7e-9 MeV; the integer 12 is a selected fit, owner ruling 2026-11-18),
and `Q = |eps_flavour(V^3)| x per-state x E0`.

| piece | value | share of m_n | error against the comparison number |
|---|---|---|---|
| m_p (pin, round trip) | 938.272089 MeV | 99.845 % | -2.7e-9 MeV (none) |
| m_e (CAL-1 input) | 0.510999 MeV | 0.054 % | 0 (input) |
| Q (scored D1 = A, per-state) | 0.948344 MeV | 0.101 % | **+0.166011 MeV (+21.22 %)** |
| m_n | 939.731433 MeV | | **+0.166011 MeV = +176.689 ppm** |

So the whole offset is the Q_beta excess. The proton and electron legs carry none of it (P0: difference 2.7e-9 MeV).

Inside Q (natural logs, P1: the five terms sum to ln(Q/m_e) with error 4.6e-41):

| factor | value | ln | meaning |
|---|---|---|---|
| \|eps_flavour(V^3)\| | 0.0769805 | -2.5642 | flavour weight split of the z_D trace on V^3 |
| per-state [2]^3/3 | 2.710492 | +0.9971 | sector normalisation, owner ruling 2026-12-05 (divide by dim W) |
| 1/(q(q-1)) | 8.191761 | +2.1031 | order-zero E0 / m_e: the forward step D+ = q-1 |
| tower 1/(1 - hbar_q^2) | 1.009914 | +0.0099 | tower sum (series itself open, qou-y3bm) |
| 1/u (class unit) | 1.075116 | +0.0724 | U-1 on the braid class, owner ruling 2026-12-04 |
| **Q / m_e** | 1.85586 | +0.6183 | needed: 1.5310, i.e. ln F_req = **-0.19244**, F_req = **0.824947** |

If one factor alone carried the miss, the per-state factor would have to be 2.2360, which is the multiplier of the sqrt(5) flag audit
(already excluded as an equality by `2026-12-06-qbeta-sqrt5-premise-test.md`); or E0 would have to be 3.749 MeV instead of 4.545.

## 2. Reconciling -486 ppm and +177 ppm (stale label)
Both are real cells of the same formula. The -486 ppm (m_n 939.1085, Q = 0.32543 MeV) is the **Markov normalisation** (divide by [2]^3, eps alone) on the
tower-summed E0 without the class unit. The +177 ppm (Q = 0.94834 MeV) is the current ruled cell: per-state normalisation (x2.7105, owner 2026-12-05) and the class-unit E0
(x1.0751, owner 2026-12-04). The sign flip is the per-state ruling. The text in `computations/canonical_mass.py` (lines 25, 85), `ACCURACY.md`, the scorecard generator and several
2026-12 audits still say -486 ppm. I did **not** edit them (AGENTS.md: ask before changing). The witness `m-p-substrate-identity-50dps.witness.json` (`m_n_residual_ppm = +176.689`) is the corpus artifact that decides.

## 3. The three hypotheses, tested
(Reading of the words: "balance time" = which q-step the scale E0 uses; "Carl" read as Coulomb (colour is covered by the same size comparison); network = the gyrator/RLC reading.)

| hypothesis | what was tried | result | verdict |
|---|---|---|---|
| (a) a balance (backward) time instead of the forward step | E0 = m_e/(q s) with s in {D+ forward, D- backward (Planck tick), h two-sided, harmonic D+D-/h, geometric sqrt(D+D-)} x 4 E0 forms (20 cells) | Multipliers on Q: D- raises Q (x1.0223 to x1.1100); h lowers it to x0.485-0.526; geometric x0.970-1.054; harmonic x1.94-2.11. Closest to target: order-zero with D+ (x0.921, still +11.6 %). **0 of 20 within 1 %** (null: 0.20 hits per grid) | **No.** The time step is a unit-level choice, it moves Q by a factor of at most 0.921 on the low side before overshooting to 0.5. |
| (b) a missing internal (Coulomb) self-energy | needed shift dQ = -0.166011 MeV = -0.325 m_e = -0.0365 E0 = 0.16 alpha hbar c / lambda_pi. Derived corpus terms: all-pairs charge insertion -0.0565 MeV, adjacent -0.0375 MeV | the derived terms close **34 %** and **23 %** of the gap (Q -> 0.8918, +14.0 %; 0.9108, +16.4 %), not within 1 %. The n-p EM cells of PRs 11052/11085/10962 (-0.37 to -0.72 MeV) all use the measured split (EMPIRICAL, recorded in memory, not re-run) and overshoot by 2.2x to 4.3x (Q -> 0.58 to 0.23 MeV, -26 % to -70 %). The closed-loop (quark/neutrino) self-energy is unquantified: it needs a core radius that no q-function supplies (PR 10978) | **Direction right, size short.** A missing negative EM-type term of the right sign exists, but the derived one is a third of the size, and the size that would close it lies between the derived insertion and the literature-size EM. |
| (c) capacitance / impedance (gyrator, RLC) | gamma = (1+1/q)/2 = 0.950459 (impedance Z = gamma, L_eff = gamma^2 C); powers gamma^-4..gamma^4; ln q/pi (RLC width ratio 0.0332); tanh(ln q/2), tanh(ln q); 1/[2]_q, 2/[2]_q, sech^2; 1/q, 1/q^2, 1-hbar^2, 1-2hbar (20 candidates) | **0 of 20 within 1 %** (null expectation 0.17). Nearest misses: gamma^4 (x0.8161, Q -1.08 %), 1/q^2 (x0.8117, -1.61 %), 1-2 hbar_q (x0.8018, -2.80 %). None has a derivation as a multiplier of Q | **No.** The network reading fixes shape (Y(E) note); with C1, C2 free it gives no number. |

## 4. Can the pin absorb it? (P5)
Inverting Q(q) = Q_target with m_e fixed: a root finder (run once as a diagnostic, since removed from the probe to keep it exact) gave q* = 1.3714 (+23.55 %); the committed probe uses the first-order closed form q (Q_t/Q_s)^(1/slope) with d ln Q / d ln q = -0.483, which gives q = 1.653 (+48.9 %), far from the root because Q is strongly nonlinear in q. Either way the proton identity moves by order 10^6 ppm (m_p = 62.1 MeV at the root, -933 780 ppm), so a re-pin cannot absorb the
miss: q0 is fixed by m_p to 0.017 ppb, and the neutron offset is 10^4 times larger than any pin freedom.

## 5. What this says
1. The +0.166 MeV is the free-neutron Q_beta excess and nothing else; the nuclear-mass floor in PR 12414 is therefore the Q_beta gap times N/A.
2. It is not a time-step unit, not an E0 form, not a gyrator/RLC number from the corpus, and not the pin.
3. The only direction that moves it the right way with a derived corpus term is an electromagnetic (Coulomb) insertion, which the scored path sets to zero by owner ruling
   (`Delta_m_QED_conn_scored = 0`, covariant all-pairs connected part vanishes on V^3). Including the raw all-pairs insertion would take Q from +21.2 % to +14.0 %.
4. Structural flag: the scored Q lumps the strong (u-d) and electromagnetic parts of m_n - m_p into one number (D2: "this number is Q_beta"), while the n-p EM series (11052, 11085) treats
   them as separate with a strong unit open by x2. The two bookkeepings cannot both be right; which one governs is an owner choice, not decided here.

## Options (default: nothing changes)
1. Record the decomposition table and the corrected -486 / +177 ppm reconciliation in ACCURACY.md next to the m_n row (cost: documentation only; recommended, judgement).
2. Re-run the scored cell with the raw all-pairs EM insertion as a labelled comparison column (cost: one probe; commits to nothing; the term is flagged raw-vs-connected open).
3. Decide which bookkeeping (lumped Q or separate strong plus EM) the m_n row uses (owner call; it decides whether (b) is a missing term or a double count).
4. Do nothing.
