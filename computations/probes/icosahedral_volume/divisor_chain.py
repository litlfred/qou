"""Divisor chain: the hourglass with m = 1 versus m = 2 adjacent shared facets refined together.

Coned icosahedron (apex A = 12), unit edges. Patch = ico face [0,2,1] (m = 1), or that face plus
its neighbour [0,6,2] across the hinge (0,2) (m = 2). Each step puts a compensated 4-leg star of
weight w = 1 at the centroid of [A, face] for every patch face (stellar_tet_exact, w/4 subtracted
from the six parent edges) and keeps the sub-triangle through the hinge (0,2) (m = 2) or
{c, u, v} as in narrow_compensated.py (m = 1). The patch vertices are grounded; R = 2 x_A
(symmetric glue). Prints R(d) for d = 0..3, and whether any weight went negative.
Run from the repository root: python3 computations/probes/icosahedral_volume/divisor_chain.py
"""
import os, sympy as sp
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cone.py')).read().split("def kron_to")[0])
ico = lst('icoFaces'); A = 12

def run(m, d, w=sp.Integer(1)):
    W = {}
    def add(a, b, x):
        k = (min(a, b), max(a, b)); W[k] = W.get(k, 0) + x
    for t in ico:
        for k in range(3):
            a, b = t[k], t[(k + 1) % 3]
            if (min(a, b), max(a, b)) not in W: add(a, b, 1)
    for v in range(12): add(v, A, 1)
    faces = [[0, 2, 1]] if m == 1 else [[0, 2, 1], [0, 2, 6]]
    nxt = 13
    for _ in range(d):
        new = []
        for f in faces:
            c = nxt; nxt += 1; vs = f + [A]
            for i in range(4):
                for j in range(i + 1, 4): add(vs[i], vs[j], -w / 4)
            for v in vs: add(v, c, w)
            new.append([f[0], f[1], c])   # keep the sub-triangle through f[0]f[1]
        faces = new
    neg = min(W.values()) < 0
    ground = sorted({v for f in faces for v in f})
    L = sp.zeros(nxt)
    for (a, b), x in W.items(): L[a, b] -= x; L[b, a] -= x; L[a, a] += x; L[b, b] += x
    free = [v for v in range(nxt) if v not in ground]
    x = L.extract(free, free).LUsolve(sp.Matrix([1 if v == A else 0 for v in free]))
    return 2 * x[free.index(A)], neg

for m in (1, 2):
    out = []
    for d in range(4):
        r, neg = run(m, d); out.append((round(float(r), 5), 'neg' if neg else 'ok'))
    print('m =', m, out)
