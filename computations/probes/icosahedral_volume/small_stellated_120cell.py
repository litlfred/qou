"""Small stellated 120-cell {5/2,5,3}: build it on the 120 vertices of the 600-cell, count its
elements, and compute its density numerically as the covering degree of S^3 by its 120 cells
(each a small stellated dodecahedron, weighted by its own winding number). Also checks the
small stellated dodecahedron's density 3. Numerical, tagged [C, floating point]."""
import itertools, numpy as np
phi = (1 + 5 ** 0.5) / 2
def even_perms(v):
    out = []
    for p in itertools.permutations(range(4)):
        inv = sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))
        if inv % 2 == 0: out.append(tuple(v[p[i]] for i in range(4)))
    return out
P = set()
for s in itertools.product((0.5, -0.5), repeat=4): P.add(s)
for i in range(4):
    for s in (1, -1):
        v = [0] * 4; v[i] = s; P.add(tuple(v))
for s in itertools.product((1, -1), repeat=3):
    base = (s[0] * phi / 2, s[1] * 0.5, s[2] / (2 * phi), 0)
    for q in even_perms(base): P.add(q)
X = np.array(sorted({tuple(round(c, 12) for c in p) for p in P}))
assert len(X) == 120
D = X @ X.T
shell1 = [set(np.where(abs(D[i] - phi / 2) < 1e-9)[0]) for i in range(120)]   # 600-cell edges, 12 each
shell2 = [set(np.where(abs(D[i] - 0.5) < 1e-9)[0]) for i in range(120)]       # chord 1, 20 each
assert all(len(s) == 12 for s in shell1) and all(len(s) == 20 for s in shell2)
edges = {(i, j) for i in range(120) for j in shell2[i] if i < j}
cells, faces = [], set()
for w in range(120):              # cell = icosahedron shell1[w]; face per v in it = link of v in it
    ico = shell1[w]
    cf = []
    for v in ico:
        link = sorted(ico & shell1[v]); assert len(link) == 5
        cf.append((v, tuple(link))); faces.add(frozenset(link))
    cells.append((w, cf))
print("vertices", len(X), "edges", len(edges), "faces", len(faces), "cells", len(cells))
print("Euler characteristic", len(X) - len(edges) + len(faces) - len(cells))
# every pentagram edge is a {5/2,5,3} edge
for w, cf in cells:
    for v, link in cf:
        for a, b in itertools.combinations(link, 2):
            if b not in shell1[a]: assert (min(a, b), max(a, b)) in edges

def solid_angle(a, b, c):
    num = np.dot(a, np.cross(b, c))
    la, lb, lc = map(np.linalg.norm, (a, b, c))
    den = la * lb * lc + np.dot(a, b) * lc + np.dot(a, c) * lb + np.dot(b, c) * la
    return 2 * np.arctan2(num, den)

def cell_frame(w):
    n = X[w] / np.linalg.norm(X[w])
    B = np.linalg.svd(np.eye(4) - np.outer(n, n))[0][:, :3]
    if np.linalg.det(np.column_stack([n, B])) < 0: B[:, 0] *= -1
    return B

def winding(w, cf, x4):
    B = cell_frame(w); c4 = X[list(shell1[w])].mean(axis=0)
    p = (x4 - c4) @ B
    tot = 0.0
    for v, link in cf:
        out = (X[v] - c4) @ B
        pts = [(X[k] - c4) @ B for k in link]
        cen = sum(pts) / 5
        # order the pentagon counterclockwise about the outward direction `out`
        e1 = pts[0] - cen; e2 = np.cross(out, e1)
        ang = [np.arctan2(np.dot(q - cen, e2), np.dot(q - cen, e1)) for q in pts]
        pent = [pts[i] for i in np.argsort(ang)]
        star = [pent[(2 * k) % 5] for k in range(5)]
        for k in range(5):
            tot += solid_angle(cen - p, star[k] - p, star[(k + 1) % 5] - p)
    return tot / (4 * np.pi)

w0, cf0 = cells[0]
print("small stellated dodecahedron winding at its centre:", round(winding(w0, cf0, X[list(shell1[w0])].mean(axis=0)), 6))
rng = np.random.default_rng(1)
for _ in range(5):
    p = rng.normal(size=4); p /= np.linalg.norm(p)
    tot = 0.0
    for w, cf in cells:
        c4 = X[list(shell1[w])].mean(axis=0); h = np.dot(c4, X[w]) / np.linalg.norm(X[w])
        s = np.dot(p, X[w]) / np.linalg.norm(X[w])
        if s > 1e-12: tot += winding(w, cf, p * h / s)
    print("density at a random point:", round(tot, 6))
order = 14400
print("stabilizer orders: vertex", order // 120, "edge", order // len(edges), "face", order // len(faces), "cell", order // len(cells))
