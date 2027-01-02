"""Crossings on five letters, V = {0,1}, W = {2,3,4}: bound (u = 0) and joined (u = 1). Exact.
Like letters a < b: (x, y) -> s((q-1/q) x + y, x); unlike strands: the same with u(q-1/q)."""
from itertools import permutations, combinations_with_replacement
import sympy as sp
q, s, u = sp.symbols("q s u")
side = lambda a: a > 1
def cross(w, i):
    a, b = w[i], w[i+1]; sw = w[:i]+(b, a)+w[i+2:]
    if a == b: return {w: s*q}
    h = (q-1/q)*(1 if side(a) == side(b) else u)
    return {sw: s, w: s*h} if a < b else {sw: s}
def act(v, i):
    r = {}
    for w, c in v.items():
        for x, d in cross(w, i).items(): r[x] = sp.expand(r.get(x, 0)+c*d)
    return r
def factors(val):
    """all factored conditions of the braid and of the quadratic relation"""
    br, qu = set(), set()
    for ms in combinations_with_replacement(range(5), 3):
        for w in set(permutations(ms)):
            l, r = act(act(act({w: 1}, 0), 1), 0), act(act(act({w: 1}, 1), 0), 1)
            for x in set(l) | set(r):
                e = sp.factor((l.get(x, 0)-r.get(x, 0)).subs(u, val) if val is not None else l.get(x, 0)-r.get(x, 0))
                if e != 0: br.add(str(e))
    for a in range(5):
        for b in range(5):
            w = (a, b); one = act({w: 1}, 0); two = act(one, 0)
            for x in set(one) | set(two) | {w}:
                e = two.get(x, 0)-s*(q-1/q)*one.get(x, 0)-(s**2 if x == w else 0)
                e = sp.factor(e.subs(u, val) if val is not None else e)
                if e != 0: qu.add(str(e))
    return sorted(br), sorted(qu)
if __name__ == "__main__":
    for name, val in (("bound, u = 0", 0), ("joined, u = 1", 1), ("free u", None)):
        b, k = factors(val); print(name, "| braid relation fails by", b, "| quadratic relation fails by", k)
    # the form delta(a,d) - delta(b,c) on the arrows of N letters: rank 2(N-1), so genus N-1
    for N in range(2, 8):
        A = [(a, b) for a in range(N) for b in range(N) if a != b]
        print("letters", N, "arrows", len(A), "rank", sp.Matrix(len(A), len(A), lambda i, j: int(A[i][0] == A[j][1])-int(A[i][1] == A[j][0])).rank())
