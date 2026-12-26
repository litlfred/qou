# Preregistration: is the sequential-capture bond bundle a Jucys–Murphy-type element? (qou-sv7h)

Written 2026-12-03, before any code in this directory was run.

## Question

In the sequential-capture route (`hecke_tl.atom_program` with bonds `(i, j)` for every
`i < j`, convention D, Temperley–Lieb quotient), nucleon `j` receives one γγ bond from every
earlier nucleon. Call the product of those `j` routed bonds the **bundle** `W_j`. It is an
element of `TL_w(δ)`, `w = j + 3` (strands c_0 … c_j, a_j, b_j in the program's layout).

If `W_j` acts as a scalar on each irreducible block of a nested chain of TL algebras (the way
Jucys–Murphy elements act on Gelfand–Tsetlin vectors), the trace reduces to a sum over
two-row partitions (Bratteli paths) with product weights, and the cost stops growing like 4^A.
That is what we test. The outcome is not known in advance.

## Hypotheses (exact, fmpq at q = 3/2, both variants "over" and "under", bundles j = 1 … 4)

- **H2 (central).** `W_j` commutes with every generator `e_k` of `TL_w`. Then `W_j` is a
  scalar on each irreducible block of `TL_w` (TL is semisimple at q = 3/2).
- **H1 (senders).** `W_j` commutes with every `e_k` on the sender strands c_0 … c_{j−1}
  (k = 0 … j−2). Necessary for a Gelfand–Tsetlin (JM-type) reduction; weaker than H2.
- **H0 (bonds alone).** Same tests for the bundle with the nucleon block letters removed
  (pure bonds), since the bonds are what the routes share.

## What each outcome means

- H2 holds for all tested j, both variants → a closed form over two-row partitions is
  plausible; next step is to compute the scalars and state it as a **Conditional** result
  (conjecture class in Lean before any production wiring), exact at the tested sizes only.
- H1 holds, H2 fails → a Bratteli-path reduction may still exist; record and design the next
  test.
- H1 fails → the bundle is not JM-type in this layout. Scope (a) negative only: this
  construction, in this layout, does not give the reduction. It does not exclude other
  closed forms.

Pass/fail is exact equality of TL elements (fmpq coefficients). No tolerance.

## Not in scope

No physics comparison, no AME, no fitting. The ¹⁴C sequential rows keep running unchanged.

---

## Addendum (2026-12-03 ~20:30Z, written before any run): through-strand truncation ("iterate the confinement layers on strands")

**Question (owner, relayed):** work with maximal strands until a reduction to fewer strands is shown; can the
Gröbner-basis confinement layers reduce the strand count, at least iteratively?

**What the corpus layers are.** `def:iterated-confinement-layer` (molecular-construction/) and
`alg` `confinement-tower-chamber-gs` are integer programs on motif *counts* (charge matrix A, cost c,
binomial Gröbner basis on ker A). They carry no operator on strands, so they cannot by themselves remove a
strand from a trace. The one strand-level step they name is L0→L1, "project three-strand motifs onto
TL_3(q0)". In the sweep that step is already done exactly: each nucleon's a, b strands are closed by the
Markov conditional expectation as soon as its block ends, so 3A = 42 strands become width A + 2 = 16 with
no change in any number (lazy_c, 124/124 equal). The live strands that remain are the c (bond) strands, and
in sequential capture every one of them is used until the last block, so no exact closure is left.

**Test (the strand analogue of iterating a layer).** Keep the state only on diagrams of defect
d = m − (through strands) ≤ 2s, at every step, for s = 0, 1, 2, 3. Multiplying by e_k never lowers
through strands, so this is a truncation; closing a strand can lower d by 2, so it is not exact. Cost at
width 16: s = 1 keeps 226 diagrams, s = 2 about 11 thousand, s = 3 about 200 thousand, against 35 million.

Exact fmpq; q = 3/2, and q = 111/100 (a rational near q0, NOT the pin; for error size only). Sequential
capture A = 3..6, order p^⌈A/2⌉ n^⌊A/2⌋, both variants; gg chain as control. Measure the relative error of
(ratio − 1), the binding, against the full sweep.

- **T1 (exact reduction):** error 0 at some s with 2s < A − 1. Expected false.
- **T2 (controlled):** error falls with s, and at s = 2 the relative binding error is < 1e-3 for every
  A = 3..6 cell at q = 111/100. If true: an approximation with a measured error, Conditional, never Derived.
  If false: scope (a) negative for this truncation.
