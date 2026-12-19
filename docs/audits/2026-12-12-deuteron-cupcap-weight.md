# Deuteron on the ruled cup-cap bond: the -99.7 % row is stale, and one weight near-matches in a non-adopted unit

**Date:** 2026-12-12 · issue #13740 · scope (a), nothing wired, no Conditional row · prereg [`PREREGISTRATION.md`](../../computations/probes/deuteron_cupcap_weight/PREREGISTRATION.md) (committed before the run) · probe [`probe.py`](../../computations/probes/deuteron_cupcap_weight/probe.py), output `probe.out.txt` / `.out.json`, mpmath 80 dps.

## Literature and corpus
Bond ruling and exact reads (`BondWordOptions.lean`, `2026-11-29-bond-word-options-formalised.md`), chain additivity (`2026-12-11-cupcap-cycle-term.md` result 1), C1 comparison (`2026-12-07-deuteron-skein-vs-producers.md`), Ocneanu weights (Jones 1987; Wenzl 1988), pairing thread #12121, beta thread PR 13738.

## Findings
1. **The -99.7 % row scores the superseded bond.** ACCURACY §3.2a and §5.1 priority 7 use the γγ bond V(2)³ (0.0064 MeV). The owner ruled e = q − σ on 2026-12-07. For one bond the Markov read is exactly 1/[2], so B(²H) = U ln[2]_q whatever the nucleon cells. With the E0-tower unit that is **2.9532 MeV, +32.76 %**; with E0 order zero +31.45 %; with the adopted unit U-1 (m_e/f) 3.1439 MeV, +41.33 %. The row is therefore not "no word right under both exchange readings" for e: its size is set by the unit and the bond, and the exchange-sign question does not enter a single bond.
2. **Weight test (12 cells, 4 weights × 3 units).** Only w = y_(2) = [3]/[2]² = 0.752702 comes near: −0.074 % in the E0-tower unit, −1.06 % in order zero, **+6.38 % in U-1**. y_(1,1) (−65 to −67 %) and the production share 1/2 (−29 to −34 %) fail. One cell of twelve is under 1 %, in the unit that is not the adopted one.
3. **Generalisation fails by exactness.** Chains are additive, so any single-bond weight gives B₃/B₂ = 2 and B₄/B₂ = 3 against AME 3.813 and 12.720 (prereg P3, predicted).
4. **Link to the unlike-bond share (PR 13738).** Production ²H is 1.139 MeV (−48.79 %) at lone-edge share 1/2 and 2.278 MeV (+2.41 %) at share 1. The beta thread's unlike share 1 therefore also moves the deuteron to +2.4 %, the same direction.

## Verdict
y_(2) is a **near-match with no derived map** (the log of a loop value is not a natural place for a Markov weight, and e kills the symmetric block (2)), seen before the prereg, one cell of twelve, absent in the adopted unit, and non-extensive. Scope (a) Reading; not wired, and a Conditional row would need a compiled Lean class first. What is established: the −99.7 % row needs re-scoring on e (an owner call, since it changes a scored row), and the unit (E0-tower vs U-1) moves the deuteron by 10 %, which is larger than any weight effect.

## Open for the owner
Re-score ACCURACY §3.2a/§5.1 priority 7 on the ruled bond e? Default: no change; the row stays on V³ with this audit linked.

**Answered 2026-12-18: no.** Owner card `cmsg_01CLiYvjTLE97k3bqmy2GDQM8rUEfCRerDaXZ4yiQFajmY`, *"No, follow the Dec 14 drop"*: the ruled-trace deuteron row left ACCURACY on 2026-12-14 (owner ruling of that date) and the counit-skein value is the headline deuteron row. Neither the V³ row nor a cup–cap re-score is shown in ACCURACY; this audit's findings stand as a record of the bond.

## Addendum: the spin-versus-isospin map is not derived (relay from the pairing thread, PR 13746)
The y_(2) cell is consistent only if the H₂ Markov shape tracks spin (deuteron = spin triplet, so (2)). If it tracks isospin, the weight is y_(1,1) and the result is 0.730 MeV (−67 %, cell W4). The identity y_(2) = [3]/[2]² holds for any sl₂ doublet, so it does not say which label the shape carries. The map is underived; the near-match stays a Reading.

## Addendum 2: can the weight be derived? No, and it double-counts (owner "can we derive", 2026-12-12)
1. **The weight is already inside the exact bond read.** On H₂ the Markov trace is τ = y_(2) χ_(2) + y_(1,1) χ_(1,1). The cup–cap e = q − σ has χ_(2)(e) = 0 and χ_(1,1)(e) = [2], so τ(e) = y_(1,1)[2] = 1/[2] (checked: y_(1,1)[2] = 1/[2] at q₀). That is `tr2_cupcap`. So B = −U ln τ(e) = U ln[2] already carries both sector weights. A further factor y_(2) on the log has no place in the trace and would count the sectors twice. The 0.07 % cell has no derivation.
2. **The sector the bond projects on is (1,1), not (2).** e/[2] is the projector onto the antisymmetric strand pair. If one did weight a sector-resolved log, the natural weight is y_(1,1) (cell W4, −67 %), the wrong one for the near-match.
3. **Spin and isospin give opposite shapes for the same state.** `spinReading_eq_flavourReading` (Lean, `SpinReadingSWaveIsospin.lean`): on an s-wave pair the deuteron is spin triplet and isospin singlet at once, so the strand-exchange label is (2) if the strands carry spin and (1,1) if they carry isospin. This is the G5 reading, which stays an owner decision ("Keep G5 open", 2026-12-07).
Conclusion: from the corpus the value is E0 ln[2] = 2.953 MeV (+32.8 %), derived from the ruled bond with nothing added. What is missing is a −24.7 % factor (AME/value = 0.7533), and no corpus object supplies it. Closing it needs a new object, not a weight.

## Addendum 3: objects behind the 0.7533 factor (card answer "A then B, C as backups")
Preregistered ([`PREREGISTRATION_objects.md`](../../computations/probes/deuteron_cupcap_weight/PREREGISTRATION_objects.md), committed first); probe `objects_probe.py`, output beside it. Scope (a), nothing wired. Needed: U* = AME/ln[2] = 3.18441 MeV, factor 0.75326 on the E0 tower.

| Route | Candidates (declared) | Result |
|---|---|---|
| A sector-resolved bond | y₍₂₎ln d (A1); −ln y₍₁,₁₎ (A2); −y₍₁,₁₎ln y₍₁,₁₎ (A3); −y₍₂₎ln y₍₁,₁₎ (A4); entropy of (y₍₂₎, y₍₁,₁₎) (A5) | A1 −0.07 % (the known, underived near-match). A2 +165.5 % (it equals exactly two chain bonds, 5.906 MeV), A3 −34.3 %, A4 +99.9 %, A5 +6.3 %. A sector-resolved log with e on (2) is infinite, so no derivation of A1 exists from the H₂ data alone. |
| B unit | E0 tower, E0 order 0, m_e/f, E⁺ = m_e[3][4]/3, m_e/(q(q−1)), m_e/ħ_q² | U*/unit = 0.753, 0.761, 0.708, 1.495, 0.761, 0.061. None is 1. (U*/E⁺ = 1.4946 is 0.36 % from 3/2; seen after the run, not declared, so not a pass.) |
| C edge share | 1/2, z_D, 1/4, 1/q, y₍₂₎ | −33.6 %, −18.7 %, −66.8 %, +19.6 %, −0.07 % (= A1). |

Result: no declared object other than the underived y₍₂₎ reaches 1 %, and no unit in the corpus equals U*. 12 declared cells, 1 pass, and that pass has no derivation. Negative for A, B and C as stated (scope a: these constructions alone, not an exclusion of the ingredients).

## Addendum 4: the two gaps separated, spin and isospin readings (owner cards 2026-12-12, "Both, in that order" and "Spin first, isospin backup")

Scope (a). Nothing wired. Arithmetic only, from numbers already in this audit (b = E0 ln[2]_q = 2.9532 MeV, deuteron-anchored unit 2.2246 MeV). No new probe file; the numbers are reproduced by the one-line script in this section's last paragraph.

**Literature first.** The corpus already holds the nearest statements: `2026-11-27-strand-end-merge-ceiling.md` (inter-nucleon bonds give about half of AME, the rest is a per-nucleon medium term s = 2.8787 MeV, which over-binds 2H x4.1) and `2026-12-04-binding-error-anatomy.md` (pairing, shell and half the asymmetry missing). Neither supplies a per-bond factor. The external comparison is the SEMF volume/surface split (comparison only, anti-fit).

**Two separate gaps.**

| Nucleus | Bonds n | AME B | AME / (n b) | Excess over n x 2.2246 | Excess per bond pair C(n,2) |
|---|---|---|---|---|---|
| 2H | 1 | 2.2246 | 0.7533 | 0 | - |
| 3H | 3 | 8.4818 | 0.9573 | 1.808 | 0.603 |
| 4He | 6 | 28.2957 | 1.5969 | 14.948 | 0.997 |

1. Per-bond factor 0.7533. The y_(2) = [3]/[2]^2 weight reproduces it in the E0 tower unit only (earlier sections). Under the spin reading the strand label is (2) and the weight is y_(2); under the isospin reading it is (1,1) and y_(1,1) gives 0.730 MeV (-67 %). So the isospin backup fails for the deuteron at once; the spin reading survives as a Reading with no derivation of the weight.
2. Growth with A. No pair-count law fits: the excess per bond pair is 0.603 and 0.997, so it is not constant. A fixed per-pair, per-triangle or per-tetrahedron coefficient cannot fit both nuclei with zero free parameters. The ratio of excesses, 8.27, is close to 2^3 = 8 = (6/3)^3 (excess ~ n^3 within 3 %). That was seen after the numbers were computed, from two points and one free coefficient, so it is not a pass and is recorded only as an observation.

**Conclusion.** The two gaps are different objects. A=2,3,4 give three data points, which cannot identify a many-body law with one free coefficient. The next honest step is more nuclei (6Li, 7Li) on the ruled bond, which needs the port rule for K5 and up. That rule is not ruled.

## Addendum 5: bond-count candidates for the K5-and-up port rule, 6Li and 7Li (coordinator relay 2026-12-12 10:46Z), backups for a rule card

Scope (a). Nothing wired. Bare cells only: B = n x E0 ln[2]_q (2.9532 MeV, E0 tower), by the exact additivity of result 1 of the cycle-term audit. Cycle and cell terms are NOT included (for K4 the Hopf cycle costs binding), so each row is a bond-count bound, not a model value. AME: 2H 2.2246, 3H 8.4818, 4He 28.2957, 6Li 31.994, 7Li 39.245 MeV. Counting rules were chosen as the four natural readings, listed here before any fit, and the table was computed once.

| Rule (bond count n) | 3H | 4He | 6Li | 7Li |
|---|---|---|---|---|
| R1 degree cap, one bond per quark strand, n = floor(3A/2) | n=4, +39 % | 6, -37 % | 9, -17 % | 10, -25 % |
| R2 complete graph, n = C(A,2) | 3, +4.5 % | 6, -37 % | 15, +39 % | 21, +58 % |
| R3 alpha core plus small cluster, no inter-cluster bond | 3, +4.5 % | 6, -37 % | 7, -35 % | 9, -32 % |
| R4 tree, n = A-1 | 2, -30 % | 3, -69 % | 5, -54 % | 6, -55 % |

Reading: no count rule fits all of 3H, 4He, 6Li, 7Li. R2 matches A=3 and A=4 bond counts by construction but overshoots at A>=6 by 39-58 %, so a cap is needed. R1 is the only rule that undershoots both Li nuclei by less than 25 % and is uniform in A, but it is wrong at A=3 (+39 %, it adds a fourth bond that the port rule P1 does not allow for a triangle). AME needs n = 10.8 (6Li) and 13.3 (7Li) bare bonds. A mixed rule (complete graph up to the port limit of three bonds per nucleon, else R1) is the natural candidate, but A=3 and A=4 are then both K_A and the cap first binds at A=5; it was not computed here because that needs the strand-level port placement, not a count.

## Addendum 6: R1 reconciled with A = 3 and A = 4; R2 and R3 as backups (owner card tap 10:48Z, relay 10:48Z)

Scope (a). Reading only; nothing wired; rows stay Unclassified until a Lean class exists. Arithmetic on the bond count only, bare cells.

**Reconciliation (this corrects addendum 5).** Addendum 5 wrote R1 as n = floor(3A/2) and claimed it conflicts with the A = 3 triangle (+39 %). That used the formula where a simple graph cannot reach it: three nucleons carry at most C(3,2) = 3 bonds. The rule is n = min(C(A,2), floor(3A/2)). It reads 1, 3, 6 at A = 2, 3, 4, which are exactly the ruled counts (K2, K3 under port rule P1, K4 where each nucleon already uses its three strands). So there is no seam at A = 4 to 5: the cap first binds at A = 5 (n = 7 instead of 10), and the A <= 4 rules are the same formula. The +39 % row in addendum 5 is withdrawn as an artefact of using the formula below its validity range.

| Nucleus | A | n = min(C(A,2), floor(3A/2)) | B = n x 2.9532 MeV | vs AME |
|---|---|---|---|---|
| 2H | 2 | 1 | 2.95 | +32.8 % |
| 3H | 3 | 3 | 8.86 | +4.5 % |
| 4He | 4 | 6 | 17.72 | -37.4 % |
| 6Li | 6 | 9 | 26.58 | -16.9 % |
| 7Li | 7 | 10 | 29.53 | -24.7 % |
| 12C | 12 | 18 | 53.16 | -42.3 % |
| 16O | 16 | 24 | 70.88 | -44.5 % |

12C and 16O were added only to show the trend: the degree cap undershoots more as A grows, because the bond count grows as 1.5 A while AME binding per nucleon keeps rising to 8.6 MeV at A = 16. So R1 alone does not close the A-growth gap of addendum 4; it is the per-A part of the bound, and the cycle term still has to be added.

**Backups, reported as the standing rule asks.**
- R2 (complete graph, uncapped): +39 % at 6Li, +58 % at 7Li (addendum 5). With the three-strand cap added it is identical to R1, so it is not a separate rule once the cap is respected.
- R3 (alpha core plus small cluster, no inter-cluster bond): -35 % at 6Li, -32 % at 7Li. It undershoots because it forbids the cluster-to-core bonds that the degree cap still allows.

No rule is derived. R1 is a counting Reading from the owner card; whether a bond may use any strand pair is the content of the port rule, which is a conjecture until a Lean class carries it.

## Addendum 7: is the bond count derived? (owner objection 2026-12-12 10:49Z, "random rule ... not derived")

Scope (a) for numbers, (b) only where a Lean theorem is cited. Nothing wired.

**Status change.** The owner is right that the card choice was an unspecified choice. Wherever "R1" appears above, read it as *an unspecified choice, not a derivation*. This addendum says what part of it the corpus already derives and which premises are missing.

**Literature first (corpus).** Bean-level prior work exists: `docs/audits/2026-11-27-nucleus-bond-valence.md` (gap G5, Lean `QOU/MassTheory/NucleusBondValence.lean`, sorry-free), `docs/audits/2026-11-27-strand-end-merge-ceiling.md`, and `docs/audits/2026-12-07-bulk-edge-share-derivation.md` (port count and K4 saturation). The count was not new; I had not read the bond-valence audit before proposing R1.

**What the corpus derives.**

| Piece of the rule | Status | Source |
|---|---|---|
| a bond on every nucleon pair is at most one (simple graph) | premise of the bond word | ruled bond is one cup-cap per pair |
| bonds per nucleon are bounded by a valence cap k, then M <= kA/2 | **proved (b)** | `two_mul_card_le_of_valence` |
| complete graph is excluded for A >= 5 | **proved (b)** | Pauli closure, `MaxContactSimplex`; `k4_tait_bijection_and_k5_obstruction` (K5 has degree 4 > N_c = 3) |
| cap k = 3 per nucleon (one bond per quark) | the one valence the corpus has as a Lean object (colour valence N_c = 3, Tait on K4) | `TetrahedralFluxRingAndMajoranaCluster` |
| the count is the maximum allowed by the cap | **selection premise**: bond is attractive at q0 (0 < z - h/2 = 0.508 < 1), owner ruling 2026-11-22 energy minimisation | bond-valence audit sect. 2 |

So n = min(C(A,2), floor(3A/2)) is not a random formula. It is the bond-valence audit's V3 count (one bond per quark) with the simple-graph limit at A = 2, 3. The colour-labelled variant T3 of that audit counts 3 floor(A/2); the two agree at A = 2 (after the simple-graph limit), 3, 4, 6 and differ at odd A >= 5.

| Nucleus | V3 (= R1) bonds, B vs AME | T3 bonds, B vs AME |
|---|---|---|
| 3H | 3, +4.5 % | 3, +4.5 % |
| 4He | 6, -37.4 % | 6, -37.4 % |
| 6Li | 9, -16.9 % | 9, -16.9 % |
| 7Li | 10, -24.7 % | 9, -32.3 % |

**Exactly which premises are missing.** Three.
1. **Why the valence is one bond per quark and not per strand end (k = 3 vs 6, V6).** The corpus has no object for per-strand-end; V3 and T3 are both quark-based, and recorded as a derived, honest miss that the cap which would match AME has no corpus object. The cap is a premise, not a theorem.
2. **Maximising bonds.** It holds when every added bond is attractive. This is shown for an isolated bond. With the cycle term, a closed strand cycle costs binding (the K4 cycle route gives a Hopf link, cycle-term audit result 5), so the maximum-count graph need not minimise the energy once cycles carry a cost. Under port rule P1 the cycle term almost vanishes at A = 3 (addendum 2 of the cycle audit), which supports the maximisation there, but it is not shown for A >= 5.
3. **V3 vs T3 at odd A >= 5.** Whether the bonds carry a colour label, which forbids the overfull graph, is not decided; it moves 7Li from -24.7 % to -32.3 %.

**Verdict.** Partly derived: the shape (a finite degree cap, the K5 obstruction, the count scaling with A) is corpus-derived; the three premises above are not, and no Lean class carries them as a hypothesis. A Conditional row would need a class such as `OneBondPerQuarkMaximalGraph`; none exists, so the rows stay Unclassified.

## Addendum 8: the Lean class for the three premises, and an attempt to derive each (coordinator relay 2026-12-12 10:50Z)

Scope (a) for the analysis, (b) for the Lean. Nothing wired.

**Lean.** [`QOU/Nuclear/OneBondPerQuarkMaximalGraph.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/OneBondPerQuarkMaximalGraph.lean): class `OneBondPerQuarkMaximalGraph (cap) (labelled) (count)` with fields `cap_eq` (cap = 3), `simple`, `valence`, `coloured`, `maximal`. **No instance.** Under it the count is proved to be `min(C(A,2), cap·A/2)` (`count_eq_min_unlabelled`), the ruled small cases `count 2, 3, 4 = 1, 3, 6` hold, `count 6, 7 = 9, 10` (unlabelled), and `count 7 = 9` with colour labels. `lean-direct` (`-DautoImplicit=false -s 65536`) exit 0, no `sorry`, axioms `[propext, Quot.sound]`; core Lean only, no Mathlib import. A row built on it can be Conditional, never Derived.

**Literature first.** Corpus: `ThreeStrandPortCapDerivation.lean` (P1 from the 6-port density web and K4 saturation), `2026-12-07-bulk-edge-share-derivation.md`, `2026-11-27-nucleus-bond-valence.md`, `2026-11-22-g2-colour-strand-map.md`, `2026-11-22-knots-particles-prior-art-review.md`. No new paper ingested.

### Premise 1: one bond per quark (cap 3) against one per strand end (cap 6)

The density web has 6 ports (`ckm_ket_vs_density_port_cap`, proved). If every bond uses p ports at each end, a nucleon's degree cap is 6/p. `bond_uses_one_pair` derives p = 2 (cap 3) from 3p = 6, i.e. from **K4 saturating all six ports of each nucleon**. The alternative p = 1 (cap 6, the strand-end cap V6) is the W6 reading, under which K4 uses at most half its ports (`BulkEdgeShare.half_share_alpha_half_used`). So the premise reduces to one fact: does K4 (4He) use all of the ports? **Result: derived from that single geometric reading of 4He; the reading is the missing premise.** It is not fitted to AME (4He = K4 is a geometric statement), but the 4He reading is also where the model sits at -37 %, so it should not be taken as confirmed by the binding.

### Premise 2: the maximum count wins when cycles cost binding

Exact numbers from the cycle-term audit give the marginal value of a bond: a bare added bond adds 1 ln[2]_q. The cycle correction, in units of ln[2]_q, is at most 0.031 at A = 3 and 0.097 in total at A = 4 under port rule P1 (L/ln[2]_q = 5.903 against 6; ~1.6 %). So at A = 3, 4 the gain of an added bond (1) is more than 10 times the cycle loss, and the maximum count is the energy minimum. For A >= 5 the cycle term has not been computed under P1 (K5 and up need strand placements). **Result: holds at A = 3, 4 with a margin of at least 10x; open for A >= 5.** The missing premise is a bound `cycle loss per added bond < ln[2]_q` for degree-capped graphs; I did not attempt a proof and no probe covers A >= 5.

### Premise 3: colour label on bonds (V3 against T3)

T3 follows from V3 plus one more fact: a bond joins strands of the same colour. Then each colour class is a matching, giving `|E| <= 3 floor(A/2)`. The corpus has no such fact: the ruled bond e = q - sigma is a Temperley-Lieb operator, colour-blind, and colour is not fixed to a strand position (prior-art review: "colour moves with the strand"). The only equivariant braiding on V7 is the TL braiding of the norm. **Result: not derivable from the corpus.** The missing object is a colour-matching rule for a bond. It changes 7Li from -24.7 % (V3) to -32.3 % (T3) and nothing at A <= 6.

### Summary

| Premise | Result | Missing |
|---|---|---|
| 1 cap 3 not 6 | derived from K4 saturating all ports | that reading of 4He itself |
| 2 maximum count wins | holds at A = 3, 4 (margin over 10x), open at A >= 5 | cycle loss per added bond < ln[2]_q for capped graphs |
| 3 colour label | not derivable | a colour-matching rule for a bond |

## Addendum 9: premise 2 at A = 5, 6 and the W6 backup for premise 1 (coordinator relay 2026-12-12 10:54Z)

Scope (a). Nothing wired. **Declared before reading any number below**, in this order: (P1) with bare cells and a one-pair-per-bond placement, every strand is used by at most one bond, the strand graph is a matching, and the readout is exactly n ln[2]_q for every A, so the cycle loss is zero; (P2) the only loss is the cell term, which depends on the cells of each nucleon and is at most about 0.1 ln[2]_q per nucleon-cycle at A = 3, 4; (P3) the exact trace at A = 5 (15 strands) and A = 6 (18 strands) with the corpus two-row machinery is not feasible in this container. P3 was a feasibility prediction made from the block sizes below, not an outcome I measured by running it.

**What exists.** The bare readout at A = 3 and A = 4 is exact: `he4_port_rule.out.txt` gives `R1 bare over/under 6.0000000000000` for the Tait K4 route (a cycle of four nucleons), and the K3 port-rule audit gives exactly 3 for all eight strand choices. This supports P1 at two sizes of nucleon cycle. The cell loss at A = 4 is 6 - 5.856 to 5.906 = 0.09 to 0.14 ln[2]_q over six bonds (about 1.6 to 2.4 % of the readout).

**What is not run.** `bond_word_cupcap_probe.TwoRow` builds dense two-row matrices. The largest block has dimension 1430 at 15 strands and 4862 at 18 strands, and the trace multiplies the full matrix by each letter of the word (a word of order 100 letters). That is of order 10^9 to 10^11 arb multiplications per block at 340 bits, which I did not attempt. A sparse vector-per-basis-state implementation (or a TL diagram state sum) would be needed. So premise 2 at A = 5, 6 is **neither confirmed nor refuted**; what is exact is that the bare part cannot lose binding for any matching.

**Reduction.** For premise 2 it therefore remains to show that the cell term per added bond stays below 1 ln[2]_q for graphs of degree at most 3. At A = 3, 4 the whole cell loss is under 0.15, so the margin is at least 6x per bond; for A >= 5 the cells of different nucleons interact only through the graph, and a nucleon of degree 3 has the same local structure as in K4. I have not proved that the corrections add. That non-additivity is the missing premise.

**W6 backup for premise 1** (K4 half used, one port per bond, degree cap 6). The count is min(C(A,2), 3A). It agrees with the ruled counts at A = 2 to 4, is the complete graph for every A up to 7, so 6Li has 15 bonds (+38.5 %) and 7Li 21 bonds (+58.0 %). It cannot be tested with the ruled bond: a bond that uses a single port is a single strand, which `BondPortNeutrality.bond_one_strand_not_neutral` excludes as a neutral bond, and the ruled bond e = q - sigma acts on a strand pair. So W6 has a count but no bond operator, and its count already overshoots 6Li and 7Li by more than the per-quark cap undershoots them.

| Premise | Result at A = 5, 6 | Status |
|---|---|---|
| 2 maximum count wins | bare part exact; cell part not run | open, needs a sparse trace |
| 1 backup (W6, cap 6) | count +38.5 %, +58.0 % for 6Li, 7Li; no bond operator exists | not derivable |

## Addendum 10: premise 2 at A = 5 on the ruled cup-cap bond (preregistered, scope a)

Probe: `computations/probes/cupcap_cycle_a56/` (preregistration committed first), Rust evaluator
`crates/qou-gg-eval/examples/cupcap_cycle_a56.rs` with a new `Cap` letter. Graph g5 (7 bonds), cells `ppnnn`.

| prediction | result |
|---|---|
| V1 K4 bare 6.0000000000000, pnpn over 5.8559204528535 | pass |
| P1 bare cells read L = 7 exactly | pass in all four variants (over/under, S1/S2) |
| P2 every bond gain dL_e > 0.5 | pass for over/S1: gains 1.011, 1.005, 1.001, 1.319, 1.309, 1.307, 1.001 |
| P3 total cell loss <= 0.3 | read as |7 - L| = 0.314 for over/S1 (L = 7.314, the cells ADD binding): fails by 0.014 |
| P4 loss independent of strand assignment (0.05) | FAILS: over/S2, under/S1, under/S2 give a negative total trace, so ln of the ratio is undefined |

Reading, scope (a): for one transport and one slot assignment the cycle terms do not destroy binding
(each bond still gains about 1 ln[2]_q, premise 2 holds there). But the result is not stable under the
assignment of strand slots or the over/under choice: three of four variants give a negative trace, so the
readout is undefined. The cell term is therefore not a small local correction independent of how bonds
attach, and premise 2 is NOT established at A = 5. Nothing wired, no row changes.
Not run: A = 6 (K3,3), which needs the compute thread's sparse trace (PR 13807, 330-364 s per word).
`kg-update-check.sh` and `precision-gates.sh` were not run (platform mount missing).

## Addendum 11: re-score with the merged bond readings (2026-12-19, scope a)

Merged since 2026-12-14: PR 15449 (every ruled bond's trace share is 1/[2]), PR 15454 and the consistency audit
`2026-12-18-bond-word-readings-consistency.md` (two consistent readings: E + R1 gives share 1/[2], P0 = E/[2] + R1
gives share 1/[2]^2). Deuteron bare value E0 ln[2]_q = 2.9532 MeV (n = 1 bond, tower unit); AME 2.2246 MeV.

| factor on the bare value | value | B (MeV) | error vs AME |
|---|---|---|---|
| none (ruled bond e) | 1 | 2.953 | +32.8 % |
| share 1/[2] (E + R1) | 0.4973 | 1.469 | -33.98 % |
| share 1/[2]^2 = tr P0 (P0 + R1) | 0.2473 | 0.730 | -67.17 % |
| 1 - tr P0 = [3]/[2]^2 | 0.7527 | 2.2229 | -0.074 % |

Neither merged share multiplies the bond reading into agreement. One identity is new: tr P0 = 1/[2]^2 = y_(1,1) and
y_(2) + y_(1,1) = 1, so the earlier y_(2) weight (the only one within 0.1 %) is the trace of 1 - P0, the complement
of the normalised bond idempotent, i.e. the weight of the sector the cup-cap annihilates. Why a bond's binding sees the
complement 1 - P0 and not P0 is not derived (the same spin-versus-isospin question, G5). Reading, scope (a); nothing
wired, rows unchanged. Comparisons belong in Vol III Empirics; no measured value enters Vol I.

## Addendum 12: why the complement 1 - P0? Spin-triplet channel weight (2026-12-19, scope a, Reading)

Literature first. Kauffman-Lins and Jones-Wenzl: for two strands the second Jones-Wenzl projector is
f_2 = 1 - e/[2] = 1 - P0, projecting onto the spin-1 (symmetric, dimension [3]) summand of V (x) V; P0 projects
onto the spin-0 summand. Its Markov trace is [3]/[2]^2 (= y_(2)), classically 3/4 = (2S+1)/4. Standard nuclear
physics (Bethe-Peierls 1935; Wigner SU(4) supermultiplets): the deuteron is the S = 1, T = 0 channel and the S = 0
channel is unbound.

Reading: the weight is the statistical weight of the channel that can bind. For two strands carrying spin, a random
pair is in the bound (triplet) channel with weight tr f_2 = [3]/[2]^2, the q-deformation of 3/4; the singlet
channel (weight tr P0 = 1/[2]^2, classically 1/4) does not bind. That reproduces the 0.7527 factor with no new
constant, and it is the strand-label-(2) "spin" reading the owner chose first.

What is not derived: (i) the premise that only the triplet channel binds is an experimental fact, not a statement of
the model, so it cannot enter a proof; (ii) the bond operator e annihilates the triplet (eigenvalue 0 on the sector
(2), [2] on (1,1)), so the ln[2] bond reading comes from the singlet part while the weight comes from the
triplet part; combining them needs the premise "bond reading times the weight of the complement channel", which is
the Reading above and nothing more. Isospin reading (weight tr P0) stays at -67 %. Nothing wired.
