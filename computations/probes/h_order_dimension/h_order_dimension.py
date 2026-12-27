# Preregistered in PREREGISTRATION.md. Exact sympy over Z[h]; T^2 = 1 + hT (z unused).
import json, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'vertex_graph_enumeration'))
import sympy as sp
from tower_vertex import word, add, scal, mul, h  # tower_vertex runs its own probe on import; output suppressed below
def perm_of(N, letters):
    p = list(range(N))
    for l in letters:
        i = l if l >= 0 else -l-1
        p[i], p[i+1] = p[i+1], p[i]
    return tuple(p)
def departure(N, letters):
    g = word(N, letters)
    from tower_vertex import reduced
    cl = word(N, reduced(perm_of(N, letters)))
    return add(g, cl, -1)
def order(x):
    if not x: return None   # exactly zero
    return min(min(sp.Poly(c, h).monoms())[0] for c in x.values())
def connected(N, words):
    x = {tuple(range(N)): sp.Integer(1)}
    for w in words: x = mul(x, departure(N, w), N)
    return x
J2  = [1, 0, 0, 1]          # new strand 2 round strands 0,1
J2b = [2, 1, 1, 2]          # new strand 3 round strands 1,2 (in H_4)
V01 = [0, -2]               # V = s0 s1^-1
V12 = [1, -3]               # V on strands 1,2,3
s8a = [0]*8; s8b = [1]*8
cases = {
 'dim4  f f gamma  : V':                     (3, [V01], 4),
 'dim4  psibar D psi : D = J2-1':            (3, [J2], 4),
 'dim4  |DH|^2 : D.D same site':             (3, [J2, J2], 4),
 'dim4  |DH|^2 : D.D two sites':             (4, [J2, J2b], 4),
 'dim4  WWWW (Reading: two cubic V)':        (4, [V01, V12], 4),
 'dim6  psi^4 (PR 14068 Reading: V.V)':      (4, [V01, V12], 6),
 'dim6  H^6 (PR 14068: s0^8 s1^8)':          (3, [s8a, s8b], 6),
 'dim6  X^3 (PR 14068: V.V.V)':              (3, [V01, V01, V01], 6),
}
res = {}
for name, (N, ws, dim) in cases.items():
    res[name] = dict(strands=N, dim=dim, connected_order=order(connected(N, ws)))
o4 = [r['connected_order'] for r in res.values() if r['dim'] == 4 and r['connected_order'] is not None]
o6 = [r['connected_order'] for r in res.values() if r['dim'] == 6 and r['connected_order'] is not None]
res['H1_linear_dim_in_order'] = len(set(o6)) == 1 and max(o4) == 1
res['H2_monotone_cut_exists'] = max(o4) < min(o6)
res['max_order_dim4'] = max(o4); res['min_order_dim6'] = min(o6)
print(json.dumps(res, indent=1))
json.dump(res, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'h_order_dimension_results.json'), 'w'), indent=1)
