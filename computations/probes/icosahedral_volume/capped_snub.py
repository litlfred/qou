"""G: is the capped snub dodecahedron the geodesic sphere GC(2,1)?

Builds the snub dodecahedron combinatorially from the oriented icosahedron (its dual is the
dodecahedron): corners (x, t) for ico vertex x in ico face t; 12 pentagons, 20 vertex triangles,
and each dodecahedron edge's quad split along one chiral diagonal. Caps each pentagon with a new
vertex. Then runs Coxeter's walk test from every degree-5 vertex in every direction: m steps
straight, turn 60 degrees left, n steps. GC(m, n) means the walk always ends on a degree-5 vertex.
Run from the repository root: python3 computations/probes/icosahedral_volume/capped_snub.py
"""
import os
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cone.py')).read().split("def kron_to")[0])
ico = lst('icoFaces')
dirs = [(t[k], t[(k + 1) % 3]) for t in ico for k in range(3)]
assert len(set(dirs)) == 60, 'ico faces not consistently oriented'

def build(chir):
    C = {}
    def cid(x, t):
        return C.setdefault((x, t), len(C))
    tris = []
    for ti, t in enumerate(ico):  # vertex triangles, oriented like t
        tris.append([cid(t[0], ti), cid(t[1], ti), cid(t[2], ti)])
    for x in range(12):  # pentagon: ico faces around x, in order; cap it
        fs = [ti for ti, t in enumerate(ico) if x in t]
        # order faces around x: next face shares edge (x, w) where w follows x in current face
        order = [fs[0]]
        while len(order) < 5:
            t = ico[order[-1]]; k = t.index(x); w = t[(k + 2) % 3]
            nxt = [ti for ti in fs if ti not in order and x in ico[ti] and w in ico[ti]][0]
            order.append(nxt)
        cap = 1000 + x
        cyc = [cid(x, ti) for ti in order]
        for i in range(5): tris.append([cap, cyc[i], cyc[(i + 1) % 5]])
    for ti, t in enumerate(ico):  # quads on ico edges (x -> y in t1)
        for k in range(3):
            x, y = t[k], t[(k + 1) % 3]
            t2 = [tj for tj, s in enumerate(ico) if tj != ti and x in s and y in s][0]
            a, b, c, d = cid(x, ti), cid(y, ti), cid(y, t2), cid(x, t2)  # quad a b c d
            if chir: tris += [[a, b, c], [a, c, d]]
            else: tris += [[a, b, d], [b, c, d]]
    # each ico edge appears twice (once per face); keep one quad per edge
    return tris

def surface(tris):
    seen = {}; out = []
    for t in tris:
        key = frozenset(t)
        if key not in seen: seen[key] = 1; out.append(t)
    return out

def orient(F):
    F = [list(t) for t in F]; done = {0: F[0]}; todo = [0]
    edge = {}
    for i, t in enumerate(F):
        for k in range(3): edge.setdefault(frozenset((t[k], t[(k + 1) % 3])), []).append(i)
    while todo:
        i = todo.pop(); t = done[i]
        for k in range(3):
            u, v = t[k], t[(k + 1) % 3]
            for j in edge[frozenset((u, v))]:
                if j in done: continue
                s = F[j]; w = [x for x in s if x not in (u, v)][0]
                done[j] = [v, u, w]; todo.append(j)
    out = [done[i] for i in range(len(F))]
    dirs = [(t[k], t[(k + 1) % 3]) for t in out for k in range(3)]
    assert len(set(dirs)) == len(dirs), 'not orientable consistently'
    return out

def walk_test(F, m, n):
    F = orient(F)
    adj = {}
    for t in F:
        for i in range(3):
            for j in range(3):
                if i != j: adj.setdefault(t[i], set()).add(t[j])
    # rotation at v from triangles: neighbour cycle
    succ = {}
    for a, b, c in F:
        succ[(a, b)] = c; succ[(b, c)] = a; succ[(c, a)] = b
    def ring(v):
        start = next(iter(adj[v])); cyc = [start]
        while len(cyc) < len(adj[v]): cyc.append(succ[(v, cyc[-1])])
        return cyc
    R = {v: ring(v) for v in adj}
    deg5 = [v for v in adj if len(adj[v]) == 5]
    V, E = len(adj), sum(len(s) for s in adj.values()) // 2
    def step_straight(prev, cur):
        r = R[cur]; i = r.index(prev); return r[(i + len(r) // 2) % len(r)]
    ok_all = True
    for v in deg5:
        r = R[v]
        for side in (1, -1):
            for i0 in range(5):
                prev, cur = v, r[i0]
                for _ in range(m - 1):
                    prev, cur = cur, step_straight(prev, cur)
                rc = R[cur]; j = rc.index(prev)
                nxt = rc[(j + side * 2) % len(rc)]  # 60-degree turn: 2 slots from the back edge = 120 from straight
                prev, cur = cur, nxt
                for _ in range(n - 1):
                    prev, cur = cur, step_straight(prev, cur)
                if len(adj[cur]) != 5: break
            else:
                return V, E, len(F), len(deg5), side
    return V, E, len(F), len(deg5), None

for chir in (0, 1):
    F = surface(build(chir))
    r = {(m, n, side): None for m, n in ((2, 1), (1, 2)) for side in (1, -1)}
    print('chirality', chir, '(V, E, F, #deg5, turn side that works) for (2,1):', walk_test(F, 2, 1), ' for (1,2):', walk_test(F, 1, 2))
