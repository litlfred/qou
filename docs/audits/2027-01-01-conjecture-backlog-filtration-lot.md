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

## 4. Other proposals for cards (not enacted)

- 3: either define `E_∞^{p,*}(T_w)` through `def:jet-prefix-block-idempotent` and state the
  identification as a definition of Terms 1–3 and 6, or move the block to a remark; in both
  cases drop the stale reference to `conj:jet-prefix-gb-filtration` in its status note.
- 5: kind `conjecture` → `remark` (its own note already says it "does not close the four open
  problems" and records reductions).
- 7: keep as a conjecture only the reading; move the formula for `w_[2,2](4)` and its value at
  `q = 1` to a proposition (they are computable; the Lean has them as a definition).

## 5. Literature and corpus

Jimbo 1986 and Goodman–Wenzl (Hecke algebra action on tensor powers and its kernel); Habiro 2004
(cyclotomic completion). Corpus: `JimboActionKernel`, `QHabiroCompletion`, `ResidueAtRoot`,
`JetPrefixBlockIdempotent`, the audits of 2026-08-30 and 2026-09-04 on inhabited context classes.
