"""w1dk route 1 step 2 (PREREGISTRATION_w1dk_route1_odd_L_weights_from_H2_sector.md).
Run with PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python"""
import json, mpmath as mp, sympy as sp
from q_parameter import q_at
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants
mp.mp.dps = 60
# Step 0 exact
q, z = sp.symbols('q z', positive=True)
zD = q**3/(q**2+1)
ys, ya = sp.symbols('ys ya')
sol = sp.solve([ys+ya-1, q*ys-ya/q-zD], [ys, ya])
assert sp.simplify(sol[ys]-(q**4+q**2+1)/(q**2+1)**2) == 0 and sp.simplify(sol[ya]-q**2/(q**2+1)**2) == 0
step0 = "ok: y_sym=(q^4+q^2+1)/(q^2+1)^2, y_anti=q^2/(q^2+1)^2, sum=1"
q0 = q_at()
r = q0**2/(q0**4+q0**2+1)
inv = compute_k2_slot1_invariants(q0, work_dps=60)
wpn = mp.mpf(1); wl = inv['w_like_over_pn']        # overall scale cancels in ratios
V01 = wl; V10 = (16*wpn - 4*wl)/12
coef = {'10': (mp.mpf(1)/2, -mp.mpf(3)/2, -mp.mpf(1)/2), '01': (-mp.mpf(3)/2, mp.mpf(1)/2, -mp.mpf(1)/2),
        '00': (-mp.mpf(1)/2, -mp.mpf(1)/2, mp.mpf(1)/2), '11': (mp.mpf(3)/2, mp.mpf(3)/2, mp.mpf(1)/2)}
def total(V):
    return [sum(V[k]*coef[k][i] for k in V) for i in range(3)]
cases = {'even_only': {'10': V10, '01': V01},
         'R1_same_isospin': {'10': V10, '01': V01, '00': r*V10, '11': r*V01},
         'R2_same_spin': {'10': V10, '01': V01, '00': r*V01, '11': r*V10}}
out = {}
base = None
for name, V in cases.items():
    cS, cT, cG = total(V)
    out[name] = dict(cS=mp.nstr(cS, 20), cT=mp.nstr(cT, 20), cG=mp.nstr(cG, 20), cT_over_cG=mp.nstr(cT/cG, 20))
    if base is None: base = cT/cG
    out[name]['rel_change_cT_over_cG_vs_even'] = mp.nstr((cT/cG)/base - 1, 8)
    print(name, out[name])
print("r =", mp.nstr(r, 20), " V10/V01 =", mp.nstr(V10/V01, 20), " step0:", step0)
rs = [abs(mp.mpf(out[k]['rel_change_cT_over_cG_vs_even'])) for k in ('R1_same_isospin','R2_same_spin')]
spread = abs(mp.mpf(out['R1_same_isospin']['cT_over_cG'])/mp.mpf(out['R2_same_spin']['cT_over_cG'])-1)
print("R1 vs R2 differ by", mp.nstr(spread, 6), "; moves mix >10%:", [x>0.1 for x in rs])
json.dump(dict(step0=step0, r=mp.nstr(r, 30), cases=out, R1_R2_spread=mp.nstr(spread, 10), selected="none", q0Anchor="proton"), open("nuclear/w1dk-route1-odd-L-weights.result.json", "w"), indent=1)
