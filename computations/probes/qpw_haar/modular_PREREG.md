# Preregistration: sparse modular solver for Haar invariance (written before run, 2026-12-13)
Plan: build the same exact equations as su3_invariance.py (Fractions), reduce coefficients mod p = 2^61-1, run sparse Gaussian elimination mod p (rows as dicts, pivot = smallest column), back-substitute, then rational-reconstruct the diagonal Haar values (h(u_ii S(u_ii)), i=1..3) and compare with the exact dense results (N<=5, q=2 -> 1/21, 4/21, 16/21).
P11: at N=5 the modular result reconstructs to exactly the dense values and rank = 2002.
P12: at N=6 (5005 unknowns) rank = 5005 (unique h) and the diagonal values again reconstruct to (1,4,16)/21 at q=2. A modular result is evidence, not proof: a rank deficiency mod p is possible only for unlucky p, and rational reconstruction is verified by a second prime.
Scaling reported: wall time and rows per N. Cap 10 min per run; if exceeded, report scaling and stop.
SU(2) higher degree uses the existing dense solver (N=10 took <1 s), so no modular solver is needed there; stated, not tested further.
