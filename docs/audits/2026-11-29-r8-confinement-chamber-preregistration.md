# R8 — confinement chamber walls in q (pre-registration, 2026-11-29 ~10:55Z)

Object: for the minimal chain word W_N = V^3 ... V^3 · B^1 ... B^1 (N windows k=3, N-1 bonds m=1),
the two-row characters chi_(3N-j,j)(W_N) in Q(q) (exact, transfer matrices,
computations/probes/chain_transfer_characters_probe.py on PR #10301).
q_c(N) := smallest q > 1 at which some block of W_N changes sign (the first wall of the
reading-3 cone along the minimal word), when one exists in (1, 3/2).

Already measured BEFORE this note: q_c(4) ~ 1.19863 (block (8,4)); W_3 and W_5 are infeasible at q0.
Question asked: does q_c(N) (or the wall set of W_N) converge as N grows, and to what?
No target is used to choose W_N: it is the cost-minimal word of the ILP, fixed before any comparison.
Prediction registered: none on the value. Any limit is compared to q0 only in a labelled
comparison afterwards; a near-match is NOT evidence (one number, no error model).
