import itertools, sys, time
from fractions import Fraction as F
from sympy import Rational
from sympy.polys.matrices import DomainMatrix
from sympy import QQ
q = F(int(sys.argv[1]) if len(sys.argv) > 1 else 2); qi = 1 / q
N = int(sys.argv[2]) if len(sys.argv) > 2 else 4
L = [(i, j) for i in range(3) for j in range(3)]  # lexicographic order
def key(x): return x[0] * 3 + x[1]
cache = {}
def rule(x, y):  # x>y adjacent; return list of (coef, word-tuple)
    c, d = x; a, b = y
    if a == c: return [(qi, (y, x))]
    if b == d: return [(qi, (y, x))]
    if b < d: return [(F(1), (y, x)), (-(q - qi), ((a, d), (c, b)))]
    return [(F(1), (y, x))]
def reduce(w):
    if w in cache: return cache[w]
    for i in range(len(w) - 1):
        if key(w[i]) > key(w[i + 1]):
            out = {}
            for c, rep in rule(w[i], w[i + 1]):
                for ww, cc in reduce(w[:i] + rep + w[i + 2:]).items():
                    out[ww] = out.get(ww, 0) + c * cc
            out = {k: v for k, v in out.items() if v != 0}
            cache[w] = out; return out
    cache[w] = {w: F(1)}; return cache[w]
def mulw(X, Y):
    out = {}
    for w1, c1 in X.items():
        for w2, c2 in Y.items():
            for w, c in reduce(w1 + w2).items(): out[w] = out.get(w, 0) + c1 * c2 * c
    return {k: v for k, v in out.items() if v != 0}
def mul2(X, Y):
    out = {}
    for (a1, a2), c1 in X.items():
        for (b1, b2), c2 in Y.items():
            for w1, d1 in reduce(a1 + b1).items():
                for w2, d2 in reduce(a2 + b2).items():
                    out[(w1, w2)] = out.get((w1, w2), 0) + c1 * c2 * d1 * d2
    return {k: v for k, v in out.items() if v != 0}
def Dlet(i, j): return {((i, k),(k, j)): F(1) for k in range(3)} and {(((i, k),), ((k, j),)): F(1) for k in range(3)}
def delta(w):
    X = {((), ()): F(1)}
    for (i, j) in w: X = mul2(X, Dlet(i, j))
    return X
def perm_len(s): return sum(1 for a in range(3) for b in range(a + 1, 3) if s[a] > s[b])
Det = {}
for s in itertools.permutations(range(3)):
    word = tuple((r, s[r]) for r in range(3))
    for w, c in reduce(word).items(): Det[w] = Det.get(w, 0) + c * (-q) ** perm_len(s)
Det = {k: v for k, v in Det.items() if v != 0}
# P8: Delta(D) = D (x) D and relations
def tens(X, Y):
    out = {}
    for a, c1 in X.items():
        for b, c2 in Y.items(): out[(a, b)] = out.get((a, b), 0) + c1 * c2
    return out
dD = {}
for w, c in Det.items():
    for k, v in delta(w).items(): dD[k] = dD.get(k, 0) + c * v
dD = {k: v for k, v in dD.items() if v != 0}
print("P8 Delta(D)=D(x)D:", dD == {k: v for k, v in tens(Det, Det).items() if v != 0})
# monomials
def normal(N):
    out = []
    for n in range(N + 1):
        for ws in itertools.combinations_with_replacement(L, n): out.append(tuple(ws))
    return out
def wt(m):
    w=[0,0,0]
    for (i,j) in m: w[i]+=1; w[j]-=1
    return tuple(w)
mons = normal(N); idx = {m: i for i, m in enumerate(mons)}
print("monomials", len(mons)); t0 = time.time()
# torus weight filter: h can be nonzero only if weight zero (derivable from invariance; used only to shrink unknowns? NOT used: keep all)
# ideal rows (D-1)*y, deg y <= N-3, reduced so pivots = monomials containing 11,22,33
def ideal_rows():
    rws = []
    for y in mons:
        if len(y) <= N - 3:
            v = {}
            for w, c in mulw(Det, {y: F(1)}).items(): v[w] = v.get(w, 0) + c
            v[y] = v.get(y, 0) - 1
            rws.append({k: c for k, c in v.items() if c != 0})
    return rws
def is_piv(m): return (0, 0) in m and (1, 1) in m and (2, 2) in m
IR = ideal_rows()
red = {}  # pivot monomial -> dict of non-pivot monomials: m = sum red[m]  (mod I)
M = [dict(r) for r in IR]
used = set()
for r in M:
    pm = [k for k in r if is_piv(k)]
    # choose pivot: the largest piv monomial by (len,index)
    p = max(pm, key=lambda k: (len(k), idx[k])) if pm else None
    if p is None: print("ideal row without pivot", r); continue
    c = r[p]; r = {k: v / c for k, v in r.items()}
    for r2 in M:
        if r2 is not r and p in r2:
            f = r2[p]
            for k, v in r.items(): r2[k] = r2.get(k, 0) - f * v
            r2.update({k: v for k, v in r2.items() if v == 0}); [r2.pop(k) for k in [k for k, v in r2.items() if v == 0]]
    red[p] = r
# second pass: fully reduce so rows only involve non-pivot besides own pivot
changed = True
while changed:
    changed = False
    for p, r in red.items():
        for k in [k for k in r if k != p and is_piv(k)]:
            f = r.pop(k)
            if k in red:
                for kk, vv in red[k].items():
                    if kk == k: continue
                    r[kk] = r.get(kk, 0) - f * vv
                changed = True
            else: r[k] = f
print("ideal pivots", len(red))
def reduce_first(vec):
    out = dict(vec)
    for p in [k for k in out if is_piv(k)]:
        f = out.pop(p)
        if p not in red: out[p] = f; continue
        for kk, vv in red[p].items():
            if kk == p: continue
            out[kk] = out.get(kk, 0) - f * vv
    return {k: v for k, v in out.items() if v != 0}
rows = []
for x in mons:
    if wt(x)!=(0,0,0): continue
    byleft = {}
    for (w1, w2), c in delta(x).items(): byleft.setdefault(w1, {}); byleft[w1][w2] = byleft[w1].get(w2, 0) + c
    # equation sum_{w1} w1 * h(terms) - h(x)*() in A/I : reduce each w1 and collect per quotient monomial
    perm = {}
    for w1, terms in byleft.items():
        red1 = reduce_first({w1: F(1)})
        for m, cm in red1.items():
            row = perm.setdefault(m, {})
            for w2, c in terms.items():
                if wt(w2)==(0,0,0): row[idx[w2]] = row.get(idx[w2], 0) + cm * c
    sub = perm.setdefault((), {}); sub[idx[x]] = sub.get(idx[x], 0) - 1
    rows.extend(perm.values())
for r_ in IR:  # h(I)=0
    if any(wt(k)!=(0,0,0) for k in r_): continue
    row = {}
    for k, c in r_.items(): row[idx[k]] = row.get(idx[k], 0) + c
    rows.append(row)
row = {idx[()]: F(1)}; rows.append(row)  # h(1)=1 appended as affine row below
print("rows", len(rows), "built in %.1fs" % (time.time() - t0))

import time
P = int(__import__('os').environ.get('PRIME', 2**61 - 1))
def md(f): return (f.numerator % P) * pow(f.denominator % P, -1, P) % P
t1 = time.time()
rowsm = []
for r in rows:
    d = {k: md(v) for k, v in r.items()}
    d = {k: v for k, v in d.items() if v}
    rowsm.append(d)
rhs_row = len(rowsm) - 1  # last row is h(1)=1: rhs 1
n = sum(1 for m in mons if wt(m)==(0,0,0)); print('weight-0 unknowns', n)
piv = {}  # col -> (row dict normalised with pivot coeff 1, rhs)
import heapq
rank = 0
for ri, r in enumerate(rowsm):
    row = dict(r); rhs = 1 if ri == rhs_row else 0
    heap = list(row); heapq.heapify(heap)
    while heap:
        c = heapq.heappop(heap)
        if c not in row: continue
        v = row[c]
        if v == 0: del row[c]; continue
        if c in piv:
            pr, prhs = piv[c]
            for k, pv in pr.items():
                nv = (row.get(k, 0) - v * pv) % P
                if nv: 
                    if k not in row: heapq.heappush(heap, k)
                    row[k] = nv
                else: row.pop(k, None)
            rhs = (rhs - v * prhs) % P
        else:
            inv = pow(v, -1, P)
            row = {k: x * inv % P for k, x in row.items()}; rhs = rhs * inv % P
            piv[c] = (row, rhs); rank += 1
            break
    else:
        if rhs: print("INCONSISTENT mod p")
    if rank == n: pass
print("modular rank", rank, "of", n, "in %.1fs" % (time.time() - t1))
sol = {}
for c in sorted(piv, reverse=True):
    pr, prhs = piv[c]
    val = prhs
    for k, pv in pr.items():
        if k != c: val = (val - pv * sol.get(k, 0)) % P
    sol[c] = val
def ratrec(a, m):
    r0, r1, s0, s1 = m, a % m, 0, 1
    B = int((m // 2) ** 0.5)
    while r1 > B: qq = r0 // r1; r0, r1 = r1, r0 - qq * r1; s0, s1 = s1, s0 - qq * s1
    if s1 == 0 or abs(s1) > B: return None
    return F(r1, s1) if s1 > 0 else F(-r1, -s1)
def minor2(i):
    rr = tuple(r for r in range(3) if r != i)
    (r1, r2) = rr; X = {}
    for w, c in reduce(((r1, r1), (r2, r2))).items(): X[w] = X.get(w, 0) + c
    for w, c in reduce(((r1, r2), (r2, r1))).items(): X[w] = X.get(w, 0) - q * c
    return {k: v for k, v in X.items() if v != 0}
def cof(i, j):  # q-minor rows != j, cols != i
    rs = tuple(r for r in range(3) if r != j); cs = tuple(c for c in range(3) if c != i)
    (r1, r2), (c1, c2) = rs, cs; X = {}
    for w, c in reduce(((r1, c1), (r2, c2))).items(): X[w] = X.get(w, 0) + c
    for w, c in reduce(((r1, c2), (r2, c1))).items(): X[w] = X.get(w, 0) - q * c
    return {k: v for k, v in X.items() if v != 0}
def Sletter(k, j): return {w: v * (-q) ** (k - j) for w, v in cof(k, j).items()}
def Swords(X):  # antipode of an element: reverse words, S letterwise (anti-homomorphism)
    out = {}
    for w, c in X.items():
        term = {(): F(1)}
        for (a, b) in reversed(w): term = mulw(term, Sletter(a, b))
        for ww, cc in term.items(): out[ww] = out.get(ww, 0) + c * cc
    return {k: v for k, v in out.items() if v != 0}
import os
dimq=lambda n:(q**n-q**-n)/(q-q**-1)
spec=os.environ.get("BLOCK","11")
if spec=="11":
    c=mulw({((0,0),):F(1)},Sletter(2,2)); Sc=mulw({((2,2),):F(1)},Sletter(0,0)); pred=q**-4/(dimq(2)*dimq(4))
elif spec=="30":
    u=lambda:{((0,0),):F(1)}
    c=mulw(mulw(u(),u()),u()); S1=Sletter(0,0); Sc=mulw(mulw(S1,S1),S1); pred=q**-6/(dimq(4)*dimq(5)/dimq(2))
else:
    c=mulw(mulw({((0,0),):F(1)},{((0,0),):F(1)}),Sletter(2,2))
    Sc=mulw(mulw({((2,2),):F(1)},Sletter(0,0)),Sletter(0,0)); pred=q**-6/(dimq(3)*dimq(5))
X=mulw(c,Sc); tot=0
for w,cc in X.items(): tot=(tot+md(cc)*sol.get(idx[w],0))%P
print("block",spec,"h(cS(c)) =",ratrec(tot,P),"predicted",pred)
