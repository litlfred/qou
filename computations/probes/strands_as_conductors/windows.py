"""Strands as conductors: cheapest exchanges of two, three and four nucleons, three strands each.

Exploratory, float64. Cost = moved strands minus the most loops. Gain = kappa times a network quantity.
No measured value. Note: docs/audits/2027-01-02-strands-as-conductors.md
"""
import itertools
import numpy as np
from functools import lru_cache
def tables(N,s=3):
    def rows(rem,n):
        if n==1: yield (rem,); return
        for a in range(rem+1):
            for r in rows(rem-a,n-1): yield (a,)+r
    R=list(rows(s,N))
    def rec(i,col,acc):
        if i==N-1:
            if sum(col)==s: yield acc+(tuple(col),)
            return
        for r in R:
            c=[x-y for x,y in zip(col,r)]
            if min(c)>=0: yield from rec(i+1,c,acc+(r,))
    yield from rec(0,[s]*N,())
def maxloops(N):
    cyc=[]
    for l in range(2,N+1):
        for S in itertools.combinations(range(N),l):
            for p in itertools.permutations(S[1:]):
                o=(S[0],)+p; cyc.append([(o[i],o[(i+1)%l]) for i in range(l)])
    @lru_cache(None)
    def f(t):
        # first nonzero off-diagonal arc must lie in some cycle
        for i in range(N*N):
            if t[i]: break
        else: return 0
        a=(i//N,i%N); best=-99
        for c in cyc:
            if a in c and all(t[x*N+y] for x,y in c):
                u=list(t)
                for x,y in c: u[x*N+y]-=1
                best=max(best,1+f(tuple(u)))
        return best
    return f
def run(N):
    f=maxloops(N); seen={}
    for T in tables(N):
        off=tuple(0 if i==j else T[i][j] for i in range(N) for j in range(N))
        c=tuple(off[i*N+j]+off[j*N+i] for i in range(N) for j in range(i+1,N))
        neutral=all((off[i*N+j]-off[j*N+i])%3==0 for i in range(N) for j in range(N))
        cost=sum(off)-f(off)
        k=(c,neutral); seen[k]=min(seen.get(k,99),cost)
    return seen
def L(c,N):
    M=np.zeros((N,N)); 
    for (i,j),w in zip(itertools.combinations(range(N),2),c): M[i,i]+=w;M[j,j]+=w;M[i,j]-=w;M[j,i]-=w
    return M


def windows(gain, lo, hi):
    for N in (2, 3, 4):
        V = [(gain(L(c, N), N), k, n, c) for (c, n), k in run(N).items()]
        last = None
        for kap in np.exp(np.linspace(np.log(lo), np.log(hi), 600)):
            b = min(k - kap * e for e, k, n, c in V)
            tag = sorted({(k, n, tuple(sorted(c))) for e, k, n, c in V if abs(k - kap * e - b) < 1e-9})
            if tag != last:
                print(N, "kappa", round(float(kap), 3), "(crossings, neutral, conductances)", tag)
            last = tag


if __name__ == "__main__":
    print("trees"); windows(lambda M, N: np.log(max(np.linalg.det(M[1:, 1:]), 1e-300)), .05, 200)
    for m in (.3, 1, 3, 10):
        print("ground", m); windows(lambda M, N: np.linalg.slogdet(np.eye(N) + M / m)[1], .05, 200)
    for b in (.1, 1, 10):
        print("compliance", b); windows(lambda M, N: N - np.trace(np.linalg.inv(np.eye(N) + b * M)), .3, 3000)
    rng = np.random.default_rng(0); bad = 0
    for t in range(5000):
        N = rng.integers(3, 7); l = rng.integers(3, N + 1); pairs = list(itertools.combinations(range(N), 2))
        B = {e: (rng.integers(1, 4) if rng.random() < .5 else 0) for e in pairs}; b = 10 ** rng.uniform(-2, 2)
        Z = [tuple(sorted((i, (i + 1) % l))) for i in range(l)]
        f = lambda ex: np.trace(np.linalg.inv(np.eye(N) + b * L(tuple(B[e] + ex.get(e, 0) for e in pairs), N)))
        bad += min(f({z: 2 for z in Z if z != e}) for e in Z) > f({z: 1 for z in Z}) + 1e-10
    print("compliance: loops that beat every choice of swaps:", bad, "of 5000")
