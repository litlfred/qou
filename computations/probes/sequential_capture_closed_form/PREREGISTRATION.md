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
