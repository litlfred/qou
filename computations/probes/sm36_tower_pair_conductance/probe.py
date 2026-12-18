import sys
import mpmath as mp
sys.path[:0] = ["computations", "computations/substrate", "tools/qou-substrate/python", "tools/pyhecke/python"]
from y_lambda_su_n import schur_principal, f_lambda
from qou_substrate.constants import q_at
# HELD non-exact (owner card 2026-12-18 "Exact where possible, hold rest"): q0 enters as a
# 30-digit rational, so the tower conductance is an exact rational in principle, but its size
# explodes through the Schur-complement chain (A=8 already a 210k-bit numerator, 65 s with flint
# fmpq_mat; A=30 out of reach). Kept at 30 dps.
mp.mp.dps = 30
q = mp.mpf(str(q_at(30)))
def levelweights(n):
    shapes = [(n - k, k) if k else (n,) for k in range(0, n // 2 + 1)]
    s = {sh: schur_principal(sh, 2, q) for sh in shapes}
    Z = mp.fsum(s[sh] * f_lambda(sh) for sh in shapes)
    return shapes, {sh: s[sh] / Z for sh in shapes}
def children(sh):
    out = [(sh[0] + 1,) + sh[1:]]
    if len(sh) == 1: out.append((sh[0], 1))
    elif sh[1] < sh[0]: out.append((sh[0], sh[1] + 1))
    return [tuple(x for x in c if x) for c in out]
def Q(A, check=False):
    N = 3 * A
    Y = {}; S = {}
    for n in range(1, N + 1):
        S[n], Y[n] = levelweights(n)
    if check:
        err = max(abs(Y[n][mu] - mp.fsum(Y[n+1][c] for c in children(mu) if c in Y[n+1])) for n in range(1, N) for mu in S[n])
        print("P0 max consistency error", mp.nstr(err, 3))
    idx = {n: {sh: i for i, sh in enumerate(S[n])} for n in S}
    D = {n: mp.zeros(len(S[n]), len(S[n])) for n in S}
    B = {}
    for n in range(1, N):
        B[n] = mp.zeros(len(S[n]), len(S[n+1]))
        for mu in S[n]:
            for c in children(mu):
                if c in idx[n+1]:
                    cond = Y[n+1][c] / Y[n][mu]
                    B[n][idx[n][mu], idx[n+1][c]] += cond
                    D[n][idx[n][mu], idx[n][mu]] += cond
                    D[n+1][idx[n+1][c], idx[n+1][c]] += cond
    R = D[N - 1]
    for n in range(N - 2, 0, -1):
        R = D[n] - B[n] * mp.inverse(R) * B[n].T
    return R[0, 0]
if __name__ == "__main__":
    out = {}
    for A in (2, 4, 8, 12, 17, 24, 30):
        out[A] = Q(A, check=(A == 2)); print(A, mp.nstr(out[A], 10), "S", mp.nstr(out[A] * A, 10), flush=True)
    v = [out[a] * a for a in (8, 12, 17, 24, 30)]
    print("S max/min", mp.nstr(max(v) / min(v), 6))
    print("P1 decreasing:", all(out[a] > out[b] for a, b in zip((2, 4, 8, 12, 17, 24), (4, 8, 12, 17, 24, 30))))
