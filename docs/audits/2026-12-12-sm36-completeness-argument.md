# Is the list of 36 operator classes complete? Three routes, and what each proves (2026-12-12)

Scope (a): a survey and a precise statement of what is missing. Nothing is wired, nothing is labelled Derived, no measured value enters any statement. Literature figures below are **recalled from memory, not re-fetched** (a search this session returned no readable snippets); they are orientation, not inputs.

## Answer first

1. **No theorem says the 36 are all the symmetry-admissible QOU operators.** The corpus proves one narrow thing: the flat, single-doublet, d ≤ 4 slice (Rows 1-27) equals the 27-term massive-neutrino Standard Model list. That is a comparison of two finite lists inside a hand-written inductive type (`QouOperatorClass`, 35 constructors, `StandardModelCompletenessAndObstructions.lean`). The type is the catalogue; Lean checks the catalogue against itself and against the SM list. It does not check the catalogue against an independent enumeration.
2. **Rows 28-35 come from the tower and the vertex operators, but the tower argument is an index, not an exhaustion.** Rows 30-35 carry labels `K[n; ...]` (Kron-Schur arity n) and `D[k, ±; ...]` (derivative order k, bar-parity ±). The proved statements (`prop:vertex-operator-path-action`, `prop:vertex-operator-kron-tower`, the tower lemma of `2026-12-03-knot-operators-tait-graph-tower.md`) say the operators *act* on every Bratteli path and Kron level. Nothing says that every operator of the tower is one of K[2], K[3], D[1,+], D[1,-], D[2,+]. K[n] for n ≥ 4 and D[k] for k ≥ 2 are not shown empty or redundant. The vertex-operator-to-tower join is itself still `conj:vertex-operator-tower-graph` (bean `qou-vtg1`, proved only under the named hypothesis `BlockCentreScalar` and Markov values), and the forces catalogue (PR 13815) records the weak, strong-gluon, Z, Higgs-vertex and gravity cells as gaps.
3. **A (co)homological or Hilbert-series dimension count is the right shape of argument, and it is not yet available.** It needs three things the corpus lacks: an explicit graded ring of gauge-invariant operators, a rule for removing equation-of-motion and total-derivative redundancy, and a statement that the QOU catalogue is that ring's basis. With the first two supplied from the literature the count can be run; the third is the actual completeness claim.
4. **Does a count reproduce 27 + 8 + 1?** Not as stated. The 27 are *classes* (one kinetic term per multiplet, one gauge current per multiplet, one Yukawa class), not independent operators. A Hilbert series counts independent operators and gives different numbers (see section 2). So "27 + 8 + 1" and "Hilbert-series count" are different quantities. They can be compared only after a map from classes to counted operators is fixed.

## 1. Route A: effective-field-theory operator bases (literature)

- Buchmuller and Wyler 1986: the first dimension-six classification, with redundancies.
- Grzadkowski, Iskrzynski, Misiak, Rosiek 2010 (Warsaw basis): a minimal set, 59 independent operators at d = 6 for one generation (B-conserving, counting the hermitian-conjugate partner where applicable), 2499 for three generations. Recalled.
- Lehman 2014, Henning, Lu, Melia, Murayama 2015-2017 (Hilbert series): count independent operators by solving a *group-theory* problem, `H(φ, D) = ∫ dμ_G(g) (1/P(D,g)) PE[Σ φ_i χ_i(g)] + ΔH`, where the Haar integral gives gauge invariants, `1/P` removes total derivatives (momentum conservation), and the conformal-character bookkeeping removes equation-of-motion terms. Their count at d = 5 is 2 (Weinberg and its hermitian conjugate) and at d = 6 reproduces the Warsaw number. It is a theorem about the **SM field content**, given that content as input.
- What this proves in EFT: for a *fixed field content and gauge group*, the list of independent operators at each dimension is finite and computable, hence complete for that content. The content is the premise.

## 2. Route B: a Hilbert-series count for QOU

Premises a completeness theorem would need:

- (P1) The field content: the 16-state Λ^even K^5 (six Weyl multiplets, dimensions 6, 3, 3, 2, 1, 1), already a Lean theorem (`even_exterior_k5_weyl_count_16`, with anomaly vanishing).
- (P2) The gauge group acting: `G_SM`, or the categorical gauge action groupoid.
- (P3) A one-doublet Higgs (flat slice only).
- (P4) The Molien-Weyl integral over `G_SM` with the Lorentz group, with total-derivative and EOM removal as in the literature.

What it would give: the number of independent operators at each dimension. The SM single-generation d ≤ 4 count is the content of the 27 only after identifying classes with counted operators; the d = 5 count (2) matches the corpus statement that the Weinberg singlet is unique at 2d = 10 (`exhaustive_matter_higgs_singlets_d4_and_d5`, a decidable check over 432 tuples, which is the same calculation as a Molien count restricted to monomials without derivatives).

What it does **not** prove: that QOU has no operators outside the SM-content ring. Rows 28-35 are exactly the operators that live outside it: a second doublet, arity-2 and arity-3 Kron-Schur couplings, local-q derivatives, Reeb KMS terms. A Hilbert series over (P1)-(P3) cannot count them, because they are not polynomials in (P1)'s fields; they come from the tower structure (more strands, derivative in q).

## 3. Route C: a (co)homological dimension count

The owner's suggestion. Two versions, and what the corpus already has:

- **Calibration count (exists).** `QOU.Mass.calibrations_eq_cohomology`: three calibrations equal the three real degrees of freedom of H¹(Bring) = 2W. That is a count of *free parameters*, matched to a cohomology rank. It is not a count of operators.
- **Operator count (does not exist).** The analogue would say: operator classes are in bijection with a graded piece of a cohomology or Hochschild-type invariant of the Hecke tower, e.g. H^k of the ring of gauge-invariant elements, and the dimension of that graded piece is 36. Prerequisites: (i) a chain complex of operators with a differential whose cycles are EOM-and-IBP-reduced operators (the EFT analogue is the Koszul or BRST complex; in Hilbert-series language, the 1/P(D) factor is the Euler characteristic of that complex); (ii) a proof that higher cohomology vanishes in the range of interest; (iii) a computation of the Euler characteristic at each grade. Item (i) is not in the corpus. Item (ii) is the content of the completeness claim.

Honest reading: the dimension count is the same completeness statement as Route B, relocated into a different language. Its virtue is that vanishing of higher cohomology would turn the open "no further K[n], D[k]" into a single statement.

## 4. Route D: the tower and vertex-operator argument (the owner's recollection)

What exists, and what it assumes:

| Piece | Where | Proves | Assumes |
|---|---|---|---|
| Tait-graph tower lemma | `2026-12-03-knot-operators-tait-graph-tower.md` | stabilisation adds exactly one edge; core is level-independent | nothing measured |
| `prop:vertex-operator-path-action` | PR 13373 | modes act on every Bratteli path module and keep the level | Hecke tower at generic q |
| `prop:vertex-operator-kron-tower` | `MarkovKron*.lean` | zero mode commutes with Kron elimination through old strands; new-strand defect closed form | Markov property of the expectation |
| star formula at every level | `VertexOperatorTowerStar.lean` | `E_n(e_μ α⁻¹) = Σ Δ⁻¹ w e_μ`, w = y_λ/y_μ | `BlockCentreScalar` (discharged from matrix units), trace-compatible expectation, Markov values |
| obstruction for σ_n, n ≥ 2 | same | the star formula fails except at d = 2 | none |

Does it close the 36? **No.** It shows the vertex operators act on the tower. For exhaustion it would need: every symmetry-admissible operator factors through some vertex-operator mode acting at some tower level (surjectivity), and the set of (level, mode) pairs yielding independent operators is finite and equals the catalogue (finiteness). Neither is stated. The obstruction above shows that for n ≥ 2 new-strand pivots do not reduce to the level-one weights, which points to *more* operators at higher levels, not fewer. The "full-tower incompleteness of SM-27" proposition (`qou-full-tower-uv-and-curved-incompleteness-of-sm27`) is a statement of incompleteness of the SM list, not completeness of the 36.

## 5. What a completeness theorem needs, stated precisely

Let `R` be a commutative ring, `A_n` the ring of `G`-invariant (Hecke-tower) operators at tower level n and derivative order k, graded by (n, k, dimension d), and `I ⊆ A` the ideal of EOM and total-derivative redundancies. Completeness is the statement

    for every (n, k, d): dim (A / I)_(n,k,d) = number of catalogue classes at (n, k, d),

together with: the catalogue has no classes outside the support. Missing inputs, in order of cost:

1. An explicit definition of `A` and `I` for the Hecke tower (the corpus has the Bratteli and Kron pieces; no ring of invariants over the gauge groupoid).
2. A finiteness theorem (vanishing outside a finite set of (n, k, d)).
3. A symmetry principle selecting "symmetry-admissible", stated as a condition on `A` rather than on a list. Today admissibility is decided by whoever writes the row.
4. The flat slice at d ≤ 6: needs the Hilbert series over (P1)-(P4) at d = 5, 6. Computable from the literature (d = 6 should give the Warsaw number), but the corpus catalogue has **no d = 6 rows except Row 31** (one four-fermion contact), against 59 in the Warsaw basis for one generation. So the flat slice is **not** complete at d = 6 in the EFT sense; either those operators are excluded by a QOU symmetry (to be shown) or the catalogue is a sub-list by design. That is the sharpest concrete finding here.

## 6. Lean

No statement was added. The only exhaustion class already in Lean is `PhysicsSmCompletenessAgainstQouQuestion`, which carries a `ℕ`-valued bookkeeping field equal to a filter length on the same inductive type. A class over a commutative ring that states the graded-dimension equality of section 5 needs `A` and `I` defined first (item 1), so writing a class now would be either vacuous or a restatement of the Lean list. Left as a named gap rather than a placeholder.

## 7. Recommendation (judgement, not a finding)

Treat "36 = complete" as an unproved scope claim. Cheapest next step that adds information: run the Molien-Weyl count over (P1)-(P4) at d ≤ 6 for one generation, compare to the catalogue row by row, and record which Warsaw operators QOU does and does not contain. If QOU lacks most of the 59, state that the catalogue is the "symmetry-selected" subset and name the symmetry; that is what would turn 36 into a theorem. If nothing is done: the 27 stay a proved comparison with the SM list, rows 28-36 stay catalogue entries, no text changes.

Beans and PRs to link: SM-36 audit PR 13817; forces catalogue PR 13815; `qou-vtg1`.

## 8. Follow-up: the d ≤ 6 comparison and candidate selecting symmetries (2026-12-12)

Scope (a). Preregistered here before any further step; nothing wired, nothing Derived, no measured value enters.

**Figure re-fetched.** Henning, Lu, Melia, Murayama, arXiv:1512.03433 (ar5iv page, fetched this session): the one-generation total counts, **including hermitian conjugates**, are **2 at d = 5 and 84 at d = 6**. The page text did not give the three-generation d = 6 figure or the baryon-number split (the fetch covered the first 100000 of 120150 characters; the remainder was not read). The "59" in section 1 is the Warsaw-basis number in a different convention (hermitian conjugates not double-counted); it is **recalled and not re-fetched**, so do not compare it with 84 directly. Section 1 and the recommendation in section 7 should be read with 84 (one generation, h.c. included) as the checked number.

**The count was not run here.** I did not run a Molien-Weyl integral; I used the published totals. A first-principles run over (P1)-(P4) remains the next step and would check the literature number against the corpus field content (no right-handed-neutrino operators are in the 84).

**Row by row, d ≥ 5.**

| Dimension | Literature (one generation) | Catalogue rows | Match |
|---|---|---|---|
| 5 | 2 (Weinberg and h.c.) | Row 30 (neutral Kron-Schur, Weinberg form); also `exhaustive_matter_higgs_singlets_d4_and_d5`: unique Δ L = +2 singlet | consistent |
| 6 | 84, in the Warsaw classes X³, H⁶, H⁴D², ψ²H³, X²H², ψ²XH, ψ²H²D, ψ⁴ (class names recalled) | Row 31 (one four-fermion Pati-Salam contact), Row 32 (3-body contact, not a field operator of this kind) | **one catalogue class against eight literature classes**, none of the other seven present |

The catalogue counts a class as one row, the literature counts independent operators, so "1 against 84" is not a like-for-like ratio; "1 class against 8 classes" is the fairer reading. Either way **the catalogue is not the full d = 6 SM-EFT list**, and nothing in the corpus says it should be.

**Candidate symmetries or principles that could select the rows.** These are candidates only. None is tested here, and none is claimed to produce the list.

| Candidate | Where in the corpus | What it would have to forbid at d = 6 | Check that would test it |
|---|---|---|---|
| Convention-D vanishing, y_(1³) = 0 (no antisymmetric third row) | `ocneanuWeight_conventionD_eq_zero_of_three_rows`, sorry-free | operators needing the alternating block | does each missing Warsaw class factor through the (1³) block? |
| Weak doublet of rank 2, self-dual | `WeakDoubletTLBraid.lean` (rank 2 is a premise) | operators with more than two doublet lines per vertex | count doublet lines per missing class |
| Kron-Schur arity cap (K_4 cumulant ends the tower) | Rows 30-32 labels | arity ≥ 4 couplings | state a theorem that K[n], n ≥ 4, reduces |
| Bar-parity (even/odd under q ↦ q⁻¹) | Rows 34-35 | operators of the wrong parity | assign parity to each Warsaw class |
| Triality, Δ(3B) = 0 | Row 31 | B-violating d = 6 operators (these are part of the 84) | remove B-violating ones from the 84 and recount |
| Strand-count bound at fixed tower level | tower lemma | operators needing more strands than the level provides | map each class to a minimum strand count |

**Preregistered tests (not run).** T1: factor each of the eight Warsaw classes through the convention-D block structure; pass if the classes the catalogue omits all vanish there, with exact equality and no fitting. T2: remove B-violating operators from the 84 and report the remainder against the catalogue classes. Report negatives. A selection that works only after tuning which rows to keep is selection against the target and counts as a failure.

## 9. Results: the no-derivative Molien count, T1 and T2 (2026-12-12)

Files: `computations/probes/sm36_completeness/{PREREGISTRATION.md, molien_nod.py, molien_nod.out.txt}`. Scope (a). Exact integer arithmetic, no float, no measured input.

**What was counted.** Gauge-invariant Lorentz scalars built from the corpus field content (Q, u^c, d^c, L, e^c and their conjugates, one Higgs doublet, no nu_R), with **no derivatives and no field strengths**, one generation, by the Weyl alternating sum over SU(3) x SU(2)_L x SL(2)_L x SL(2)_R, hypercharge zero. In this sector there is no equation-of-motion or total-derivative redundancy, so the count is of independent operators. Dimension d = (2d)/2.

| d | count | content |
|---|---|---|
| 1 | 0 | H alone |
| 2 | 1 | H†H |
| 3 | 0 | no gauge-invariant fermion bilinear |
| 4 | 7 | (H†H)² (1) + Yukawa-type ψ²H (6) |
| 5 | 2 | Weinberg and h.c. |
| 6 | 45 | H⁶ (1) + ψ²H³ (6) + ψ⁴ (38) |

**Preregistration outcome.** The d = 5 prediction (2) held. The d = 4 prediction was **wrong**: I predicted 6 and the count is 7, because I omitted (H†H)² from the prediction. The six Yukawa-type terms are present. Recorded, not edited.

**Cross-check against the literature total.** The d = 6 total of 84 (arXiv:1512.03433, fetched) minus the 45 counted here leaves 39 in the derivative and field-strength classes. Summing the Warsaw one-generation class sizes as I remember them gives 4 (X³) + 2 (H⁴D²) + 8 (X²H²) + 16 (ψ²XH) + 9 (ψ²H²D) = 39. The class sizes are **recalled, not fetched**, so this agreement supports the count but does not prove it.

**T2 (remove baryon-violating terms): result, negative for triality as a selector.** All 8 baryon-violating d = 6 operators are in ψ⁴, so 84 − 8 = 76 baryon-conserving operators remain. The catalogue contains one d = 6 class (Row 31). Triality (Δ(3B) = 0) therefore removes 8 of 84 and leaves 76; it does not select the catalogue. Of the 38 four-fermion operators, 30 conserve baryon number.

**T1 (factor the Warsaw classes through the convention-D block structure): not run.** It needs a map from a Warsaw operator class to a Hecke-algebra block (which isotypic components of H_n(q) a given Lorentz and gauge structure projects onto). That map is not in the corpus, and inventing one would be selection against the target. So no result is claimed, and the candidate "y_(1³) = 0" remains untested.

**What this does and does not show.**
- It shows the SM-content operator ring is computable from the corpus field content, and that at d ≤ 5 it equals the catalogue's flat slice exactly (7 + 2 terms, the same ones the Lean `exhaustive_matter_higgs_singlets_d4_and_d5` enumerates). That is the first independent check of the catalogue against a Molien count rather than against its own list.
- At d = 6 the catalogue holds 1 class against 45 counted no-derivative operators (84 with derivatives and field strengths).
- It does **not** show that QOU has operators outside this ring. The 8 beyond-SM rows are not in the SM-content ring by construction.

**Caution on a related claim in circulation.** An agent log pasted into this thread says that adopting all 36 terms gives "0 new calibrations, 0 fitted parameters" and cites `k_H = 2` "selected by m_b". Selecting the discrete threshold index k_H because it reproduces the b-quark mass is selection against the target under the NO-FITTING rule, whatever the continuous-parameter count. Separately, a better fit with more rows is not evidence that the row list is complete; completeness is the graded-dimension statement of section 5. I have not checked the log's other numbers.

## 10. T1 again: can the corpus supply a Hecke-block map without a free choice? (2026-12-12)

Scope (a). Preregistered here, before scoring: the map from an operator's gauge structure to a Hecke block is to be taken only from a corpus statement; if none exists the result is "needs a free choice", and no score is computed.

**What the corpus supplies.**
- Weak doublet V: rank 2, self-dual, axiom 5; End(V ⊗ V) is two-dimensional, so V-lines live in the two-row (Temperley-Lieb) quotient, and rank 2 is equivalent to convention D, y_(1³) = 0 (`2026-12-06-weak-doublet-rank-derivation.md`, T10, T14).
- Colour W: a separate rank-3, non-self-dual datum, N34, **not derived**, with Λ³W = 1 and Hom(1, W ⊗ W) = 0 (same audit, "What the axiom is").
- Particle words: every particle word lives on 3 strands in H₃ (forces catalogue section 6g), and the pair matrix cannot see charge, flavour or colour (section 6d: "the split is input, not output").

**What follows (an argument, not a computation).**
1. *Weak lines add no selection.* Every SU(2)-invariant built from doublet lines is already spanned by the two-row blocks (Schur-Weyl for SU(2)), so "y_(1³) = 0 / rank 2" removes **no** SU(2)-invariant operator. T1 for the weak doublet is vacuous: it cannot exclude any Warsaw class.
2. *Colour is where a three-row block would matter.* A colour singlet with 3B ≠ 0 (the ε_{ijk} contraction, the 8 baryon-violating d = 6 operators) needs the antisymmetric three-row block of the colour fundamental. Whether that block is present in QOU is the question of whether colour W is a Hecke fundamental of H_n(q) with y_(1³) ≠ 0, or sits in the two-row truncation. The corpus's convention D concerns the **Markov-trace weights of the decay channel**, and N34 is the colour datum. Identifying the two towers is an **unforced choice**; the corpus does not make it.
3. *Consequence.* The only operators T1 could exclude are the 8 baryon-violating ones, and T2 already shows that removing those leaves 76 of 84.

**Result: T1 cannot be run without a free choice, and where it could be run it is vacuous or reduces to T2.** No score was computed. The honest status of "convention D selects the catalogue" is: not supported (weak sector), undetermined (colour sector, pending N34).

**What would change this.** A derivation of the colour W rank and its block structure from the axioms (N34), or an owner ruling on which tower carries colour. Either would let a map be fixed and T1 preregistered on it. I have not proposed one, because choosing it by what makes the catalogue come out is selection against the target.
