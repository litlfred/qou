# Is the 12 in the proton identity the tetrahedra folded in the n -> p decay? (issue 12480)

Status: PREREGISTRATION. Section 2 is committed before the probe is run. Scope (a); nothing here is Derived, Conditional or Lean-backed; no pin, witness, Lean constant or scored row moves.
Model register: "proton", "neutron" name constructions; CODATA 2022 and the scored Q_beta enter only as the comparison.
Owner idea (project thread, 2026-12-06): the proton-neutron mass difference exists, and the 12 is there because some tetrahedra need to be rearranged and folded during the decay.

## 1. Corpus first (read, not redone)

- `docs/coordination/folding-words.md` and `QOU/BraidsAndKnots/BetaDecayFoldingWord.lean`: `betaFinalFold = vertexChain [0,0,0,3,3,4]`, word V0^3 V3^2 V4 on 9 strands, 7 closure components (Borromean, Hopf, two unknots). Lean-proved: length 12 (`betaFinalFold_length`), alternating orientations (`betaFinalFold_alternating`), 7 components. Each fold step adds one q-tetrahedron. The nucleon core V0^3 is 6 folds and is shared by proton and neutron (`nucleonCoreFold_eq`: d -> u is a strand relabel, no fold). The lepton word V3^2 V4 is the other 6 folds (steps 6 to 11). Those 6 are "the decay" only under the split-vacuum reading; under the other corpus reading R1 the decay adds no fold. The fold chain for steps 6 to 11 is conditional on the unproved class `FoldSlotShift` (C-FW1).
- `2026-12-04-tetra-fold-magic-shell.md`, `2026-12-03-q-tetra-fcc-deficit.md` (Lean closed form of the FCC edge deficit), `2026-12-06-tetrahedron-twelve-reading.md` (issue 12454: "12 = 3 tetrahedra x 4", 0 of 25 trials), `2026-12-06-proton-twelve-term-derivation-search.md`, `2026-11-21-proton-minus-twelve-origin.md`, `2026-12-06-proton-muon-neutron-error-decomposition.md` (m_n offset +0.16601 MeV is 100 % the scored Q_beta excess; the 4.4776e-4 m_e shortfall is the pin split).
- Literature: the corpus-grep of 12454 covered `library/INDEX.md`, sections and ocr for tetrahedra/volume and found no paper on a nucleon mass subtraction. Not repeated; this probe adds no new external claim.

How a decay fold could enter the proton identity at all: it cannot by construction as the corpus has it. The identity is m_p = 2(m_mu F_Bor - 6 m_e) and contains only the Borromean core V0^3 (6 folds) and no lepton strand; the neutron is defined from it by m_n = m_p + Q_beta + m_e, so the lepton folds (steps 6 to 11) and the e^- enter after the proton, through Q_beta and the +m_e. So the 12 of the proton identity is 2 x 6 (core folds) or, reading it as the full word, 12 = 6 + 6 where the second 6 is not in the proton. Both are readings of one integer.

## 2. Preregistered predictions (written before the probe runs)

Counts n (all Lean-proved word lengths, none chosen): 1 (one fold), 6 (core V0^3, also the lepton word / decay step), 12 (betaFinalFold). Probe recomputes them from the word, and the component count 7 from the permutation.
Pieces X (derived q-tetrahedron quantities, fixed now): V_T(q) (regular hyperbolic tetrahedron of edge 2 ln q, closed form), delta (FCC edge deficit), theta_T(q) - arccos(1/3), theta_O(q) - arccos(-1/3), h^2, hbar_q^2, u = b hbar_q^2 with b = 0.8675840673 recomputed from the corpus form at the pin (hbar_q, h = q - 1/q). The value of the fold is n X in units of m_e (CAL-1 unit), no other coefficient.
Targets (all measured, none used to pick a piece):
- A: proton shift 12 -> 11.99955224 at the muon pin, 4.4776e-4 m_e.
- B: Q_beta excess, Q_pred - Q_CODATA = 0.16601062 MeV = 0.32487 m_e, at the proton pin. B_rel: the same as a fraction of Q_CODATA (0.2122), dimensionless.
- C: m_n - m_p = 1.29333251 MeV = 2.5310 m_e (CODATA 2022), at the proton pin.
Trials 3 counts x 7 pieces = 21 per target (A, B, B_rel, C). Hit: ratio n X / target within 10 %. Null: the same family scored against target x 1.37^j, j = -8..-1, 1..8; a target counts only if its hits clearly exceed the decoy mean. Qualifying also requires the count to be the corpus count (it is) and the piece to be derived (it is), so only the excess over the null decides.

Predictions:
1. The corpus count is exactly 12 = 6 + 6 and is q-independent, so no integer fold count can explain the pin-dependent 4.4776e-4 m_e (as in 12454 part 3). Expected: negative for A.
2. A needs n X = 4.5e-4; the smallest per-fold piece is V_T = 1.06e-3 and u = 8.5e-3, so 21 trials give 0 hits at 10 %, null level.
3. C = 2.53 m_e is above the largest n X (12 h^2 = 0.52): 0 hits, and orientation only.
4. B (0.325 m_e) and B_rel (0.212): at most one coincidence at the null level, probably with 6 h^2 (0.262, ratio 0.81, outside 10 %) as nearest; no hit is read as derived.
5. The signed fold count of the alternating word is 0 (epsilon_t = (-1)^t over 12 steps), so a signed sum of equal per-fold terms cancels exactly and cannot give a nonzero shift.
6. Structural: no lepton fold appears in the proton identity, so the decay-fold reading cannot explain the 12 there; at most it relates to m_e in m_n = m_p + Q + m_e.
Overall verdict expected: scope-(a) negative; the 12 stays a selected integer, the Q_beta excess stays with the neutron thread (qou-99qc). No Lean class warranted since there is no content-bearing hypothesis beyond the target; no Conditional row.

## 3. Results

Run: `python3 computations/probes/decay_tetrahedron_fold/decay_tetrahedron_fold_probe.py` (output `probe.out.txt`, mpmath 50 dps, closed forms only, `scripts/nonexact-compute-audit.py --check` green).

Word check, recomputed from V0^3 V3^2 V4: 12 folds = 6 (core) + 6 (lepton), 7 components, alternating, signed fold count sum eps = 0.
Targets: A 4.4776458e-4 m_e; B 0.32487468 m_e; B_rel 0.212199; C (m_n - m_p) 2.5309886 m_e.

| target | trials | within 2x | hits (10 %) | decoy null mean | nearest (not a result) |
|---|---|---|---|---|---|
| A | 21 | 0 | 0 | 0.13 | V_T x 1 fold, ratio 2.36 |
| B | 21 | 3 | 0 | 0.31 | 6 h^2, ratio 0.81 |
| B_rel | 21 | 3 | 0 | 0.56 | 12 delta, ratio 0.86 |
| C | 21 | 0 | 0 | 0.13 | 12 h^2, ratio 0.21 (max reach 0.52 vs 2.53) |

Verdict against the preregistration: predictions 1 to 6 all held. No hit, so nothing to compare with the null. The corpus fold count is exactly 12 = 6 + 6 and is a q-independent integer, so it cannot supply the pin-dependent 4.4776e-4 m_e; the per-fold q-tetrahedron pieces start at 1e-3 (V_T) or higher, 2.4 times too large even for one fold. The alternating word has signed count 0, so equal per-fold terms of alternating sign cancel. m_n - m_p and the Q_beta excess are not reached by any n X.

What the reading does give, as a counting statement only: the folding-word length 12 is 2 x the 6 core folds, matching 2 x |S3| and 2 F_Bor(1) already listed as readings; it is the same integer reached by another route, not a derivation. Under the corpus, the lepton folds (steps 6 to 11) are absent from the proton identity, so the 12 there cannot come from the decay. The decay folds belong to m_n = m_p + Q + m_e, and under reading R1 the decay adds no fold at all.

Scope-(a) negative for A, B, B_rel, C. No structural exclusion is claimed (no proved invariant). The 12 stays a selected integer, the Q_beta excess stays with `qou-99qc`. Open, not attempted: a derived q-dependent fold weight (a trace over the 6 lepton folds) would need a Lean class for `FoldSlotShift` first; none is added.
