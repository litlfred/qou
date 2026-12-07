"""Four preregistered literature-lead tests (see PREREGISTRATION.md). mpmath only."""
from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf, matrix, eigsy, sqrt
from qou_substrate.precision import set_compute_dps  # noqa: E402
from itertools import combinations
from fractions import Fraction
import sys
set_compute_dps(40)
Q0 = Q_MP

def qint(n, q):
    return n if q == 1 else (q**n - q**(-n)) / (q - 1/q)

def shape(A, T):
    a = Fraction(A, 4); u = Fraction(T, 2)
    rows = [a + u, a + u, a - u, a - u]
    if any(r.denominator != 1 or r < 0 for r in rows):
        return None
    return [int(r) for r in rows]

def Cq(rows, q):
    return sum(qint(j - i, q) for i, r in enumerate(rows) for j in range(r))

def t1():
    print("== T1 q-Casimir of Young shape (JM content), q0 =", mp.nstr(Q0, 12))
    qn = 1 + mpf("1e-6")
    ok_i = ok_ii = True; table = {}
    for A in (8, 12, 16, 24, 40):
        base = shape(A, 0)
        for T in (2, 4):
            sh = shape(A, T)
            if sh is None: continue
            D1 = Cq(sh, 1) - Cq(base, 1)
            Dq = Cq(sh, Q0) - Cq(base, Q0)
            Dn = Cq(sh, qn) - Cq(base, qn)
            R = Dq / D1
            lim = abs(Dn / D1 - 1)
            table[(A, T)] = R
            ok_i &= bool(lim < mpf("1e-4")); ok_ii &= bool(R >= 1)
            print(f"A={A:2d} T={T} shape={sh} D1={mp.nstr(D1,8)} Dq={mp.nstr(Dq,10)} R={mp.nstr(R,8)} lim_err={mp.nstr(lim,3)}")
    ok_iii = True
    for T in (2, 4):
        prev = None
        for A in (8, 12, 16, 24, 40):
            if (A, T) in table:
                if prev is not None and table[(A, T)] < prev: ok_iii = False
                prev = table[(A, T)]
    print("T1 (i) classical limit:", ok_i, "| (ii) R>=1:", ok_ii, "| (iii) R nondecreasing in A:", ok_iii,
          "=> PASS" if (ok_i and ok_ii and ok_iii) else "=> FAIL")

def t2():
    print("== T2 independent contact operators per site")
    # single-nucleon states: (sz, tz) in {+-1/2}^2 as integers 2*sz, 2*tz
    states = [(s, t) for s in (1, -1) for t in (1, -1)]
    res = {}
    for k in range(1, 7):
        # weight multiset of Lambda^k(C^4)
        from collections import Counter
        wt = Counter()
        for sub in combinations(states, k):
            wt[(sum(x[0] for x in sub), sum(x[1] for x in sub))] += 1
        # decompose into SU(2)xSU(2) irreps (2S, 2T): multiplicity m(S,T) = w(S,T)-w(S+1,T)-w(S,T+1)+w(S+1,T+1)
        def w(a, b): return wt.get((a, b), 0)
        n = 0; irreps = {}
        for a in range(0, 2 * k + 1):
            for b in range(0, 2 * k + 1):
                m = w(a, b) - w(a + 2, b) - w(a, b + 2) + w(a + 2, b + 2)
                if m: irreps[(a, b)] = m; n += m * m
        res[k] = n
        print(f"k={k}: irreps (2S,2T):mult {irreps} -> n_k={n}")
    pred = {2: 2, 3: 1, 4: 1, 5: 0, 6: 0}
    ok = all(res[k] == pred[k] for k in pred)
    print("T2 prediction", pred, "=> PASS" if ok else "=> FAIL")

def t3():
    print("== T3 spin-orbit shortfall premise (literature numbers, arithmetic only)")
    f = [mpf("0.50"), mpf("0.38"), mpf("0.34")]
    ratio = max(f) / min(f); mean = sum(f) / 3
    h0 = ratio <= mpf("1.15") and mpf("0.45") <= mean <= mpf("0.55")
    h1 = ratio > mpf("1.33")
    print(f"max/min={mp.nstr(ratio,5)} mean={mp.nstr(mean,4)} H0={h0} H1={h1} ->",
          "H1 (state-dependent), constant 1/2 not supported" if h1 else ("H0" if h0 else "inconclusive"))
    print("model side: not evaluable (no nuclear spin-orbit splittings exposed)")

def t4():
    print("== T4 open U_q(sl2) XXZ chain, gapped regime")
    q = Q0
    E0 = {}
    for N in (4, 6, 8, 10):
        basis = [s for s in range(2**N) if bin(s).count("1") == N // 2]
        idx = {s: i for i, s in enumerate(basis)}
        M = matrix(len(basis), len(basis))
        for s in basis:
            i = idx[s]
            for j in range(N - 1):
                a = (s >> j) & 1; c = (s >> (j + 1)) & 1
                # H = -sum e_j, e_j = [[q^-1,-1],[-1,q]] on (up,down),(down,up); e^2 = (q+1/q) e
                if a == 1 and c == 0: M[i, i] += -1 / q
                if a == 0 and c == 1: M[i, i] += -q
                if a != c:
                    t = s ^ (1 << j) ^ (1 << (j + 1))
                    M[idx[t], i] += 1
        ev = eigsy(M, eigvals_only=True)
        E0[N] = min(ev)
        print(f"N={N} dim={len(basis)} E0={mp.nstr(E0[N],15)}", flush=True)
    d = {N: E0[N + 2] - E0[N] for N in (4, 6, 8)}
    print({N: mp.nstr(v, 12) for N, v in d.items()})
    ratio = abs(d[8] - d[6]) / abs(d[6] - d[4])
    print("convergence ratio |d8-d6|/|d6-d4| =", mp.nstr(ratio, 6), "=> PASS" if ratio < mpf("0.7") else "=> FAIL")
    einf = d[8] / 2
    for N in (6, 8, 10):
        print(f"e_s({N}) = E0 - N*einf = {mp.nstr(E0[N] - N*einf, 10)}")

if __name__ == "__main__":
    which = sys.argv[1:] or ["t1", "t2", "t3", "t4"]
    for w in which: globals()[w]()
