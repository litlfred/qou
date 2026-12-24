"""Exact probe: weak-current loop as the strong n-p unit, under the per-state normalisation.

Preregistration: preregistration.md (committed alone first). sympy exact, mpmath 60 dps at the
proton pin. Builds Delta(E), Delta(F), V on (C^2)^{x3} independently (Jimbo R-check). Measured
values appear ONLY as comparison targets in the final table; nothing is fitted or wired.
"""
import json, os
import sympy as sp
from sympy import kronecker_product as kp
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

q = sp.symbols('q', positive=True); qi = 1/q; h = q - qi
I2 = sp.eye(2); K = sp.diag(q, qi); Ki = sp.diag(qi, q)
E = sp.Matrix([[0, 1], [0, 0]]); F = sp.Matrix([[0, 0], [1, 0]])
R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
k3 = lambda a, b, c: kp(kp(a, b), c)
s1 = kp(R, I2); s2 = kp(I2, R)
E3 = k3(E, K, K) + k3(I2, E, K) + k3(I2, I2, E)
F3 = k3(F, I2, I2) + k3(Ki, F, I2) + k3(Ki, Ki, F)
K3 = k3(K, K, K)
V = s1*s2.inv(); V3 = sp.simplify(V**3)
nd = lambda i: bin(i).count('1')            # number of d strands
Wp = [i for i in range(8) if nd(i) == 1]; Wn = [i for i in range(8) if nd(i) == 2]
res = lambda M, W: sp.Matrix([[sp.simplify(M[i, j]) for j in W] for i in W])
tr = lambda M: sp.simplify(M.trace())
checks = {}

EF, FE = E3*F3, F3*E3
Jp, Jn = res(EF, Wp), res(FE, Wn)
V3p, V3n = res(V3, Wp), res(V3, Wn)
# P1
checks['P1 J commutes with V3 on Wp'] = sp.simplify(Jp*V3p - V3p*Jp) == sp.zeros(3)
checks['P1 J commutes with V3 on Wn'] = sp.simplify(Jn*V3n - V3n*Jn) == sp.zeros(3)
q3 = q**2 + 1 + qi**2; q2 = q + qi
t = tr(V3p)
checks['t_p = t_n'] = sp.simplify(t - tr(V3n)) == 0
checks['tr J = 3 + [3] on both'] = sp.simplify(tr(Jp) - 3 - q3) == 0 and sp.simplify(tr(Jn) - 3 - q3) == 0
checks['tr(J V3) = t + [3]'] = sp.simplify(tr(Jp*V3p) - t - q3) == 0 and sp.simplify(tr(Jn*V3n) - t - q3) == 0

# per-state functionals (K^{x3} is q on Wp, q^-1 on Wn)
C1s = sp.simplify((qi*tr(V3n) - q*tr(V3p))/3)                    # per-state C1 = -h t/3
loopU = sp.simplify((qi*tr(Jn*V3n) - q*tr(Jp*V3p))/3)            # unnormalised loop
loopS = sp.simplify(qi*tr(Jn*V3n)/tr(Jn) - q*tr(Jp*V3p)/tr(Jp))  # unital loop state
checks['per-state C1 = -h t/3'] = sp.simplify(C1s + h*t/3) == 0
ratio1 = sp.limit(loopU/C1s, q, 1)
checks['P2 loopU/C1 -> 2 at q=1'] = ratio1 == 2
unit_value = sp.simplify(tr(Jp)/3)
checks['P4 loopU(1_W) = (3+[3])/3, =2 at q=1'] = sp.simplify(unit_value - (3 + q3)/3) == 0 and sp.limit(unit_value, q, 1) == 2
# loopS is a convex mixture: eigenvalue 1 of V3 on the J=[2]^2 line, block (t-1) on J=1 block
checks['loopS = -h([2]^2 + t - 1)/([2]^2 + 2)'] = sp.simplify(loopS + h*(q2**2 + t - 1)/(q2**2 + 2)) == 0
checks['[2]^2 = 1 + [3]'] = sp.simplify(q2**2 - 1 - q3) == 0

# numbers at the proton pin
set_compute_dps(60)
here = os.path.dirname(os.path.abspath(__file__))
q0 = mp.mpf(json.load(open(os.path.join(here, '..', 'np_strong_unit', 'result.json')))['q0'])
M_E = mp.mpf('0.51099895069')   # CODATA 2022 m_e, MeV (CAL-1, the scale)
hb = 1 - 1/q0
f = q0**2*(q0**2 - 1)/(q0**4 + 1)
U = 1/f/(1 - hb**2)             # canonical unit in m_e
ev = lambda e: mp.mpf(sp.N(e.subs(q, sp.Float(str(q0), 60)), 60))
cells = {k: abs(ev(e))*U*M_E for k, e in (('per-state C1', C1s), ('loop unnormalised', loopU), ('loop unital state', loopS))}
tval = ev(t)
win = (abs(ev(h))*(tval - 1)/2*U*M_E, abs(ev(h))*U*M_E)
checks['canonical U = 8.8944 m_e'] = abs(U - mp.mpf('8.8944')) < mp.mpf('1e-4')
checks['P3 loop cell ~ 1.91 MeV'] = abs(cells['loop unnormalised'] - mp.mpf('1.91')) < mp.mpf('0.02')
checks['P5 unital loop inside [0.9474,0.9502]'] = mp.mpf('0.9474') <= cells['loop unital state'] <= mp.mpf('0.9502')

targets = {  # comparison only (strong part = measured m_n-m_p minus EM row)
  'strong, model EM pair only (#11052)': mp.mpf('1.6603'),
  'strong, model EM total density (#11052)': mp.mpf('1.8443'),
  'strong, H-cell arm A': mp.mpf('1.749'),
  'strong, H-cell arm B': mp.mpf('1.691'),
  'strong, Cottingham GLR 2020': mp.mpf('1.87'),
  'strong, lattice BMW 2015': mp.mpf('2.52'),
}
L = cells['loop unnormalised']
miss = {k: mp.nstr((L/v - 1)*100, 4) + ' %' for k, v in targets.items()}

for k, v in checks.items(): print(('PASS ' if v else 'FAIL ') + k)
print('U/m_e =', mp.nstr(U, 10))
for k, v in cells.items(): print(f'{k:22s} {mp.nstr(v, 8)} MeV')
print('no-go window', mp.nstr(win[0], 6), mp.nstr(win[1], 6))
for k, v in miss.items(): print(f'loop vs {k}: {v}')
json.dump({'q0': str(q0), 'checks': {k: bool(v) for k, v in checks.items()},
           'U_me': mp.nstr(U, 15), 'cells_MeV': {k: mp.nstr(v, 12) for k, v in cells.items()},
           'nogo_window_MeV': [mp.nstr(w, 8) for w in win], 'loop_miss_vs_targets': miss,
           'exact': {'C1_per_state': str(sp.factor(C1s)), 'loop_unnormalised': str(sp.factor(loopU)),
                     'loop_unital': str(sp.factor(loopS)), 'loop_unit_value': str(sp.simplify(unit_value))}},
          open(os.path.join(here, 'result.json'), 'w'), indent=2, default=_mpf_json_default)
print(sum(checks.values()), 'of', len(checks), 'checks pass')
