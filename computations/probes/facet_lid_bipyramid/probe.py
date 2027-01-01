"""Facet lids as an electrical bipyramid. See PREREG.md. Exact sympy arithmetic only."""
import itertools, sympy as sp

q, r, s, a = sp.symbols('q r s a', positive=True)
qi = 1 / q
delta = q + qi
results = {}

def laplacian(nodes, edges):
    idx = {v: i for i, v in enumerate(nodes)}
    L = sp.zeros(len(nodes))
    for u, v, c in edges:
        i, j = idx[u], idx[v]
        L[i, i] += c; L[j, j] += c; L[i, j] -= c; L[j, i] -= c
    return L, idx

def solve(nodes, edges, src, snk):
    """Potentials with src=1, snk=0; return (C_eff, potentials)."""
    L, idx = laplacian(nodes, edges)
    free = [v for v in nodes if v not in (src, snk)]
    phi = {src: sp.Integer(1), snk: sp.Integer(0)}
    if free:
        F = [idx[v] for v in free]
        A = L.extract(F, F)
        rhs = -L.extract(F, [idx[src]])
        from sympy.polys.matrices import DomainMatrix
        K = sp.QQ.frac_field(*sorted(A.free_symbols | rhs.free_symbols | {q}, key=str))
        dA = DomainMatrix.from_Matrix(A).convert_to(K)
        drhs = DomainMatrix.from_Matrix(rhs).convert_to(K)
        sol = dA.lu_solve(drhs).to_Matrix()
        for v, x in zip(free, sol):
            phi[v] = sp.cancel(x)
    cur = sum(c * (phi[src] - phi[v if u == src else u]) for u, v, c in edges if src in (u, v))
    return sp.cancel(sp.together(cur)), phi

def facet(n, centre=True):
    V = [('v', i) for i in range(n)]
    nodes = V + ['t', 'b'] + (['c'] if centre else [])
    E = [(V[i], V[(i + 1) % n], r) for i in range(n)]
    eq = V + (['c'] if centre else [])
    if centre:
        E += [('c', v, s) for v in V]
    else:
        E += [('t', 'b', a)]
    E += [('t', x, q) for x in eq] + [('b', x, qi) for x in eq]
    return nodes, E

for n in (3, 4, 5):
    print('facet n =', n, flush=True)
    nodes, E = facet(n, True)
    C, phi = solve(nodes, E, 't', 'b')
    results[f'P1 n={n}'] = sp.simplify(C - (n + 1) / delta) == 0
    ok3 = all(sp.simplify(phi[x] - q / delta) == 0 for x in nodes if x not in ('t', 'b'))
    ok3 &= all(sp.simplify(phi[u] - phi[v]) == 0 for u, v, c in E if 't' not in (u, v) and 'b' not in (u, v))
    results[f'P3 n={n}'] = ok3
    nodesN, EN = facet(n, False)
    CN, _ = solve(nodesN, EN, 't', 'b')
    results[f'P2 n={n}'] = sp.simplify(CN - (n / delta + a)) == 0
    results[f'P2 agree iff a=1/delta n={n}'] = sp.solve(sp.Eq(CN, C), a) == [sp.simplify(1 / delta)] or \
        sp.simplify(sp.solve(sp.Eq(CN, C), a)[0] - 1 / delta) == 0
    # P4: Schur complement onto equator
    L, idx = laplacian(nodes, E)
    eqv = [x for x in nodes if x not in ('t', 'b')]
    Ie = [idx[x] for x in eqv]; Ii = [idx['t'], idx['b']]
    Lred = (L.extract(Ie, Ie) - L.extract(Ie, Ii) * L.extract(Ii, Ii).inv() * L.extract(Ii, Ie)).applyfunc(sp.cancel)
    Lbase, _ = laplacian(eqv, [e for e in E if 't' not in e[:2] and 'b' not in e[:2]])
    added = sp.simplify(Lred - Lbase)
    ok4 = all(sp.simplify(added[i, j] + delta / (n + 1)) == 0
              for i in range(len(eqv)) for j in range(len(eqv)) if i != j)
    results[f'P4 n={n}'] = ok4

print('facets done', results, flush=True)
results['P5'] = sp.simplify((1 / q + 1 / qi) - delta) == 0

# P6: Bring's surface from the S5 dart model (Lean convention: (f*g)(x) = f(g(x))).
def comp(f, g): return tuple(f[g[x]] for x in range(5))
def swap(i, j):
    p = list(range(5)); p[i], p[j] = p[j], p[i]; return tuple(p)
S = comp(comp(swap(1, 2), swap(2, 3)), swap(3, 4))
A = swap(0, 1)
R = comp(A, S)
darts = list(itertools.permutations(range(5)))
def orbits(gen):
    seen, out = {}, []
    for d in darts:
        if d in seen: continue
        orb, x = [], d
        while x not in seen:
            seen[x] = len(out); orb.append(x); x = comp(x, gen)
        out.append(orb)
    return seen, out
vof, vorb = orbits(S)
fof, forb = orbits(R)
eof, eorb = orbits(A)
results['Bring counts (V,E,F)=(30,60,24)'] = (len(vorb), len(eorb), len(forb)) == (30, 60, 24)
nodes = [('V', i) for i in range(len(vorb))] + ['T', 'B']
E = []
for k, orb in enumerate(forb):
    cen = ('c', k); nodes.append(cen)
    corners = [('V', vof[d]) for d in orb]  # one dart per corner of the pentagon
    assert len(orb) == 5 and len(set(corners)) == 5
    for i in range(5):
        E.append((corners[i], corners[(i + 1) % 5], r))
        E.append((cen, corners[i], s))
    for x in corners + [cen]:
        E.append(('T', x, q)); E.append(('B', x, qi))
# Deviation from PREREG (recorded in RESULTS.md): with r, s, q all symbolic the 80-unknown solve
# does not finish in 20 minutes here. P6 is checked exactly in q with r = s = 1, and at exact
# rational points (r, s) in {(2, 3), (1/7, 5)}; P1/P3 already show r, s drop out facet by facet.
ok6 = True
for rv, sv in ((1, 1), (2, 3), (sp.Rational(1, 7), 5)):
    Es = [(u, v, c.subs({r: rv, s: sv}) if hasattr(c, 'subs') else c) for u, v, c in E]
    C, phi = solve(nodes, Es, 'T', 'B')
    good = sp.simplify(C - 144 / delta) == 0
    print(f'  P6 at r={rv}, s={sv}: C = {sp.factor(C)}  {"ok" if good else "MISMATCH"}', flush=True)
    ok6 &= good
results['P6 C = 144/delta'] = ok6
results['P6 corner incidences = 120'] = sum(len(o) for o in forb) == 120

width = max(map(len, results))
for k, v in results.items():  # noqa
    print(f'{k:<{width}}  {"PASS" if v else "FAIL"}')
print(f'{sum(results.values())}/{len(results)} pass')
