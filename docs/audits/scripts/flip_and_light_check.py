"""Exact checks for docs/audits/2027-01-02-tetrahedral-flip-and-light.md (sympy, no float).

1. Light on faces: which moves k -> l on N = k + l corners are allowed (rule F2), by linear algebra.
2. tr D^4 of the twisted operator, second order in the phases, two conventions, under the 2-3 move.
3. The sum over the new edge with a vacuum triangle.
"""
import itertools
import pathlib
import re
import sympy as sp


def edge(i, j):
    return sp.Symbol(f"a{i}{j}")


def F(s):
    i, j, k = s
    return edge(i, j) + edge(j, k) - edge(i, k)


def quad_coeffs(expr, old):
    return sp.Poly(sp.expand(expr), *old).coeffs() if sp.expand(expr) != 0 else []


def least(action, inner):
    """Remove the inner edges by least action (rational in the weights)."""
    if not inner:
        return sp.expand(action)
    sol = sp.solve([sp.diff(action, e) for e in inner], inner, dict=True)[0]
    return sp.together(action.subs(sol))


def move(k, l):
    """A: k corners, B: l corners. Before: every set that misses a corner of A; after: of B."""
    N = k + l
    A, B = set(range(k)), set(range(k, N))
    tri = list(itertools.combinations(range(N), 3))
    before = [t for t in tri if not A <= set(t)]
    after = [t for t in tri if not B <= set(t)]
    outer = [t for t in before if t in after]
    return N, before, after, outer


print("1. inner faces before / after, inner edges before / after")
for D in range(2, 8):
    for k in range(1, D + 2):
        l = D + 2 - k
        if k > l:
            continue
        N, b, a, o = move(k, l)
        ed = [set(e) for e in itertools.combinations(range(N), 2)]
        A, B = set(range(k)), set(range(k, N))
        eb = sum(1 for e in ed if B <= e)
        ea = sum(1 for e in ed if A <= e)
        print(f"  D={D} {k}->{l}: inner faces {len(b)-len(o)} -> {len(a)-len(o)}, inner edges {eb} -> {ea}")


def solve_move(k, l, generic=True):
    N, before, after, outer = move(k, l)
    A, B = list(range(k)), list(range(k, N))
    w = {t: sp.Symbol("w" + "".join(map(str, t)), positive=True) for t in before if t not in outer}
    u = {t: sp.Symbol("u" + "".join(map(str, t)), positive=True) for t in after if t not in outer}
    d = {t: sp.Symbol("d" + "".join(map(str, t))) for t in outer}
    ib = [edge(*B)] if l == 2 else []
    ia = [edge(*A)] if k == 2 else []
    if k == 1:
        ia = [edge(0, j) for j in B[1:]]
    S0 = least(sum(w[t] * F(t) ** 2 for t in w), ib)
    act = sum(u[t] * F(t) ** 2 for t in u)
    if k == 1:
        act = act.subs(edge(0, B[0]), 0)
    S1 = least(act, ia)
    num = sp.numer(sp.together(S0 - S1 - sum(d[t] * F(t) ** 2 for t in outer)))
    syms = sorted({s for s in num.free_symbols if str(s).startswith("a")}, key=str)
    return [sp.factor(c) for c in sp.Poly(sp.expand(num), *syms).coeffs()], w, u, d


print("2 -> 3: equations that contain no outer weight")
eq, w, u, d = solve_move(2, 3)
pure = sorted({str(c) for c in eq if not (c.free_symbols & set(d.values()))})
print("  ", pure)
for (k, l) in ((3, 3), (2, 4)):
    eq, w, u, d = solve_move(k, l)
    pure = sorted({str(c) for c in eq if not (c.free_symbols & set(d.values()))})
    print(f"{k} -> {l}: ", pure[:8])

print("1 -> n: product weights")
for n in (3, 4, 5):
    c = sp.symbols(f"c1:{n+1}", positive=True)
    a = {(i, j): sp.Symbol(f"b{i}{j}") for i, j in itertools.combinations(range(n), 2)}
    y = [0] + list(sp.symbols(f"y1:{n}"))
    S = sum(c[i] * c[j] * (a[i, j] + y[j] - y[i]) ** 2 for i, j in a)
    m = least(S, y[1:])
    T = sum(c[i] * c[j] * c[k] * (a[i, j] + a[j, k] - a[i, k]) ** 2
            for i, j, k in itertools.combinations(range(n), 3)) / sum(c)
    print(f"  n={n}:", sp.simplify(m - T) == 0)

# ---- tr D^4 to second order ------------------------------------------------
src = (pathlib.Path(__file__).parent / "d4_weight_two_three_check.py").read_text()
ns = {}
exec(src[: src.index("two = [")], ns)
eps = sp.Symbol("eps")


def second_order_trD4(cells, withc):
    """Phase exp(i eps a) kept to second order; conj is eps-wise complex conjugation (a real)."""
    faces, edges = ns["faces_of"](cells), None
    edges = ns["edges_of"](faces)
    V = list(range(5))
    trunc = lambda e: sum(sp.expand(e).coeff(eps, n) * eps ** n for n in range(3))
    ns["conj"] = lambda e: trunc(sp.sympify(e).subs(sp.I, -sp.I))
    ui = {e: 1 + sp.I * eps * edge(*e) - eps ** 2 * edge(*e) ** 2 / 2 for e in edges}
    D = ns["build"](V, edges, faces, cells if withc else [], ui)
    D = D.applyfunc(trunc)
    n = D.rows
    M = [sp.Matrix(n, n, lambda r, c: D[r, c].coeff(eps, j)) for j in range(3)]
    Q = [sum((M[i] * M[j - i] for i in range(j + 1)), sp.zeros(n, n)).applyfunc(sp.expand) for j in range(3)]
    tr = lambda X, Y: sum(X[r, c] * Y[c, r] for r in range(n) for c in range(n))
    return sp.expand(2 * tr(Q[0], Q[2]) + tr(Q[1], Q[1]))


two = [(0, 1, 2, 3), (0, 1, 2, 4)]
three = [(0, 1, 3, 4), (0, 2, 3, 4), (1, 2, 3, 4)]
outer = [t for t in itertools.combinations(range(5), 3) if t != (0, 1, 2) and not {3, 4} <= set(t)]
print("3. quadratic part of tr D^4 (coefficient of eps^2), 2-3 move, new edge by least action")
for withc in (False, True):
    S2, S3 = second_order_trD4(two, withc), second_order_trD4(three, withc)
    gens = sorted((S2 + S3).free_symbols, key=str)
    m = least(S3, [edge(3, 4)])
    d = sp.symbols("d0:6")
    one = sp.solve(sp.Poly(sp.expand(S2 - m - sum(x * F(t) ** 2 for x, t in zip(d, outer))), *gens).coeffs(), d)
    adj = [(s, t) for s, t in itertools.combinations(outer, 2) if len(set(s) & set(t)) == 2]
    g = sp.symbols(f"g0:{len(adj)}")
    two_f = sp.solve(sp.Poly(sp.expand(S2 - m - sum(x * F(t) ** 2 for x, t in zip(d, outer))
                                       - sum(x * F(s) * F(t) for x, (s, t) in zip(g, adj))), *gens).coeffs(), d + g)
    print("  cells" if withc else "  no cells", "| one term per outer face:", one or "none",
          "| with pairs of outer faces at an edge:", "solvable" if two_f else "none")
