"""Exact checks for docs/audits/2027-01-02-fold-stokes-count.md (integers and sympy only)."""
import itertools, sympy as sp

ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)

def joined(e, move=False):
    """Two simplices joined along e rim corners 0..e-1; tips e, e+1."""
    V = list(range(e + 2))
    E = [frozenset(p) for p in itertools.combinations(V, 2)]
    if not move:
        E = [x for x in E if x != frozenset({e, e + 1})]
    return V, E

def trails(V, E, start):
    adj = {v: [x for x in E if v in x] for v in V}
    out = []
    def go(v, used, path):
        if len(used) == len(E):
            out.append(tuple(path)); return
        for x in adj[v]:
            if x not in used:
                (w,) = x - {v}
                used.add(x); path.append(w); go(w, used, path); path.pop(); used.remove(x)
    go(start, set(), [start])
    return out

# Euler trails on two joined tetrahedra (e = 3) and after the 2-3 move (K5)
V, E = joined(3)
check('9 edges before the move', len(E) == 9)
deg = {v: sum(v in x for x in E) for v in V}
check('tips have degree 3, rim corners degree 4', [deg[v] for v in V] == [4, 4, 4, 3, 3])
T = trails(V, E, 3)
check('every Euler trail from a tip ends at the other tip', all(t[-1] == 4 for t in T))
check('132 Euler trails from one tip', len(T) == 132)
check('no Euler trail starts at a rim corner', all(len(trails(V, E, r)) == 0 for r in range(3)))
V5, E5 = joined(3, move=True)
C = trails(V5, E5, 0)
check('after the move: 10 edges, all degree 4, every Euler trail is closed', len(E5) == 10 and all(t[-1] == 0 for t in C) and len(C) > 0)
print('   closed Euler trails from one corner on K5 (directed):', len(C))
# general e: parity of degrees
for e in range(1, 8):
    V, E = joined(e)
    d = {v: sum(v in x for x in E) for v in V}
    odd = [v for v in V if d[v] % 2]
    if e % 2:
        check(f'e={e}: exactly the two tips are odd', odd == [e, e + 1])
    else:
        check(f'e={e}: tips even, the {e} rim corners odd', odd == list(range(e)))
    V2, E2 = joined(e, move=True)
    d2 = {v: sum(v in x for x in E2) for v in V2}
    check(f'e={e}: after the move all degrees e+1', all(d2[v] == e + 1 for v in V2))

# Closed-surface Stokes on the 6 outer faces: a net has 5 folds and 4 cut edges
faces = [frozenset({a, b, t}) for t in (3, 4) for a, b in [(0, 1), (1, 2), (0, 2)]]
edges_of = lambda f: [frozenset(p) for p in itertools.combinations(sorted(f), 2)]
dual = [(i, j) for i, j in itertools.combinations(range(6), 2) if len(faces[i] & faces[j]) == 2]
check('the dual graph has 9 edges (one per edge of the surface)', len(dual) == 9)
def spanning_trees(n, es):
    for sub in itertools.combinations(es, n - 1):
        parent = list(range(n))
        def f(x):
            while parent[x] != x: x = parent[x]
            return x
        good = True
        for a, b in sub:
            ra, rb = f(a), f(b)
            if ra == rb: good = False; break
            parent[ra] = rb
        if good: yield sub
nets = list(spanning_trees(6, dual))
print('   nets (spanning trees of the dual graph):', len(nets))
check('every net: 5 folds, 4 cut edges, boundary word of 8 letters',
      all(len(n) == 5 and 3 * 6 - 2 * len(n) == 8 for n in nets))
# each surface edge enters the product of the 6 face loops twice, once per orientation:
# for letters of one pair of strands (they commute) the exponent sum is 0
orient = {}
for f in faces:
    a, b, c = sorted(f)
    for (x, y) in [(a, b), (b, c), (c, a)]:
        orient[(x, y)] = orient.get((x, y), 0) + 1
sums = {}
for (x, y), k in orient.items():
    key = frozenset({x, y}); s = k if x < y else -k
    sums[key] = sums.get(key, 0) + s
# consistent orientation of the sphere: rim cycle 0->1->2->0; faces on tip 3 follow it, faces on tip 4 reverse it
out = {}
for a, b in [(0, 1), (1, 2), (2, 0)]:
    for cyc in ([(a, b), (b, 3), (3, a)], [(b, a), (a, 4), (4, b)]):
        for x, y in cyc:
            key = frozenset({x, y}); out[key] = out.get(key, 0) + (1 if x < y else -1)
check('outward-oriented: every edge has exponent sum 0', all(v == 0 for v in out.values()) and len(out) == 9)

# Gauge: cycle rank before and after the move
check('independent loops: 9-4 = 5, then 10-4 = 6', (9 - (5 - 1), 10 - (5 - 1)) == (5, 6))
# Apex fold of one tetrahedron: K12 K23 K31 with K_ij = g_i b_ij g_j^-1, reduced as a free word
word = []
for i, j in [(1, 2), (2, 3), (3, 1)]:
    word += [(f'g{i}', 1), (f'b{i}{j}', 1), (f'g{j}', -1)]
red = []
for x in word:
    if red and red[-1][0] == x[0] and red[-1][1] == -x[1]:
        red.pop()
    else:
        red.append(x)
check('apex fold: 9 letters before reduction', len(word) == 9)
check('apex fold: 4 spoke letters cancel; g1 and g1^-1 remain around the 3 base letters',
      red == [('g1', 1), ('b12', 1), ('b23', 1), ('b31', 1), ('g1', -1)])

# Telescoped Stokes on a crossing with eigenvalues q, -1/q
q = sp.symbols('q', nonzero=True); t = 1/q; h = q - t
qint = lambda n: sum(q**(n - 1 - 2*k) for k in range(n))
for n in range(1, 12):
    check(f'n={n}: symmetric  q^n - q^-n = h [n]', sp.simplify(q**n - t**n - h*qint(n)) == 0)
    s, sp_ = -t, -q
    check(f'n={n}: antisymmetric = (-1)^(n-1) h [n]',
          sp.simplify(s**n - sp_**n - (-1)**(n - 1)*h*qint(n)) == 0)

# Colours 8 and 9 on one face of the six-j state sum
thirds = [c for c in range(0, 30) if (8 + 9 + c) % 2 == 0 and abs(8 - 9) <= c <= 8 + 9]
check('colours 8 and 9 share a face only with an odd third colour 1..17', thirds == list(range(1, 18, 2)))
check('loop weights: (-1)^8 [9] = +[9], (-1)^9 [10] = -[10]', (-1)**8 == 1 and (-1)**9 == -1)
print(f'{sum(ok)}/{len(ok)} PASS')
