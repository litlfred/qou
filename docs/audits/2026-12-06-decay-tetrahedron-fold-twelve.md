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

## 4. Strand count: what the corpus fixes (follow-up, owner question "How many strands? Why are we guessing?")

Preregistration of part 4; written and committed before the strand-candidate run. Scope (a). Nothing Derived.

### 4.1 Strand counts and fold or crossing counts, from the corpus (not chosen)

General procedure and computation rules: [`docs/coordination/strand-count-determination.md`](../coordination/strand-count-determination.md). Note: `NineStrandBetaAmplitude.lean` and `NineStrandConditionalDischarge.lean` below are under `QOU/Nuclear/`.

| object | strands | letters | source |
|---|---|---|---|
| nucleon core `V0^3 = (s0 s1^-1)^3`, shared by proton and neutron, `d -> u` a strand relabel | 3 | 6 folds | `QOU/BraidsAndKnots/BetaDecayFoldingWord.lean` lines 15-20 (doc), 160-162 (`nucleonCoreFold`, `nucleonCoreFold_eq`) |
| full nucleon block (`nuc11_interleaved` = `NUC9 + [0,0]`, 9 letters of `(s0 s1^-1)^3` plus quark pairs, plus gluon `s0 s0`) | 3 | 11 crossings, 2 of them same-sign adjacent, so not a folding word | `computations/probes/bring_route2/bring_route2_probe.py` lines 27-30; `tools/pyhecke/python/pyhecke/atom.py` `nucleon_gen_chains` (11-crossing multiset) and `atom_braid_word_3A(1,0)` returns 11 letters (measured) |
| lepton word `V0^2 V1 = s0 s1^-1 s0 s1^-1 s1 s2^-1` (cost-minimal gamma-gamma pair) | 6 (generators 0 to 2 act, strands 4 and 5 spare unknots) | 6 folds | `BetaDecayFoldingWord.lean` lines 20-22, 165-183 (`leptonFold`, `leptonFold_closure`); `NineStrandBetaAmplitude.lean` lines 11-13, "six-strand gamma-gamma lepton sector" |
| initial state `n (x) Omega6`, `Omega6 = 1_6` the split vacuum (`vacuumWord6 = []`) | 3 + 6 = 9 | 6 folds (core only), or 11 crossings with the full nucleon block | `NineStrandBetaAmplitude.lean` lines 9-13 (`n (x) Omega^(6) -> p (x) (e- u nubar u 0_1)`); `NineStrandConditionalDischarge.lean` lines 40-50 (`vacuum6_vs_hopf_closure_distinct`, `Omega_init = 1_6`) |
| final state `betaFinalFold = vertexChain [0,0,0,3,3,4]` | 9 (generators 0 to 5 act, strands 7 and 8 spare) | 12 folds (`betaFinalFold_length`), 7 components (`betaFinalFold_components`); with the 11-crossing block in place of the core, 11 + 6 = 17 crossings | `BetaDecayFoldingWord.lean` lines 189-203; `docs/coordination/folding-words.md` table row `betaFinalFold` |
| decay step alone | 6 (the lepton strands) | 6 folds under the split-vacuum reading (`decay_from_split_vacuum`, line 214); 0 folds under the corpus reading R1 | `BetaDecayFoldingWord.lean` lines 43-46 |
| nuclei for reference, not a decay: 2H, 4He | 6, 12 (3A) | 23, 47 crossings (`atom_braid_word_3A(1,1)`, `(2,2)`, measured here) | `computations/mass_at_3A_proper.py` line 501; `docs/audits/2026-11-27-ring-binding-and-decay.md` row "4He V2V3V4V8 12 strands" |

### 4.2 Where the corpus fixes the strand count of the proton-to-neutron decay system, and where not

Fixed: the decay system is NINE strands, both before and after (3 nucleon + 6 lepton). The corpus has no twelve-strand word for the decay. The only 12-strand objects in the corpus are the 4He word (A = 4, 3A = 12) and the 12 folds of `betaFinalFold`, which live on 9 strands. So the number 12 appears in the decay as a FOLD count (12 folds on 9 strands), and as a strand count only for 4He. The earlier 12-strand wording in this thread conflated the two.

Not fixed (underived): (i) the initial 9-strand state `n (x) 1_6` has a word only by the modelling postulate `Omega_init = 1_6`; (ii) steps 6 to 11 of the fold chain are conditional on the unproved class `FoldSlotShift` (C-FW1) because the lepton word leaves the single strip at fold 4; (iii) whether the decay adds 6 folds (split vacuum) or 0 (R1) is an open reading; (iv) no corpus object is the initial and final states on one strip (stacked 3 + 9 or 9 + 9 strands). So any "full combined word" of 12 or 18 strands is a construction of this probe, not a corpus word.

### 4.3 Preregistered candidates (fixed now, before running)

Distinct integer multipliers n drawn from 4.1, nothing else: strand counts 3, 6, 9, 12 (strands used as multipliers only as an orientation family, labelled numerology-risk); fold or crossing counts 6 (core, lepton word, split-vacuum decay step, initial state core-only), 11 (full nucleon block), 12 (betaFinalFold), 17 (final word with full nucleon block), 18 (stacked initial + final folds 6 + 12), 28 (stacked with full nucleon blocks, 11 + 17), 23 (2H), 47 (4He). The R1 decay-added count 0 gives X = 0 and is recorded, not trialled. Pieces X as in section 2 (7 pieces, fixed, same targets A, B, B_rel, C, same 10 % window, same 16 decoys). Candidates = 12 distinct n x 7 pieces = 84 trials per target.

Predictions: (1) no hit on A: smallest per-fold piece V_T is 2.4 times the target at n = 1 and n only grows. (2) With more integers than in section 2 the decoy mean rises (expected 0.3 to 1.5 hits per decoy target), so a single hit on B, B_rel or C will not exceed the null and is not read as a result. (3) C (2.53 m_e) is reached numerically only by large n (strands times h^2 etc.); any such hit is a count coincidence: the n must be the corpus count of the object that carries the decay (9 strands, 12 folds), and 12 h^2 = 0.524 misses by 5x. (4) A non-negative signed count cannot be built from the alternating word (signed sum 0); the 17- and 28-letter words are not alternating and their signed count is undefined because the gluon and quark-pair letters are averaged, so no signed trial is run. Expected verdict: scope-(a) negative for all candidates; the strand count of the decay is 9 and the 12 stays a fold count.

### 4.4 Results of the strand-candidate run

Run: `python3 computations/probes/decay_tetrahedron_fold/decay_tetrahedron_fold_strands_probe.py` (output `strands_probe.out.txt`; same closed forms and 50 dps as part 3; `scripts/nonexact-compute-audit.py --check` green). Correction to 4.3: the preregistered integer list has 10 distinct values (3, 6, 9, 11, 12, 17, 18, 23, 28, 47), not 12, so 70 trials per target. The list is unchanged; only the count in the sentence was wrong. Exact-form speedups from PR 11935 were not needed: the probe is closed form and runs in seconds.

| target | trials | within 2x | hits (10 %) | decoy null mean | hits listed |
|---|---|---|---|---|---|
| A (4.4776e-4 m_e) | 70 | 0 | 0 | 0.06 | nearest V_T x 3, ratio 7.09 |
| B (0.32487 m_e) | 70 | 19 | 1 | 2.13 | delta x 23 (2H crossings), ratio 1.078 |
| B_rel (0.2122) | 70 | 24 | 2 | 2.56 | hbar^2 x 23 (2H), 1.064; u x 23 (2H), 0.923 |
| C (2.5310 m_e) | 70 | 1 | 0 | 0.94 | nearest h^2 x 47 (4He crossings), ratio 0.812 |

Per candidate that is a decay system: 9 strands, 12 folds (betaFinalFold): no hit on any target (as in part 3). 9 strands with the full nucleon block, 17 crossings: no hit. Stacked initial plus final, 18 folds and 28 crossings: no hit. 6-strand lepton word, 6 folds: no hit. The 3, 6, 9, 12 strand counts as multipliers: no hit. The only three hits are all on n = 23, the crossing count of the deuteron word (2H, 6 strands), which is a nuclear binding word and not a decay object; the number of hits (1 of 70 on B, 2 of 70 on B_rel) is below the decoy mean (2.13, 2.56), so they are null-level coincidences and are not read as results. The largest decay-system product is 28 h^2 = 1.22 on C, 2.1 times too small; the nuclear reference 47 h^2 = 2.054 (4He) is 0.81 of C and outside 10 %.

Verdict against 4.3: predictions 1 to 4 held. Scope-(a) negative for every strand-count candidate, A, B, B_rel and C. No structural exclusion is claimed. Answer to "how many strands": the corpus fixes 9 for the decay system before and after (3 + 6); 12 is the fold count of the 9-strand final word, and the strand count only of 4He. Underived: the initial state word (`Omega_init = 1_6` is a postulate), the fold chain steps 6 to 11 (C-FW1 `FoldSlotShift`), 6 versus 0 decay folds (split vacuum versus R1), and any single-strip word for initial plus final.

## 5. Quantum versus classical fold weights (owner question: "Should we be using quantum dimensions when we're doing our foldings rather than classical?")

Preregistration of part 5; committed before the run. Scope (a). Nothing Derived. Literature: nothing new claimed; the corpus-grep of parts 1 and 4 stands.

### 5.1 What the corpus does now (read 2026-12-06)

- The fold count is a classical integer: one per letter (`betaFinalFold_length` = 12, `BetaDecayFoldingWord.lean`), and the probes of parts 3 and 4 multiply a q-tetrahedron piece by that integer. In the corpus mass identity `m_p = 2(m_mu F_Bor - 6 m_e)` (`computations/canonical_mass.py` 15-23, `docs/canonical-mass-formula-guardrail.md` 20-27) the `6` is the classical `|S_3|` and the `2` is the classical `dim V_(2,1)`, both q-independent integers. The quantum weight enters only inside `F_Bor = |tr_M(beta_Bor)| [3]_q! / q^3` (`computations/m_p_substrate_identity_50dps.py` 205-207), i.e. a Markov trace of the 6-letter core and a quantum factorial `[3]_q!`, not a per-fold weight.
- The quantum objects the corpus already has for a single letter: the Temperley-Lieb loop value `delta = q + 1/q = [2]_q` (`QOU/MassTheory/BondCubicTL.lean` line 12, `BondCubicTL6.lean` line 13), and the convention-D quantum trace of one generator `z_D = q^3/(q^2+1)` (`QOU/MassTheory/TensorPictureGenerator.lean` 29, 105-106, `qtrace_rHecke_div`). No corpus statement weights a fold of the tetrahedron chain by either; `QTetFoldRibbon.lean` and `BetaDecayFoldingWord.lean` count folds only.

### 5.2 Preregistered variants (fixed now)

Per-fold weights from 5.1 only: `[2]_q` (= TL loop `delta`) and `z_D`. Multiplier M(q) variants: `[2]^12`, `[2]^6` (core only), `z_D^12`, `z_D^6`, `12 [2]` (sum of 12 weighted folds), `12 z_D`, `[12]_q`, `[12]_q + [1]_q`, `[6]_q` (one half), `2 [6]_q` (core plus lepton split), `[12]_q!`, `[6]_q!`; q-integer `[n]_q = (q^n - q^-n)/(q - q^-1)`. Each is run in two modes: (i) M times each of the 7 pieces X of section 2 (7 trials), and (ii) the q-dependent excess alone, M(q) - M(1) with M(1) the classical value, and M(q)/M(1) - 1 (2 trials). 12 variants x 9 = 108 trials per target, plus the classical baseline row (n = 12 times 7 pieces). Targets A, B, B_rel, C as before, 10 % window, the same 16 decoys, each target at BOTH pins (muon pin for A is the one the target is defined at; the others also run at the other pin and are reported).

Predictions: (1) the weights `[2]^k`, `z_D^k`, `[n]_q!` are of order 1 to 1e2 at q = 1.11 and so are far too large for A (4.5e-4) and B (0.325) in mode (i), since M X with X >= 1e-3 and M >= 6 or so gives >= 6e-3; (2) mode (ii) M(q) - M(1) is q-dependent and has the right character for A, but its size is set by powers of lambda = ln q = 0.104: [12]_q - 12 is of order 12 (n^2 - 1) lambda^2 / 6 ~ 0.3, not 4.5e-4; z_D^12 - 1 is order 1; so no hit on A; (3) a hit on B, B_rel or C in a 108-trial family is at the decoy-null level and is not read as a result; (4) the quantum weights make the shortfall q-dependent, which the classical 12 cannot, but there is no derivation that selects which weight enters, so this is orientation only. Expected verdict: scope-(a) negative for all variants.

### 5.3 Results

Run: `python3 computations/probes/decay_tetrahedron_fold/quantum_weights_probe.py` (output `quantum_weights_probe.out.txt`; mpmath 50 dps, closed forms, `scripts/nonexact-compute-audit.py --check` green). Correction to 5.2: the family is 115 trials per target (classical row 7 plus 12 variants x 9), not 108. All variants at both pins; the muon-pin and proton-pin tables differ only in the 9th digit of M and give identical hit lists.

M(q) at the proton pin (M(1) in brackets): `[2]^12` 4371.97 (4096); `[2]^6` 66.12 (64); `z_D^12` 2.798e-3 (2.44e-4); `z_D^6` 0.052898 (0.015625); `12[2]` 24.131 (24); `12 z_D` 7.3523 (6); `[12]_q` 15.3627 (12); `[12]_q+[1]_q` 16.3627 (13); `[6]_q` 6.3881 (6); `2[6]_q` 12.7762 (12); `[12]_q!` 1.4688e9 (1); `[6]_q!` 838.84 (1). Classical 12 is 12 at every q.

| target | trials | hits (10 %) | decoy null mean | hits |
|---|---|---|---|---|
| A (4.4776e-4 m_e) | 115 | 1 | 0.31 | `z_D^6 x u`, ratio 1.006 |
| B (0.32487 m_e) | 115 | 2 | 2.56 | `[2]^6 x dtheta_O` 1.032; `12 z_D x h^2` 0.989 |
| B_rel (0.2122) | 115 | 3 | 2.63 | `12[2] x u` 0.969; `12 z_D` excess ratio M/M(1)-1, 1.062; `2[6]_q x delta` 0.917 |
| C (2.5310 m_e) | 115 | 1 | 1.63 | `z_D^6` excess ratio M/M(1)-1, 0.943 |

B, B_rel, C: hit counts are at or below the decoy mean, so no result. A: one hit against a null mean of 0.31 (Poisson chance of at least one about 0.27), so also not a result, with three reasons not to read it: it is one of 115 trials chosen after the fact among 13 weights x 7 pieces; the weight `z_D^6` does not reduce to the classical count at q = 1 (M(1) = 1/64 x 1, so it is an unnormalised trace, not a weighted fold count) and is not the same family as the other variants; and it would need `u` (a piece introduced for the Q_beta ladder) to be the fold piece, which nothing selects. Prediction 1 held (nothing at A in the `M X` mode from the weights `>= 6` ). Prediction 2 held for the `[n]_q` and `[2]` weights: the q-dependent excess is 0.13 (`12[2]`), 0.39 (`[6]_q`), 0.78 (`2[6]_q`), 3.36 (`[12]_q`), against A = 4.5e-4: 3 to 4 orders too large. Prediction 3 held. No variant is Derived.

### 5.4 Answer: should the foldings use quantum dimensions rather than classical?

- What the corpus does now: it counts folds classically (12 = 6 + 6, `betaFinalFold_length`), and in the mass identity the `6 = |S_3|` and `2 = dim V_(2,1)` are classical integers too. The quantum weight appears once, inside `F_Bor = |tr_M(beta_Bor)| [3]_q! / q^3` (a trace of the 6-letter core and one q-factorial), not per fold. The quantum per-letter objects exist (`[2]_q` loop value `delta`, `z_D = q^3/(q^2+1)` quantum trace of a generator) but no corpus statement weights a fold by them.
- What changes with quantum weights: the multiplier becomes q-dependent, which the classical 12 cannot be. The q-dependent excess over the classical count is `12[2]-24 = 0.131`, `2[6]_q - 12 = 0.776`, `[12]_q - 12 = 3.36`: all fixed by lambda = ln q = 0.104 to first order (about `(n^2-1) lambda^2 / 6` times n), so it is of order 0.1 to 3, not 4.5e-4. The pin-dependent shortfall A is the difference of two pins (1.1e-8 apart in q); a weight that is q-dependent at the 0.1 level changes with the pin by about 1e-8 times its slope, i.e. the pin dependence of the weight is not the issue, the size of the weight's q-deviation from classical is.
- Does it help: no, in this orientation test. Nothing is reached beyond the decoy null (one hit on A, 0.31 expected, not read), and the quantum variants have no derivation selecting the weight. The useful point in favour of a quantum treatment is structural: if the fold counts ever enter an observable that the Markov trace sees, the corpus form is `tr_M` and `[n]_q!` (as in `F_Bor`), not a bare integer, so a derived fold weight would be a trace over the folds (the open `FoldSlotShift` item), not a choice among `[2]^k`, `z_D^k`, `[n]_q`. The classical integer 12 stays q-independent and still cannot explain a pin-dependent shortfall; the quantum variants give the right kind of dependence at the wrong size, and none is selected by the corpus.
- Verdict: scope-(a) negative for all 12 variants and the classical baseline on A, B, B_rel, C. No structural exclusion is claimed. Recommendation (judgement, not finding): do not adopt a quantum fold weight for the 12; if the owner wants this pursued, the derived route is the trace over the 6 lepton folds, which needs a Lean class for `FoldSlotShift` first.
