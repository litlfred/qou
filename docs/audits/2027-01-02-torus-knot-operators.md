# Which torus knot operators are active, and can they account for [9][10]?

2027-01-02. Research note, draft. Work item `qou-flv1`. No page, number, choice or definition changes.

**Asked by** the owner, 2027-01-02, relayed by swarm manager #2, verbatim: *"what torus knot opeartors are active..."* and *"can they accoutn for [9][10] or [3][3][2][5]?"*.

## 1. The rule for the network question, written before any count with weights

Question: is there a network, fixed by Bring's surface or by the datum (V, W, L) without a choice, whose weighted tree count or conductance is `[9][10]` or `q[9][10]`?

- **T1 (networks from the surface).** Allowed are the vertex graph of the regular map {5,4} on Bring's surface and that of its dual {4,5}. They are fixed by the surface and its full symmetry.
- **T2 (weights).** A weight on the edges counts as free of choice only if every symmetry of the map keeps it.
- **T3 (readings).** Two: the weighted number of spanning trees, and the conductance between two vertices.
- **T4 (target).** `[9][10]` and `q[9][10]` as Laurent polynomials in `q`. Agreement at one value of `q` does not count.
- **T5 (datum).** For (V, W, L) I know of no network that the axioms name. If I find none, the answer is "not named", and I do not build one to fit.
- **T6.** A negative result is reported as it is. No other network is tried because of the result.

**Known before this was written:** the unweighted tree counts of the two graphs, `2²⁵ 3⁴ 5³ 7⁴` and `2²⁵ 3⁴ 5⁷` (Lean, `bring_spanningTrees`, `bringDual_spanningTrees`). So a negative outcome was to be expected.

The rule was committed in 84eb147856 before the work below. Section 5a answers a later addition: *"like total/product tubal reeb rotations per strand?"* (owner, relayed the same way).

## 2. Answer

1. **Between two different strands only full turns act:** `T(2,2)`, `T(2,4)`, `T(2,6)`, ... Each of them returns both strands to their places. For `V` and `W` such a turn is the identity, because the two do not see each other; with charges it is one number. For three different strands it is `T(3,3)`, `T(3,6)`, ... The torus *knots*, `T(2,9)` and `T(3,5)` among them, move every strand to another place. As operators on a state they need strands of one kind.
2. **With links counted, genus 4 has four members, not two:** `T(2,9)`, `T(2,10)`, `T(3,5)`, `T(3,6)`, with 9, 10, 10 and 12 crossings. Of these only `T(2,10)` and `T(3,6)` act between different strands. Such a torus braid always has an even number of crossings, so 9 never occurs there.
3. **Can they account for `[9][10]`?** The two-strand links of genus 4 give `[9]` and `[10]` as values of one invariant, the Alexander polynomial at `t = −q²`. That is tidier than N76, which reads two crossing numbers. They are also there as operators: for the crossing without its scale, a braid minus its mirror image is `h[9]` for `σ⁹`, and `±h[10]` for `σ¹⁰` (section 4). The book has this already, for `T(2,9)` and `T(3,5)`, on the symmetric part. But this holds for every number of crossings. Nothing forces 9 and 10, the two strands, the product or the factor `q`, and counting full turns gives 10 and 6, not 9 (section 5a).
4. **`[3][3][2][5]` at one `q` is not `[9][10]`.** Among positive `q` they agree only at `q = 1`.
5. **No network from Bring's surface gives it** under the rule of section 1. For (V, W, L) I found no network that the axioms name.

So nothing here derives `1/α = q[9][10]`.

## 3. Check of the statements sent by the swarm manager

"Confirmed" means proved or recomputed here, not taken over.

| Statement | Outcome |
|---|---|
| Fourteen torus links with genus at most 4; four with genus 4 | **Confirmed** (Lean `genus_le_four_torus_links`, `genus_four_torus_links`) |
| `T(n, nk)` is a central full turn and acts between unlike strands | **Confirmed.** `T(p,n)` returns all strands exactly if `p` divides `n` (Lean `rotation_pow_eq_one_iff`). That a central element is a scalar on each irreducible is standard, at generic `q` |
| `T(3,4)`, `T(3,5)` are not scalar on the (2,1) block | **Confirmed and stronger.** Trace and determinant show it only where 3 is not zero. It holds over every nontrivial commutative ring (Lean `hook_torus_four_not_scalar`, `hook_torus_five_not_scalar`) |
| On `L` the value is `u^((p−1)n)` | **Confirmed** (Lean `line_value`) |
| `T(2,9)` and `T(3,5)` cannot be an exchange of whole unlike bodies | **Too strong.** `σ⁹` is a map from `X⊗Y` to `Y⊗X`, so it does exchange them. What fails: it is not an operator on `X⊗Y`, and its closure is no diagram, because one closed curve carries one kind of strand. "Unlike" means different objects. Up and down are two states of one strand `F`, and proton and neutron two states of one body; between those, all torus braids act |
| "Knots only" is a further choice beside N76 | **No, it is inside N76,** whose text says "the two torus *knots* of genus 4". What is new: the choice of knots over links matters, since with links there are four |
| Alexander polynomial of `T(2,n)` at `t = −q²` is `[n]`, up to a power of `q`, for even `n` too | **Confirmed; already in Lean** for all `n` (`torusAlexPoly_eval_neg_sq`). For `T(3,5)` the value is not `[10]`, and at `q = 1` it is 1 |
| `σ¹⁰` has the coefficient `(q − 1/q)[10]/[2]`, `σ⁹` has `(q⁹ + q⁻⁹)/[2]`; operator and invariant are different sources | **The formulas are right, the conclusion is not.** Both are the Alexander polynomial, at two places (section 4). The manager corrected this point too: braid minus mirror does give `[9]` |
| `σ⁹ − σ⁻⁹ = h[9]` as a scalar; for even `n` it is `+h[n]` on the symmetric and `−h[n]` on the antisymmetric part | **Confirmed by hand, for the crossing without its scale `r`.** It is in Lean with another author, so not proved twice here (section 4) |
| Full turns of `N` strands: fitting genus 4 gives 10 and 6, not 9 | **Confirmed** (section 5a) |
| The sum `T(2,3)#T(2,3)#T(2,2)#T(2,5)` is the only one with determinant 90 among 66 | **Confirmed, and the bound of five factors is not needed:** of all ways to write 90 as a product only 2·3·3·5 has total genus 4. Among the 66 there are 46 different determinants, so to hit one wanted number is weak evidence |

## 4. One invariant, two places

In this section `σ` is the crossing without its scale, with the eigenvalues `q` and `−1/q`. The strand of the model crosses itself by `rσ` with a scale `r` (`r²q = 1` or `r³q = 1`).

Let an element `t` have the two eigenvalues `a` and `b`. Then `t^(n+1) = [n+1] t − ab [n]` with `[n] = (aⁿ − bⁿ)/(a − b)` (Lean `pow_two_eigenvalues`, over every commutative ring; the sum form, without division).

| Element | Eigenvalues | What stands in front of `t` in `tⁿ` |
|---|---|---|
| the crossing `σ` | `q`, `−1/q` | the Alexander polynomial of `T(2,n)` at `t = q²`, up to a unit. For 9: `(q⁹ + q⁻⁹)/[2]`. For 10: `(q − 1/q)[10]/[2]` |
| a full turn `σ²` | `q²`, `q⁻²` | `[n]` at `q²` |
| an element with eigenvalues `q`, `1/q` | `q`, `1/q` | `[n]` at `q`; the Alexander polynomial at `t = −q²` |

- So `[9]` at `q` is not a coefficient of powers of the crossing. It would need eigenvalues of the same sign, while the crossing has opposite signs. At `q = 1` the crossing gives 1 and 0, not 9 and 10 (Lean `crossing_is_not_qnumber`).
- **Braid minus mirror gives `h[n]` at `q`.** On the part with eigenvalue `q` it is `qⁿ − q⁻ⁿ`. On the part with `−1/q` it is the same for odd `n`, and the opposite for even `n`. So `σ⁹ − σ⁻⁹ = h[9]` is a pure number. This holds without the scale: `(rσ)⁹ − (rσ)⁻⁹` is not a number in general. And `σ¹⁰ − σ⁻¹⁰` is `h[10]` with a different sign on the two parts. Lean: `sub_mul_qIntSym` (the number), and `symmetric_telescope`, `antisymmetric_telescope` in the draft `QOU/BraidsAndKnots/FoldStokesCount.lean` by another author (not landed when this was written). It needs the *difference* of a braid and its mirror, divided by `h`, and it holds for every `n`.
- **The book has this already, as a definition.** `torus-knot-top-channel-decoration` takes `q^w − q^(−w)` with `w` the number of crossings: braid minus mirror on the symmetric part only. `alpha-em-categorical-trace-ratio` uses it for `T(2,9)` and `T(3,5)` and gets `h[9]` and `h[10]`. So `T(3,5)` gives `[10]` too, but only on this one chosen part: on the (2,1) part its trace is −1, and braid minus mirror there is not `h[10]`. The two knots, the part, the product and the `q` stay chosen.
- **A line does not help.** It multiplies both eigenvalues of the crossing by the same number. Their ratio stays `−q²`, while `[n]` at `q` needs the ratio `q²`.
- **Full turns do give q-numbers, at `q²`:** 9 and 10 full turns give `[9]` and `[10]` at `q²`. Their closures `T(2,18)` and `T(2,20)` have genus 8 and 9. This is the full turn of two strands of *one* kind. For `V` with `W` the full turn is a single number, so its powers give no q-number. Unlike strands that do see each other have other eigenvalues. And 9 and 10 are not singled out here either.

## 5. Networks

*On the surface.* The symmetries of the map {5,4} move every edge to every other edge, so by T2 all edges carry one weight `w`. A spanning tree has `v − 1` edges. The weighted count is therefore `N w^(v−1)`, with `N` the number of trees.

- **Tree count: no, for weights with whole or rational values at `q = 1`.** With or without the factor `q` the target is 90 there.
  - *Whole numbers.* `N` is divisible by 4 and 90 is not (Lean `no_symmetric_tree_count`, for any commutative ring with a map to the whole numbers that sends `q` to 1).
  - *Rational numbers* (by hand). `w` to the power `v − 1` would have to be `90/N`. The power of 2 in `90/N` is −24. The exponent `v − 1` is 29 or 23, and neither divides 24.
  - *Real numbers.* There `w` can be the root of `q[9][10]/N`. That puts `[9][10]` in by hand, and T2 to T4 give no reason for it.
- **Conductance: no.** It is a fixed number times `w`. If `w` is 1 at `q = 1`, it is at most 4 or 5 there, the number of edges at a vertex. Otherwise `[9][10]` would have to be put into `w` by hand.

*A network that gives `[n]`.* Two points joined by `n` edges with the weights `q^(n−1), q^(n−3), ..., q^(1−n)`. Without weights this is the graph of the fibre of `T(2,n)`. The weights differ from edge to edge, so they break the symmetry of the `n` crossings and are a choice. Two such networks joined at one point multiply their counts. So a product is natural for a connected sum. But `T(2,9)#T(2,10)` has genus 8, not 4.

*From the datum (V, W, L).* No axiom names a graph. Not named, so not tested (T5).

*The bridge from the strands to the surface.* The draft note "surface of the strands" (#22926, by another author, not yet read independently) comes to the same answer on its own: the datum does not require Bring's surface, and it found no network. It adds that the conductance matrix of every closed surface has determinant 1, so `[9][10]` is not in it either. I quote this; I did not check it.

**What would have to be forced**

| Part | What would do it | Status |
|---|---|---|
| two strands | "alternating": among torus links of genus 4 these are `T(2,9)` and `T(2,10)` | a choice |
| the value `[n]` | either the place `t = −q²` of the Alexander polynomial, or braid minus mirror on the symmetric part, divided by `h` | both are choices, and both work for every `n` |
| the product | a connected sum, or two neighbouring steps of a tower (see [the note on 9 and 10](2027-01-02-what-can-produce-nine-ten.md)) | not forced; the sum has the wrong genus |
| the factor `q` | nothing found | open |

*The powers of `q`.* `[3][3][2][5]` becomes `[9][10]` if the factors are taken at different powers: 3 at `q` and `q³`, and then 2 at `q` with 5 at `q²`, or 2 at `q⁵` with 5 at `q`. There are no others: the top powers must add up to 17, which leaves finitely many cases, all checked. At one `q` the top powers are `q⁹` and `q¹⁷`.

## 5a. Full turns per strand

`k` full turns of `N` strands are the braid `T(N, Nk)`. The number of crossings is `N(N−1)k`. The product of strands and turns is `Nk`, and `[N] · [k] at q^N = [Nk]` (Lean, already there: `qInt_mul` in `QOU/Core/QGammaTower.lean`, in the form without negative powers).

Rules that come from pages, and what they return:

| Rule | Returns |
|---|---|
| As many full turns as fit in genus 4 (the bound of the pages on Bring's surface; Lean `full_turns_genus_le_four`) | two strands: 5 turns, `T(2,10)`, `Nk = 10`. Three strands: 2 turns, `T(3,6)`, `Nk = 6`. Four strands: 1 turn, `T(4,4)`, `Nk = 4` |
| Leptons, N5: generation `g` is `T(2,2g)` | 1, 2, 3 turns; `Nk` = 2, 4, 6 |
| Carriers: W, Z, Higgs are `T(2,4)`, `T(2,6)`, `T(2,8)` | 2, 3, 4 turns; `Nk` = 4, 6, 8. Five turns, `T(2,10)`, has no particle on the page |
| The full turn of a cluster read as one Reeb loop (`q-heat-kernel-peter-weyl-reeb-reading`; the page says this is not proved) | one turn; no number of turns |

**The pair (9, 10) does not pass.** The only rule that returns 10 returns 6 for three strands. 9 would need three full turns of three strands, `T(3,9)`, whose fibre has genus 7. In a search of the pages for `T(3,9)`, "three full turns", turns "per strand" and the Reeb rotation I found no page with three full turns of three strands, and none with a reason to leave the surface. `T(2,9)` itself is 4½ turns: the two strands end exchanged.

One turn inside another gives one q-number, `[9] · [10] at q⁹ = [90]`. Side by side they give `[9][10]`. The formula for the coupling has the second form, so the turns would have to be independent of each other.

## 6. What the book says about these knots

295 lines on about 125 pages name `T(2,9)` or `T(3,5)`. Most only list them. I read the lines that give a role; the pages quoted in the next table I read around the passage, not all in full.

The table gives examples, not every page.

| Role | Where |
|---|---|
| **`T(3,5)` is the weak force, boson or mediator** | `force-knot-identification`, `building-block-knots-table1-data`, `knot-particle-dictionary-table1-data`, `knot-particle-generation-table-data`, `torus-knot-prime-powers`, `chern-simons-as-knot-invariant`, `jet-planck-encodability-vs-scattering`, `glossary-q-bit-skein` ("the weak boson"), `force-carrier-spectral-interpretation`, `hadron-half-life-verification`, `hadron-half-life-fermi`, `fivefold-crystallographic-obstruction` ("the weak force mediator") |
| **`T(3,5)` is the vertex inserted in beta or tau decay** | `beta-decay-skein` (the definition; says it is an assumption), `beta-decay-skein-properties`, `beta-decay-skein-separation`, `beta-decay-transfer-matrix`, `beta-decay-braid-visualizer`, `tau-leptonic-universality`, `tau-branching-ratio-witness`, `hadron-half-life`, `shell-construction-rules`, `tm-heavy-atom-examples`, `binding-knots-visual-inventory-table1-data`, `electroweak-triplet-carrier-details`, `intro-sm-26-parameters`, `fivefold-symmetry-table1-data`, `weak-vertex-left-projector-scope`, `sm-params-lepton-masses` |
| **The two are "force carriers", no force named** | `force-carrier-bring-uniqueness`, `force-carrier-intertwining-correspondence`, `bound-state-frobenius-self-dual-channel`, `master-atlas-particles` (in the row of the electromagnetic coupling) |
| **`T(3,5)` is the vertex gg → c c̄** | `unmapped-torus-knots` |
| **`T(3,5)` is not the weak carrier** | `torus-knot-generators-interpretation`; `unmapped-torus-knots` calls that reading disfavoured |
| **`T(3,5)` is needed for γγ → ν ν̄** | `box-braid-irreducibility-interpretation`, `box-braid-irreducibility-probe` (both say: assumed) |
| **`T(2,9)` is the strong force or binding** | `force-knot-identification`, `unmapped-torus-knots`, `torus-knot-prime-powers`, `q-chromaticity`, `building-block-knots-table1-data`, `knot-particle-dictionary-table1-data`, `binding-knots-visual-inventory-table1-data`, `color-confinement-observation`, `fine-structure-data`, `sm-params-theta-qcd`, `intro-sm-26-parameters` |
| **The pair sets the electromagnetic coupling** | N76, `em-coupling-projection`, `em-coupling-chern-simons`, `alpha-em-categorical-trace-ratio`, `photon-ir-zero-mode-bring-mechanism`, and the pages that use the formula. `intro-sm-26-parameters`, row 1, goes further: the pair is the "carrier pair" of the U(1) of hypercharge |
| **Both are unassigned** | `ew-charge-involution-vacuum-idempotent-intro` |

**Statements that do not fit together**

1. *Weak carrier or not.* Several tables and texts call `T(3,5)` the weak force or boson. The electroweak table makes W, Z and Higgs the links `T(2,4)`, `T(2,6)`, `T(2,8)`, and `torus-knot-generators-interpretation` says that `T(3,5)` is not the weak carrier. **A carrier and a vertex can both be there,** and `electroweak-triplet-carrier-details` says exactly that. The word "carrier" or "boson" for `T(3,5)` is what contradicts.
2. *Mass of W and Z.* `force-knot-identification` takes it from the ten crossings of `T(3,5)` (marked as underived). The electroweak pages take it from `T(2,4)` and `T(2,6)`.
3. *Weak vertex or gg → c c̄.* `unmapped-torus-knots` prefers the second, the definition of beta decay uses the first. The box-braid page already notes the conflict.
4. *Assigned or not.* `ew-charge-involution-vacuum-idempotent-intro` says that `unmapped-torus-knots` leaves both knots unassigned. That page opens the same way ("Two remain unassigned", with a table of question marks) and further down gives both of them a candidate role. So the mismatch is inside that page.
5. *Electromagnetism.* `force-knot-identification` says that electromagnetism is not a knot and that the pair carries the strong and weak forces. N76 lets the same pair set the electromagnetic coupling. N76 alone is no strict contradiction, since it is a named choice. But `intro-sm-26-parameters` calls the same pair the carrier pair of a U(1) in row 1 and uses each knot for another force in later rows. No page explains it.
6. *Carrier and not carrier on one page.* `torus-knot-generators-interpretation` calls `T(3,5)` a force carrier and two sentences later says that it is not the weak carrier. It does not say which force it carries.
7. *An unclear sentence.* `fivefold-symmetry`: "Mediated by `T(3,5)`, the strong force binds periodically, the weak force transforms ..." reads as if `T(3,5)` carried both forces.
8. *Two or three strands.* `force-knot-identification` gives `T(2,9)` two strands in its table and speaks of "the three strands of `T(2,9)`" below it.

Checked and correct: `T(2,9)` is a three-fold cover of the trefoil, in the sense that `(z, w) ↦ (z, w³)` carries `z² = w⁹` to `z² = w³`. But "self-cabling of the trefoil" (`bring-genus-adams-cabling-three-generations-scope`) holds for the polynomials only. `T(2,9)` is not a cable of the trefoil.

**What the new results add to the roles.** On three quarks that are copies of one strand, `T(3,5)` is a proper operator, so the definition of beta decay is not refuted. It cannot act on three strands of different kinds. And `T(2,9)` cannot be an operator between two bodies of different kinds.

## 7. Proposed corrections (draft text; the owner decides)

No number changes. Each removes a contradiction and adds no new role.

| Page | Before | After |
|---|---|---|
| `building-block-knots-table1-data` and `knot-particle-generation-table-data`, row `T(3,5)` | "Weak force (β-decay)" | "Vertex inserted in β-decay (an assumption); not a carrier" |
| `knot-particle-dictionary-table1-data`, row `T(3,5)` | "Weak force (β-decay)"; last column "Mediates β-decay vertex" | the same; last column "Inserted at the β-decay vertex" |
| `glossary-q-bit-skein` | "because the weak boson `T(3,5)` has 10 crossings" | "because the vertex `T(3,5)`, assumed in the definition of beta decay, has 10 crossings" |
| `building-block-knots-table1-data`, row `T(2,9)` | "Strong binding" | "Strong binding (a reading)" |
| `ew-charge-involution-vacuum-idempotent-intro` | "records that the genus-four generators remain unassigned" | "lists candidate readings of the genus-four generators; none is derived" |
| `force-knot-identification`, opening | "The saturating genus-4 generators carry the strong and weak forces." | "In this reading the genus-4 generators stand for the strong force and for the weak vertex. The carriers W, Z and Higgs are the links `T(2,4)`, `T(2,6)`, `T(2,8)`." |
| `force-knot-identification`, part III | "The knot `T(3,5)` carries the weak interaction." | "In this reading the knot `T(3,5)` is the vertex of the weak interaction, not its carrier." |
| the same part, mass | "`T(3,5)` gives nonzero mass to the weak bosons ... This yields the massive W and Z." and the sentence after it | Leave out. W and Z are `T(2,4)` and `T(2,6)`; their masses are treated on the electroweak pages |
| the same page, summary table, row "Weak" | "`T(3,5)`: cross-family mediator", mass "Massive (net crossing energy ≠ 0)" | "`T(3,5)`: vertex (a reading)", mass "not from this knot" |
| `beta-decay-braid-visualizer` | "The weak interaction is carried by the torus knot `T(3,5)`." | "The vertex of beta decay is assumed to be the torus knot `T(3,5)`." |
| `jet-planck-encodability-vs-scattering` | "The weak mediator `T(3,5)`" | "The weak vertex `T(3,5)` (an assumption)" |
| `fivefold-crystallographic-obstruction` | "`T(3,5)`, the weak force mediator" | "`T(3,5)`, read as the weak vertex" |
| `unmapped-torus-knots`, opening | "Two remain unassigned", with "?" in the table | "Two have no derived assignment; candidates are given below" |
| `force-knot-identification`, asymptotic freedom | "the three strands of `T(2,9)`" | "the three turns of `T(2,9)` over the trefoil" |

Left open on purpose, because they need a ruling: whether `T(3,5)` is the vertex of beta decay or of gg → c c̄, and whether N76 should speak of links, and what `torus-knot-generators-interpretation` and `fivefold-symmetry` mean (statements 6 and 7).

## 8. Checks and limits

- Lean: [`QOU/StandardModel/TorusKnotOperators.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/TorusKnotOperators.lean), commutative rings, no `sorry`. Used from the corpus: `torusAlexPoly_eval_neg_sq`, `bring_spanningTrees`, `bringDual_spanningTrees`. Related: `crossing_pow` (the same powers, for the crossing only) and `torusGenus_four_iff` (knots only).
- `python3 computations/audits/torus_knot_operators.py`: exact integers and Laurent polynomials.
- **In Lean only as arithmetic:** the genus formula `2g + gcd(p,n) = (p−1)(n−1) + 1` and the crossing number `(p−1)n` are cited, not proved there.
- **By hand or cited:** centrality gives scalars; the three rows of the table in section 4 as Alexander polynomials, except `t = −q²`; that equal weights follow from the symmetry; the bound on the conductance; the case of rational weights; "alternating exactly for two strands"; that `T(2,9)` is no cable.
- **Literature:** the facts on torus links are standard (Rolfsen, *Knots and Links*; Murasugi, *Knot Theory and Its Applications*), and the tree count is Kirchhoff's theorem. Cited from memory; not opened for this note. Within the corpus I read the notes of today on 9 and 10, on N76 and on zero modes. They also find no derivation.
