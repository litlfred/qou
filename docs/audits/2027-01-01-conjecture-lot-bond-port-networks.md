# Conjecture lot "bond and port networks": verdicts, proofs and proposed texts (2027-01-01)

Work item `qou-bpn1`, milestone b9cj. Owner, verbatim: *"then drain math conjecture backlog"*;
*"dispatch agents. work tractable conjectures. restate if needed"*.

**Where things are.** Five Lean files and this document are in one pull request. The page changes of
sections 4.1, 4.2 and 4.5 are in a second one, on branch `claude/conj-bond-pages-2027-01-01`. Nothing lands without the owner's card. The texts of sections 4.3, 4.6 and 4.8 are proposals and
are not applied. The generated index files of the annexes are not regenerated here.

## 1. Verdicts

P: provable now. R: false or not well posed. S: mathematics mixed with a physical reading.

| Conjecture | Verdict | What is settled here | What stays open |
|---|---|---|---|
| `closes-only-on-zero-weight` | P, plus a reading | The antisymmetric state of a cell is fixed by determinant one exactly for the empty and the full cell | That the bond loops of a cell are such an invariant |
| `per-nucleon-port-budget` | P, plus a reading | The min rule is the largest symmetric local rule that keeps the budget on every finite graph | That nuclear bonds follow the largest local rule |
| `three-strand-port-cap` | R as stated | Nothing new. Full saturation already fails at production's unequal bond energies for ⁸Be and ¹²C (`2026-12-27-unequal-bond-strengths.md`) | One pair per bond, and saturation for equal bond energies |
| `kirchhoff-tellegen-port-reduction-hypothesis` | R, not well posed | No symmetric operator reduces to a port operator with this gyrator term; without symmetry, every port operator is a reduction of something | The 3A-strand operator has to be defined first |
| `wigner-su4-from-spin-isospin` | R, not well posed | Nothing here. Open PR #21418 replaces it by a theorem, with the owner's approval of 2026-12-28 | Nothing, once #21418 lands |
| `bond-share-is-projector-trace` | S | It contradicts the next row on a closed edge | That a share is a channel probability |
| `closed-edge-carries-turnback` | S | The same contradiction | That a closed edge carries the cup–cap |
| `gibbs-vertex-state` | S | Among all normalised functionals, not only diagonal weights, the Gibbs state is the only one with a scalar partial trace | That the vertex state has that property; which leg states the vertex occupies |
| `quartet-bonds-close-loop` | S | Nothing new; the algebra is `prop:quartet-loop-half` | That the cup–caps close |
| `linear-spectral-measure` | S | Nothing new; the equivalences are proved already | That the unit gives mode 2 the electron mass |
| `coulomb-cell-fibre-steps` | S | Nothing new; the page already says that the value is a choice | That the step count is two |

The negative on `kirchhoff-tellegen` excludes only symmetric microscopic operators. It does not
exclude a reduction from an operator that is not symmetric.

## 2. What is proved

The five Lean files are in `folio/quantum-observable-universe/lean/QOU/Nuclear/`, over commutative rings
(ordered where an inequality is stated), with no `sorry`. The axioms are `propext`,
`Classical.choice` and `Quot.sound`. No measured value enters.

**`QuartetCellInvariant`.** Work in the exterior algebra on n generators, one for each one-nucleon
state. An array g acts by sending generator i to the sum of g(i,j) times generator j, and every array
acts this way (`exists_hom`). `cell_invariant_iff`: if 2 is regular, the product of the generators in S
is fixed by every array of determinant one exactly when S is empty or full. *Why.* If S contains i but
not j, change the signs of generators i and j. This has determinant one and reverses the sign of the
product, so the product would be its own negative. The product of all generators is multiplied by the
determinant. At n = 4 this gives `closesOnlyOnZeroWeight_invariant`, an instance of the conjecture's
class for a predicate that is defined, not assumed.

**`LocalBondRuleBudget`.** `keepsBudget_iff`: a rule w(d, d′) that sees only the two degrees keeps the
budget β ≥ 0 at every node of every finite graph exactly when d·w(d, d′) ≤ β for all d, d′ ≥ 1. *Why.*
In the complete bipartite graph with parts of size d′ and d, a node of degree d has d neighbours, all
of degree d′, so its total is exactly d·w(d, d′). Conversely, add the bounds over the neighbours.
`le_minRule`: therefore min(1, β/d, β/d′) is the largest symmetric rule with weights at most 1.

**`BondShareReadingsClash`.** `closed_edge_projector_clash`: the shares tr E and tr P₀, with
E = [2]·P₀, cannot both belong to one edge, for any unit q of an ordered commutative ring. *Why.* If
they do, then [2]·s = s, and the trace value s·(q² + 1) = q turns this into q² + 1 = q, which has no
solution in an ordered ring.

**`BraidingTraceForcesGibbs`.** `scalar_iff_gibbs`: let ω be any functional on 2 × 2 matrices with
ω(1) = 1. The partial trace of the braiding with ω is a scalar exactly when ω vanishes off the diagonal
and takes the Gibbs weights on it. *Why.* The off-diagonal entries of the partial trace are ω₁₀ and
ω₀₁, and the two diagonal entries agree exactly when [2]·ω₀₀ = q.

**`ReciprocalReductionSymmetric`.** `gyrator_eq_zero`: eliminating interior nodes from a symmetric
operator leaves a symmetric operator, so a skew part G satisfies 2G = 0. The gyrator entry q − q⁻¹ then
forces q² = 1 (`gyrator_forces_q_sq`), which the conjecture excludes. `exists_reduction`: every port
operator is the reduction of some operator.

## 3. Literature

| Needed for | Found | Status |
|---|---|---|
| The exterior powers of SU(n) between the two ends have no invariant | Standard: `fulton-harris1991` (in `references.bib`). The proof here uses two sign changes only | Textbook; no locator checked |
| The min rule | For β = 1 the weights 1/max(d, d′) are close to the Metropolis weights 1/(1 + max(d, d′)) of Xiao, Boyd and Lall ([paper](https://www-leland.stanford.edu/~boyd/papers/pdf/avg_metropolis.pdf)) and give a [fractional matching](https://en.wikipedia.org/wiki/Fractional_matching) | I found no source for the statement that the rule is the largest; not claimed as new |
| Eliminating interior nodes keeps symmetry | `dorfler-bullo2013` (in `references.bib`; [arXiv 1102.2950](https://arxiv.org/abs/1102.2950)) | Known for loopy Laplacians; here over any commutative ring, without an inverse |
| The gyrator is not reciprocal | B. D. H. Tellegen, *The gyrator, a new electric network element*, Philips Res. Rep. 3 (1948) 81–101 ([overview](https://en.wikipedia.org/wiki/Gyrator)) | Citation from search results; the paper was not read, and it is not in `references.bib` |
| A scalar partial trace of the braiding | `turaev1988` (in `references.bib`), enhanced Yang–Baxter operators | I found no source for the uniqueness statement; not claimed as new |

## 4. Page texts, before and after

The rule of 2027-01-01 (open PR #22398) turns a physical reading into a remark, and a proved fact with
a reading into a proposition plus a remark. Seven labels of this lot are named hypotheses of
conditional rows in `ACCURACY.md`: `bond-share-is-projector-trace`, `closes-only-on-zero-weight`,
`quartet-bonds-close-loop`, `three-strand-port-cap`, `per-nucleon-port-budget`,
`coulomb-cell-fibre-steps` and `linear-spectral-measure`. The owner asked on 2026-12-04 that a
conditional row link to a conjecture in the paper. So for these seven the proposal keeps label and
kind and only moves the mathematics out. The other four have no row.

### 4.1 `closes-only-on-zero-weight` (in the page pull request)

New block `prop:invariant-cell-empty-or-full`, title "Only the empty and the full cell have an
invariant antisymmetric state", Lean `QOU.Nuclear.QuartetCellInvariant.cell_invariant_iff`:

> Let $R$ be a nontrivial commutative ring in which $2$ is regular, and let $\Lambda$ be the exterior algebra over $R$ on generators $e_1, \dots, e_n$. An $n \times n$ array $g$ acts on $\Lambda$ by the algebra map with $e_i \mapsto \sum_j g_{ij} e_j$. *For a set $S$ of generators, the product $e_S$ of its elements in increasing order is fixed by every $g$ of determinant one if and only if $S$ is empty or $S$ contains every generator.*
>
> *Proof.* Suppose $S$ contains $e_i$ but not $e_j$. Changing the signs of $e_i$ and $e_j$ has determinant one. Exactly one factor of $e_S$ changes sign, so $e_S$ goes to $-e_S$. If $e_S$ were fixed, $2e_S$ would vanish, but $e_S$ is part of a basis and $2$ is regular. So no set strictly between the two ends gives a fixed product. The empty product is $1$, which every algebra map fixes. For the full set, expand the product of the sums $\sum_j g_{ij} e_j$: a term that repeats a generator vanishes, and the others are permutations of $e_1 \cdots e_n$ with their signs, so the product is multiplied by $\det g = 1$. $\square$

Conjecture page, before (second paragraph):

> The conjecture is that the cup–caps of a cell's bonds close into loops exactly when this state has weight zero, that is, when it can be an $SU(4)$ singlet. A closed loop is an invariant, and an invariant needs weight zero. Together with [the singlet count](#prop:quartet-singlet-closure) it gives the restriction to complete quartets that [the closed-loop reading](#conj:quartet-bonds-close-loop) assumes.

After:

> The conjecture is that the cup–caps of a cell's bonds close into loops exactly when this state is invariant under $SU(4)$. Which cells have an invariant state is proved: [only the empty cell and the complete quartet](#prop:invariant-cell-empty-or-full), the same cells whose [weight is zero](#prop:quartet-singlet-closure). The sign changes in that proof lie in $SU(4)$, so it makes no difference whether all maps of determinant one are used or only the unitary ones. What is not derived is that the loops close when the state is invariant and only then. With it, the restriction to complete quartets that [the closed-loop reading](#conj:quartet-bonds-close-loop) assumes follows.

`uses` changes from `[]` to `["prop:invariant-cell-empty-or-full"]`.

### 4.2 `per-nucleon-port-budget` (in the page pull request)

New block `prop:min-rule-largest-local-budget`, title "The min rule is the largest local bond rule
that keeps a budget", Lean `QOU.Nuclear.LocalBondRuleBudget.minRule_isGreatest`:

> Take weights in a totally ordered commutative ring, in which a product of positive elements is positive, and a budget $\beta \ge 0$ that is divisible by every positive integer. A local rule gives the bond between nodes of degrees $d$ and $d'$ a weight $w(d, d')$ that depends only on the two degrees. It keeps the budget $\beta$ if, in every finite graph, the weights of the bonds at each node add up to at most $\beta$. *A local rule keeps the budget if and only if $d\,w(d, d') \le \beta$ for all $d, d' \ge 1$. The rule $\min(1, \beta/d, \beta/d')$ is symmetric, has weights at most $1$ and keeps the budget, and every rule with these three properties is at most it at all degrees $d, d' \ge 1$.*
>
> *Proof.* In the complete bipartite graph with parts of size $d'$ and $d$, each node of the first part has degree $d$ and all its neighbours have degree $d'$. Its total is $d\,w(d, d')$, so the condition is necessary. It is sufficient because a node of degree $d$ has $d$ bonds, each of weight at most $\beta/d$, and a node with no bonds has total $0 \le \beta$. For a symmetric rule the condition, read from both ends, bounds $w(d, d')$ by $\beta/d$ and by $\beta/d'$. Together with $w \le 1$ this is the min rule, which satisfies the condition itself. $\square$

Conjecture page, before (one sentence):

> Under the conjecture each nucleon keeps its budget whatever its neighbours' degrees, and the minimum is the largest symmetric rule that does.

After:

> For bonds, the minimum is [the largest symmetric rule with weights at most one](#prop:min-rule-largest-local-budget) that depends only on the two degrees and keeps every nucleon within its budget in every network. What is not derived is that bonds follow the largest such rule.

`uses` gains `prop:min-rule-largest-local-budget`.

### 4.3 Not applied: `bond-share-is-projector-trace` and `closed-edge-carries-turnback`

The first gives every edge, *"open or closed"*, the share $1/[2]_q^2$. The second gives a closed edge
$1/[2]_q$. They contradict each other, yet the first lists the second in `uses`.

Change 1, `bond-share-is-projector-trace.ts`: `uses: ["conj:closed-edge-carries-turnback"]` becomes
`uses: []`.

Change 2, in `bond-share-is-projector-trace.md`, before:

> The value tends to $\tfrac14$ at $q = 1$, the saturated port share, and is the same on every edge, open or closed.

After:

> The value tends to $\tfrac14$ at $q = 1$, the saturated port share, and is the same on every edge, open or closed. On a closed edge this contradicts [the cup–cap share](#conj:closed-edge-carries-turnback) $1/[2]_q$ at every $q$, so at most one of the two readings holds there.

Lean for the added sentence: `QOU.Nuclear.BondShareReadingsClash.closed_edge_projector_clash`.

`closed-edge-carries-turnback` has no scorecard row. Under the new rule it can become a remark; its
trace values are proved already.

### 4.4 Applied after the owner's card: `three-strand-port-cap`

**Correction.** The first version of this section proposed "when all bond energies are equal, exactly
$\min(3, d)$ pairs". That is false. Take five nucleons that are all bonded to each other, so $d = 4$ for
each. Under the cap of three, at most 7 bonds fit, because $5 \cdot 3 = 15$ is odd, and then one
nucleon has 2 pairs. Equal energies give $\min(3, d)$ pairs on every nucleon only if some placement does
so; then every placement of lowest energy does. In Lean this is `PortSaturation.saturated_of_ge_full`,
for exactly three pairs on every nucleon. For $\min(3, d)$ the same count works: no nucleon exceeds its
bound and the totals agree, so every bound is attained.

Owner card of 2027-01-01, *"A Correct it (Recommended)"*. Before (four passages):

> at most one pair on each bond and $\min(3, d)$ pairs in all,

> What the conjecture asserts is the placement: one pair per bond (P1) and three pairs, or all $d$ when $d < 3$ (P2).

> With $b = 3$, a nucleon with one to three bonds gives each bond its full weight,

> The placement fixes each nucleon's total, $\min(3, d)$, but not how that total is split among its bonds.

After:

> at most one pair on each bond and at most $\min(3, d)$ pairs in all,

> What the conjecture asserts is the placement: one pair per bond and at most three pairs in all (P1); and, when every bond lowers the energy by the same amount and some placement gives every nucleon $\min(3, d)$ pairs, exactly $\min(3, d)$ pairs on each nucleon (P2). The Lean statement is the saturated case.

> With $b = 3$ and saturation, a nucleon with one to three bonds gives each bond its full weight,

> A saturated placement fixes each nucleon's total, $\min(3, d)$, but not how that total is split among its bonds.

The page already said that P2 fails for unequal bond energies, so this brings the claim in line with
its own text. It stays a conjecture, and its work item stays open. The Lean class
`SaturatedBudgetPlacement` assumes saturation. Rows that use the even split rest on the separate class
`ThreeStrandPortCap` and do not change.

### 4.5 `kirchhoff-tellegen-port-reduction-hypothesis` (in the page pull request)

No scorecard row. The 3A-strand resolvent determinant is not defined anywhere, so under the new rule
this is a remark marked as a reading, with the old text in the Recycle Bin. Before: the whole page.
After:

> **Reading.** For $A \in \{2, 3, 4\}$ the light-nucleus formulas use the $A \times A$ port matrix $\mathcal{L}_A = I_A + L(\delta\chi) + G$, with $L(\delta\chi)$ a symmetric graph Laplacian and $G$ a skew-symmetric gyrator coupling of strength $q - q^{-1}$, and they read it as what remains of the $3A$ quark strands when the degrees of freedom inside each nucleon are eliminated. The operator on the $3A$ strands has not been defined, so this is not yet a statement that can be proved or refuted. One condition on it is proved: it cannot be symmetric. Eliminating interior nodes from a symmetric operator leaves a symmetric one, so the gyrator part would vanish, and $q - q^{-1} = 0$ only when $q^2 = 1$. Without a condition on the operator there is nothing to prove, because every port matrix is the reduction of some larger operator.

Lean: `gyrator_eq_zero`, `gyrator_forces_q_sq` and `exists_reduction` in
`QOU.Nuclear.ReciprocalReductionSymmetric`. The new label is
`rem:kirchhoff-tellegen-port-reduction-reading`. The section introduction,
`kirchhoff-tellegen-ckm-light-binding` and `kirchhoff-tellegen-light-binding-signs` now link to it and say
"reading" where they said "conjecture". The Lean class stays as the premise of the light-binding signs.

### 4.6 Not applied: `gibbs-vertex-state`

Before:

> **The Markov parameter.** Among diagonal weights on the second leg, the Gibbs weight is the only one for which the partial trace of the braiding is a scalar.

After:

> **The Markov parameter.** Among all normalised functionals on the second leg, diagonal or not, the Gibbs state is the only one for which the partial trace of the braiding is a scalar.

Lean: `QOU.Nuclear.BraidingTraceForcesGibbs.scalar_iff_gibbs`. Open PRs #21674 and #21682 edit the
first paragraph of this file, and #21687 touches it too, so this change should follow them.

### 4.7 No text proposed

`wigner-su4-from-spin-isospin` is left to #21418. `quartet-bonds-close-loop`, `linear-spectral-measure`
and `coulomb-cell-fibre-steps` already say on the page which part is not derived.

### 4.8 Not applied: the two bond-share pages, drafts

The owner answered on 2027-01-01, as relayed by the swarm manager: *"B Relabel both together"*. The
session that wrote `2027-01-01-hypothesis-classes-cited-on-accuracy-page.md` carries this out, together
with the scorecard rows. These drafts are for it.

**`bond-share-is-projector-trace`, as a remark marked as a reading.** The trace value and the port bound
are proved in `prop:projector-share-port-bound`. After:

> **Reading.** The bond between two nucleons is the cup–cap $e = q - \sigma$, and $e = [2]_q\,P_0$, where $P_0$ is the idempotent onto the $j = 0$ channel of two strands. We read a bond's share of the pair weight as the Markov trace of this projector, that is, as the probability that the bonded pair sits in the bond channel:
> $$s \;=\; \mathrm{tr}(P_0) \;=\; \frac{1}{[2]_q^{\,2}} \;=\; \frac{q^2}{(q^2+1)^2}.$$
>
> Why a projector and not $e$ itself: only the trace of an idempotent is a probability. The element $e$ satisfies $e^2 = [2]_q\, e$, so $\mathrm{tr}(e) = 1/[2]_q$ is $[2]_q$ times a probability. With $P_0$ the two channel shares add up to the whole bond, and the share respects port conservation at every $q$ ([the port bound](#prop:projector-share-port-bound)). The value tends to $\tfrac14$ at $q = 1$, the saturated port share, and is the same on every edge, open or closed. On a closed edge this contradicts [the cup–cap share](#conj:closed-edge-carries-turnback) $1/[2]_q$ at every $q$, so at most one of the two readings holds there. Nothing derives the reading itself, that a share is a channel probability. Under it, edges carry about half of the production edge term, so the rest of the strong binding has to come from cell terms.

**`bond-share-is-contact-count`, as a definition of a named choice.** Its page already calls the share
$1/2$ a named choice, and its Lean class holds for any constant function
(`bondShareIsContactCount_const`), so it makes no claim that could be proved. After, first paragraph:

> **Named choice.** In the *contact-dependent budget* every nuclear bond carries the same share $s$, whatever the degrees of the two nucleons it joins, so a nucleon with $d$ contacts hands out total share $d\,s$. The scored row takes $s = 1/2$.

The second and third paragraphs keep their text, with "Under this conjecture" replaced by "With this
choice". The fourth paragraph keeps its text from "In the FCC bulk a nucleon has twelve contacts"
onward.
