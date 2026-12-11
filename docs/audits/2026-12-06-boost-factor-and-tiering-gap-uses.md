# Where the boost-factor identity and the truncation-order tiering can help close gaps (2026-12-06)

Scope (a), nothing wired, no Conditional row added, no Lean added. Preregistration (committed before the run): [`computations/probes/boost_tiering_gap_uses/PREREGISTRATION.md`](../../computations/probes/boost_tiering_gap_uses/PREREGISTRATION.md). Probe: `computations/probes/boost_tiering_gap_uses/probe.py`, output `probe_out.txt`, witness `boost-tiering.witness.json`. The probe was run in a container without the substrate package, so it takes q0 from the recorded proton-pin witness (`edge_share_final_attempt/final-attempt.witness.json`) and has not been run through `scripts/precision-gates.sh`.

## Literature and corpus first
- Kept probes: `qbeta_c3_boost_factor_normalization_probe.py` (structural identity kappa_shape/kappa_pot = 2, the Neumann-Zagier 1/2; its measured A is retired) and `qbeta_ck_truncation_order_analysis.py` (rungs gain log10(1/x) digits, tiered reporting).
- Corpus: PR 12419 one-sided vertex (F_req = 0.824947), `edge_share_final_attempt` (x(q0) = sqrt2 within 4.7e-4, called numerology), `shell-knot-and-dirac-ls` (factor 1/2 underived; Pieper-Wiringa fractions 0.50, 0.38, 0.34, 1.06), ACCURACY.md section 1b. No corpus hit for "Doppler".
- Outside: the relativistic Doppler factor of rapidity eta is e^eta, standard textbook. Used only to name an exact identity below.

## What the boost identity actually says, in one line
A quadratic form in Re u picks up a factor 2 (A = kappa_shape/kappa_pot), a rapidity rescaling picks up sqrt2, a first-order coefficient picks up neither unless a mechanism says so. Every use below is a test of which of those a gap's missing factor is.

## Results

| Use | Prediction (written first) | Result | Verdict |
|---|---|---|---|
| U1 Rapidity reading of the one-sided weak vertex (PR 12419) | no boost c beats c = 1 | c = 1: best (1+o)^-2 misses F_req by 0.536 %. Boost set {sqrt2, 1/sqrt2, 2, 1/2}: 1 hit of 32 (c = 2, (1+o)^-1, 0.539 %, which is the same form to first order). Decoy set {sqrt3, 3/2, 5/4, 4/3, 1/sqrt3}: 1 hit of 40 (0.452 %). | Negative. Boost rescaling adds nothing over c = 1 and hits at the decoy rate. |
| U2 Edge-share exponent as boost | near-match only; q* far from q0; rapidity reading fails | z_D^sqrt2 misses the share 1/2 by 0.032 % (x(q0) = 1.414877, 4.7e-4 above sqrt2). The q* where x = sqrt2 exactly is q0(1 - 1.21e-4), 1.0e5 pin sigmas away. Rapidity rescaling z_D(q^c) misses 1/2 by 33 % at c = sqrt2 (best of all c tried: 10.9 % at c = 1/2). | Near-match on the value, no mechanism, not exact in q. Stays numerology; do not wire. |
| U3 Shell spin-orbit factor 1/2 | no new evidence | The premise (q0-1)/2 equals tanh(eta/2)(q0+1)/2 exactly (known). The second-order (quadratic in eta) part of q-1 is 0.00544, 9.9 % of the premise 0.05499, not 100 %. A quadratic NZ 1/2 therefore does not supply it. Pieper-Wiringa fractions are not universal. | Negative. The 1/2 stays a reading choice. |
| U4 Tiering and rung counts | a single x^k match to 6.11 % is chance | None of 12 powers within 25 % of 6.11 % (closest h^2 = 4.37 %, -28.5 %). Rungs needed to reach the required binding accuracy (beta-error-floor, median, 1 % Q): band 2-16: 0.66 (u), 2.0 (h), 1.4 (q-1); band 17-56: 1.1, 3.4, 2.4; band 57-150: 1.5, 4.5, 3.2. | Bookkeeping only. A binding ladder in step u would need about 1 to 1.5 more rungs; in step h, 2 to 4.5. No such binding ladder exists; u belongs to the Q_beta ladder. |
| U5 Tier table | Derived only for exact identities | See below. | Done |

## One new exact identity (Derived, algebra only)
With eta = ln q and o = tanh eta = h/[2]: (1+o)/(1-o) = q^2 and z_D = q(1+o)/2 (residuals 1e-51 at 50 dps, all three). So the Markov bulk share z_D is q times the one-sided half-weight (1+o)/2, the lone-edge share 1/2 is its q = 1 value, and the one-sided vertex factor (1+o) is the Doppler factor of the rapidity ln q. This restates two corpus objects as one; it does not derive the jump from z_D to 1/2 or the factor F_req. No Lean class is added because no row is wired; if wanted, this is a short Lean lemma on a generic field.

## Tier table
| Gap item | Tier after this audit |
|---|---|
| z_D = q(1+o)/2, (1+o)/(1-o) = q^2 | Derived (algebra) |
| One-sided vertex form (1+o)^-2 for F_req | Near-match at 0.54 %, framework-named; Conditional only after a Lean class; boost rescaling does not help |
| Edge-share exponent sqrt2 on z_D | Near-match at 3.2e-4, numerology |
| Shell factor 1/2 | Reading choice (free datum) |
| Binding ladder for beta floors | Open; rung count known, ladder not |

## What this means for the gaps
The boost identity and the tiering framing do not close any gap. They sharpen two things: the one-sided vertex is a Doppler shift, so the only live form is c = 1; and the beta floors need roughly one to two more rungs of a u-type ladder or two to four and a half of an h-type ladder, which tells a future derivation what it must reach. Recommendation (judgement): keep the boost probe and the truncation probe as references, do not spend further passes on boost rescaling of the weak vertex or the edge-share exponent. Default if no one answers: nothing changes.

## Part 2: Lean lemma and joint test (owner chose "Lean lemma then joint test", 2026-12-06)

**Lean.** [`QOU/Core/BoostShareIdentity.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/BoostShareIdentity.lean): over a generic commutative domain (no inverses, per section 7c and the base-ring ratchet), with o and z_D given by their defining equations o(q^2+1) = q^2-1 and z(q^2+1) = q^3: `one_add_oneSided`, `one_sub_oneSided`, `doppler_ratio` (1+o = q^2(1-o), i.e. (1+o)/(1-o) = q^2) and `two_mul_zD` (2 z = q(1+o)). `lean` direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound; no sorry. The identity is now proved, not only numerically checked. Not wired to any row.

**Joint test** (preregistration `PREREGISTRATION_JOINT.md`, committed before the run; `joint_probe.py`, `joint_out.txt`).
- J1 jump vs vertex: the jump ratio 1/(2 z_D) = 0.8161 and the vertex (1+o)^-2 = 0.8205 differ by 0.54 % and miss F_req = 0.8249 by 1.08 % and 0.54 %. The agreement is first order in eta = 0.104: both are 1 - 2 eta + c eta^2 with c = 2.5 and 3. Decoys 1 - 2 eta + c eta^2 for c in -2..6 hit within 1 % of F_req only at c = 3, which is the vertex form itself. So the closeness of the jump and the vertex carries no independent evidence.
- J2 fitted global share s* = 0.5296 versus z_D (1+o)^a q^b, 25 forms: 0 hits; null expectation 0.71 hits per target. s* is a fit, so a hit would not have counted.
- J3 single q for both: the q that makes (1+o)^-2 equal F_req is 1.106658, 0.30 % below q0, 2.5e6 pin sigmas away. No joint exact solution.

Prediction held on all three. Result: the shared o ties the two objects together but gives no extra constraint that closes either gap. A derivation of the jump or of the vertex factor still has to come from elsewhere; if one lands, this lemma lets the other be checked by one line.
