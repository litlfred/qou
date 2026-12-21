# SM-36 operator audit against open gaps, compute and Lean

**Date:** 2026-12-12. Scope (a). Nothing wired, nothing Derived, no scorecard change, no Lean added. No measured value enters any identity. Raw inventories (per-row, with file:line): `docs/audits/2026-12-12-sm36-inventories/lean-inventory.md` and `compute-inventory.md`, read at qou HEAD 6e215011a. No Lean build and no probe other than the one named below was run.
Literature: nothing external was consulted; this is an inventory of the corpus (corpus-grep path 1, 2, 3 and the thread notes), so read it as a map and not as a literature claim.

## 1. What the 36 are

Enumeration: `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (`QouOperatorClass` :124, `operatorMultiIndex` :1026, injective :1121). Ten operator families:

| Family (multi-index) | Rows | Physical reading |
|---|---|---|
| YM | 1-4 | gauge kinetic terms and theta |
| psi[p,r] | 5-10 | chiral fermion kinetic |
| J[k;p,r] | 11-20 | gauge currents |
| H[(3);d] | 21-23 | Higgs kinetic, mass, quartic |
| Y[pR,rR] | 24-27 | Yukawas and the nu_R seesaw pair |
| H[(2,1);0/mix] | 28-29 | second doublet, equipartition portal |
| K[2;..] | 30-31 | arity-2 Kron-Schur (Weinberg d=5, Pati-Salam d=6) |
| K[3;A3] | 32 | Moebius/Milnor 3-body cumulant, Miyazawa |
| D[2,+;A3] | 33 | simplicial Regge deficit, cell entropy |
| D[1,+;h_q] | 34 | Euler derivation q d/dq, quantum-pressure gradient |
| D[1,-;hbar_q] | 35 | Reeb KMS dissipation |
| Z[ker G_SM] | 36 | neutral kernel, non-Markov centre |

## 2. Headline findings (what the table actually is)

1. **The table is a labelling, not an operator algebra.** In Lean, rows 1-27 are constructors plus counting (27/25/8 filters, a decidable singlet classification, anomaly sums by `decide`). Rows 28-35 carry a few cleared ring identities. No row is an operator definition acting on anything, with one exception below. Code `sorry` and `axiom` count under the paper tree is 0 (comment-stripped, with a positive control); open content lives in 25 `@conjecture` files and zero-instance `class ... : Prop` carriers.
2. **The one real operator is `euler` (q d/dq on R[T;T^-1])**, `TransferChannelAndQuantumPressureCalculus.lean:181`, with Leibniz and the quantum-pressure identities. The Completeness file does not import it, so row 34's theorem restates `q*1 - qInv*(-1) = q+qInv` as a bare ring identity.
3. **Kron/Schur and vertex-operator infrastructure is real and disconnected.** `MathlibExt/Electrical/Kron*.lean`, `MarkovKron*.lean`, `VertexOperator*.lean` are used by the mass-tower Kenyon-chain files and the vertex-operator audit (2026-12-10), but no SM row imports them. Rust `aether.rs` does only the abelian Kron shadow; non-commuting block Schur is pending (PR 13145 per its header).
4. **Compute: one witness reads rows 28-36 as a catalogue** (`standard_model/sm-completeness-and-obstructions.witness.json`, current, 16/16 assertions, fitted parameters 0), and exactly one scorecard row (ACCURACY.md line 959, Conditional) reads it. The Sweedler scales M_H2, M_R, M_4C are re-derived independently in four other probes with no cross-import (consistency by construction, not enforced).
5. **The production binding arm uses none of rows 30-35** (Lipkin-Nogami with Pauli blocking, 0.556 % median on 2548 nuclides). Row 34 in binding is a recorded negative (mass-chart binding 368x short for 2H, 1358x for 4He). Row 29 is the only beyond-SM row that reaches a scorecard number (m_mu Type-B counterterm, Conditional).
6. **No compute of their own:** rows 5-20 (counts only), 33 (two closed-form numbers, no consumer), 35 (four constants, none quoted), 36 (counts, ker and centre never evaluated).
7. Flags: (a) the Lean cleared beta slopes (40, 220, 330; 126, -90, -210) are SM-literature constants embedded as ring literals in defs (C:363-366); not measured inputs of this repo, but external data inside a definition. (b) The W36 witness records compute/output dps 70/60 in `precisionMetadata` and 95/85 in `parameters`; ACCURACY provenance hash 3189d4c85e9b differs from the witness `scriptHash` b5f22c052faf. Both unresolved, not verified here.

## 3. Per-row table (Lean and compute)

| Rows | Lean: operator def? | Lean: used by | Compute that exercises it | Reaches scorecard |
|---|---|---|---|---|
| 1-4 YM | label | enumeration theorems | alpha_s, sin2 theta_W, theta-bar probes | ACCURACY 3.3a (Cond.) |
| 5-20 psi, J | label, integer tables | enumeration, anomaly `decide` | counts only | no |
| 21-23 H(3) | label | enumeration | Higgs quartic Plancherel RG probe | 3.1a (Cond.) |
| 24-27 Y | label | enumeration | heavy-quark RG, CKM, seesaw-PMNS probes | 3.1a, 3.4a (Cond./Sel.) |
| 28 | label + cleared slope arithmetic | C:375 | W36; coupled 3-stage RG probe | line 959 |
| 29 | label + residual linear form | C:395 | W36; `muon_type_b_discharge_verify` | m_mu_type_b (Cond., -1.025 ppb) |
| 30-31 | label + `(u^7)^2=u^14`, `-1+0+0+1=0` by decide; Sweedler mean only a sqrt-uniqueness lemma (T:164) | C:421, C:433 | W36 symbolic Kron checks; 4 RG probes | line 959 |
| 32 | `mobiusThreeBodyCumulant` is an 8-variable formula (C:441), not a subset-function cumulant | C:459 | many binding probes (Brunnian, Milnor, Moebius); Miyazawa mu_p/mu_n -1.93 %/-2.26 % | mu rows; binding diagnostics |
| 33 | cleared numerators (q-1)^2, (2q-1)^2 | C:484, C:585 | W36 only (S_cell 0.008844, d_H 1.0883) | line 959 |
| 34 | **`euler` exists (T:181), not wired to C** | T only | ring_binding, energy_scale_bridge, gg_binding_mass_chart (negative) | none (JWST kappa independent) |
| 35 | none (related defs `kmsDensity`, `kmsEnergy` unconnected) | C:511, C:628 | W36 constants; weak-KMS passivity probe | none |
| 36 | label + zero-instance carrier whose only field is a Nat equation (C:718) | C:749, C:832 | counts only | line 959 (no error) |

## 4. Gap list (G1-G16)

Source: ACCURACY.md 5.1 (P1-P8), the project-memory blocker list, thread notes. Counts: ACCURACY section 3 has 179 status rows (Conditional 143, Derived 13, Selected 13, Unclassified 7, Calibration 3).

G1 n-p strong unit x2 · G2 G5 isospin state / exchange sign · G3 Coulomb shape A>=5 · G4 y3 for the Q_beta epsilon · G5 pairing · G6 shell closures N=50, 82, 126 · G7 strange breaking m_s/m-hat, kaon mu_s/mu_d · G8 g_A, V_ud, tau_n · G9 E0 scale (choice U-1) · G10 deuteron on the ruled trace (-99.7 %) · G11 hydrogen, Lamb shift · G12 diatomic · G13 edge-share exponent and one-cell jump · G14 symmetry energy (half missing) · G15 muon-proton residual (m_mu +9.70 sigma, pin on hold) · G16 extensive strong deficit (bean qou-brng, P1).

## 5. Matrix: operator family x gap

Codes: **N(pr)** tried, negative, per project thread notes (PR numbers from those notes; I did not re-open each PR). **P** plausible and untried by my corpus check. **w** weak (no mechanism I can state). **.** no relation seen. A "P" is a lead, not a result.

| Family | G1 | G2 | G3 | G4 | G5 | G6 | G7 | G8 | G9 | G10 | G11 | G12 | G13 | G14 | G15 | G16 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| YM, psi, J (1-20) | . | . | . | . | . | . | . | . | . | . | . | . | . | . | . | . |
| H(3) (21-23) | . | . | . | . | . | . | w | w | . | . | . | . | . | . | . | . |
| Y (24-27) | . | . | . | . | . | . | P | . | . | . | . | . | . | . | N(12550 doublet rank) | . |
| H(2,1) (28-29) | w | w | . | . | . | . | w | . | . | . | . | . | . | . | N(counterterm, Cond.) | . |
| K[2] Kron-Schur (30-31) | P | . | w | **P** | P | . | . | w | . | . | P(loop = Schur complement) | N(circuit notes) | N(Y-Delta, 11113, yd notes) | . | . | w |
| K[3] cumulant (32) | w | w | . | . | w | . | . | N(shared-G ledger 11875) | . | . | . | . | . | N(b3<0, Ursell) | . | N(b3 sign, qou-brng) |
| D[2,+] Regge (33) | . | . | w | . | . | . | . | . | . | w | . | . | N(11087, 11133 cell deficit) | . | . | w |
| **D[1,+] Euler (34)** | w | . | N(11303 stability) | . | . | . | . | . | N(heat 11039) | N(binding negative) | . | . | **N(this audit, elasticity)** | . | . | N(binding negative) |
| D[1,-] Reeb KMS (35) | . | . | . | w | . | . | . | N(12546, 12419, KMS passivity) | . | . | . | . | N(12539, 12494) | . | . | . |
| Z[ker G_SM] (36) | . | w | . | . | w | . | . | . | . | w | . | . | . | . | . | . |

Reading the matrix: rows 1-27 are inert against every gap, as expected for labels of the flat SM. The live structure is in K[2], D[1,+], D[1,-], and in Lean-wiring gaps. Most cells in D and K[3] are already tried and negative; the untried cells that carry a stateable mechanism are the K[2] column (G1, G4, G5, G11).

## 6. Untried cells ranked

Scoring: plausibility (a mechanism I can state in one line) over cost; free choices counted; selection hazard marked.

| Rank | Cell | Mechanism | Cost | Free choices | Selection hazard | Notes |
|---|---|---|---|---|---|---|
| 1 | K[2] x G4 (y3 for Q_beta epsilon) | Join conjecture `conj:vertex-operator-tower-graph` (bean qou-vtg1): E_n(e_mu alpha^-1) is the Kron reduction of the Bratteli star with conductances y_lambda/y_mu. A positive Markov trace needs y3; the Schur complement of the star at the third level would fix the weight ratio instead of leaving y3 free. | Medium; needs PR 13145 (block Schur) and the Lean star file | 0 if the star is the ruled one; 1 if pivot order is chosen | Low, since the target (positive weights) is a constraint, not a measured value | Prior notes: positive Markov traces give tau(J)=1 or <= y_D, symmetric point gives epsilon = 0; none used the Kron star. |
| 2 | K[2] x G11 (Lamb shift) | Loop as Schur complement of the interaction tower: the self-energy is the eliminated port. | Medium; belongs to the Lamb thread | per its thread | n/a | Already the owner's stated direction; listed for completeness. |
| 3 | K[2] x G5 (pairing) | Schur complement of the pair-bond port onto the shared (A-4) core gives a pair conductance with a quantum-dimension ratio. Pairing scale already carries a Reading dim_q(27)=29.43, shape unexplained. | Medium | 1 (which ports are eliminated) | Medium: scale was identified by a near-match | Check against the existing dim_q(27) Reading before trusting any new number. |
| 4 | K[2] x G1 (n-p strong unit x2) | Eliminating the exchange strand from the n-p 2-port may produce a factor 2 as a series/parallel Schur ratio. | Low-medium | 1 | Medium: target is known (x2) | A factor of 2 is cheap to hit by accident; require an exact symbolic derivation before any number. |
| 5 | Lean wiring, rows 34-35 | Connect the completeness file to `euler` (identities already proved in T). **Done in section 8.** | Low | 0 | none | Does not close any physics gap. |
| 6 | Z[ker G_SM] x G10/G5 | Neutral, zero-net-writhe knot sector as extra states in the deuteron or pairing sector. | High; Z is undefined in Lean | unknown | High | Define first; no test possible now. |
| 7 | D[2,+] x G16 | Regge-deficit weight as the extensive strong-term coefficient. | Medium | at least 1 | **High**: P1 needs a x1.29 factor and S_cell, d_H, (2q-1) give many numbers near 1.29 only by choice | Not run. Would need a preregistration with a fixed family of candidates and a null count; I recommend not doing it unless the mechanism is stated first. |

## 7. Test run now: Euler elasticity on named exponents (cell D[1,+] x G13/G8)

Preregistration (committed with this audit, written before the run): `computations/probes/sm36_operator_audit/PREREGISTRATION.md`; probe `elasticity_probe.py`; output `probe.out.txt`. mpmath at 50 dps, proton-pinned q0, no float arithmetic.

Question: is a named exponent (edge-share x(q0)=1.414877, the one-sided vertex exponent 2) the elasticity q f'/f of one of 12 natural base functions at q0?

Result: **negative, scope (a).** 12 candidates, 2 targets, null expectation about 0.04 hits. One hit, and it is a tautology: f=(1+o)/(1-o) equals q^2, so its elasticity is exactly 2 for every q, which says only that q^2 has exponent 2. The edge-share exponent is not an elasticity of any candidate. One side observation, not a result: the elasticity of z_D=q^3/(q^2+1) is (q^2+3)/(q^2+1), equal to 2 at q=1 and 1.896 at q0, so "exponent 2" is the classical-limit elasticity of z_D and fails by 5.2 % at q0. That is no derivation of the exponent; it shows only that an elasticity reading of 2 would be a q=1 statement.

Counts: free choices 0 beyond the fixed candidate list (12) and tolerance (1e-3, fixed before the run). Selection hazard: the candidate list is mine. Empirical input: none.

## 8. Lean added: Rows 34-35 bridged to the Euler operator

Correction to section 6 rank 5 and the earlier draft of this section: the identities `euler R (hL R) = dL R` and `euler R (-qPressureBulkL R) = hL R` were already proved (`TransferChannelAndQuantumPressureCalculus.lean`, `euler_quantum_pressure_identities`). What was missing was only the import from the completeness file, so Row 34a read as a bare ring identity.

New file `QOU/StandardModel/SmRowsEulerBridge.lean` (imported in `QOU.lean`), ring-first `[CommRing R]`, no sorry, no axiom beyond the usual `propext`, `Classical.choice`, `Quot.sound`:
- `euler_hL_monomials`: `euler h_q = 1 • T 1 - (-1) • T (-1)`, the coefficient rule behind Row 34a's `q*1 - qInv*(-1)`.
- `row34_is_euler`: the operator statement, `euler (-Q_bulk) = h_q`, and the completeness file's Row 34a ring identity, in one theorem.
- `row35_hbar_under_euler`: `euler hbar_q = T (-1)`.

Verified lean-direct, `lean -DautoImplicit=false -s 65536`, exit 0, on a restored cache with the 3-module cone rebuilt (`-B`). This certifies the file and its import cone only, not the library; `check-sidecars.sh` and the base-ring gate were not run. It is wiring: it adds no physics, and Row 35's KMS/Reeb dynamics is still undefined.


## 11. Lean operator definitions added (second tranche)

All over generic `[CommRing R]`, `autoImplicit false`, lean-direct exit 0 with forced rebuild, no sorry/axiom/native_decide, axioms only propext/Classical.choice/Quot.sound. Files in `QOU/StandardModel/`:

| Rows | File | Real definition | Not tied (honest) |
|---|---|---|---|
| 30-31 | SmRowsKronSchur | `kronSchur2`, `sweedlerStep`; tied to T's `kronElim` (0,0) entry; recovers `MR*mNu=mD^2` | `kron_elim_kirchhoff` unused (needs zero row sums); no physical identification |
| 32 | SmRowsMobiusCumulant | `mobiusCumulant` over `Finset.powerset`; equals `mobiusThreeBodyCumulant` at card 3; vanishes on pairwise-additive E | Mobius inversion skipped; vanishing only for card 3; row32 theorem not rewritten |
| 28-29 | SmRowsHookIdempotent | (2,1) rep of H_3(q) as 2x2 matrices (division-free basis), Hecke and braid relations, trivial/sign blocks vanish, `E*E=(q+qInv)E`, TL relation | no abstract H_3(q); cleared idempotent is `c*1` on the rep; field content of rows 28-29 not covered |
| 33 | SmRowsReggeDeficit | `reggeDeficit`, `reggeQuad`, linearity, disjoint-union additivity | bridge to `clearedCellEntropyNum` is a one-hinge polynomial identity only; no actual A3 hinge data; Hausdorff part untied |
| 35-36 | SmRowsReebKmsAndKernel | `kmsTwist u` algebra endomorphism of R[T;T^-1], composition law, first-order tie to `euler`; `centreKernel` (NonUnitalSubring) | not linked to `row35_reeb_kms_*` numerics |
| 34-35 | SmRowsEulerBridge | (first tranche) row 34 = `euler`, row 35 hbar under `euler` | |

Still labels only: rows 1-27 families, row 29 field content, Z[ker G_SM] for the actual SM gauge group.

## 12. Rank-1 lead (K[2] x y3, Kron star) closes negative on existing theorems

Scope (a). The star formula (`VertexOperatorTowerStar.star_formula`) has conductances `w lambda` with `w lambda * y_mu = y_lambda` (`edge_weight_mul_markov`), so every conductance is a Markov weight, not a free parameter. Under convention D the weight of every shape with three rows is zero (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), so the leaf `(1^3)` has conductance 0 and drops out of the Kron reduction. The Schur complement of the star therefore cannot fix y3; it reproduces route 2 of `2026-12-03-y3-four-routes.md` (`y3 = y111 = 0`, Q_beta = 0 on the isospin-1/2 block). No new compute was needed; no row changes. The only way the star would move y3 is a pivot or conductance not equal to a Markov weight, which is a new input and would need a ruling. Cell K[2] x G4 is now marked tried, negative.

## 13. Disposition of ranks 2-7 (owner: "go all")

Scope (a) throughout; no number was produced, and that is deliberate.

| Rank | Cell | Disposition | Why |
|---|---|---|---|
| 2 | K[2] x Lamb | Routed, owned by the Lamb thread (see section 9); `kronSchur2` and `kronElim` tie in `SmRowsKronSchur` is the Lean tool it can import. | Same Schur complement as that thread's loop. |
| 3 | K[2] x pairing | Not run. Needs the pair-bond network written down first (which ports, which core). Compare against the existing Reading dim_q(27)=29.43 and the 2026-12-12 combined test (PR 13717, negative) before any new number. | No network is defined in the corpus; choosing one after seeing 29.4 is selection against the target. |
| 4 | K[2] x n-p unit x2 | Not run. A series/parallel Schur ratio of two equal conductances gives 2 or 1/2 for any network; hitting x2 is no evidence. Needs an n-p network fixed by the ruled braid word, then an exact symbolic reduction. | Target known, so any hit is a postdiction. |
| 6 | Z[ker G_SM] | Now defined for any ring hom (`centreKernel`, SmRowsReebKmsAndKernel); for commutative A it equals ker. For the SM it needs the gauge-group algebra, not available. No test. | Definition exists; the SM instance does not. |
| 7 | D[2,+] x strong deficit | Not run (recommendation stands). | Highest selection hazard; mechanism not stated. |

What would unblock 3 and 4: the owner or the owning threads naming the port network (nodes, conductances) before the computation, so a preregistration can fix it.

## 14. Ranks 3-4 on the ruled braid-word network (owner chose option A, 2026-12-12)

Scope (a), derivation level; no free parameter, no measured value in the argument. Network: the ruled word (`atom_braid_word_3A`; 14C record `QOU/Nuclear/RuledAtomWord14C.lean`) is a chain: A nodes, A-1 bond interfaces in a line, equal bond conductance g (Markov weight at convention D).

- **Pairing (rank 3).** Eliminating the interior nodes of a series chain of A-1 equal conductances gives end-to-end conductance g/(A-1) (exact Schur/series reduction, `kronSchur2` pattern). So the network fixes a shape ~ 1/(A-1), never the level: g stays the bond conductance. The needed shape is G ~ 1/A (flat G*A over three wide bands, level dim_q(27)*eps Reading, PR 13717 negative). The ratio A/(A-1) at A = 17, 56, 57, 150, 151, 300 is 1.0625, 1.0182, 1.0175, 1.0067, 1.0066, 1.0033: a few percent across the bands, so it does not separate from flat. The unexplained part (c(A) 18 -> 34 -> 22 in finer bins, +25 % bump at A 100-150) is far larger and is not reached by a pure series reduction. Result: shape consistent with 1/A, level not derived, bump not explained. Non-discriminating.
- **n-p x2 (rank 4).** p and n are the same braid word (14C = 14N as words, `ruled-14c-word` no-go), so the ruled network has no node or conductance that distinguishes them. A factor 2 between n-p and like pairs cannot arise from this network; it needs a flavour label (isospin) as extra input, which is a new input (G5). Result: negative on the ruled network, scope (a).

Nothing wired; no row changes.

### 14a. Correction of scope (owner question: "are you using all strands?")

No. Section 14 collapsed each nucleon to one node (A nodes, A-1 bonds). The ruled word has 3 strands per nucleon (3A strands; for 14C, 42), a Borromean-type block V(3k)^3 inside each nucleon and V(3k+2)^3 between nucleons. So section 14 tested a coarse-grained chain, not the ruled network. Its two negatives are therefore weaker than stated: (i) pairing: a 3A-node network adds nucleon-internal conductances; a pure series reduction would give 1/(2A r_in + (A-1) r_b) with the ratio r_in/r_b taken from the letters, still a 1/A shape, but the internal block is a cycle (three mutually linked strands), not a path, so the series form is itself not justified; (ii) n-p: p and n are the same braid word at the strand level too (14C = 14N, `ruled-14c-word`), so the no-go on distinguishing them does not depend on the coarse-graining. The pairing result must be redone on the full 3A-strand network (cycle blocks plus bond letters) before it counts. Not yet done.

## 15. Pairing on the corpus electrical network (owner: "conductance -- check electrical network")

Section 14 and 14a used networks I made up (one node per nucleon; then a crossing-count network, withdrawn unrun, see its PREREGISTRATION). The corpus already has the nuclear electrical network: unit-conductance complexes (K_n, FCC ball clusters), bond-weighted conductances, tested for the repulsive strength (2026-12-05-repulsive-strength-network-conductance.md, PR 12091) and the edge-share exponent (2026-12-05-edge-share-from-network-impedance.md, PR 12267/12271), all negative or chance level. Read from that audit (not re-run): the FCC cluster pair conductance rises 1.0, 1.5, 2.0, 2.14, 2.65, ... 3.62 at A = 13, towards 6 in the infinite lattice. The pairing demand is G ~ 1/A (G*A flat over three bands). A conductance that rises and saturates is the opposite trend; it gives G*A growing like A, not flat. It matches 1/A only if one divides the pair conductance by A, and that per-nucleon normalisation has no stated derivation, so it would be a new input. Result: on the corpus network the pairing shape is not obtained; scope (a), read from existing results, nothing re-run, nothing wired. Sections 14/14a are superseded by this section for the pairing cell. n-p x2 (rank 4): unchanged, p and n are the same word and the same node type in these networks.

### 15a. Run: finite-size FCC pair conductance and the normalisation (preregistered first, `computations/probes/sm36_pair_conductance_normalisation/`)

Scope (a), mpmath 20 dps, corpus `cond_pair` pattern (innermost site and first neighbour). c(A): A=2 1.0, 13 3.6207, 17 4.3592, 56 5.6318, 57 5.6495, 150 5.8895, 151 5.8904, 300 5.9502 (limit 6). P1 (monotone) held. R1 (divide by A, G*A = c(A)): max/min over A = 17, 56, 57, 150, 151, 300 is 1.365, so it fails the preregistered 1.10 flatness (P2 held): c has not saturated at A = 17 (4.36, 73 % of 6). R2 (divide by ln A): G*A = c A/ln A, max/min 11.97, fails (P3 held). R3 (6/A) is flat by construction and tests nothing. So finite-size conductance gives G*A rising 4.4 -> 5.95 across the pairing bands (+36 %), which is not the flat shape the pairing finding reports, and no log form helps. Precedent for plain 1/A exists independently of the network: a short-range (contact) pairing matrix element over a pair state spread uniformly through the nuclear volume V ~ A gives G ~ g_local / A (standard constant-pairing estimate G ~ 20-30/A MeV, Bohr-Mottelson; Ring-Schuck; recalled, not re-read here). That is a normalisation of the pair WAVEFUNCTION, not of the conductance; using it multiplies the network conductance by 1/A as an extra input. A logarithm would be natural only in 2D lattice resistance (R ~ ln r); the FCC lattice is 3D, resistance saturates, and ln A ~ 3 ln r grows, wrong trend. The level (4.95 = 29.7/6 is the ratio of the pairing level to the infinite-lattice conductance) is not derived; it is a ratio near 5 and I flag it as numerology risk, not a result.

### 15b. Scope: nucleon-level, not 3A strands, not the q-tower (owner question)

All of section 15 and 15a use the corpus nuclear network as it exists: one node per NUCLEON (K_n and FCC ball sites), unit conductance per bond, a plain graph with no q-dependence. The only strand-level object in those audits is K_6 = the six strands of the two-nucleon braid (A = 2). The full q-tower is NOT used: the tower graph in the corpus is the Bratteli graph with Kron-reduction star conductances y_lambda/y_mu (`conj:vertex-operator-tower-graph`, `VertexOperatorTowerStar.lean`), and no pairing quantity is defined on it. So the pairing check is nucleon-level only; redoing it on 3A strands and the full tower needs a definition of the pair conductance on that graph, put to the owner on a card.

### 15c. Bratteli-tower run (owner card option A), and what it is NOT

Preregistered first (`computations/probes/sm36_tower_pair_conductance/`). Network: two-row shapes at every level n = 1..3A (three-row shapes have weight 0 at D), edge conductance y_lambda/y_mu, root as source, level 3A shorted, exact layer Schur elimination, mpmath 30 dps. P0 held (child weights sum to the parent weight, error 1e-31). Result: Q(A) = 0.3513 (A=2), 0.2339 (4), 0.1717 (8), 0.1478 (12), 0.1319 (17), 0.1191 (24), 0.1120 (30), monotone decreasing (P1 held); S = Q*A = 0.70, 0.94, 1.37, 1.77, 2.24, 2.86, 3.36, max/min over A = 8..30 is 2.45, so P2 (flat within 10 %) fails. So Q falls slower than 1/A (roughly like A^-0.6 in this range). A=56, 150, 300 not run (layer width too large for dense elimination). Scope (a). Caveat from the owner: this is not the corpus q-tower. The Bratteli graph is the representation-theoretic tower; the corpus "q-tower of a particle interaction" is the Tait / checkerboard network of the braid-word closure along the Hecke tower (`2026-12-03-knot-operators-tait-graph-tower.md`: stabilisation adds one edge per crossing; star-triangle = braid relation; Kron reduction keeps terminal response; glued q-spheres `GluedKnotModels.lean`; Kirchhoff determinants `ConductanceComplexity.lean`), with the jet / GS filtration giving the q^k orders (`2026-05-24-derivation-chain-gb-jet-orders-and-pentagon.md`, `2026-06-10-binding-gs-filtration-multiplicative-suppression.md`). The pairing check on THAT network is not yet run; terminals and reduction need a ruling (card).

## 15d. Tait-network pair conductance, with bond average (preregistered, scope a)

Preregistration: `computations/probes/sm36_tait_pair_conductance/PREREGISTRATION.md` (with addendum fixing the letter-to-edge rule, committed before the run). Probe and output: same directory (`probe.py`, `probe.out.txt`). Arithmetic: python-flint arb, 200 bits. Network: Tait graph of the ruled 3A-strand word (reusing `computations/knots/tait_graph_hecke_tower_probe.py`), each Hecke letter read as the mixture (1-t)σ + tσ⁻¹, terminals the shaded slots on either side of bond k. S = Goeritz-signed conductances, U = unit conductances (crossing count). "single" = middle bond, "bondavg" = uniform average over all A-1 bonds.

| A | S single | S bondavg | U single | U bondavg |
|---|---|---|---|---|
| 2 | 7.5 | 7.5 | 2.545 | 2.545 |
| 4 | -0.000688 | 8.666 | 1.0 | 2.030 |
| 8 | -0.000688 | 7.428 | 1.0 | 1.883 |
| 17 | -0.000688 | 6.562 | 1.0 | 1.773 |
| 56 | -0.000688 | 6.618 | 1.0 | 1.787 |
| 57 | -0.000688 | 6.518 | 1.0 | 1.773 |

Findings (scope a, nothing fitted, nothing wired):
- The effective conductance is local. Single-bond G is independent of A from A = 4 up, so there is no 1/A to divide out: G·A grows linearly. P2 (G·A flat within 10%) fails: for bondavg G·A at A = 17 vs 56, 57 is 111.6, 370.6, 371.5 (S) and 30.1, 100.1, 101.0 (U), max/min 3.3 in both arms.
- P3 (averaging matters) fails: the bond average moves the level (S about 6.5–7, U about 1.8) but not the A-dependence; the spread of G·A is 3.3 with or without it.
- The S single-bond value -0.000688 is a near-cancellation of signed edges (an indefinite Laplacian), not a physical conductance; the S arm should be read as ill-conditioned.
- Not run: the relabelling-average arm (exact only A ≤ 5, so it cannot reach the A range of the pairing question) and the cable arm; A = 150, 151, 300 (dense solve). So the owner's braid-average point is tested here only as a bond average, not as a relabelling or cable average.
- Does not test the level dim_q(27), the A 100–150 bump or the bin swing, and no derivation shows G is the pairing coupling.

Read with §15 (FCC cluster, ratio 1.365 for G·A) and §15c (Bratteli tower, ratio 2.45): three networks, three failures of "G ∝ 1/A". What is left untested is the jet / GS-filtration weighting of the Tait edges and the relabelling and cable averages.

## 16. Re-audit against main (2026-12-19, main `7ee443f056`; branch merged with main, both overlapping Lean files recompiled `ok`)

Request: re-run the SM-36 audit after the SM-36 row PRs, CKM, V_ud/g_A, PMNS, α_s, EW vev and Furey/Higgs landed. Read from the merged files and audit docs only; nothing re-derived, no probe re-run, no number changes. Coordination: the thread "Wire SM-36 rows to real operators" owns the row ledger; this section only maps results to my operator × gap matrix (§5) and does not edit a ledger.

### 16a. Rows that gained a real operator or definition since Dec 12

| Rows | Landed (PR, file) | What exists now | What is still a label |
|---|---|---|---|
| 1 | 14094, `Sm36YangMillsU1` | discrete field strength `F`, Yang-Mills functional on oriented triangles; d∘d = 0, gauge invariance, non-negativity | rows 3-4 theta (no 4-cochain wedge) |
| 2-3 | 14100, `Sm36YangMillsNonAbelian` | `Fna` with the Lie bracket; abelian sector = row 1 | gauge covariance and non-abelian Bianchi not proved |
| 5-10 | 14096, `Sm36FermionMultiplets` | multiplet ↔ row bijection, dimensions C(3,p)C(2,r), Vandermonde count of Λ^even K⁵ | no kinetic operator (16-fold doubling) |
| 21-23 | `Sm36HiggsChainOrder` (7342e910c8, dce6fd32e8) | row 21 Conditional via covariant derivative Reading; rows 22-23 h-order of the σ⁸ chain | coefficients and couplings (premises) |
| 24-27 | `Sm36YukawaVertex` | Conditional sandwich word Π_L σ⁸ Π_R; chirality flip divisible by h | all four are a Reading, no instance |
| 32 | 14104, `Sm36MobiusCumulant` | cumulant of a set function, recursion, equals `mobiusThreeBodyCumulant` at three points | link to the Brunnian/Milnor invariant |
| 33-35 | `Sm36RealOperators` | `jetOp` = Euler^n, all `jetDifferential` rows | other multi-indices return none |
| second doublet | `Sm36SecondDoublet` | 8 missing term types as Markov-trace weights, w₃ + w₂₁ = 1 | derivative and fermion decorations |

Overlap with my Dec 12 Lean (not removed; both compile): row 32 `SmRowsMobiusCumulant` (card-3 form, bridge, vanishing on additive energies) duplicates `Sm36MobiusCumulant` on the same object, and `SmRowsEulerBridge` (rows 34-35, `euler` of the h-monomials and of ħ) overlaps `Sm36RealOperators`. Mine adds the vanishing statements and the ħ computation; upstream is the general-n and Euler^n version. If the ledger thread wants one file per row, mine are the ones to retire to fsh-guts (never delete).

### 16b. Which physics results change a cell of the §5 matrix

| Result | Cell(s) changed | Effect |
|---|---|---|
| V_ud/g_A (15464): g_A⁰ = (5/3) tr_M(f₂), Cabibbo clause no-go (ratio of Markov traces vanishes at q = 1), sum rule 5/\|V_ud\|² = 48 g_A⁰ − 55 | G8 × H(2,1) (rows 28-29), G8 × K[2] | G8 K[2] "w" becomes **N**: the Cabibbo weights cannot be Markov-trace or quantum-dimension ratios. The axial clause is tr(f₂) = 1 − tr(e₁), the Temperley-Lieb relation I proved on the (2,1) representation (`SmRowsHookIdempotent`: E² = [2]E). It is a restatement, not a derivation; it stays a selection. |
| PMNS (15465): seesaw relation invariant under M_R → λ M_R, m → λ⁻¹ m; M_R-free content m₃d₂² = m₂d₃²; A₄ gives only TM₂ | K[2] rows 30-31 × seesaw | My `kronSchur2 mNu mD mD MR = 0 ↔ MR·mNu = mD²` is exactly that rescaling-invariant content: the Schur complement cannot fix M_R. New **N**, and the audit's reason is structural (scale invariance), not numerical. |
| CKM (15461, 15636): nearest-neighbour Cayley texture from a Z/5 selection rule, equivalent restatement over the vacuum algebra | Y rows 24-27 × G8, G15 | Yukawa rows gain a conditional texture (J ≠ 0). The 15464 audit proves the Cabibbo-class conjecture forces J = 0, so the two conditionals conflict; that is a cell conflict, not a gain. |
| α_s (15487, 15565): relabel Selected; two-loop β cascade, 33 − 2N_f and 153 − 19N_f, Lean gap closed | rows 1-4 × α_s; rows 28-29 beta-slope cells | The cleared slopes I flagged as literals in C:363-366 (SM-literature slope arithmetic) now have a theorem (`StrongCouplingBetaCascade`) with the inputs tracked. The flag stays for the C-file literals themselves. No change to a G-cell. |
| EW vev (15721): the doublet loop has two closures, −[2] (ε) vs +[2] (pivotal); β⁻ does not fix χ | H(3) rows 21-23, rows 28-29 | New obstruction on the sign of the loop; no row becomes derived. Relates to my row-30 "loop = Schur complement" lead (G11): the sign question applies to it too, so that lead is **w**, not P. |
| Furey/Higgs (15749): SM in tri(ℍ) ⊕ tri(𝕆), Landau-Yang, Cayley-Dickson as iterated aether extension; N12 no reduction | rows 21-23, 36 | Gives a division-algebra route to the Higgs bidoublet; 𝕆 stays outside the Drinfeld-associator tower. No gap cell closes. Row 36 (Z[ker G_SM]) is untouched. |

### 16c. Net effect on the ranked untried cells (§6)

- Rank 1 (K[2] × y3) stays closed negative (§12). Rank 2 (K[2] × Lamb) is now weaker (vev loop sign, above). Ranks 3-4 (pairing, n-p ×2) are unchanged: three networks fail "G ∝ 1/A" (§15, §15c, §15d).
- New negatives added: G8 × K[2] and K[2] × seesaw scale. New conflict recorded: CKM conditional B vs the V_ud/g_A Cabibbo-class conditional (J ≠ 0 vs J = 0).
- Still untested and the only stateable leads: Tait-edge weights from jet / GS-filtration orders and the relabelling and cable averages on the pairing cell; rows 4, 5-10 kinetic operators (need a doubler-free premise); row 36.
- The matrix cells mark what these merged audits say; I did not reopen each PR's proof. Scope (a), nothing wired, no Conditional row proposed.

## 16d. Relabelling-average arm of the Tait pair conductance (A ≤ 5, exact; preregistered in `sm36_tait_pair_conductance/PREREGISTRATION.md`)

Probe `probe_relabel.py`, output `probe_relabel.out.txt`, arb 200 bits. Word `v W v⁻¹` with v a product of adjacent 3-ribbon swaps (9 crossings each), averaged over all A! labellings with weights q^{2ℓ(v)} (primary) or 1 (uniform). Terminals and letter rule as in §15d.

| A | arm | middle bond, primary / uniform | bond-average, primary / uniform |
|---|---|---|---|
| 3 | S | 7.5 / 7.5 | 4.25 / 4.25 |
| 4 | S | -0.000688 / -0.000688 | 8.666 / 8.666 |
| 5 | S | -0.000688 / -0.000688 | 6.750 / 6.750 |
| 3 | U | 3.48 / 3.32 | 4.44 / 4.16 |
| 4 | U | 9.02 / 8.00 | 5.55 / 5.07 |
| 5 | U | 12.18 / 10.40 | 7.15 / 6.34 |

Findings (scope a, nothing wired):
- The signed (Goeritz) arm is exactly invariant under the relabelling average: every value equals the single-word value at the same A (e.g. 8.666 and 6.750 for the bond average). That is the expected behaviour of a conjugation-invariant quantity, and it means the owner's braid-average point changes nothing for the signed network. It also means the signed arm is already "averaged".
- The unit-conductance arm is not conjugation invariant (conjugating adds 18·ℓ(v) crossings), so its relabelled values rise with A and mostly measure the added words, not the nucleon word. It cannot be compared with the A ≥ 17 single-word values and I would not read a trend from it.
- Not run: the cable arm, A > 5, and the Tait-edge weights from jet / GS-filtration orders. So the pairing cell remains negative on every network I have tried (§15, §15c, §15d), and the averaged variant adds no positive.

## 16e. Jet / GS-filtration weighting of the Tait edges (arm J; preregistered in Addendum 2, committed before the run)

Probe `computations/probes/sm36_tait_pair_conductance/probe_jet.py`, output `probe_jet.out.txt`, arb 200 bits. Corpus basis: the GS normal form grades by bridge count with binomial C(A-1,k) and the bridges σ_{3i} far-commute (`2026-06-10-binding-gs-filtration-multiplicative-suppression.md`). Rule: bridge letters (generator mod 3 = 2) have conductance ε (jet order 1), every other letter 1; ε = h and h/10.

| A | G_mid(ε = h) | κ_mid = G/ε | G_avg(ε = h) | κ_avg | G_avg(h/10) |
|---|---|---|---|---|---|
| 4 | 0.20906 | 1.0000 | 1.7667 | 8.450 | 1.7039 |
| 8 | 0.20906 | 1.0000 | 1.5441 | 7.386 | 1.4635 |
| 17 | 0.20906 | 1.0000 | 1.3773 | 6.588 | 1.2832 |
| 24 | 0.20906 | 1.0000 | 1.4280 | 6.831 | 1.3381 |
| 56 | 0.20906 | 1.0000 | 1.3985 | 6.689 | 1.3061 |
| 57 | 0.20906 | 1.0000 | 1.3773 | 6.588 | 1.2832 |

- PJ1 holds for the middle bond only because it is trivial: for A ≥ 4 the terminals sit across a single bridge, so G_mid = ε exactly (κ = 1.0000). That is locality, not a pairing law. κ_avg is not constant (7.39 at A = 8, 6.59 at A = 17), so PJ1 fails for the bond average.
- PJ2 holds: G·A grows linearly (bond average: 23.4 at A = 17, 78.3 at A = 56, ratio 3.3; middle bond: ratio 3.35). The weighting adds no 1/A.
- PJ3 fails: G_avg(h)/G_avg(h/10) is about 1.07, not 10. Bonds whose terminal pair is not separated by a bridge conduct through the core at order 0, so the first jet order does not dominate the average.
- Reading: with the bridge as the jet parameter the pair conductance is ε times a local geometric factor, which is what the multiplicative per-bond suppression of the GS filtration predicts. That structure gives a per-bond factor, not a 1/A.
- Not tested: signed edges with jet weights, the cable arm, A > 57, and the level, bump and bin swing. Scope (a), nothing wired, no fit.

Net for the pairing cell: FCC (ratio 1.37), Bratteli (2.45), Tait unit/signed (3.3), Tait relabelled (§16d), Tait jet-weighted (3.3) all fail "G ∝ 1/A". Every network I can build from the corpus gives a local per-bond conductance; a 1/A would need a normalisation of the pair state (the contact-interaction argument), which is a separate premise and not something these networks supply.
