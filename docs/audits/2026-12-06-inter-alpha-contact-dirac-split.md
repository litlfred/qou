# Inter-alpha contact weight from a handedness-split Dirac operator (scope a, nothing wired)

Date 2026-12-06. Preregistration `computations/probes/inter_alpha_dirac_split/PREREGISTRATION.md` (committed before the run). Probe `dirac_split_probe.py`, output `dirac_split_probe.out.txt`. mpmath 60 dps, proton q0. No AME value is an input.

## Literature first
Hafstad-Teller 1938 (constant energy per alpha-alpha contact), Wigner 1937 saturation, Brink and Bloch-Brink-Margenau (weak inter-alpha force, alphas are SU(4) singlets), Elhatisari et al. lattice alpha-alpha (held, PR 12225). Corpus: junction trace near b_pair for any blocks and 0.548 b_pair after singlet projection (quartet_junction_weight, PR 11840 route 1); 4He residual 1.78 MeV (PR 12335); 8Be bridge sign (PR 12229). No source gives a derived inter-alpha weight from braid data.

## Owner direction followed
Split the Dirac operator into a handedness-preserving and a handedness-reversing degree-lifting part and view it in the two-dimensional representation. Realised on the (2,1) block of H_3(q): D_+ = s_0 + s_1, D_- = s_0^-1 + s_1^-1.

## Result
- Exactly D_+ - D_- = 2h (h = q - 1/q = 0.20906), from the skein relation. So in the 2D block the two parts differ by a scalar: they commute (commutator 1.6e-61), and spectra are mirrored, D_+ = {1.2091, -0.7909}, D_- = {0.7909, -1.2091}.
- R1, R2, R3 (trace, Frobenius, spectral-radius ratios) are exactly 1; R4 (non-commutation) is 0. The preserving/reversing split carries **no handedness-asymmetric weight at q-generic in 2D**: the reversing lift is the preserving lift shifted by the constant 2h, which is the only place q != 1 enters.
- R5 = 0.3142 falls in the target window [0.25, 0.45]. By the preregistered bar this is **not claimed**: R5 is one of five functionals fixed in advance, its denominator is a convention, and nothing derives "contact = R5". Reported as a near-miss, the numerology the NO-FITTING ruling forbids reading as evidence.

## Verdict
Negative, scope (a): the split in the 2D block is a scalar shift, so it cannot by itself distinguish an inter-alpha contact from a bonded junction. Not a refutation of the split: an inter-alpha contact needs the pair of singlet blocks, i.e. the 2D rep on each side coupled through a 4-dim (2,1)x(2,1) space where D_+ and D_- need not commute. Next step (not run): the same split on the tensor product of two 2D blocks, with the junction word (s2 s3^-1)^3 decomposed into preserving and reversing letters, then ask whether the singlet projection (0.548 b_pair, PR 11840) is the handedness-preserving part. No Lean class added: no Conditional row proposed.

## Not established
Whether the Markov trace at z_D selects a weighting of D_+ versus D_-; whether the alpha singlet corresponds to the 2D block at all (4He is a 12-strand word, the 2D block is H_3).

## Part 2: handedness of the junction letters (preregistered, `PREREGISTRATION-junction-handedness.md`)
Arb-exact engine of quartet_junction_weight, proton q0, junction word between nucleon blocks varied; probe `junction_handedness_probe.py`, witness `junction-handedness.witness.json`.

| junction word | J(1,1) | J(2,2) | J(2,2)/J(1,1) |
|---|---|---|---|
| (s2 s3^-1)^3 corpus, mixed | 0.0020554 | 0.0019993 | 0.9727 |
| (s2^-1 s3)^3 mixed | 0.0022888 | 0.0022264 | 0.9727 |
| (s2 s3)^3 preserving | 0.056589 | 0.045747 | 0.8084 |
| (s2^-1 s3^-1)^3 reversing | 0.061093 | 0.048524 | 0.7943 |

The mixed corpus word reproduces the published b_pair (2.0554e-3) and ratio 0.973. P1 held (preserving and reversing junctions differ by 8 % in J(1,1), though D+ - D- is scalar: the word order matters, not the sums). P2 held (all ratios above 0.79). P3 held: none in [0.25, 0.45]. New fact: a same-handed junction weighs 28 to 30 times the mixed one, so the mixed word is a near-cancellation of preserving and reversing contributions; handedness mixing, not block size, sets the junction scale. Negative for the contact weight (scope a): block-size dependence stays 3 to 21 %, far from the 3.5-edges-per-contact reduction. Open lead: the near-cancellation fraction (0.0021/0.057 = 0.036) as a cancellation measure of preserving against reversing; not claimed (one number, no derivation).

## Part 3: the 24-strand quartet-to-quartet singlet junction (owner asked 2026-12-06; no new heavy compute needed)
The object already exists. The transfer engine (`quartet_junction_weight/transfer_engine.py`, exact, polynomial in n) gives the lowest-spin M functional, which for even strand counts is the j=0 singlet sector; its M(2), M(4) equal the column-wise singlet M0 to 15 digits (asserted in `singlet_equal_block_series.py`). The column-wise route for d = 208 012 is infeasible here (dense operator tables, ~4e12 Arb operations on 4 cores), and unnecessary.

| equal blocks | strands | J0(m,m) / b_pair |
|---|---|---|
| nucleon, nucleon | 6 | -0.3638 |
| dimer, dimer | 12 | +0.5478 |
| trimer, trimer | 18 | +0.2131 |
| **quartet, quartet** | **24** | **-0.1313** |
| 5, 5 | 30 | -0.1822 |
| 6, 6 | 36 | -0.4612 |

So the quartet-quartet singlet junction is **negative**, -0.131 b_pair: not the 0.33 of the audit, not 0.5, and not a stable positive weight. J0(2,4) = +0.2518 sits at the lower edge of the earlier window, but the equal-block series changes sign (m = 1, 4, 5, 6 negative), so no block-size trend supports a quartet contact weight. P3 of PREREGISTRATION-singlet applies: the series is not monotone. Scope (a) negative; the J(4,4) value was an unregistered observation in an earlier PR and is only re-read here, not newly discovered.

Interpretation, flagged as reading: a negative junction means the singlet-projected word increases the energy functional of two quartets placed in contact, i.e. an anti-binding (repulsive) inter-quartet contact, qualitatively the Hafstad-Teller direction (alpha-alpha contact is weak) but with the wrong sign for AME's positive contact energy. Not claimed.

Leads 1 and 2 (handedness split of the singlet junction; derive the cancellation fraction) need the transfer engine to accept a sign-parameterised junction word; not run.

## Part 4: handedness split of the singlet junction (leads 1, 2; `PREREGISTRATION-singlet-handedness.md`, committed first)
Sign-parameterised copy of the exact transfer engine (`transfer_engine_signed.py`, source-patched so the original is untouched), j=0 singlet sector, Arb-exact, proton q0, no AME. Validated before use: V1 the MIXED variant reproduces the committed series `J0(m,m)/b` for m=1..6 digit for digit; V2 all four variants agree with the dense singlet evaluator at 6 and 12 strands to 15 digits (assert in the probe). Probe `singlet_handedness_probe.py`, witness `singlet-handedness.witness.json`.

J0(m,m)/b_pair by junction-letter handedness:

| m (strands 3m each side) | MIXED (+,-) corpus | PRES (+,+) | REV (-,-) | MIXED2 (-,+) |
|---|---|---|---|---|
| 1 | -0.364 | +23.44 | +13.84 | -0.187 |
| 2 | +0.548 | +41.75 | +42.59 | +0.611 |
| 3 | +0.213 | +3.54 | +30.58 | +0.278 |
| 4 (quartets, 24 strands) | -0.131 | -13.06 | +16.76 | -0.098 |
| 5 | -0.182 | -25.67 | -1.27 | -0.156 |
| 6 | -0.461 | -43.53 | -20.49 | -0.461 |

Predictions: P1 held (same-handed junctions are 10 to 100 times the mixed ones in magnitude). P2 held only for REV (+16.8 at m = 4). P3 held: no variant is in [0.25, 0.45] at m = 4. P4 held: rho_m = MIXED/PRES = -0.0155, 0.0131, 0.0602, 0.0100, 0.0071, 0.0106 and MIXED/REV = -0.0263, 0.0129, 0.0070, -0.0078, 0.1433, 0.0225, so the cancellation fraction changes sign and varies by more than a factor of ten: it is not a constant and not a weight.

Verdict: negative, scope (a). The singlet junction is dominated by the same-handed letters, each oscillating in sign with block size, and the corpus mixed word is the small difference between them. The preserving and reversing singlet junctions are not a candidate contact weight (tens of b_pair, sign-oscillating), and the small mixed value that production uses has no stable positive value at quartet size either. Whatever sets an inter-alpha contact in the AME data, it is not the singlet trace of a junction word of this family. Nothing wired; no Lean class.

## Part 5: Wigner-cap derivation (option A of the owner's card; `computations/probes/inter_alpha_cap/`, preregistered twice, cap_probe.py, total_D_probe.py)
Literature first: Wigner 1937, Hafstad-Teller 1938, Cook-Dallacasa 1987, Brink and Bloch-Brink-Margenau; the corpus cap is `sqrt(min(1,3/d_u) min(1,3/d_v))`, CAP_PORTS = 3.

**Edge counts in bond units** (K0 production cap, K1 min-form, K2 uncapped, K3 hard vertex budget 3), D = E(4n) - n E(4): K2 gives +6, +14, +24, +33 (per AME contact 6.0, 4.7, 4.0, 4.1; spread 43 %), K0 gives -0.27, -0.32, -0.47, -0.77, K1 -2.2 to -5.0, K3 -1.5 to -3.4. The Wigner cap makes the edge term **alpha-additive** (D close to 0), i.e. it removes the whole inter-alpha edge surplus (and slightly overshoots), rather than weighting inter-quartet edges at a contact weight. P1 held (spread above 20 %), P2 held (uncapped about 4 to 6 per contact), P3 held, P4 failed (the cap is not inactive at these sizes: K0 is 35 to 54 % below uncapped; model degrees reach 6, 9, 9, 12 at A = 8, 12, 16, 20).

**Production does not apply the cap to edges** (S0: edges at share 1/2, uncapped; cap only on cells). Full D(n alpha) = B(n alpha) - n B(4He), MeV, error D_model - D_AME:

| rule | 8Be | 12C | 16O | 20Ne | 4He err |
|---|---|---|---|---|---|
| S0 production | +4.5 | +5.6 | +22.6 | +21.6 | -28.7 % |
| capped edges, share 1 (cap_edges=True) | -2.4 | -9.8 | -3.9 | -15.2 | -6.3 % |
| as above, cells uncapped | +14.5 | +32.8 | +80.9 | +105.2 | -6.3 % |

Capped edges at share 1 bring 16O inside 5 MeV (-3.9) and 8Be to -2.4, but 12C worsens from +5.6 to -9.8 and 20Ne is -15.2, and the cap now over-removes (D is below AME at 12C and 20Ne). **Bar not met** (needs < 5 MeV at 16O and 20Ne with 8Be and 12C not worsened by more than 2 MeV). Nuclei themselves: -10.6, -16.5, -8.6, -15.0 % versus S0 -20.8, -20.4, -7.8, -11.9 %; 4He residual -6.3 % is carried unchanged (P7 held). So the cap rule is a real mechanism for the 16O/20Ne excess (it removes 26.5 MeV at 16O and 36.8 MeV at 20Ne) but not a derived contact weight: it zeroes the inter-alpha edge term and leaves the AME contact energy (2.4 MeV per contact) to be supplied by the cells, and it moves 12C the wrong way. Scope (a). Nothing wired.

## Part 6: option B backup, non-singlet spin sectors (`PREREGISTRATION-nonsinglet.md`, `nonsinglet_probe.py`)
Same engine, weight delta_{j,jf} (sector parity forces even m). jf = 0 reproduces the committed series and the dense engine agrees for jf = 0, 1, 2 at 6 and 12 strands.

| sector | J(2,2)/b | J(4,4)/b | J(6,6)/b |
|---|---|---|---|
| j = 0 | +0.548 | -0.131 | -0.461 |
| j = 1 | +0.409 | +0.108 | -0.250 |
| j = 2 | +1.659 | +0.709 | +0.206 |
| j = 3 | +6.975 | +1.919 | +0.972 |

P1 held at m = 4 (no sector in [0.25, 0.45]; j = 1 is 0.108, j = 2 is 0.709). P2 failed: j = 2 and 3 stay positive and decay monotonically with block size, the closest shape to a screened contact weight. The j = 2 series crosses the window between m = 4 (0.709) and m = 6 (0.206) but odd m has no entry (odd strand counts exclude even sectors), so the crossing is not sampled and I do not interpolate it. The engine carries SU(2) spin only, not the SU(4) isospin-spin structure of an alpha, so these are not alpha-alpha weights; no derivation selects a sector. Negative, scope (a).
