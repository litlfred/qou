"""Exact check: which scalars r make r*id of S^m V factor through S^(m-j)V (x) V^(x)j (degree-two strand, generic q).

The functorial maps S^m -> S^(m-j) (x) V^j commute with the lowering and raising operators. They form a rank-one lattice;
its primitive generator f and the product map mu give mu f = r. Expected: r = [m] for j = 1; for j = 2, with m = t+1,
r = [t][t+1] for t odd and [t][t+1]/[2] for t even. Everything is exact over Q(q); up to units +-q^k."""
import itertools, sympy as sp
q = sp.symbols('q')
def br(n): return sp.cancel((q**n - q**-n)/(q - 1/q))
# S^m: basis x^a y^b (a+b=m) of k<x,y>/(y x = q x y); F, E, K act as a module algebra, F(uv)=F(u)v+K^-1(u)F(v), E(uv)=E(u)K(v)+uE(v)
def add(d, k, c):
    if c != 0: d[k] = sp.cancel(d.get(k, 0) + c)
def F1(a, b): return {(a-1, b+1): sum(q**(-i)*q**(a-1-i) for i in range(a))} if a else {}
def E1(a, b): return {(a+1, b-1): sum(q**(-i)*q**(b-1-i) for i in range(b))} if b else {}
def wt(a, b): return a - b
def act(op, mon):
    out = {}
    for i, (a, b) in enumerate(mon):
        for (c, v) in (F1(a, b) if op == 'F' else E1(a, b)).items():
            if op == 'F': s = q**(-sum(wt(*m) for m in mon[:i]))
            else: s = q**(sum(wt(*m) for m in mon[i+1:]))
            add(out, mon[:i] + (c,) + mon[i+1:], s*v)
    return out
def mul(mon):
    a, b, c = 0, 0, sp.Integer(1)
    for (x, y) in mon:
        c *= q**(b*x); a += x; b += y      # y^b x^a = q^(ab) x^a y^b
    return (a, b), c
def check_algebra(m):
    "the product map commutes with F and E"
    for a in range(m):
        for s in ((1, 0), (0, 1)):
            mon = ((a, m-1-a), s)
            for op in 'FE':
                l = {}
                for k, v in act(op, mon).items():
                    t, c = mul(k); add(l, (t,), v*c)
                t, c = mul(mon); r = {k: sp.cancel(v*c) for k, v in act(op, (t,)).items()}
                l = {k: v for k, v in l.items() if v != 0}; r = {k: v for k, v in r.items() if v != 0}
                assert set(l) == set(r) and all(sp.cancel(l[k]-r[k]) == 0 for k in l), (m, mon, op)
def order(m, j):
    V = [(1, 0), (0, 1)]
    tgt = [((a, m-j-a),) + w for a in range(m-j+1) for w in itertools.product(V, repeat=j)]
    un = [(a, t) for a in range(m+1) for t in tgt if sum(x for x, _ in t) == a]
    idx = {u: i for i, u in enumerate(un)}; rows = []
    for a in range(m+1):
        for op in 'FE':
            eq = {}
            for (k,), v in act(op, ((a, m-a),)).items():
                for t in tgt:
                    if (k[0], t) in idx: eq.setdefault(t, {}); add(eq[t], idx[(k[0], t)], v)
            for t in tgt:
                if (a, t) in idx:
                    for s, v in act(op, t).items(): eq.setdefault(s, {}); add(eq[s], idx[(a, t)], -v)
            for e in eq.values():
                r = [0]*len(un)
                for i, v in e.items(): r[i] = v
                if any(r): rows.append(r)
    from sympy.polys.matrices import DomainMatrix
    N = DomainMatrix.from_list_sympy(len(rows), len(un), [[sp.sympify(x) for x in r] for r in rows]).to_field().nullspace().to_Matrix()
    assert N.rows == 1, N.rows
    v = [sp.together(x) for x in N.row(0)]
    den = sp.Integer(1)
    for x in v: den = sp.lcm(den, sp.fraction(x)[1])
    v = [sp.cancel(x*den) for x in v]; g = sp.Integer(0)
    for x in v: g = sp.gcd(g, x)
    f = [sp.cancel(x/g) for x in v]
    c = 0
    for t in tgt:
        if (m, t) in idx: c += f[idx[(m, t)]]*mul(t)[1]
    return sp.factor(c)
def same(a, b):
    r = sp.factor(sp.cancel(a/b)); n, d = sp.fraction(r)
    strip = lambda p: sp.Poly(p, q).as_expr() if p.has(q) else p
    return len(sp.Poly(n, q).terms()) == 1 and len(sp.Poly(d, q).terms()) == 1 and abs(sp.Poly(n, q).LC()) == abs(sp.Poly(d, q).LC())
if __name__ == '__main__':
    for m in range(1, 6): check_algebra(m)
    for m in range(1, 12):
        r = order(m, 1); assert same(r, br(m)), (m, r); print(f'one step  m={m}: order [{m}]')
    for m in range(2, 12):
        t = m-1; r = order(m, 2); e = br(t)*br(t+1)/(1 if t % 2 else br(2)); assert same(r, e), (m, r)
        print(f'two steps m={m}: order [{t}][{t+1}]' + ('' if t % 2 else '/[2]'))
