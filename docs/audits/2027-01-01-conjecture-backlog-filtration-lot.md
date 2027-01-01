# Conjecture backlog, filtration worker's lot: triage and first results

- **Date:** 2027-01-01. Epic `qou-cj90` (milestone `b9cj`). Owner, verbatim (relayed by swarm
  manager #2): *"then drain math conjecture backlog"*.
- Verdicts: **P** provable now; **R** false or not well posed as stated; **D** already proved or
  published; **S** mathematics mixed with a physical reading; **B** blocked; **X** external.
- No block is changed here. Every change of wording, kind or status below is a **proposal** for
  an owner card. The beans on these conjectures stay open.

## 1. Table

| # | label | verdict | reason | next step |
|---|---|---|---|---|
| 1 | `conj:gs-residue-at-root-existence` | R | The specialisation of `u` and the choice of quantum dilogarithm are not fixed. The block itself notes that for `u = q` the product `(q;q)_∞` is `0` in the Habiro ring; then (1) and (2) hold trivially and say nothing. | card: fix `u`, or restate for an arbitrary element of the Habiro ring |
| 2 | `conj:gs-spectral-decomposition-existence` | R, B | The summands lie in different rings `ℤ[ζ_ℓ]`; the level `ℓ = 0` has no root of unity; the left side is real and reality of the right side is not shown (the block says so). Rests on 1. | waits on 1 |
| 3 | `conj:e-infinity-page-identifications` | R | "correlate strictly": the pages `E_∞^{p,*}(T_w)` and their pairing with `tr_M` are not defined; the Lean context is inhabited at `n_pages = 0` (audit 2026-08-30). Its recorded reason for demotion is `conj:jet-prefix-gb-filtration`, which since 2026-12-15 is the definition `def:jet-prefix-block-idempotent`. | card: restate, or move to a remark |
| 4 | `conj:two-filtration-bridge-general` | B | The boxed formula is a definition by cases (the block says so). Missing: a realisation map intertwining the Goldman involution `σ_i ↦ −σ_i⁻¹` with orientation reversal (H-match), and a non-vanishing. | none now |
| 5 | `conj:crystal-basis-resolves-mass-tower-open-problems` | R | Not a mathematical statement: it asserts that three problems "reduce to finite-graph combinatorics". | card: kind `conjecture` → `remark` |
| 6 | `conj:terms-2-6-higher-operations` | S, B | Item 2 defines Term 6 as a residue sum: an identification. Item 1 is a reading ("represents", "is exactly"). Rests on 1. | name the identification; no proof target |
| 7 | `conj:hook-weight-derivation` | S | Mathematics: `w_[2,2](4) = ([4]_q/[2]_q)² / [4]_q!`, equal to `1/6` at `q = 1` (so `−w/2 = −1/12 ≈ −0.083`); in Lean as a definition. Reading: that `−w/2` is the coefficient of `Φ₄` in the four-channel formula, conditional on `conj:shell-transition-knot`. | card: split statement from reading |
| 8 | `conj:tau-M-asymptotic-rep-theory` | R | `tr_M^{V_λ}` "at single wrap" and `α_λ` are not defined. With free rung coefficients the ladder product fits every series with constant term 1 (Lean, §2), so the factorisation has no content beyond the `N = 1` envelope. True parts: the three proved rows of its table. | §2 done; card: restate as a definition of the `c_k` plus the envelope claim |
| 9 | `conj:vertex-algebra-presentation` | R | See §3: two of the 25 "relations" are not relations, and without the Temperley–Lieb relation the action is not faithful for `n ≥ 3`. | card with before/after (§3) |
| 10 | `conj:vertex-algebra-jet-presentation` | R, B | Same obstruction at each level; rests on 9. | follows 9 |

No P and no X in the lot.

## 2. Conjecture 8: a ladder product with free coefficients is not a constraint

[`LadderProductFitsAnySeries.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/LadderProductFitsAnySeries.lean)
(Mathlib only, sorry-free): over any commutative ring, for every sequence `f` with `f 0 = 1` and
every `N` there are `c_0, …, c_{N−1}` with
`∏_{k<N} (1 + c_k X^{k+1}) ≡ Σ f_n Xⁿ` up to degree `N` (`ladder_product_fits`).

So "the correction factor equals `cos(…)·∏_{k≥2}(1 + c_k u^k)`" says only that the quotient by
the cosine has constant term 1 and no term of degree one in `u`; everything else is the
definition of the `c_k`. Scope (a): this rules out the factorisation as a claim only while the
`c_k` are free; it says nothing about the recursion conjectured for them
(`conj:q-beta-c-k-recursion-from-habiro-q-difference`), which is where the content is.

## 3. Conjectures 9 and 10: faithfulness fails without the Temperley–Lieb relation

The catalogue lists, among the generators `σ_i`, only the quadratic Hecke relation (QU-1a), the
braid relation (QU-1b) and far-commutativity (QU-1c). The quantum gauge group of the corpus is
`SU_q(2)`, so the fundamental object has rank 2.

- **Already proved on main:** `BraidKnotOctonion/JimboActionKernel.lean`,
  `jimbo_eq_zero_iff_twoRow_blocks_vanish`: for the `Ř`-matrix action of `H_{m+1}(q)` on
  `V^{⊗(m+1)}`, `dim V = 2`, an element acts by zero iff every block with at most two rows kills
  it; every block with three or more rows acts by zero (over a linearly ordered field);
  `ker_jimbo_eq_traceRadicalIdeal`: the kernel is the radical of the trace form.
- **Consequence:** for `n ≥ 3` the algebra generated by the `σ_i` subject to QU-1a–c alone is
  `H_n(q)`, and it does not act faithfully: the `q`-antisymmetriser on three strands is non-zero
  and acts as zero. This is the smallest counterexample (`n = 3`).
- **Not relations:** QUO-1 (`det G ≠ 0` on `TL_n`, `det G = 0` on `H_n` for `n ≥ 3`) is a
  statement about a form, and QUO-2 (`σ_i w σ_i⁻¹ = w` for all `i` iff `w ∈ Z(H_n)`) is an
  equivalence. Neither is an element of a free algebra to quotient by. If QUO-1 is meant as
  "quotient by the radical of the trace form", the `σ`-part becomes `TL_n(q)`, which does act
  faithfully at generic `q`; then the conjecture is consistent, but the presentation has to say
  so.
- **Strongest true statement (cited, classical; the kernel half is on main):** at generic `q`
  the image of `H_n(q)` in `End(V^{⊗n})`, `rank V = 2`, is `TL_n(q)`, acting faithfully.
- **Scope (a):** this refutes faithfulness for the presentation as written. (b) It does not touch
  the other relations on the tensor powers, which stay open.

Proposed wording for the card (conjecture 9; before → after, first sentence of the conjecture
paragraph only):

> **Before.** "The generators, acting on the tensor powers $V_0^{\otimes n}$ of the fundamental
> object as the catalogue describes, satisfy the 25 relations, so $\mathcal{P}$ acts on
> $\bigoplus_n V_0^{\otimes n}$; and this action is faithful: an element of $\mathcal{P}$ that
> acts as zero on every tensor power is zero."
>
> **After.** "The generators, acting on the tensor powers $V_0^{\otimes n}$ of the fundamental
> object as the catalogue describes, satisfy the relations of the catalogue, so $\mathcal{P}$
> acts on $\bigoplus_n V_0^{\otimes n}$. The action is not faithful on the braid generators as
> presented: for $n \ge 3$ the $q$-antisymmetriser on three strands acts as zero. The conjecture
> is that the kernel of the action is the ideal generated by the radical of the trace form
> (QUO-1), so that the quotient of $\mathcal{P}$ by that ideal acts faithfully."

### 3a. Update: the kernel is already proved on main, over any commutative ring

The corpus check before enacting found more than `JimboActionKernel`:

- `QOU.OrientedSkein.Model.GLnKernel.action_antisymm`: the `q`-antisymmetriser on `m+1`
  strands acts as zero on `(R^n)^{⊗(m+1)}` when `n < m+1`; `antisymm_ne_zero`: it is not zero;
  `heckeAction_injective_iff`: the action is faithful exactly when `m + 1 ≤ n`.
- `GLnKernelIdeal.ker_heckeAction`: the kernel is the two-sided ideal spanned by the
  antisymmetriser on `n+1` strands.
- `PhotonTLKernel.toTL_surjective`, `toTL_eq_zero_iff`: the Temperley–Lieb algebra is the Hecke
  algebra modulo the `q`-antisymmetrisers.
- `QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.vertex_algebra_rank2_antisymmetrizer_kernel`:
  the rank-2, three-strand case, already named in the block's status note of 2026-12-31.

So no new Lean was needed for conjecture 9: faithfulness as written is disproved (verdict D for
that clause), and the restatement asks for the kernel.

## 4. Before and after (enacted in this pull request unless marked; all wait on the owner's card)

**Conjecture 9, `conj:vertex-algebra-presentation`.** Before: "…satisfy the 25 relations, so
`P` acts on `⊕_n V_0^{⊗n}`; and this action is faithful: an element of `P` that acts as zero on
every tensor power is zero." After: "…satisfy the 25 relations, so `P` acts on
`⊕_n V_0^{⊗n}`; and the kernel of this action is the two-sided ideal generated by the
`q`-antisymmetriser on three strands, so that the quotient of `P` by that ideal acts
faithfully." A paragraph after it says why the action itself is not faithful and that the
quotient on the braid generators is `TL_n(q + q⁻¹)` (Jimbo 1986). "Proved and open parts": "the
faithfulness of the action" → "the identification of the kernel beyond the braid generators".

**Conjecture 10, `conj:vertex-algebra-jet-presentation`.** Before: "…so `P_n` acts on them; and
this action is faithful." After: "…so `P_n` acts on them; and the kernel of this action is the
two-sided ideal generated by the `q`-antisymmetriser on three strands at level `n`, so that the
quotient acts faithfully." One sentence of explanation follows.

**Conjecture 7, `conj:hook-weight-derivation`.** New block `prop:hook-weight-two-two` with proof
`prf:hook-weight-two-two` and Lean `QOU.EightfoldWay.HookWeightTwoTwo` (any commutative ring,
`q` a unit, no division): `d_q([2,2]) = [4]_q/[2]_q = q² + q⁻²`;
`w_[2,2](4) · [3]_q² [2]_q⁴ = [4]_q!`; at `q = 1` the weight is `1/6`. The conjecture keeps
only the reading. Before: "`β₄ = −½ w_[2,2](4) = −dim_q([2,2])² / (2 [4]_q!) ≈ −0.083` where
`w_[2,2](4) = dim_q([2,2])²/[4]_q!` is the Wedderburn–Artin weight of the partition `[2,2]` in
`H_4(R, q)`…". After: "`β₄ = −½ w_[2,2](4)`, where `w_[2,2](4) = d_q([2,2])²/[4]_q!` is the
weight of the partition `[2,2]` (link to the proposition) in `H_4(R, q)`…", then: "The weight
itself is computed in the proposition: it is `1/6` at `q = 1`, so that `β₄ = −1/12` there. The
conjecture is only that this number is the coefficient of `Φ₄`." The decimal `−0.083` is gone
from the statement.

**Conjecture 1, `conj:gs-residue-at-root-existence`.** Before: "For each level `ℓ ≥ 1` … (1)
(membership) `Φ_q(u) · tr_{M,ℓ}(T_w)` lies in the Habiro ring, where `Φ_q` is the quantum
dilogarithm and `u` is specialised as in the downstream mass formula, so that…". After: "There
is a specialisation of the argument `u` of the quantum dilogarithm `Φ_q` for which the infinite
product `Φ_q(u)` converges in the Habiro ring to a non-zero element and for which, for each
level `ℓ ≥ 1` … (1) (membership) `Φ_q(u) · tr_{M,ℓ}(T_w)` lies in the Habiro ring, so that…".
"Proved and open parts" now gives the reason: for `u = q` the product `(q;q)_∞` is `0` in the
Habiro ring, since modulo `(q;q)_n` every partial product `(q;q)_m`, `m ≥ n`, vanishes. That
argument is the whole proof (the Habiro ring is the inverse limit of the `ℤ[q]/((q;q)_n)`, and
`(q;q)_n` divides `(q;q)_m` for `m ≥ n`); it agrees with Habiro 2004, where the elements of
the ring are the series `Σ a_n(q) (q;q)_n`. It is not in Lean (the module that would hold it
imports the paper library, which has no olean cache for the current toolchain, bean qou-cr35).

**Conjecture 3, `conj:e-infinity-page-identifications`: proposed, not enacted.** The open pull request #22272 edits the same two sentences of this block (it replaces "correlate strictly to" by "correspond to" and rewords the list of terms), so this pull request leaves the block alone; the restatement below is for the card and can go in after #22272. Before: "The six-term categorical
mass formula components correlate strictly to `E_∞^{p,*}` pages: [formula]. Term 1 descends
directly to the identity base mapping directly to `E_∞^{0,*}`. Terms 2 and 3 isolate
single-generator and pair-tower functional limits mapping explicitly to `E_∞^{1,*}` and
`E_∞^{2,*}`. Term 6 aggregates all deeper-strata residues spanning `ℓ ≥ 3` mapping to the
algebraic elliptic-curve residues without further contour assumptions." After: "Conjecture. For
each braid word `w` there are classes `E_∞^{p,*}(T_w)`, `p ≥ 0`, on the `E_∞` page of the
spectral sequence of the filtration, almost all zero, and a pairing of traces with these
classes, such that the six-term categorical mass formula is the sum of the pairings: [same
formula]. In this sum Term 1 is the summand `p = 0`, Terms 2 and 3 are the summands `p = 1` and
`p = 2`, and Term 6 is the sum of the summands with `p ≥ 3`. The classes and the pairing are
not constructed; their existence is part of the conjecture."

**Conjecture 5, `conj:crystal-basis-resolves-mass-tower-open-problems`: not enacted.** Its
statement ("…reduce three of the four open mass-tower problems to finite-graph combinatorics")
has no truth value, so no wording makes it a true mathematical statement. Proposal: kind
`conjecture` → `remark`, merged with its context remark. That renames a label used in five
other blocks, so it is left for the owner's card.

**Conjecture 8:** the ladder lemma (§2) is in this pull request; the block is not changed.

## 5. Literature and corpus

Jimbo 1986 and Goodman–Wenzl (Hecke algebra action on tensor powers and its kernel); Habiro 2004
(cyclotomic completion). Corpus: `JimboActionKernel`, `QHabiroCompletion`, `ResidueAtRoot`,
`JetPrefixBlockIdempotent`, the audits of 2026-08-30 and 2026-09-04 on inhabited context classes.

## 6. Owner's card, 2027-01-01, and what changed after it

Card taps relayed by swarm manager #2, verbatim options: "Vertex algebra (Recommended)" and
"A Yes, one rule (Recommended)". Rows in `docs/coordination/owner-rulings.md`. Where this
section and §4 differ, this section is what the pull request contains.

- **Conjectures 9 and 10.** The kernel is stated as the radical of the trace form (QUO-1), not
  as the ideal of the antisymmetriser: "…and the kernel of this action is the radical of the
  trace form (QUO-1), so that the quotient of `P` by that radical acts faithfully." The
  paragraph after it says: on `H_n`, `n ≥ 3`, the trace form is degenerate for every `q` (the
  antisymmetriser on three strands lies in the radical); for generic `q`, that is `[k]_q ≠ 0`
  for `2 ≤ k ≤ n+1`, the radical is the ideal of that antisymmetriser and the quotient is
  `TL_n(q + q⁻¹)`, with non-degenerate trace form and faithful action (Jimbo 1986, Jones 1983);
  when some `[k]_q = 0`, `2 ≤ k ≤ n+1`, the form on `TL_n` is itself degenerate. The condition
  on `q` is the classical one (the Jones–Wenzl idempotent on `k−1` strands has trace a multiple
  of `[k]_q`); it is cited, not proved in Lean. On the braid generators, kernel = radical is
  `JimboActionKernel.ker_jimbo_eq_traceRadicalIdeal`.
- **Conjecture 5** is now `rem:crystal-basis-resolves-mass-tower-open-problems`. Rename record:
  `renamedFrom` in the block, audit event `ae-2027-01-01-001`; the blocks that cite it are
  updated.
- **Conjecture 3** (`conj:e-infinity-page-identifications`) is approved to become a remark but
  is **not changed in this pull request**: it waits for #22272, which edits the same block
  (swarm manager #2, 2027-01-01 13:17Z).
- **Old text:** Recycle Bin, `fsh-guts/retired-blocks/conjecture-lot-2027-01-01/` (commit
  `58dfd14ac7` on `cat/cat-harness/fsh-guts`).
- **Not done:** `folio/meqou-annexes/notation/definition-index.md` still lists the two old
  `conj:` labels and lacks `prop:hook-weight-two-two`. Its generator fails on this checkout
  (`generate-index.ts`, line 188), and `gen-volume-indices.ts` rewrites about a hundred
  unrelated rows, so the index is left for the rebuild after the merge.
