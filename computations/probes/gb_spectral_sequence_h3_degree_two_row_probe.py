#!/usr/bin/env python3
"""Degree-two row of the length spectral sequence of H_3(q); certificates for
QOU/BraidsAndKnots/LengthSpectralSequenceH3Degree2.lean.

Bean qou-533j. Steps (all exact: sympy rationals and python-flint fmpq; no floats):
  1. NC_3 Hochschild 2-cocycles (789 nonzero cocycle equations on the 216 entries): Z^2 has
     dimension 33, B^2 = d(1-cochains) dimension 31, so HH^2(NC_3) = 2, all in weight 2.
  2. tgtL, tgtD = weight-2 parts of d(witL h 1), d(witD h 1) (the witnesses of
     LengthSpectralSequenceH3.lean); their parts of weight < 2 vanish (asserted).
  3. Basis P = tgtL|_{h=0} / 2, Q = tgtD|_{h=0}; 31 independent coboundary columns; 33 rows with an
     invertible integer minor S (det 144). Coordinates (times 6) are 6 S^{-1} f|_rows.
     Result: 6 tgtL = 3(h^2+4) P + h^2 Q + d gL,  3 tgtD = (h^2+3) Q + d gD,
     change-of-basis determinant (h^2+3)(h^2+4)/6.
  4. For each of the 216 entries, the linear form 6 f_e - (coordinates applied) vanishes on cocycles;
     its expression in the cocycle equations (the linear_combination coefficients) is found by one
     rref over Q and verified.
  5. HH^2(NC_3) and HH^3(NC_3) by weight (exact): HH^2 = 2 and HH^3 = 3, both all in weight 2.
Run: python3 -u <this>   (~1 min). Writes <this>.json with the certificates.
"""
from __future__ import annotations
import json, sys
from pathlib import Path
import sympy as sp
from flint import fmpq_mat, fmpq

h = sp.Symbol('h')

L = [0, 1, 1, 2, 2, 3]
N = 6
HT = [[[1,0,0,0,0,0],[0,1,0,0,0,0],[0,0,1,0,0,0],[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,0,0,1]],
 [[0,1,0,0,0,0],[1,'h',0,0,0,0],[0,0,0,0,1,0],[0,0,0,0,0,1],[0,0,1,0,'h',0],[0,0,0,1,0,'h']],
 [[0,0,1,0,0,0],[0,0,0,1,0,0],[1,0,'h',0,0,0],[0,1,0,'h',0,0],[0,0,0,0,0,1],[0,0,0,0,1,'h']],
 [[0,0,0,1,0,0],[0,0,1,'h',0,0],[0,0,0,0,0,1],[0,0,0,0,1,'h'],[1,0,'h',0,0,'h'],[0,1,0,'h','h','h**2']],
 [[0,0,0,0,1,0],[0,0,0,0,0,1],[0,1,0,0,'h',0],[1,'h',0,0,0,'h'],[0,0,0,1,0,'h'],[0,0,1,'h','h','h**2']],
 [[0,0,0,0,0,1],[0,0,0,0,1,'h'],[0,0,0,1,0,'h'],[0,0,1,'h','h','h**2'],[0,1,0,'h','h','h**2'],[1,'h','h','h**2','h**2','h**3 + h']]]
T = [[[sp.sympify(str(e), locals={'h': h}) for e in r] for r in m] for m in HT]
NC = [[[(T[x][y][v].subs(h, 0) if L[v] == L[x] + L[y] else 0) for v in range(N)] for y in range(N)] for x in range(N)]
WIT_L = [['0']*6, ['-h','2','0','0','0','0'], ['-h','0','2','0','0','0'], ['0','-h','-h','4','0','0'],
         ['0','-h','-h','0','4','0'], ['0','0','0','-h','-h','6']]
WIT_D = [['0']*6, ['0','0','-1','0','-h','1'], ['0','-1','0','-2*h','h','1'], ['0','-h','-3*h','-2*h**2','2','2*h'],
         ['0','-2*h','0','2','0','0'], ['0','0','0','2*h','0','0']]
witL = [[sp.sympify(e, locals={'h': h}) for e in r] for r in WIT_L]
witD = [[sp.sympify(e, locals={'h': h}) for e in r] for r in WIT_D]
idx = [(x, y, v) for x in range(N) for y in range(N) for v in range(N)]
pos = {k: i for i, k in enumerate(idx)}


def wt(k):
    return L[k[0]] + L[k[1]] - L[k[2]]


def d1(Tb, c, x, y, v):
    return sp.expand(sum(Tb[x][z][v] * c[y][z] for z in range(N)) - sum(Tb[x][y][u] * c[u][v] for u in range(N))
                     + sum(c[x][z] * Tb[z][y][v] for z in range(N)))


def d2(f, x, y, z, v):
    return sp.expand(sum(NC[x][u][v] * f[(y, z, u)] for u in range(N)) - sum(NC[x][y][u] * f[(u, z, v)] for u in range(N))
                     + sum(NC[y][z][u] * f[(x, u, v)] for u in range(N)) - sum(f[(x, y, u)] * NC[u][z][v] for u in range(N)))


def Q_(v):
    v = sp.Rational(v)
    return fmpq(int(v.p), int(v.q))


def main():
    # 2. targets
    tL = {k: d1(T, witL, *k) for k in idx}
    tD = {k: d1(T, witD, *k) for k in idx}
    assert all(tL[k] == 0 and tD[k] == 0 for k in idx if wt(k) < 2)
    tL = {k: (tL[k] if wt(k) == 2 else sp.Integer(0)) for k in idx}
    tD = {k: (tD[k] if wt(k) == 2 else sp.Integer(0)) for k in idx}
    # 1. cocycle equations
    F = {k: sp.Symbol('f_%d_%d_%d' % k) for k in idx}
    eqs = [(k, d2(F, *k)) for k in [(x, y, z, v) for x in range(N) for y in range(N) for z in range(N) for v in range(N)]]
    eqs = [(k, e) for k, e in eqs if e != 0]
    fl = [F[k] for k in idx]
    A = fmpq_mat(len(eqs), len(idx))
    for i, (_, e) in enumerate(eqs):
        for j, f in enumerate(fl):
            c = e.coeff(f)
            if c != 0:
                A[i, j] = Q_(c)
    rkZ = A.rank()
    Bcols = []
    for w in range(N):
        for u in range(N):
            c = [[1 if (i, j) == (w, u) else 0 for j in range(N)] for i in range(N)]
            Bcols.append(((w, u), [d1(NC, c, *k) for k in idx]))
    Bm = fmpq_mat(len(idx), len(Bcols))
    for j, (_, col) in enumerate(Bcols):
        for i, v in enumerate(col):
            Bm[i, j] = Q_(v)
    print(f"Z^2 dim {len(idx) - rkZ}, B^2 dim {Bm.rank()}, HH^2(NC_3) = {len(idx) - rkZ - Bm.rank()}")
    # 3. basis P, Q + independent coboundary columns
    P = [sp.Rational(tL[k].subs(h, 0), 2) for k in idx]
    Qv = [tD[k].subs(h, 0) for k in idx]
    cols = [('P', P), ('Q', Qv)]
    for name, col in Bcols:
        trial = cols + [(name, col)]
        M = fmpq_mat(len(idx), len(trial))
        for j, (_, cc) in enumerate(trial):
            for i, v in enumerate(cc):
                M[i, j] = Q_(v)
        if M.rank() == len(trial):
            cols = trial
    m = len(cols)
    assert m == len(idx) - rkZ
    M = fmpq_mat(len(idx), m)
    for j, (_, cc) in enumerate(cols):
        for i, v in enumerate(cc):
            M[i, j] = Q_(v)
    sel = []
    for i in range(len(idx)):
        trial = sel + [i]
        sub = fmpq_mat(len(trial), m)
        for a, r in enumerate(trial):
            for j in range(m):
                sub[a, j] = M[r, j]
        if sub.rank() == len(trial):
            sel = trial
        if len(sel) == m:
            break
    S = fmpq_mat(m, m)
    for a, r in enumerate(sel):
        for j in range(m):
            S[a, j] = M[r, j]
    Si = S.inv()
    Sr = [[sp.Rational(int(Si[i, j].p), int(Si[i, j].q)) for j in range(m)] for i in range(m)]

    def coords(vec):
        return [sp.expand(sum(Sr[i][j] * vec[sel[j]] for j in range(m))) for i in range(m)]
    cl = coords([tL[k] for k in idx])
    cd = coords([tD[k] for k in idx])
    det = sp.factor(cl[0] * cd[1] - cl[1] * cd[0])
    print("det S", S.det(), "| tgtL ~", sp.factor(cl[0]), "P +", sp.factor(cl[1]), "Q | tgtD ~",
          sp.factor(cd[0]), "P +", sp.factor(cd[1]), "Q | determinant", det)
    assert sp.expand(det - (h**2 + 3) * (h**2 + 4) / 6) == 0
    # 4. certificates
    K0 = 6
    coord = [sp.expand(K0 * sum(Sr[i][j] * F[idx[sel[j]]] for j in range(m))) for i in range(m)]
    targets = [sp.expand(K0 * F[idx[e]] - sum(sp.Rational(cols[j][1][e]) * coord[j] for j in range(m))) for e in range(len(idx))]
    ne = len(eqs)
    Aug = fmpq_mat(len(idx), ne + len(idx))
    for i, (_, e) in enumerate(eqs):
        for j, f in enumerate(fl):
            c = e.coeff(f)
            if c != 0:
                Aug[j, i] = Q_(c)
    for t_i, t in enumerate(targets):
        for j, f in enumerate(fl):
            c = t.coeff(f)
            if c != 0:
                Aug[j, ne + t_i] = Q_(c)
    Rm, rk = Aug.rref()
    piv, j = [], 0
    for i in range(rk):
        while Rm[i, j] == 0:
            j += 1
        piv.append(j)
    assert all(p < ne for p in piv), "a target is not a combination of cocycle equations"
    certs = []
    for t_i in range(len(idx)):
        lam = {eqs[p][0]: sp.Rational(int(Rm[i, ne + t_i].p), int(Rm[i, ne + t_i].q))
               for i, p in enumerate(piv) if Rm[i, ne + t_i] != 0}
        assert sp.expand(sum(c * dict(eqs)[k] for k, c in lam.items()) - targets[t_i]) == 0
        certs.append({str(k): str(c) for k, c in lam.items()})
    print(f"certificates verified for all {len(idx)} entries; max terms {max(len(c) for c in certs)}")
    Path(__file__).with_suffix('.json').write_text(json.dumps({
        'sel': [list(idx[s]) for s in sel], 'cols': [str(c[0]) for c in cols],
        'alpha6': str(coord[0]), 'beta6': str(coord[1]), 'certificates': certs,
        'tgtL_coords': [str(c) for c in cl], 'tgtD_coords': [str(c) for c in cd]}, indent=1))


def hh_by_weight(k):
    """dim HH^k(NC_3) by weight, exact over Q (integer d, flint rank)."""
    import itertools
    prod = {}
    for x in range(N):
        for y in range(N):
            vs = [v for v in range(N) if NC[x][y][v] != 0]
            prod[(x, y)] = vs[0] if vs else None

    def rows_of(kk):
        src = list(itertools.product(range(N), repeat=kk))
        si = {s_: i for i, s_ in enumerate(src)}
        rows = {}
        for t in itertools.product(range(N), repeat=kk + 1):
            for v in range(N):
                row = {}

                def add(s_, u, c):
                    key = si[s_] * N + u
                    row[key] = row.get(key, 0) + c
                for u in range(N):
                    if prod[(t[0], u)] == v:
                        add(t[1:], u, 1)
                for i in range(kk):
                    p_ = prod[(t[i], t[i + 1])]
                    if p_ is not None:
                        add(t[:i] + (p_,) + t[i + 2:], v, (-1) ** (i + 1))
                for u in range(N):
                    if prod[(u, t[-1])] == v:
                        add(t[:-1], u, (-1) ** (kk + 1))
                row = {a: c for a, c in row.items() if c}
                if row:
                    rows[(t, v)] = row
        return src, rows

    def w(s_, u):
        return sum(L[x] for x in s_) - L[u]
    src, rows = rows_of(k)
    _, prev = rows_of(k - 1)
    out = []
    for wt_ in sorted(set(w(s_, u) for s_ in src for u in range(N))):
        cols = [i * N + u for i, s_ in enumerate(src) for u in range(N) if w(s_, u) == wt_]
        ci = {c: i for i, c in enumerate(cols)}
        R_ = [r for r in rows.values() if any(c in ci for c in r)]
        rz = 0
        if R_:
            A = fmpq_mat(len(R_), len(cols))
            for i, r in enumerate(R_):
                for c, v in r.items():
                    if c in ci:
                        A[i, ci[c]] = v
            rz = A.rank()
        tr = [r for (t, v), r in prev.items() if w(t, v) == wt_]
        rb = 0
        if tr:
            allc = sorted(set(c for r in tr for c in r))
            cj = {c: i for i, c in enumerate(allc)}
            Bm = fmpq_mat(len(tr), len(allc))
            for i, r in enumerate(tr):
                for c, v in r.items():
                    Bm[i, cj[c]] = v
            rb = Bm.rank()
        if len(cols) - rz - rb:
            out.append((wt_, len(cols) - rz - rb))
    return out


if __name__ == '__main__':
    main()
    for k in (2, 3):
        print(f"HH^{k}(NC_3) by weight (weight, dim):", hh_by_weight(k))
