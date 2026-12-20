"""Exact probe for PREREGISTRATION-observability-markov.md (claims M1-M3, L1, L2).
No measured value is used. Lean: WeakAxialCabibboCayleyStructure.lean section 6."""
import json, sympy as sp
from sympy import kronecker_product as kp
q = sp.symbols('q', positive=True); qi = 1/q; d = q + qi
I2 = sp.eye(2); K = sp.diag(q, qi); E = sp.Matrix([[0,1],[0,0]]); F = sp.Matrix([[0,0],[1,0]]); Ki = sp.diag(qi, q)
h = q - qi
Rc = sp.Matrix([[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]])
def k3(a,b,c): return kp(kp(a,b),c)
R1 = kp(Rc, I2); R2 = kp(I2, Rc)
U1 = q*sp.eye(8) - R1; U2 = q*sp.eye(8) - R2
S = sp.simplify
assert S(U1*U1 - d*U1) == sp.zeros(8) and S(U1*U2*U1 - U1) == sp.zeros(8) and S(U2*U1*U2 - U2) == sp.zeros(8)
E3 = k3(E,K,K) + k3(I2,E,K) + k3(I2,I2,E); F3 = k3(F,I2,I2) + k3(Ki,F,I2) + k3(Ki,Ki,F)
K3 = k3(K,K,K); EF = E3*F3
f2_12 = sp.eye(8) - U1/d; f2_23 = sp.eye(8) - U2/d
words = {'1': sp.eye(8), 'U1': U1, 'U2': U2, 'U1U2': U1*U2, 'U2U1': U2*U1}
out = {}
# M1/M2: generic trace on TL3 (5 unknowns), trace condition on basis pairs computed via the faithful
# image in End(V^3)+ trivial block is not needed: use the abstract table.
tab = {('U1','U1'):(1,'U1'),('U1','U2'):(0,'U1U2'),('U1','U1U2'):(1,'U1U2'),('U1','U2U1'):(0,'U1'),
       ('U2','U1'):(0,'U2U1'),('U2','U2'):(1,'U2'),('U2','U1U2'):(0,'U2'),('U2','U2U1'):(1,'U2U1'),
       ('U1U2','U1'):(0,'U1'),('U1U2','U2'):(1,'U1U2'),('U1U2','U1U2'):(0,'U1U2'),('U1U2','U2U1'):(1,'U1'),
       ('U2U1','U1'):(1,'U2U1'),('U2U1','U2'):(0,'U2'),('U2U1','U1U2'):(1,'U2'),('U2U1','U2U1'):(0,'U2U1')}
for w in words: tab[('1',w)] = (0,w); tab[(w,'1')] = (0,w)
for (a,b),(k,c) in tab.items():  # table agrees with the 8-dim representation
    assert S(words[a]*words[b] - d**k*words[c]) == sp.zeros(8)
t = {w: sp.Symbol('t_'+w) for w in words}
eqs = [d**tab[(a,b)][0]*t[tab[(a,b)][1]] - d**tab[(b,a)][0]*t[tab[(b,a)][1]] for a in words for b in words]
sol_trace = sp.solve(eqs, list(t.values()), dict=True)
out['M2_trace_space'] = {str(k): str(v) for k, v in sol_trace[0].items()}
sol = sp.solve(eqs + [t['1'] - 1, d*t['U2'] - 1], list(t.values()), dict=True)
out['M1_unique_solutions'] = len(sol); out['M1_values'] = {str(k): str(sp.simplify(v)) for k, v in sol[0].items()}
trf2 = sp.simplify(sol[0][t['1']] - sol[0][t['U1']]/d)
out['M1_tr_f2_minus_q3_over_q2sq'] = str(sp.simplify(trf2 - (q**2+1+qi**2)/d**2))
# Markov trace = quantum trace Tr(K3 x)/[2]^3 (control)
qt = {w: sp.simplify((K3*M).trace()/d**3) for w, M in words.items()}
out['control_quantum_trace_is_jones'] = all(sp.simplify(qt[w] - sol[0][t[w]]) == 0 for w in words)
# M3: chi21 = (2, d, d, 1, 1); Markov iff d*chi(U2) = chi(1)
out['M3_nucleon_markov_condition'] = str(sp.expand(d*d - 2))
# L1: phi_J on W_p and full space
Wp = [i for i in range(8) if bin(i).count('1') == 1]
def trW(M, W): return sp.simplify(sum(M[i, i] for i in W))
def phi(M, W, ins): return sp.simplify(trW(K3*ins*M, W)/trW(K3*ins, W))
for nm, W in (('Wp', Wp), ('full', list(range(8)))):
    v12 = phi(f2_12, W, EF); v23 = phi(f2_23, W, EF)
    vals = {w: phi(M, W, EF) for w, M in words.items()}
    markov = sp.simplify(d*vals['U2'] - vals['1'])
    trace_ok = all(sp.simplify(trW(K3*EF*words[a]*words[b], W) - trW(K3*EF*words[b]*words[a], W)) == 0 for a in words for b in words)
    out['L1_'+nm] = {'phi_f2_12': str(sp.factor(v12)), 'phi_f2_23': str(sp.factor(v23)),
                     'f2_12_minus_jones': str(sp.factor(v12 - trf2)), 'at_q1': str(sp.limit(v12, q, 1)),
                     'is_trace': trace_ok, 'markov_defect d*phi(U2)-1': str(sp.factor(markov))}
# L2: single-strand insertion on strand 3
ins = k3(I2, I2, E*F)
out['L2_single_strand'] = {'f2_12': str(sp.factor(phi(f2_12, list(range(8)), ins))),
                          'minus_jones': str(sp.simplify(phi(f2_12, list(range(8)), ins) - trf2))}
print(json.dumps(out, indent=1))
json.dump(out, open(__file__.replace('_probe.py', '_result.json'), 'w'), indent=1)
