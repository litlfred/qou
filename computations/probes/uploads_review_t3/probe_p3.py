"""P3: mean simplicial effective resistance (leverage) of triangles on production FCC placements.
Run: python3 -I probe_p3.py   Exact integers / Fractions only."""
import ast, itertools
from fractions import Fraction
SRC = open('../../tetrahedral_3d_simplicial_binding.py').read()
tree = ast.parse(SRC)
fn = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == 'build_fcc_shell_ordering')
ns = {}
exec('from __future__ import annotations\n' + ast.get_source_segment(SRC, fn), ns)
order = ns['build_fcc_shell_ordering']
D2 = 2
def rank_mod(rows, ncols, p):
    # rows: list of dict col->val; rank over GF(p)
    piv = {}
    r = 0
    for row in rows:
        row = {c: v % p for c, v in row.items() if v % p}
        while row:
            c = min(row)
            if c in piv:
                prow = piv[c]; f = row[c] * pow(prow[c], -1, p) % p
                for k, v in prow.items():
                    nv = (row.get(k, 0) - f * v) % p
                    if nv: row[k] = nv
                    else: row.pop(k, None)
            else:
                piv[c] = row; r += 1; break
    return r
P1, P2 = (1 << 61) - 1, (1 << 31) - 1
def analyse(sites):
    idx = {s: i for i, s in enumerate(sites)}
    adj = {s: [t for t in sites if t != s and sum((a-b)**2 for a, b in zip(s, t)) == D2] for s in sites}
    edges = sorted({tuple(sorted((idx[s], idx[t]))) for s in sites for t in adj[s]})
    eid = {e: k for k, e in enumerate(edges)}
    tris = sorted({tuple(sorted((idx[s], idx[t], idx[u]))) for s in sites for t in adj[s] for u in adj[s]
                   if t < u and sum((a-b)**2 for a, b in zip(t, u)) == D2})
    if not tris: return len(edges), 0, None
    # boundary matrix d2: columns = triangles; rank = row-rank of the transposed matrix, so build one row per triangle
    rows = []
    for (a, b, c) in tris:
        rows.append({eid[(b, c)]: 1, eid[(a, c)]: -1, eid[(a, b)]: 1})
    r1, r2 = rank_mod(rows, len(edges), P1), rank_mod(rows, len(edges), P2)
    assert r1 == r2, (r1, r2)
    return len(edges), len(tris), Fraction(r1, len(tris))
for layers in (False, True):
    print("placement:", "layers/F1" if layers else "radial (production)")
    ordr = order(224, layers)
    for A in (2, 3, 4, 8, 16, 28, 40, 56, 80, 140, 224):
        E, T, m = analyse(ordr[:A])
        print(f"  A={A:3d} E={E:4d} triangles={T:4d} mean leverage={'n/a' if m is None else f'{float(m):.4f} ({m})'}")
        if A in (28, 40, 56, 80, 140, 224):
            print("     H2 (0.614+-0.02):", abs(float(m) - 0.614) < 0.02, " H3 (2/3+-0.02):", abs(float(m) - 2/3) < 0.02)
