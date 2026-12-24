import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 3))
import itertools, sys, time
from fractions import Fraction as F
from sympy import Rational
from sympy.polys.matrices import DomainMatrix
from sympy import QQ
NG = int(__import__('os').environ.get('NG','3'))
q = F(sys.argv[1] if len(sys.argv) > 1 else 2); qi = 1 / q
N = int(sys.argv[2]) if len(sys.argv) > 2 else 4
L = [(i, j) for i in range(NG) for j in range(NG)]  # lexicographic order
def key(x): return x[0] * NG + x[1]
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
def Dlet(i, j): return {((i, k),(k, j)): F(1) for k in range(NG)} and {(((i, k),), ((k, j),)): F(1) for k in range(NG)}
def delta(w):
    X = {((), ()): F(1)}
    for (i, j) in w: X = mul2(X, Dlet(i, j))
    return X
def perm_len(s): return sum(1 for a in range(NG) for b in range(a + 1, NG) if s[a] > s[b])
Det = {}
for s in itertools.permutations(range(NG)):
    word = tuple((r, s[r]) for r in range(NG))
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
    w=[0]*NG
    for (i,j) in m: w[i]+=1; w[j]-=1
    return tuple(w)
mons = normal(N); idx = {m: i for i, m in enumerate(mons)}
print("monomials", len(mons)); t0 = time.time()
# torus weight filter: h can be nonzero only if weight zero (derivable from invariance; used only to shrink unknowns? NOT used: keep all)
# ideal rows (D-1)*y, deg y <= N-3, reduced so pivots = monomials containing 11,22,33
def ideal_rows():
    rws = []
    for y in mons:
        if len(y) <= N - NG:
            v = {}
            for w, c in mulw(Det, {y: F(1)}).items(): v[w] = v.get(w, 0) + c
            v[y] = v.get(y, 0) - 1
            rws.append({k: c for k, c in v.items() if c != 0})
    return rws
def is_piv(m): return all((i, i) in m for i in range(NG))
import pickle, os as _o, shutil
RK=_os_rr.path.join(_REPO, 'computations/probes/qpw_haar/S%s_N%s.red.ckpt') % (_o.environ['NG'], sys.argv[2])
MIR='/mnt/project-files/qpw_ckpt'
def mirror(path):
    try:
        _o.makedirs(MIR, exist_ok=True); shutil.copy(path, MIR + '/' + _o.path.basename(path))
    except Exception as e: print('mirror failed', e, flush=True)
if not _o.path.exists(RK) and _o.path.exists(MIR + '/S%s_N%s.red.ckpt' % (_o.environ['NG'], sys.argv[2])): shutil.copy(MIR + '/S%s_N%s.red.ckpt' % (_o.environ['NG'], sys.argv[2]), RK)
if _o.path.exists(RK):
    IR, red = pickle.load(open(RK, 'rb')); print('loaded ideal ckpt', flush=True)
else:
    _src = 'IR = ideal_rows()\nred = {}  # pivot monomial -> dict of non-pivot monomials: m = sum red[m]  (mod I)\nM = [dict(r) for r in IR]\nused = set()\nfor r in M:\n    pm = [k for k in r if is_piv(k)]\n    # choose pivot: the largest piv monomial by (len,index)\n    p = max(pm, key=lambda k: (len(k), idx[k])) if pm else None\n    if p is None: print("ideal row without pivot", r); continue\n    c = r[p]; r = {k: v / c for k, v in r.items()}\n    for r2 in M:\n        if r2 is not r and p in r2:\n            f = r2[p]\n            for k, v in r.items(): r2[k] = r2.get(k, 0) - f * v\n            r2.update({k: v for k, v in r2.items() if v == 0}); [r2.pop(k) for k in [k for k, v in r2.items() if v == 0]]\n    red[p] = r\n# second pass: fully reduce so rows only involve non-pivot besides own pivot\nchanged = True\nwhile changed:\n    changed = False\n    for p, r in red.items():\n        for k in [k for k in r if k != p and is_piv(k)]:\n            f = r.pop(k)\n            if k in red:\n                for kk, vv in red[k].items():\n                    if kk == k: continue\n                    r[kk] = r.get(kk, 0) - f * vv\n                changed = True\n            else: r[k] = f\n'
    _g = globals(); exec(_src, _g)
    pickle.dump((_g['IR'], _g['red']), open(RK + '.tmp', 'wb')); _o.replace(RK + '.tmp', RK); mirror(RK)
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
import time, heapq, sys
P = int(__import__('os').environ.get('PRIME', 2**61 - 1))
def md(f): return (f.numerator % P) * pow(f.denominator % P, -1, P) % P
n = sum(1 for m in mons if wt(m)==(0,)*NG); print('weight-0 unknowns', n, flush=True)
piv = {}; rank = 0; t1 = time.time(); nrows = 0
def add(r, rhs=0):
    global rank, nrows
    nrows += 1
    row = {k: md(v) for k, v in r.items()}; row = {k: v for k, v in row.items() if v}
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
            return
    if rhs: print("INCONSISTENT mod p")
import pickle, os as _os
CK=_os_rr.path.join(_REPO, 'computations/probes/qpw_haar/S%s_N%s.ckpt') % (_os.environ['NG'], sys.argv[2])
if not _os.path.exists(CK) and _os.path.exists(MIR + '/S%s_N%s.ckpt' % (_os.environ['NG'], sys.argv[2])): shutil.copy(MIR + '/S%s_N%s.ckpt' % (_os.environ['NG'], sys.argv[2]), CK)
skip=0
if _os.path.exists(CK):
    piv, rank, skip = pickle.load(open(CK,'rb')); print('resumed rank',rank,'skip',skip,flush=True)
else:
    add({idx[()]: F(1)}, 1)
for r_ in ([] if skip else IR):
    if any(wt(k)!=(0,)*NG for k in r_): continue
    row = {}
    for k, c in r_.items(): row[idx[k]] = row.get(idx[k], 0) + c
    add(row)
t0 = time.time(); cnt = 0; _lastck = time.time(); _lastmir = time.time()
for x in mons:
    if rank == n: break
    if wt(x)!=(0,)*NG: continue
    cnt += 1
    if cnt <= skip: continue
    byleft = {}
    for (w1, w2), c in delta(x).items(): byleft.setdefault(w1, {}); byleft[w1][w2] = byleft[w1].get(w2, 0) + c
    perm = {}
    for w1, terms in byleft.items():
        red1 = reduce_first({w1: F(1)})
        for m, cm in red1.items():
            row = perm.setdefault(m, {})
            for w2, c in terms.items():
                if wt(w2)==(0,)*NG: row[idx[w2]] = row.get(idx[w2], 0) + cm * c
    sub = perm.setdefault((), {}); sub[idx[x]] = sub.get(idx[x], 0) - 1
    for r in perm.values(): add(r)
    if cnt % 100 == 0 and time.time()-_lastck > 300:
        pickle.dump((piv, rank, cnt), open(CK+'.tmp','wb')); _os.replace(CK+'.tmp', CK); _lastck = time.time()
        if time.time() - _lastmir > 900: mirror(CK); _lastmir = time.time()
    if cnt % 200 == 0: print("x", cnt, "deg", len(x), "rank", rank, "/", n, "%.0fs" % (time.time()-t0), flush=True)
print("modular rank", rank, "of", n, "rows", nrows, "in %.1fs" % (time.time() - t1), flush=True)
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
def cof(i, j):  # q-minor rows != j, cols != i
    rs = tuple(r for r in range(NG) if r != j); cs = tuple(c for c in range(NG) if c != i)
    X = {}
    for t in itertools.permutations(range(NG-1)):
        word = tuple((rs[a], cs[t[a]]) for a in range(NG-1))
        l = sum(1 for a in range(NG-1) for b in range(a+1, NG-1) if t[a] > t[b])
        for w, c in reduce(word).items(): X[w] = X.get(w, 0) + c * (-q) ** l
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
for i in range(NG):
    pr=mulw({((i,i),):F(1)},Sletter(i,i)); tot=0
    for w,cc in pr.items(): tot=(tot+md(cc)*sol.get(idx[w],0))%P
    v=ratrec(tot,P); pred=q**(2*i)/sum(q**(2*k) for k in range(NG))
    print("SU(%d) h(u_%d%d S(u_%d%d)) ="%(NG,i+1,i+1,i+1,i+1),v,"predicted",pred,"match",v==pred,flush=True)

if os.environ.get("BLOCK")=="adj":
    dq=lambda m:(q**m-q**-m)/(q-q**-1)
    c=mulw({((0,0),):F(1)},Sletter(NG-1,NG-1)); Sc=mulw({((NG-1,NG-1),):F(1)},Sletter(0,0))
    X=mulw(c,Sc); tot=0
    for w,cc in X.items(): tot=(tot+md(cc)*sol.get(idx[w],0))%P
    print("SU(4) adjoint h(cS(c)) =",ratrec(tot,P),"predicted",q**-6/(dq(3)*dq(5)),flush=True)
