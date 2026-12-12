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
