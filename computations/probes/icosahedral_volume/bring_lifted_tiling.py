"""Bring's curve as an A5-equivariant 3-sheeted cover of the icosahedron, simply branched at its
12 vertices. Lifted triangles <-> A5 elements (A5 acts simply transitively on them). Search the
gluings h_i (edge i of the base triangle T0 glued to h_i * T0), keep those giving a connected
closed surface with 12 vertices of degree 10 and 12 of degree 5. Prints a 0..23 vertex table."""
import itertools, numpy as np
phi = (1 + 5 ** 0.5) / 2
V = []
for s1 in (1, -1):
    for s2 in (1, -1):
        V += [(0, s1, s2 * phi), (s1, s2 * phi, 0), (s2 * phi, 0, s1)]
V = np.array(V, float)
n = 12
adj = [[j for j in range(n) if j != i and abs(np.linalg.norm(V[i] - V[j]) - 2) < 1e-9] for i in range(n)]
faces = sorted({tuple(sorted((i, j, k))) for i in range(n) for j in adj[i] for k in adj[i] if k in adj[j]})
assert len(faces) == 20
def orient(f):
    a, b, c = f
    return (a, b, c) if np.dot(np.cross(V[b] - V[a], V[c] - V[a]), V[a]) > 0 else (a, c, b)
faces = [orient(f) for f in faces]
# A5 as vertex permutations: rotations mapping oriented face 0 to any oriented face (3 rotations each)
def perm_from(src, dst):
    M = np.linalg.solve(V[list(src)], V[list(dst)])  # rows: V[src] @ M = V[dst]
    p = []
    for i in range(n):
        w = V[i] @ M
        j = [k for k in range(n) if np.linalg.norm(V[k] - w) < 1e-6]
        if len(j) != 1: return None
        p.append(j[0])
    return tuple(p)
T0 = faces[0]
G = []
for f in faces:
    for r in range(3):
        g = perm_from(T0, f[r:] + f[:r]); assert g; G.append(g)
assert len(set(G)) == 60
Gi = {g: i for i, g in enumerate(G)}
mul = lambda g, h: tuple(g[h[i]] for i in range(n))
inv = lambda g: tuple(sorted(range(n), key=lambda i: g[i]))
def tri(g): return tuple(g[x] for x in T0)
# candidates for edge i: h with h*T0 containing reversed edge (T0[i+1], T0[i]) at position j
cands = []
for i in range(3):
    a, b = T0[i], T0[(i + 1) % 3]
    cs = []
    for h in G:
        t = tri(h)
        for j in range(3):
            if (t[j], t[(j + 1) % 3]) == (b, a): cs.append((h, j))
    cands.append(cs)
results = []
for choice in itertools.product(*cands):
    # involution: edge j of h_i must glue back via h_j = h_i^{-1}
    ok = all(choice[j][0] == inv(h) and choice[j][1] == i for i, (h, j) in enumerate(choice))
    if not ok: continue
    # union-find on corners (g, k)
    par = {}
    def f(x):
        while par.setdefault(x, x) != x: x = par[x]
        return x
    def u(x, y): par[f(x)] = f(y)
    for g in G:
        for i, (h, j) in enumerate(choice):
            gh = mul(g, h)
            u((g, i), (gh, (j + 1) % 3)); u((g, (i + 1) % 3), (gh, j))
    cls = {}
    for g in G:
        for k in range(3): cls.setdefault(f((g, k)), []).append((g, k))
    degs = sorted(len(c) for c in cls.values())
    results.append((choice, cls, degs))
    print("gluing", [(Gi[h], j) for h, j in choice], "vertices", len(cls), "degree multiset", {d: degs.count(d) for d in set(degs)})
good = [r for r in results if len(r[1]) == 24]
assert good, "no (10,5) gluing"
choice, cls, _ = good[0]
# label vertices: ramified (deg 10) over base vertex v -> v, unramified -> 12 + v
lab = {}
for c in cls.values():
    base = tri(c[0][0])[c[0][1]]
    assert all(tri(g)[k] == base for g, k in c)
    lab[id(c)] = base if len(c) == 10 else 12 + base
corner = {}
for c in cls.values():
    for x in c: corner[x] = lab[id(c)]
T = [[corner[(g, k)] for k in range(3)] for g in G]
print("triangles =", T)
print("base faces =", [list(f) for f in faces])
