"""F3c: is the polylog the colour-ladder circuit's log-determinant?

Owner, 2026-11-30: "The last question is whether the polylog is that circuit's
log-determinant.--> work on it."  Pre-registered (posted before computing; nothing tuned):

R1  For a colour tower with an order-2 recurrence J_{k+1} = A_k J_k - B_k J_{k-1}
    (rem:colour-tower-ladder; J_0 = 1, J_{-1} = 0), J_K = det T_K with T_K the K x K Jacobi
    (tridiagonal) matrix diag(A_0..A_{K-1}), off-diagonals sqrt(B_k): the circuit's
    log-determinant is ln J_K = Sum_k ln r_k (r_k = J_k/J_{k-1} = the LDL^T pivots = the
    ladder input resistances). That is the LOG chart, not the polylog.
R2  Both orientations (F10d owns the orientation choice; neither is selected here):
        Sum_k f(1/r_k) = h ln det(1 + D^{-1} (x) K),   Sum_k f(r_k) = h ln det(1 + D (x) K),
    D = diag(pivots), K = diag(q^{-(2m+1)}) (the radial Verma operator, F3f/F10). Exact by
    construction. STATUS: a rewriting, not a derivation. The entries of K are derived (F3f: the
    framing factor q^{-n-2w} at n = 1, w = m), but the tensor coupling of rung pivots to radial
    levels does not come out of the conditional-expectation tower here. The pivots are positive on
    all F11b pieces (p, n, G, bond.p/n/G, K <= 4: min r~ = 0.3836), so D^{+-1} (x) K is a passive
    diagonal (pure shunt) network in both orientations.
R3  Test whether the spectrum can replace the pivots, i.e. Sum_k f(1/r_k) = Sum_lambda f(1/lambda)
    over eigenvalues lambda of T_K (= h ln det(1 + T_K^{-1} (x) K), a genuine circuit log-det).
    Unknot ladder A_k = [2], B_k = 1 (J_k = [k+1]), K = 1..8.

Run from the repository root:
    python3 computations/probes/mtower/f3c_ladder_logdet_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q, h = X.q, X.h
f = M.tower_term_li2q
qn = lambda n: (q ** n - q ** -n) / h


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}")
    print("| K | ln det T_K - Sum ln r_k | Sum_k f(1/r_k) (pivots) | Sum_lambda f(1/lambda) (spectrum) | difference |")
    print("|---|---|---|---|---|")
    for K in range(1, 9):
        T = mp.matrix(K)
        for i in range(K):
            T[i, i] = qn(2)
            if i + 1 < K:
                T[i, i + 1] = T[i + 1, i] = 1
        J = [qn(k + 1) for k in range(K + 1)]          # J_0 = [1] = 1
        r = [J[k] / J[k - 1] for k in range(1, K + 1)]
        ld = mp.log(mp.det(T)) - mp.fsum(mp.log(x) for x in r)
        piv = mp.fsum(f(1 / x) for x in r)
        ev = mp.eigsy(T)[0]
        spec = mp.fsum(f(1 / ev[i]) for i in range(K))
        print(f"| {K} | {mp.nstr(ld, 3)} | {mp.nstr(piv, 18)} | {mp.nstr(spec, 18)} | {mp.nstr(piv - spec, 6)} |")
    print(f"pivots r_k = [k+1]/[k] -> q = {mp.nstr(q, 12)}; per-rung limit f(1/q) = {mp.nstr(f(1 / q), 18)}")


if __name__ == "__main__":
    main()
