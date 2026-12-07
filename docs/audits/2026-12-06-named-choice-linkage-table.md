# Linking the named choices (N table) to the results of 2026-12-05/06

Issue #12503. Scope (a): a proposal document. **No N row, number, Lean file or witness is changed.** Any register edit needs the owner (ask-owner rule). Register read on `main` `43d28fe6d`: 26 active rows counting the merged pairs, N1 to N45. Labels: **Verified** (read in a merged file or PR body), **Reading** (an argument), **Speculative** (marked; do not wire). Measured values appear only as comparison context, never as a premise.

## 0. Literature and corpus first

The register's own dependency map (`2026-12-05-named-choices-dependency-and-consolidation.md`) already shows that "Rests on" means *stated in terms of*, not *implied by*. The links below are therefore of three kinds, each with a different burden: **same-quantity** (two rows are one quantity seen twice), **constrains** (a proved result limits what a row can be), **screen** (a proved exact test that a row's variants must pass). Results read: PRs 12417, 12419 (open), 12423 (open, via body), 12425, 12446, 12448, 12478 (open), 12481, 12483 (open), 12487 (open), 12489, 12491, 12494, 12498, 12499 (open), 12502, 12401 (open). **Unverified:** the one-sided weak vertex `(1+o)^-2` and `conj:one-sided-vertex-normalisation` are cited by the coordinator; I found no file or PR body defining `o` on `main` or in #12419, so every link through it is marked *pending the neutron thread's text*.

## 1. Linkage table

| ID | Rows | Kind | Shared quantity or class | Evidence | Confirming test |
|---|---|---|---|---|---|
| L1 | **N44 with N13** | same-quantity | Markov parameter `z_D = q^3/(q^2+1)`; bulk edge share `s = z_D` | N44 text says the bulk limit is N13's `z`. #12494: `z_D/tau(e) = q^2` exactly; the residue is "Markov stabilisation restated". #12423: `z_D = q^{1/2} theta_{1/2}/[2]`, forced by the TL-quotient Markov trace. #12417: `z_D = q^2/[2]_q` | Verified. Test: show N44's bulk branch is N13 applied to the edge cell (a one-line Lean statement over `[CommRing R]`); the only content left in N44 is the few-cell end `s -> 1` |
| L2 | **N13, N33, N45(b)** | same-quantity | the two neutron cells: `-486 ppm` Markov-normalisation tower cell and `+177 ppm` per-state cell | #12419 reconciles them; #12489 section 1b: the cells are about 350 and 950 times the experimental floor | Verified. So they are structural (model) differences, not calibration. Test: write both cells as `N33(norm) / N33(per-state)` over one shared trace and check the ratio is a rational function of `q` |
| L3 | **one-sided weak vertex (proposed row) with N13, N33, N45(c), N9** | constrains | `(1+o)^-2` multiplier on the scored `Q_beta`; sign of `Tr(sigma^-1 a)` (N45(c)) | #12419: the whole `m_n` offset is the scored `Q_beta` excess; coordinator relay | **Pending the neutron thread's definition of `o`.** Test (screen, exact): classify the vertex factor by bar parity under `q -> q^-1` (rule of #12417). If bar-odd it rests on N32 as well |
| L4 | **N43 with N45 and the framing grading** | screen | bar parity of the spin-orbit coupling | #12423: twist-derived coupling must be bar-odd; `tanh(lambda/2) = (q-1)/(q+1)` and `(q-1)/4` are bar-odd. N43 text: the premise `(q_0-1)/2` is not | Reading. Exact test: apply `q -> 1/q` to each N43 reading (a) to (d): `(q-1)/(q+1)` goes to its negative exactly; `(q-1)/2` goes to `-(q-1)/(2q)`, which is not minus itself. Cheap, no data |
| L5 | **N18 with N3, N5 and the lepton folds** | constrains | split-union product `(wp*wm)^k`; class `LeptonSlotRestart` | #12499: over any `CommRing R` the fold product splits core times lepton; `take 6 = borromeanFold`, `drop 6 = shiftFold 3 leptonFold`; `LeptonSlotRestart` is a hypothesis class with no instance, implied by `FoldSlotShift` | Verified (Lean, conditional). The split is N18 (piece locality on `sqcup`) at the word level. Test: derive `LeptonSlotRestart` from N18 plus N24 (vacuum form); if it fails the class is a new choice and must be registered |
| L6 | **N29 with the associator result** | constrains | gauge invariance of traces | #12483: braid defect in `H3(q)` is exactly zero and traces are gauge invariant; N29 already carries a "ζ is a gauge" note | Verified (scope (a)). Consequence: N29 and the associator cannot move any trace row (Q_beta, c_3, mass, binding). Only non-trace quantities (open-path holonomy, `KZPullbackGenerators` n=3, bean qou-undc) can see N29. Test: one open-path quantity with and without ζ |
| L7 | **N40 with the proton 12** | same defect class | selection against the measured value | N40 text: "selected against the measured value". #12491: the proton 12 is labelled a fit, with two-pin accounting (exact-fit constant `11.99955224 = 12 - 4.478e-4`) | Verified. Proposal: register both as "selected against measurement" (not choices). #12481: 12 folds = 6 core + 6 lepton is q-independent and hits 0 of 84 trials, so the lepton word (N5) must **not** be linked to the proton 12 |
| L8 | **N21 (retired, energy unit), N33, ACCURACY 1b** | constrains | `U = m_e/f`, `f = q^2(q^2-1)/(q^4+1)`; `Q_beta(n)` as comparison only | N21 row; #12489 | Verified. The error floor says the calibration `m_e` cancels in `Q`, so no N row can be repaired by moving `m_e` or `q_0` (also #12419: `q* = 1.371` needed) |
| L9 | **N30, N33, N34 and the weak braid parameter** | open | which braid parameter the weak sector uses | Memory of PR 11956 (closed): if weak also uses `t^3`, the two mixed pair channels coincide | **Unverified**: not re-read here. Test: compare the pair-channel eigenvalues at the colour and weak parameters |
| L10 | **N12, N15, N34 with the W12 star and Bring work** | speculative | the number 12 and `Z/5` | #12478: Smith form `diag(1,1,1,5)`, `H_1 = Z/5`, Seifert not hyperbolic, no ideal triangulation. #12401: 12 branch points = icosahedron vertices; the Hopf `U(1)` is not a symmetry of Bring | **Speculative; numerology risk** (the 12 recurs in the proton identity, the folds, the branch points and W12 with no shown common cause). Test: none proposed. Do not link without a stated map between the 12s |
| L11 | **N31, N5, N26 with the framing grading** | screen | central content sum `C`; twist = framing up to a scalar | #12423: `2C = n(n-1)/2 + m(m+2)/2 - 3n/2` on 439 two-row cases; chiral step is the bar involution, not a grading step | Verified for two-row shapes. Test: check the annular labels of N31 (meson `A_1^2 + hA_2`, electron `A_1A_2 + hA_3`) have the same `C` mod the twist |

No link found, checked against the register text: the **c_3 re-baseline and retirements** (#12448, #12498, #12502) and the **Kashaev readout** (#12446) do not appear in any N row, so they add no edges. The survey (#12487) is a list, not a result.

## 2. Graph (rows as nodes; arrows read "constrains or is the same quantity as")

```mermaid
graph LR
  N13 ---|L1 same| N44
  N13 ---|L2 cells| N33
  N45b[N45 b,c] ---|L2,L3| N33
  N33 --- NEW[one-sided vertex: proposed]
  N13 --- NEW
  N32 -.->|L3 if bar-odd| NEW
  N43 ---|L4 bar parity| N45
  N18 ---|L5 split product| N3
  N18 --- N5
  N24 -.->|L5 test| LSR[LeptonSlotRestart]
  N29 ---|L6 trace blind| TR[trace rows]
  N40 ---|L7 fit class| P12[proton 12]
  N21 ---|L8| N33
  N12 -.->|L10 speculative| W12
```

## 3. Proposed edits (not made; owner decides)

**Status of the vertex row (owner, 2026-12-06):** the one-sided weak vertex factor `(1+o)^-2` (PR 12419, Conditional) is the working premise unless compute or Lean fails drastically. Its register row is added by the neutron thread after this PR merges; the `o` notation row by the formal-group thread (PR 12505). Links L2 and L3 are read with that premise; L3 stays pending the definition of `o`.

1. **Add `Q_beta`-sector rows' dependency.** In the "Rests on" of the proposed one-sided-vertex row put N9, N13, N33, N45; add N32 only if the bar-parity test (L3) says odd. The neutron thread proposes the wording; this document supplies the downstream list so the register is edited once.
2. **Downstream rows of the vertex or `Q_beta`** (every row that scores or reads them): N33 (defined as the difference), N30 (colour factor in the labelled mass), N32 (antiparticle readout), N11 (two-nucleon bond, via the neutron/proton cells), the accuracy rows `Q_beta`, `m_n`, `Delta_pn`, `tau_n`, `g_A/V_ud` and the beta rescore (#11266, #11279), and ACCURACY section 1b. Each is Conditional on the new row, as for N30 to N33.
3. **N44:** add "the bulk branch is N13 (L1)" to the row so the choice is only the few-cell end.
4. **N40:** relabel as a selection against measurement, with the proton 12 (L7).
5. **N5/N18:** record `LeptonSlotRestart` as a candidate named choice unless L5's derivation succeeds.
6. **N43:** add the bar-parity classification of its four readings (L4) as an exact column.

## 4. Strongest three

1. **L1**: N44's bulk edge share is N13 restated; the only free content is the few-cell end.
2. **L2/L3**: the `-486` and `+177 ppm` neutron cells are one N13/N33 choice read two ways, far above the calibration floor, and the new vertex row belongs on the same chain.
3. **L4**: bar parity gives an exact, data-free screen on N43's four readings.

Not done: no Lean written, no row text changed, L9 and L3 await sources.

## 5. Leads from the Gibbs survey (PR 12546, unmerged; relayed by its thread, not re-read here)

| ID | Rows | Kind | Lead | Status |
|---|---|---|---|---|
| L12 | N32 | supports | `q <-> 1/q` swaps the Gibbs weights `p+`, `p-`, so antiparticle weights are Gibbs at `1/q` | Reading; pending 12546 |
| L13 | N15 | constrains | Gibbs on `V_1` is `q/[2]`, not `1/2`, consistent with the 12-05 audit | pending 12546 |
| L14 | N13 | third route | Markov property forces pivotal `D`, `z_r = q^r/[r]` for `r = 2,3,4` | pending 12546 |
| L15 | N33, N34 | no link | pivotal structure does not flip with braid sign; rank stays an axiom | pending 12546 |

None applied to the register; add after 12546 merges and the claims are re-read.

## L5 test result (2026-12-07): the lepton slot restart does not follow from N18 and N24

Thread "Strangle the mass-tower named choices N16 to N25". **Negative (scope b): proved.**
`LeptonSlotRestart Traced` is a hypothesis on which fold chains are traced; N18 and N24 are
hypotheses on the mass functional and do not mention `Traced`, so they cannot imply it.
`QOU/BraidsAndKnots/LeptonSlotRestartIndependence.lean` (axioms: `propext` only) shows the class
has content of its own: the predicate "alternating and at most four folds" traces the strip and obeys
the orientation law (`stripOnly_strip`, `stripOnly_faithful`) but fails the restart
(`not_leptonSlotRestart_stripOnly`). What N18 does give at word level is the fold-product split
(`foldProduct_betaFinalFold_split`, any commutative ring), which is unchanged.

So the restart stays a hypothesis. It is already implied by the open conjecture C-FW1
(`FoldSlotShift`, `leptonSlotRestart_of_foldSlotShift`), so it need not be a new named choice:
it can be recorded as part of C-FW1. **Ruled (owner card 2026-12-07 ~02:04Z, "Apply both")**: filed under C-FW1; no new named choice.
