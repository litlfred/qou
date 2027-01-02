"""Crossings of quarks (one letter of V, one of W), scaled so that equal quarks cross by q^2. Exact.
x = g_V g_W with (g - q)(g + 1/q) = 0 on each part."""
import sympy as sp
q = sp.symbols("q"); h = q-1/q
def part(a, b): return {(a, b): q} if a == b else {(b, a): 1, (a, b): h} if a < b else {(b, a): 1}
def cross(w, i):
    (v1, w1), (v2, w2) = w[i], w[i+1]
    return {w[:i]+((a, c), (b, d))+w[i+2:]: sp.expand(x*y) for (a, b), x in part(v1, v2).items() for (c, d), y in part(w1, w2).items()}
def act(v, i):
    r = {}
    for k, c in v.items():
        for x, d in cross(k, i).items(): r[x] = sp.expand(r.get(x, 0)+c*d)
    return {k: c for k, c in r.items() if c != 0}
lin = lambda *ps: {k: c for k, c in ((k, sp.expand(sum(a*v.get(k, 0) for a, v in ps))) for k in set().union(*(v for _, v in ps))) if c != 0}
def rel(w, i):
    """(x - q^2)(x + 1) on the state w at the link i"""
    o = {w: 1}; a = act(o, i); return lin((1, act(a, i)), (1-q**2, a), (-q**2, o))
if __name__ == "__main__":
    chain = ((1, 3), (2, 3), (2, 4), (2, 5), (1, 5), (1, 3), (1, 4), (2, 4))          # 13 32 24 52 15 31 14 42
    print("quadratic relation at each of the seven links of the chain:", [rel(chain, i) == {} for i in range(7)])
    v = act({chain: 1}, 0)
    print("after one crossing at the first link, at the second link:", lin(*[(c, rel(k, 1)) for k, c in v.items()]) == {})
    print("states after it:", [k[:3] for k in v], "- neighbours 2, 3 without a common letter:", [k[:3] for k in v if not set(k[1]) & set(k[2])])
    same = ((2, 3), (2, 4), (2, 5))
    todo, seen, ok = [same], {same}, True
    while todo:
        k = todo.pop()
        for i in (0, 1):
            ok &= rel(k, i) == {}
            for x in cross(k, i):
                if x not in seen: seen.add(x); todo.append(x)
    print("three quarks with one V letter: quadratic relation on all", len(seen), "states:", ok)
