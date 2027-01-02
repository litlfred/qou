"""q-Clebsch-Gordan proton state for g_A (pre-registered in PREREGISTRATION.md, bean qou-jbnv).

Exact arithmetic in sympy over Q(s), s = q^{1/2}; evaluated at the proton q0 with mpmath.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import sympy as sp
from mpmath import mp, mpf
from functools import reduce
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402

s = sp.symbols('s', positive=True)  # s = q^(1/2)
E = sp.Matrix([[0, 1], [0, 0]]); F = E.T
Kh = sp.diag(s**sp.Rational(1, 2), s**sp.Rational(-1, 2))  # K^{1/2} = q^{H/4}... see note
# Spin-1/2 rep: K = diag(q, 1/q)^{1/2}? Use K = diag(s, 1/s) i.e. K = q^{H/2}, H=diag(1,-1).
# Normalisation fixed by the corpus: quantum dimension of spin-1/2 is [2]_q = q + 1/q,
# so K = diag(q, 1/q) and K^{1/2} = diag(s, 1/s) with s = q^{1/2}.
K = sp.diag(s**2, s**-2); Kh = sp.diag(s, 1/s)
assert sp.simplify(K.trace() - (s**2 + s**-2)) == 0
I2 = sp.eye(2)
kp = lambda *m: reduce(lambda a, b: sp.kronecker_product(a, b), m)

def dE(n):  # symmetric coproduct iterated: sum_i Kh^{-1}..Kh^{-1} E Kh..Kh
    return sum((kp(*([Kh**-1]*i + [E] + [Kh]*(n-i-1))) for i in range(n)), sp.zeros(2**n))

up = sp.Matrix([1, 0]); dn = sp.Matrix([0, 1])
# two-quark q-singlet (kernel of Delta(E) in weight 0) and q-triplet m=0 state
E2 = dE(2)
w0 = [kp(up, dn), kp(dn, up)]
a, b = sp.symbols('a b')
v = a*w0[0] + b*w0[1]
sol = sp.solve(list(E2*v), [a, b], dict=True)[0]
sing = sp.simplify((v.subs(sol)).subs({a: 1, b: 1}))
sing = sing / sp.sqrt(sp.simplify((sing.T*sing)[0]))
trip0 = sp.simplify(dE(2).T * kp(up, up))  # F-like lowering via E^T (symmetric coproduct is self-adjoint pair)
trip0 = trip0 / sp.sqrt(sp.simplify((trip0.T*trip0)[0]))
trip1 = kp(up, up)

def couple_half(spin1_states, n=3):
    """Spin-1/2, m=+1/2 highest-weight vector in (pair) (x) quark3."""
    if spin1_states == 'S':  # pair spin 1: combination of |1,1>|dn> and |1,0>|up> killed by Delta(E)
        basis = [kp(trip1, dn), kp(trip0, up)]
    else:
        basis = [kp(sing, up)]
        return basis[0]
    c1, c2 = sp.symbols('c1 c2')
    vv = c1*basis[0] + c2*basis[1]
    so = sp.solve(list(dE(3)*vv), [c1, c2], dict=True)[0]
    r = sp.simplify(vv.subs(so).subs({c1: 1, c2: 1}))
    return r / sp.sqrt(sp.simplify((r.T*r)[0]))

chiS, chiA = couple_half('S'), couple_half('A')
p = (kp(chiS, chiS) + kp(chiA, chiA)) / sp.sqrt(2)
# operator sum_i sigma_z^(i) tau_3^(i) on (spin^3) (x) (isospin^3); quark i spin at slot i, isospin at slot 3+i
sz = sp.diag(1, -1)
def at(op, k, n=6):
    return kp(*[op if j == k else I2 for j in range(n)])
O = sum((at(sz, i)*at(sz, 3+i) for i in range(3)), sp.zeros(64))
G = sp.simplify((p.T*O*p)[0] / (p.T*p)[0])
print('G(q) =', G)
print('G(1) =', sp.simplify(G.subs(s, 1)))
with mp.workdps(max(40, mp.dps)):
    q0 = +Q_MP  # proton pin (package constant, rounded to mp.dps)
    Gq0 = sp.N(G.subs(s, sp.sqrt(sp.Float(str(q0), 40))), 30)
    q2 = q0 + 1/q0
    gA = mpf(str(Gq0)) * (1 - 1/q2**2)
    print('G(q0) =', Gq0)
    print('g_A candidate =', mp.nstr(gA, 12), ' vs PDG 1.2754(13): rel', mp.nstr((gA-mpf('1.2754'))/mpf('1.2754')*100, 6), '%')

    # ── witness (read by scripts/generate-accuracy-scorecard.py) ──────────────────
    import json, os
    ga_pdg, ga_unc = mpf('1.2754'), mpf('0.0013')
    rel = (gA - ga_pdg) / ga_pdg
    out = {
        "schema": "qou-probe-witness/v1",
        "description": "q-Clebsch-Gordan proton spin-flavour state for g_A (bean qou-jbnv); "
                       "conditional on conjecture ProtonQCGSpinFlavourState (RESULT.md)",
        "q0Anchor": "proton", "q0Value": str(q0),
        "data": {
            "G_closed_form": "3 - 4/[3]_q",
            "g_A_closed_form": "(3[3]_q - 4)/[2]_q^2",
            "G_q0": mp.nstr(mpf(str(Gq0)), 25),
            "g_A_qcg_pred": mp.nstr(gA, 25),
            "g_A_pdg2024": "1.2754", "g_A_pdg2024_unc": "0.0013",
            "g_A_rel_err": mp.nstr(rel, 20),
            "g_A_z_pull": mp.nstr((gA - ga_pdg) / ga_unc, 12),
            "disclosure": "first run used K^(1/2)=diag(q^(1/4),q^(-1/4)) (sqrt q) and gave 1.25814 (-1.35%); "
                          "corrected to corpus [2]_q = q + 1/q, which moved the result toward PDG",
        },
    }
    p = os.path.join(os.path.dirname(os.path.abspath(__file__)), "ga-qcg-axial.witness.json")
    with open(p, "w") as fh:
        json.dump(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), fh, indent=2, default=str); fh.write("\n")
    print("wrote", p)
