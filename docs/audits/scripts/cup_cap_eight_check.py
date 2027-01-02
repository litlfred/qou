"""Exact checks for 2027-01-02-cup-cap-and-the-number-eight.md. Spins are passed doubled; generic q (rational functions) unless stated."""
import contextlib, io, itertools, os, sys
import sympy as sp
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    from tetrahedron_check import br, sixj_sq, tri
can = sp.cancel

def cells(T, glue):
    """Classes of vertices, edges, faces and the number of vertex-link triangles of T tetrahedra; glue = [((t, f), (u, g), vertex map)]."""
    par = {}
    def find(x):
        par.setdefault(x, x)
        while par[x] != x: x = par[x]
        return x
    V = [(t, (v,)) for t in range(T) for v in range(4)]
    E = [(t, e) for t in range(T) for e in itertools.combinations(range(4), 2)]
    for x in V+E: find(x)
    for (t, f), (u, g), m in glue:
        fs = [v for v in range(4) if v != f]; assert sorted(m[v] for v in fs) == [v for v in range(4) if v != g]
        for k in (1, 2):
            for s in itertools.combinations(fs, k): par[find((t, s))] = find((u, tuple(sorted(m[v] for v in s))))
    return len({find(x) for x in V}), len({find(x) for x in E}), len(glue), 4*T
# R1. The double: a tetrahedron and its mirror, every face glued to its own copy.
double = [((0, f), (1, f), {v: v for v in range(4)}) for f in range(4)]
v, e, f, l = cells(2, double); assert (v, e, f) == (4, 6, 4) and v-e+f-2 == 0
print('double: V,E,F,T =', v, e, f, 2, '; face sides 8; cut-off corners', l, 'on', v, 'spheres')
print('face sides are 4T: T = 2 gives 8; after a 2-3 move T = 3 gives', 4*3, '; after a 1-4 move T = 5 gives', 4*5)
# R2, R3. Multiplicities in V^(x8) and in End V.
def times(m, j):
    r = {}
    for a, c in m.items():
        for b in range(abs(a-j), a+j+1, 2): r[b] = r.get(b, 0)+c
    return r
m = {0: 1}
for _ in range(8): m = times(m, 1)
print('V^(x8): multiplicity of V_8 =', m[8], ', of the unit =', m[0]); assert (m[8], m[0]) == (1, 14)
assert times({1: 1}, 1) == {0: 1, 2: 1}
for j in range(0, 12): assert 1 not in times({j: 1}, j)
print('End V = V_0 + V_2; End V_j has no V for j < 12')
# R4. The tetrahedron with one trivial edge (a cup or a cap between b and c).
n = 0
for b in range(0, 5):
    for c in range(0, 5):
        for a in range(abs(b-c), b+c+1, 2): assert can(sixj_sq(a, b, c, 0, c, b)*br(b+1)*br(c+1)) == 1; n += 1
print('trivial edge: symbol^2 = 1/([b+1][c+1]),', n, 'cases')
# R5. Orthogonality: the pair glued along two faces, summed over the common edge; at rational q, signs drop in the square.
def orth(a, b, d, e, c):
    return sum(br(f+1)*br(c+1)*sixj_sq(a, b, c, d, e, f) for f in range(0, 20) if tri(a, e, f) and tri(d, b, f))
n = 0
for a, b, d, e in itertools.product(range(0, 4), repeat=4):
    for c in range(0, 7):
        if tri(a, b, c) and tri(d, e, c): assert can(orth(a, b, d, e, c)-1) == 0; n += 1
print('symbol times mirror symbol, summed over the edge = 1:', n, 'cases')
