#!/usr/bin/env python3
"""Certificates for QOU/BraidsAndKnots/LengthSpectralSequenceH4.lean (n = 4, degree-one row).

Bean qou-533j. Steps:
  1. HH^1(NC_4) exactly over Q (python-flint): 1-cocycles of the nil-Coxeter algebra (rows with first
     argument 1 or a simple reflection), modulo coboundaries. Result: dimension 4, spanned by L (weight
     0), delta_1 = E_{1,23}, delta_2 = E_{2,23} (weight -5) and eps = E_{5,23} + E_{4,23} + E_{1,21}
     (weight -4); every basis cocycle is decomposed in this basis plus coboundaries (asserted).
  2. For each class, a minimal set of rows forcing the coefficient to 0 (greedy deletion, mod 2^31-1 at a
     random h), then the exact left-kernel certificate over Q(h) on those rows (sympy DomainMatrix).
     Obstructions: L at Z_3: h^2+4;  pair at Z_3: h(h^2+4), 4(h^2+4);  eps at Z_7:
     h^18 (h^2+2)(h^2+3)(h^2+4)^5.
Survival (L, pair in Z_2; eps in Z_6) is in gb_spectral_sequence_degree_one_row_probe.py.
Requires sympy, python-flint. Run: python3 -u <this>   (~2 min)
"""
from __future__ import annotations
import json, random, sys
from pathlib import Path
import sympy as sp
from sympy import QQ
from sympy.polys.matrices import DomainMatrix
from flint import fmpq_mat
sys.path.insert(0, str(Path(__file__).parent))
import gb_spectral_sequence_generic_exact_probe as P
import gb_spectral_sequence_degree_one_row_probe as R

n = 4
W, L, mult = P.structure(n)
N = len(W)
S = [i for i in range(N) if L[i] == 1]
h = sp.Symbol('h')
MH = [[[sp.Integer(0)] * N for _ in range(N)] for _ in range(N)]
for x in range(N):
    for y in range(N):
        for c, pp in mult[x][y].items():
            MH[x][y][c] = sum(v * h**k for k, v in pp.items())
NC = [[{c: 1 for c in mult[a][b] if L[c] == L[a] + L[b]} for b in range(N)] for a in range(N)]
CLASSES = {"L": (0, {(w, w): L[w] for w in range(N)}),
           "delta1": (-5, {(1, 23): 1}), "delta2": (-5, {(2, 23): 1}),
           "eps": (-4, {(5, 23): 1, (4, 23): 1, (1, 21): 1})}


def hh1_nc():
    var = lambda w, v: w * N + v
    rows = []
    for x in [0] + S:
        for y in range(N):
            for v in range(N):
                row = {}
                for z in range(N):
                    if v in NC[x][z]: row[var(y, z)] = row.get(var(y, z), 0) + 1
                for u in NC[x][y]: row[var(u, v)] = row.get(var(u, v), 0) - 1
                for z in range(N):
                    if v in NC[z][y]: row[var(x, z)] = row.get(var(x, z), 0) + 1
                row = {k: c for k, c in row.items() if c}
                if row: rows.append(row)
    A = fmpq_mat(len(rows), N * N)
    for i, r in enumerate(rows):
        for k, c in r.items(): A[i, k] = c
    Rr, rank = A.rref()
    piv, j = [], 0
    for i in range(rank):
        while Rr[i, j] == 0: j += 1
        piv.append(j)
    free = [k for k in range(N * N) if k not in piv]
    cob = []
    for y in range(N):
        vec = {var(w, v): (1 if v in NC[w][y] else 0) - (1 if v in NC[y][w] else 0) for w in range(N) for v in range(N)}
        cob.append({k: c for k, c in vec.items() if c})
    cols = [{var(*k): v for k, v in D.items()} for _, D in CLASSES.values()] + cob
    Mx = fmpq_mat(N * N, len(cols) + 1)
    for j2, c in enumerate(cols):
        for k, v in c.items(): Mx[k, j2] = v
    for f in free:  # each basis cocycle lies in span(classes, coboundaries)
        for i in range(N * N): Mx[i, len(cols)] = 0
        Mx[f, len(cols)] = 1
        for i, pc in enumerate(piv): Mx[pc, len(cols)] = -Rr[i, f]
        Ra, rk = Mx.rref()
        last = [Ra[i, len(cols)] for i in range(rk) if all(Ra[i, jj] == 0 for jj in range(len(cols)))]
        assert not any(last), "cocycle outside span"
    Mc = fmpq_mat(N * N, len(cols))
    for j2, c in enumerate(cols):
        for k, v in c.items(): Mc[k, j2] = v
    return len(free) - (Mc.rank() - 4), len(free)


def certificate(p, r, D):
    random.seed(3)
    PR = 2**31 - 1
    hv = random.randrange(2, PR - 1)
    M = [[{c: sum(v * pow(hv, k, PR) for k, v in pp.items()) % PR for c, pp in mult[a][b].items()} for b in range(N)] for a in range(N)]
    cent = {(w, v): i for i, (w, v) in enumerate((w, v) for w in range(N) for v in range(N) if p < L[w] - L[v] < p + r)}
    rows = []
    for x in [0] + S:
        for y in range(N):
            for v in range(N):
                if L[x] + L[y] - L[v] >= p + r: continue
                row = {}
                def add(w, z, cf):
                    if (w, z) in cent: k = (0, cent[(w, z)])
                    elif (w, z) in D: k, cf = (1, 0), cf * D[(w, z)]
                    else: return
                    row[k] = (row.get(k, 0) + cf) % PR
                for z in range(N):
                    if v in M[x][z]: add(y, z, M[x][z][v])
                for u, cf in M[x][y].items(): add(u, v, -cf)
                for z in range(N):
                    if v in M[z][y]: add(x, z, M[z][y][v])
                row = {k: c for k, c in row.items() if c}
                if row: rows.append(((x, y, v), row))
    R.PR = PR
    def forced(rs):
        e = R.Ech()
        for _, rw in rs: e.add(dict(rw))
        return any(k[0] == 1 for k in e.piv)
    assert forced(rows)
    keep, i = list(rows), 0
    while i < len(keep):
        trial = keep[:i] + keep[i + 1:]
        if forced(trial): keep = trial
        else: i += 1
    C = [[sp.Symbol(f'c_{w}_{v}') for v in range(N)] for w in range(N)]
    a = sp.Symbol('a')
    def cval(w, z):
        wt = L[w] - L[z]
        if p < wt < p + r: return C[w][z]
        if wt == p: return a * D.get((w, z), 0)
        return 0
    exprs = []
    for (x, y, v), _ in keep:
        e = sum(MH[x][z][v] * cval(y, z) for z in range(N)) - sum(MH[x][y][u] * cval(u, v) for u in range(N)) \
            + sum(cval(x, z) * MH[z][y][v] for z in range(N))
        exprs.append(sp.expand(e))
    X = sorted({s for e in exprs for s in e.free_symbols if s.name.startswith('c_')}, key=str)
    K = QQ.frac_field(h)
    A = DomainMatrix([[K.from_sympy(e.coeff(x)) for x in X] for e in exprs], (len(exprs), len(X)), K)
    ns = A.transpose().nullspace()
    y = [K.to_sympy(ns.rep.to_ddm()[0][j]) for j in range(len(exprs))]
    den = sp.lcm([sp.fraction(sp.together(t))[1] for t in y])
    g = sp.factor(sp.expand(sum(sp.cancel(t * den) * e for t, e in zip(y, exprs))))
    return len(keep), str(g)


def main():
    res = {}
    hh1, z1 = hh1_nc()
    res["HH1_NC4_dim"], res["Z1_NC4_dim"] = hh1, z1
    assert hh1 == 4
    res["L_Z3"] = certificate(0, 3, CLASSES["L"][1])
    res["delta1_Z3"] = certificate(-5, 3, CLASSES["delta1"][1])
    res["delta2_Z3"] = certificate(-5, 3, CLASSES["delta2"][1])
    res["eps_Z7"] = certificate(-4, 7, CLASSES["eps"][1])
    Path(__file__).with_name("gb-spectral-sequence-h4-lean-certificates.result.json").write_text(json.dumps(res, indent=1) + "\n")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
