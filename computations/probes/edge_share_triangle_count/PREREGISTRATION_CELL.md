# Preregistration 2: cell-level share (committed before the run)

Coordinator go 2026-12-05 20:32Z. Question: does the smooth rise of the uniform share from ~1 (2H) to z_D (A>=28) follow from cell content of the complex?

Nucleus-level rules, 0 parameters, content counts from the PR 12115 complex only (n_e edges, n_t triangles; "cells completed" = triangles per edge n_t/n_e, since every triangle closes one 2-cell and each edge is then walked once per incident triangle):
- N1 s = z_D^min(1, n_t/n_e)   (Markov step per completed cell per edge, saturating at one)
- N3 s = z_D^(n_t/n_e)         (same, uncapped; differs from N1 only if n_t > n_e)
References: R0 (1/2), R1 (z_D), E3 (edge-local, from file 1).
Not run here: 12-strand cell weight and q-6j (needs the native engine), pentagon check of cell weights (no cell-weight object is defined by these rules, so there is nothing to check; stated, not skipped silently).

Honesty: the trend of s* was seen before writing these rules, so the rules are motivated by it; judged on all A>=5 and on the Z!=N holdout, with the s* trend as a diagnostic.
Criteria: C1 light 2H,3H,4He within 10 %. C2 wins vs R0 >=60 % and |median signed| <=5 % (all and holdout). C3 per-A holdout medians within 10 % for A>=7. C4 Spearman of predicted s vs s* (N=Z sample, diag only) >= 0.8.
Checks: 2 rules x 4 criteria = 8.
