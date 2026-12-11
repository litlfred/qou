import json, os, sys
from qou_substrate.witness import q0_stamped
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'chirality_audit'))
import sympy as sp
import chirality_audit_probe as C   # reuses exact H_3 trace (prints its own table on import)
u, q, h = C.u, C.q, C.h
zD = C.zD
V3 = [(0,1),(1,-1)]*3
br2 = q + 1/q
base = C.f(V3, zD)
# P1
local = sp.simplify((q - 1/q)/(q + 1/q))
P1 = sp.simplify((q*1 - 1/q*1)/(q*1 + 1/q*1) - local) == 0 and sp.simplify(local.subs(u, 1)) == 0
vals = {}
for g in (0, 1):
    for k in range(7):
        w_plus  = V3[:k] + [(g, 1)]  + V3[k:]
        w_minus = V3[:k] + [(g, -1)] + V3[k:]
        # J = (s + s^-1)/[2]; each term is a braid word
        rho = sp.simplify((C.f(w_plus, zD) + C.f(w_minus, zD)) / br2 / base)
        vals[(g, k)] = rho
distinct = {}
for key, v in vals.items():
    distinct.setdefault(sp.srepr(sp.nsimplify(sp.simplify(v))), []).append(key)
rep = [{'placements': ks, 'rho_at_q=11/10': str(sp.N(vals[ks[0]].subs(u, sp.sqrt(sp.Rational(11,10))), 15)),
        'rho_at_q=1': str(sp.simplify(vals[ks[0]].subs(u, 1)))} for ks in distinct.values()]
P2 = len(distinct) <= 2
P3 = all(sp.simplify(v.subs(u, 1)) != 0 for v in vals.values())
print('local h/[2] at q=11/10:', sp.N(local.subs(u, sp.sqrt(sp.Rational(11,10))), 15))
for r in rep: print(r)
print({'P1': bool(P1), 'P2': bool(P2), 'P3': bool(P3), 'n_distinct': len(distinct)})
json.dump(q0_stamped({'local_ratio': str(local), 'distinct': rep, 'P1': bool(P1), 'P2': bool(P2), 'P3': bool(P3),
           'scope': '(a) exact, no measured input, nothing selected, nothing wired'}, 'independent', 'exact symbolic H_3 trace in generic q; never reads q0'),
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'placement.witness.json'), 'w'), indent=1)
