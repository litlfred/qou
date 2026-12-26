# R26: continuous separation via covalent ratio q0^(2t); see preregistration-R26-continuous-separation.md
# Exact (sympy) at the production q0, see exact_inputs.py; mp.nstr(x, n) became '%.{n}g'-style display of fl(x).
import itertools
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, log
from exact_inputs import Q0, MEAS, PRIOR, fl
def nstr(x, n):
    if x is sp.oo: return 'inf'
    s = str(sp.N(x, n))
    return s.rstrip('0').rstrip('.') if '.' in s and 'e' not in s else s
q0 = Q0; qi = 1/q0; HA = q0 - qi; z = q0**3/(q0**2+1)
HAd = q0**5 - qi**5
labels = [('p',1),('e',1),('p',2),('e',2)]
def coeff(si, sj, t):
    same = si[1] == sj[1]; a, b = si[0], sj[0]
    if same: return (1, -(HAd-HA)) if a != b else None
    if a == b: return (1, 0)
    return (1, -(q0**t - q0**(-t)))
def phi(order, t):
    P = 0
    for g in range(3):
        A, B = sp.Integer(0), sp.Integer(1); si = labels[order[g]]
        for j in range(g+1, 4):
            cd = coeff(si, labels[order[j]], t)
            if cd is None: continue
            c, d = cd; A, B = A*(c*HA+d) + B*c, A*c + B*d
        V = z*A + B
        if V == 0: return sp.oo
        P += log(abs(V))
    return P
def E(t): return min((phi(o, t) for o in itertools.permutations(range(4))), key=lambda v: fl(v) if v is not sp.oo else float('inf'))
# isolated H as production: single dressed crossing, a=0,b=1 -> A = c, B = d ; V = z*c + d
EH = log(abs(z*1 + (-(HAd-HA))))
print('2 Phi1(H) =', nstr(2*EH, 10), '; E(t=1) =', nstr(E(1), 10))
for t in ['0', '1/4', '1/2', '3/4', '1', '3/2', '2', '3', '5', '8', '12', '20']:
    tt = sp.Rational(t)
    print('t=%5.2f E=%s  E-2Phi1(H)=%s' % (fl(tt), nstr(E(tt), 10), nstr(E(tt) - 2*EH, 8)))
