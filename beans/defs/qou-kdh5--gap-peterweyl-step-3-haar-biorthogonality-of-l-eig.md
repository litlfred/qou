---
# qou-kdh5
$schema: bean/1.0.0
title: 'GAP: Peter–Weyl step 3 — Haar biorthogonality of L-eigenbases on dual components (Lean)'
status: completed
type: task
priority: normal
created_at: 2026-11-27T23:10:57Z
updated_at: 2026-11-29T10:35:25Z
parent: qou-rtxm
---

Thread 'Audit the q-Bessel special-function dictionary' 2026-11-27. After PR #9804 + #9812 (L = X₊X₋ lower bidiagonal with eigenbasis on all four PBW quadrants alpha^a beta^m, alpha^a gamma^m, delta^a beta^m, delta^a gamma^m times K[zeta]).

MEASURED (exact sympy, PBW model, eigenvectors n,n' <= 3, (a,m) in {(1,0),(1,1),(2,1)}): for the dual pairs (alpha^a beta^m <-> delta^a gamma^m) and (alpha^a gamma^m <-> delta^a beta^m), the bilinear Haar Gram matrix h(u p_n(zeta) * v p_n'(zeta)) is DIAGONAL with nonzero diagonal, in both orders, 12/12 cases. The paired eigenvalues are NOT equal (e.g. aB (1,0): 1, [2]^2/q^2 ...; dG (1,0): 0, q^-2[3]...), so this is biorthogonality, not plain L-symmetry. Script: scratchpad orth.py (not committed).

Not established: any Lean proof. Candidate route: h o X± = 0 (q_ns_haar_field_invariance_full) gives twisted integration by parts h(x L y) = h(L' x y) with L' ~ X₋X₊; on each torus weight X₊X₋ - q^2 X₋X₊ is a scalar [n]_{q^-2} (checked in model, not formalized), so L' is affine in L and shares its eigenbases. Then distinct cdiag eigenvalues give orthogonality via cdiag_injective. Algebraic, no empirical values.

2026-11-27: PR #9829 proves Haar biorthogonality (n != n') for both dual pairs (alpha^a beta^m <-> delta^a gamma^m, alpha^a gamma^m <-> delta^a beta^m), sorry-free, via h(x L y) = h((L x - S x) R^2 y). Still open: diagonal h(x_n y_n) != 0 (sympy-checked a,m,n<=3 only) and assembly of quadrants into one Peter-Weyl decomposition.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-11-29 — closed after merge of #10284 (Stability drain check)
q_ns_peter_weyl_haar_complete.lean: haarState diag ne_zero, peterWeylBasis, dual biorthogonality (assumes q non-torsion). Checked on main by reading files (sorry/admit/axiom grep clean); not compiled in this check. Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4


## 2026-12-13 — Follow-up from Haar computation
SU(2) Haar diagonal values now have a Lean derivation + instance (PR #14010 merged). SU(3) side: PR #13901 computes exact jets (open), PR #14012 builds O_q(M_n) FRT algebra (open). Status unchanged (completed for step 3).
