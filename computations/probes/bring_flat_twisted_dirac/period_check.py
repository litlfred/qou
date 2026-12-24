"""Bring's curve: S5-fixed points of J and the theta test for the invariant even characteristic [0,0].
Exact ints / Fractions / mpmath only (replaces the earlier numpy/float64 version; the A5 analysis is in
a5_kernel_action.py).  Env SIGN=0: group = W(A4) as is; SIGN=1: twisted by sgn (geometric action:
odd elements swap the two rulings).  Env N (default 7), DPS (default 30)."""
import itertools, os
from qou_substrate.precision import set_compute_dps  # noqa: E402
from fractions import Fraction as F
from mpmath import mp, mpf, mpc, kleinj, findroot, pi, exp, sqrt, matrix, cos

DPS = int(os.environ.get('DPS', '30'))
NTR = int(os.environ.get('N', '7'))
set_compute_dps(DPS)  # ---------------------------------------------------------------- 1. lattice, reflections
M = [[4,1,-1,1],[1,4,1,-1],[-1,1,4,1],[1,-1,1,4]]
Mp = [[2,-1,1,-1],[-1,2,-1,1],[1,-1,2,-1],[-1,1,-1,2]]
def mm(A, B): return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def tr(A): return [list(r) for r in zip(*A)]
I4 = [[int(i == j) for j in range(4)] for i in range(4)]
assert mm(M, Mp) == [[5*e for e in r] for r in I4] and Mp == tr(Mp)
def q(v): return sum(v[i]*Mp[i][j]*v[j] for i in range(4) for j in range(4))
roots = [v for v in itertools.product(range(-3, 4), repeat=4) if q(v) == 2]
print("norm-2 vectors:", len(roots))
def refl(r):
    Mr = [sum(Mp[i][j]*r[j] for j in range(4)) for i in range(4)]     # M' r
    return [[I4[i][j] - r[i]*Mr[j] for j in range(4)] for i in range(4)]
refls = [refl(r) for r in roots]
for R in refls:
    assert mm(R, R) == I4 and mm(R, M) == mm(M, tr(R))                  # R^-1 = R, R M = M R^-T
def key(A): return tuple(map(tuple, A))
def det4(A):
    # exact Laplace expansion
    def det(Mx):
        n = len(Mx)
        if n == 1: return Mx[0][0]
        return sum((-1)**j * Mx[0][j] * det([r[:j]+r[j+1:] for r in Mx[1:]]) for j in range(n))
    return det(A)
def closure(gens):
    G = {key(I4): I4}; fr = [I4]
    while fr:
        new = []
        for g in fr:
            for s in gens:
                h = mm(s, g)
                if key(h) not in G: G[key(h)] = h; new.append(h)
        fr = new
    return G
S5 = closure(refls); assert len(S5) == 120
A5 = {k: g for k, g in S5.items() if det4(g) == 1}; assert len(A5) == 60
odd = [g for g in S5.values() if det4(g) == -1]
print("|S5| =", len(S5), "|A5| =", len(A5), " det = -1 on all", len(odd), "odd elements (they swap the two rulings of the quadric)")

# conjugacy classes of A5 by order / trace on V
def order(g):
    k, h = 1, g
    while key(h) != key(I4): h = mm(h, g); k += 1
    return k
cls = {}
for g in A5.values(): cls.setdefault((order(g), sum(g[i][i] for i in range(4))), []).append(g)
print("A5 classes (order, trace on V):", {k: len(v) for k, v in sorted(cls.items())})

# ---------------------------------------------------------------- 2. tau0
t0 = mpc(-0.5, 0)
target = -mpf(29)**3*5/32
t = findroot(lambda s: (1728*kleinj(mpc(-mpf(1)/2, s))).real - target, mpf('0.186676'))
tau0 = mpc(-mpf(1)/2, t)
print("tau0 =", mp.nstr(tau0, 20), " j(5 tau0) =", mp.nstr((1728*kleinj(5*tau0)).real, 20), "(paper: -25/2)")
tau = [[tau0*M[i][k] for k in range(4)] for i in range(4)]


SIGN = int(os.environ.get('SIGN', '0'))
gens = [[[(-1 if SIGN else 1)*e for e in r] for r in R] for R in refls]
GS = closure(gens); assert len(GS) == 120
Nd = 30
def fixed(act_list):
    out = []
    for v in itertools.product(range(Nd), repeat=4):
        if all(all(sum((act[i][j] - I4[i][j]) * v[j] for j in range(4)) % Nd == 0 for i in range(4)) for act in act_list):
            out.append(tuple(F(c, Nd) for c in v))
    return out
Gl = list(GS.values())
fa = fixed(Gl); fb = fixed([tr(g) for g in Gl])
print("SIGN =", SIGN, " S5-fixed a:", len(fa), " b:", len(fb))
rng = range(-NTR, NTR + 1)
ns = list(itertools.product(rng, repeat=4))
e0 = [exp(1j*pi*sum(n[i]*tau[i][j]*n[j] for i in range(4) for j in range(4))) for n in ns]
def zvec(a, b):
    return [mpf(a[i].numerator)/a[i].denominator + sum(tau[i][k]*(mpf(b[k].numerator)/b[k].denominator) for k in range(4)) for i in range(4)]
def theta(z): return sum(e0[m]*exp(2j*pi*sum(ns[m][i]*z[i] for i in range(4))) for m in range(len(ns)))
for a in fa:
    for b in fb:
        print("  a =", [str(x) for x in a], "b =", [str(x) for x in b], "|theta| =", mp.nstr(abs(theta(zvec(a, b))), 6))
