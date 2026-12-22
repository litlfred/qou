"""w1dk route 1: does the SU(4) irrep (P,P',P'') contain (S=0, isospin T)?  Exact integer weight
multiplicities by Gelfand-Tsetlin patterns, then SU(2)xSU(2) multiplicities by differences."""
import json, itertools
from collections import Counter
def gt_weights(lam):
    # returns Counter {(m1,m2,m3,m4): count} content of SSYT of shape lam in 4 letters
    def rec(row, k):
        # row has length k; yields content vectors of the tableau (counts of letters 1..k)
        if k == 1:
            yield (row[0],); return
        # interlacing rows of length k-1: row[i] >= nxt[i] >= row[i+1]
        ranges = [range(row[i+1], row[i]+1) for i in range(k-1)]
        for nxt in itertools.product(*ranges):
            for c in rec(list(nxt), k-1):
                yield c + (sum(row)-sum(nxt),)
    return Counter(rec(list(lam), len(lam)))
def mult_ST(lam):
    W = gt_weights(lam)
    N = Counter()
    for m, c in W.items():
        sz = (m[0]+m[1]-m[2]-m[3]); tz = (m[0]-m[1]+m[2]-m[3])   # twice the projections
        N[(sz, tz)] += c
    def n(a, b): return N.get((a, b), 0)
    out = {}
    for s2 in range(0, 40):
        for t2 in range(0, 40):
            v = n(s2, t2) - n(s2+2, t2) - n(s2, t2+2) + n(s2+2, t2+2)
            if v: out[(s2, t2)] = v    # (2S, 2T) -> multiplicity
    return out
res = {}
for T in range(0, 7):
    P, P1, P2 = (0, T, 0) if T % 2 == 0 else (1, T-1, 1)
    lam = [P2+P1+P, P2+P1, P2, 0]
    ms = mult_ST(lam)
    contains = ms.get((0, 2*T), 0)
    # minimal Casimir among irreps with n = sum lam, containing (0,T): enumerated below
    res[T] = dict(lam=lam, contains_S0_T=contains)
    print(T, lam, "contains (S=0,T):", contains)
# lowest-Casimir check: among all SU(4) irreps (P,P',P'') with P+2P'+3P'' <= 3T+? containing (0,T)
def C2(l):
    n = sum(l); cols = [sum(1 for x in l if x > j) for j in range(max(l) if max(l) else 0)]
    return (n*(4*4-n) + 4*sum(x*x for x in l) - 4*sum(c*c for c in cols))  # = 8*C2, integer arithmetic
low = {}
for T in range(0, 7):
    best = None
    for P in range(0, T+3):
        for P1 in range(0, T+3):
            for P2 in range(0, T+3):
                lam = [P2+P1+P, P2+P1, P2, 0]
                if sum(lam) > 40: continue
                # irrep at n=4k: pad to the same n mod 4 is automatic by adding full columns; C2 differs by n only
                if (0, 2*T) in mult_ST(lam):
                    # compare at common n=4k via 8*C2 - n(16-n)... use C2 with k columns added: add m=ceil
                    n0 = sum(lam); m = (-n0) % 4  # n0 + 4m' = 4k needs n0 % 4 == 0 for SU(4) with S=0,T
                    if n0 % 4: continue
                    val = C2(lam)
                    if best is None or val < best[0]: best = (val, (P, P1, P2))
    low[T] = best
    print("T", T, "lowest-C2 irrep containing (0,T) with n%4==0:", best)
json.dump(dict(contains=res, lowest={str(k): v for k, v in low.items()}), open("computations/nuclear/w1dk-route1-branching-check.result.json", "w"), indent=1, default=str)
