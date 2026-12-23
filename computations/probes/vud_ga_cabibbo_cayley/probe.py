"""Structure probe for conj:weak-axial-cabibbo-cayley. See PREREGISTRATION.md.
Exact sympy over Q(q). Section C is the labelled comparison and runs last."""
import json, itertools
import sympy as sp

q = sp.symbols('q', positive=True)
two = q + 1/q; h = q - 1/q
def qi(n): return sp.simplify((q**n - q**-n)/(q - 1/q))
out = {}

# --- TL_n on V^{(x)n} (Jimbo), quantum trace with mu = diag(q, 1/q) ---
Ublk = sp.Matrix([[q, -1], [-1, 1/q]])
U2 = sp.zeros(4); U2[1:3, 1:3] = Ublk
def Ui(i, n):
    return sp.kronecker_product(sp.kronecker_product(sp.eye(2**i), U2), sp.eye(2**(n - i - 2)))
mu = sp.diag(q, 1/q)
def trq(x, n):
    M = mu
    for _ in range(n - 1): M = sp.kronecker_product(M, mu)
    return sp.simplify((M * x).trace() / two**n)

checks = {}
for n in (2, 3):
    I = sp.eye(2**n)
    U = [Ui(i, n) for i in range(n - 1)]
    checks[f'U^2=[2]U n={n}'] = all(sp.simplify(u*u - two*u) == sp.zeros(2**n) for u in U)
    checks[f'tr(1)=1 n={n}'] = sp.simplify(trq(I, n) - 1) == 0
    checks[f'tr(U1)=1/[2] n={n}'] = sp.simplify(trq(U[0], n) - 1/two) == 0
U1, U2_ = Ui(0, 3), Ui(1, 3)
checks['Markov tr(U1U2)=1/[2]^2'] = sp.simplify(trq(U1*U2_, 3) - 1/two**2) == 0
checks['TL relation U1U2U1=U1'] = sp.simplify(U1*U2_*U1 - U1) == sp.zeros(8)

# Jones-Wenzl and idempotents
I2, I3 = sp.eye(4), sp.eye(8)
f2 = I2 - U2/two
e1_2 = U2/two
f2_3 = I3 - U1/two                      # f_2 (x) 1 inside TL_3
f3 = sp.simplify(f2_3 - (qi(2)/qi(3)) * f2_3 * U2_ * f2_3)   # Wenzl recursion
e1_3 = U1/two                             # minimal idempotent, spin-1/2 block
z_half = sp.simplify(I3 - f3)             # central idempotent, spin-1/2 block
def is_idem(p): return sp.simplify(p*p - p) == sp.zeros(p.shape[0])
for name, p in [('f2', f2), ('e1 (TL2)', e1_2), ('f3', f3), ('e1 (TL3, minimal (2,1))', e1_3), ('z_(2,1) central', z_half)]:
    checks[f'idempotent {name}'] = is_idem(p)
census = {
    'tr f2 = [3]/[2]^2': trq(f2, 2),
    'tr e1 = 1/[2]^2 (= minimal (2,1) in TL3)': trq(e1_3, 3),
    'tr f3 = [4]/[2]^3': trq(f3, 3),
    'tr z_(2,1) = 2/[2]^2 (whole (2,1) block)': trq(z_half, 3),
    '1 - tr f3': sp.simplify(1 - trq(f3, 3)),
    '1 - tr z_(2,1)': sp.simplify(1 - trq(z_half, 3)),
}
S1 = {}
for k, v in census.items():
    S1[k] = {'expr': str(sp.factor(v)), 'at_q1': str(sp.nsimplify(v.subs(q, 1))),
             'equals_[3]/[2]^2': sp.simplify(v - qi(3)/two**2) == 0}
S1['identity 1-[2]^-2 = tr f2'] = sp.simplify(1 - 1/two**2 - trq(f2, 2)) == 0
S1['identity tr f2 = tr f3 + tr(min (2,1))'] = sp.simplify(trq(f2, 2) - trq(f3, 3) - trq(e1_3, 3)) == 0
S1['distinct functions in census'] = len({sp.simplify(v) for v in census.values()})
out['checks'] = {k: bool(v) for k, v in checks.items()}
out['S1'] = {k: (v if not isinstance(v, (bool, sp.Basic)) else (bool(v) if isinstance(v, bool) else str(v))) for k, v in S1.items()}

# S2: Markov traces of nonzero idempotents at q=1 are k/2^n with k a positive integer
# (sum of classical Specht-module dims). Check q=1 values and the target.
target = 4*h**2/two**2
S2 = {'target 4h^2/[2]^2 at q=1': str(target.subs(q, 1)),
      'min positive trace at q=1 for n<=4': str(min(sp.Rational(1, 2**n) for n in range(1, 5))),
      'h^2/[2]^2 == tr(f2) - 3 tr(e1)': sp.simplify(h**2/two**2 - (trq(f2, 2) - 3*trq(e1_2, 2))) == 0,
      'h^2 == [3] - 3': sp.simplify(h**2 - (qi(3) - 3)) == 0}
S2['verdict'] = 'no-go: a ratio of traces of nonzero idempotents is positive at q=1; target is 0 there'
out['S2'] = {k: (bool(v) if isinstance(v, bool) else v) for k, v in S2.items()}

# S3: q-free sum rule
gnum = sp.Rational(5, 3)*(two**2 - 1); gden = two**2
D = two**2 + 4*h**2
vud = two**2/D; vus = 4*h**2/D
out['S3'] = {
  'vud*(48gnum-55gden) == 5gden': sp.simplify(vud*(48*gnum - 55*gden) - 5*gden) == 0,
  'vus*(48gnum-55gden) == 20(gden-4)': sp.simplify(vus*(48*gnum - 55*gden) - 20*(gden - 4)) == 0,
  '48gnum-55gden == 5D': sp.simplify(48*gnum - 55*gden - 5*D) == 0,
  'g_A^(0) = 5/4 + 5h^2/(12[2]^2)': sp.simplify(gnum/gden - sp.Rational(5, 4) - 5*h**2/(12*two**2)) == 0,
  'tan theta_C = 2h/[2] = 2 tanh(log q)': sp.simplify(sp.sqrt(vus/vud) - 2*h/two) == 0,
}
out['S3'] = {k: bool(v) for k, v in out['S3'].items()}

# S4: three generations. V = R23(phi) * diag-phases * R12(theta): V_13 = 0, generic otherwise
th, ph, d = sp.symbols('theta phi delta', real=True)
R12 = sp.Matrix([[sp.cos(th), sp.sin(th), 0], [-sp.sin(th), sp.cos(th), 0], [0, 0, 1]])
R23 = sp.Matrix([[1, 0, 0], [0, sp.cos(ph), sp.sin(ph)*sp.exp(-sp.I*d)], [0, -sp.sin(ph)*sp.exp(sp.I*d), sp.cos(ph)]])
V = R23 * R12
unit = sp.simplify(V * V.H - sp.eye(3)) == sp.zeros(3)
J = sp.simplify(sp.im(sp.expand(V[0, 0]*V[1, 1]*sp.conjugate(V[0, 1])*sp.conjugate(V[1, 0]))))
out['S4'] = {'V unitary': bool(unit), 'V_ub': str(V[0, 2]), 'V_cb': str(V[1, 2]), 'V_td': str(V[2, 0]),
             'Jarlskog quartet Im': str(J),
             'row-1 norm with A weights forces |V_ub|^2': '1 - (|V_ud|^2+|V_us|^2) = 0'}

# --- C: labelled comparison (no feedback into S1-S4) ---
q0 = sp.Rational('1.1099785827513808')
C = {}
_g_A0_q0 = sp.N((gnum/gden).subs(q, q0), 30)
_Vud_q0 = sp.N(sp.sqrt(vud.subs(q, q0)), 30)
_Vus_q0 = sp.N(sp.sqrt(vus.subs(q, q0)), 30)
C['g_A0(q0)'] = str(_g_A0_q0)
C['|V_ud|(q0)'] = str(_Vud_q0)
C['|V_us|(q0)'] = str(_Vus_q0)
C['|V_us| vs PDG 0.2243 rel %'] = str(sp.N(100*(_Vus_q0/sp.Rational('0.2243') - 1), 15))
Vud_pdg = sp.Rational('0.97373')  # comparator, exact decimal
C['implied g_A0 from sum rule at PDG |V_ud|'] = str(sp.N((5/Vud_pdg**2 + 55)/48, 30))
for lab, g in [('FLAG 1.246', sp.Rational('1.246')), ('PDG lambda 1.2754', sp.Rational('1.2754'))]:
    C[f'implied |V_ud| from sum rule at g_A {lab}'] = str(sp.N(sp.sqrt(5/(48*g - 55)), 30))
C['framework |V_ub|, J'] = '0, 0 (forced) vs PDG |V_ub| = 3.82e-3, J = 3.08e-5'
out['C_comparison'] = C
print(json.dumps(out, indent=1))
json.dump(out, open(__file__.replace('probe.py', 'result.json'), 'w'), indent=1)
