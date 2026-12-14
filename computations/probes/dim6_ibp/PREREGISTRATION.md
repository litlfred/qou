# Preregistration: integration by parts decides how a derivative counts (bean qou-wlkl)

Written 2026-12-13, before any run. Exact Z[h] Hecke arithmetic only, no floats,
no measured value. Reuses `../dim6_h_order/h_order_probe.py`.

## Question

PR 14168 left open whether a derivative D adds an order of h:
- reading F ("factor"): D inserts the departure J_m - 1 = h X_m;
- reading R ("dressing"): D inserts J_m itself.

## Test: the total derivative

Classically, integration by parts (IBP) says a total derivative vanishes:
sum over the legs of a vertex of D_leg = 0. On n strands the braid version of
the total derivative is sum_{m=2..n} (insertion on leg m).

## Claims, fixed before running

C1. Delta_n^2 = J_2 J_3 ... J_n exactly in H_n(Z[h]) for n = 2..5.
C2. sum_m (J_m - 1) has ord 1 and its leading symbol is S_n = sum_{i<j} (i j),
    the sum of all transpositions (n = 2..5). Delta_n^2 - 1 has the same ord and
    leading symbol.
C3. At h = 0, reading F gives total derivative 0 (IBP holds classically);
    reading R gives n - 1 times the identity, which is not 0. So R contradicts
    classical IBP and F is the only one of the two that is consistent.
C4. Left multiplication by S_n on Z[S_n] has eigenvalues equal to the content
    sums c(lambda) over partitions lambda of n (Jucys), each with multiplicity
    (dim lambda)^2. Checked by exact characteristic polynomial, n = 2..4.
C5. Consequence (a Reading, not Derived): under F, a total derivative on a vertex
    in channel lambda equals h c(lambda) times the vertex plus O(h^2). It
    vanishes at order h only when c(lambda) = 0. The symmetric (bosonic) channel
    has c = C(n,2) > 0, so IBP holds only classically there, with a defect one
    order of h higher.

## What would change the plan

If C3 fails, the dressing reading stays alive and the question stays open.
If C4 fails, C5 is dropped.
