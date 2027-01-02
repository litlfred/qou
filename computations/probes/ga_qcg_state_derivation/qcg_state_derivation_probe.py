"""Derivation tests for the q-CG proton state conjecture (PREREGISTRATION.md, bean qou-jbnv).

Exact sympy over Q(s), s = q^(1/2); mpmath only at the comparison step.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json, os
import sympy as sp
from functools import reduce
from mpmath import mp, mpf
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402

s = sp.symbols('s', positive=True)          # s = q^(1/2)
q = s**2
E = sp.Matrix([[0, 1], [0, 0]]); F = E.T
K = sp.diag(q, 1/q); Kh = sp.diag(s, 1/s)  # [2]_q = q + 1/q (corpus convention)
I2 = sp.eye(2)
kp = lambda *m: reduce(lambda a, b: sp.kronecker_product(a, b), m)

def cop(X, n, left, right):
    return sum((kp(*([left]*i + [X] + [right]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
dE = lambda n: cop(E, n, Kh**-1, Kh)
dF = lambda n: cop(F, n, Kh**-1, Kh)
dK = lambda n: kp(*([K]*n)); dKh = lambda n: kp(*([Kh]*n))

# R-check on C^2 (x) C^2 for this coproduct: commutes with Delta(E), Delta(F), Delta(K),
# eigenvalue q on the triplet, -1/q on the singlet.
up = sp.Matrix([1, 0]); dn = sp.Matrix([0, 1])
t1 = kp(up, up); t0 = dF(2)*t1; tm = dF(2)*t0
sing = kp(up, dn) - (1/q)*kp(dn, up)
assert sp.simplify(dE(2)*sing) == sp.zeros(4, 1)
nrm = lambda v: v / sp.sqrt(sp.simplify((v.T*v)[0]))
B = sp.Matrix.hstack(nrm(t1), nrm(t0), nrm(tm), nrm(sing))
assert sp.simplify(B.T*B - sp.eye(4)) == sp.zeros(4)
Rc = sp.simplify(B*sp.diag(q, q, q, -1/q)*B.T)
for X in (dE(2), dF(2), dK(2)):
    assert sp.simplify(Rc*X - X*Rc) == sp.zeros(4)
assert sp.simplify(Rc - Rc.T) == sp.zeros(4)
Rinv = sp.simplify(Rc.inv())
R1 = kp(Rc, I2); R2 = kp(I2, Rc); R1i = kp(Rinv, I2); R2i = kp(I2, Rinv)
# Hecke + braid relations on V^3
assert sp.simplify((R1 - q*sp.eye(8))*(R1 + sp.eye(8)/q)) == sp.zeros(8)
assert sp.simplify(R1*R2*R1 - R2*R1*R2) == sp.zeros(8)

# #10904 proton state, rebuilt exactly as in ga_qcg_axial_probe.py
def couple_half(kind):
    if kind == 'A':
        return nrm(kp(nrm(sing), up))
    c1, c2 = sp.symbols('c1 c2')
    vv = c1*kp(nrm(t1), dn) + c2*kp(nrm(t0), up)
    so = sp.solve(list(dE(3)*vv), [c1, c2], dict=True)[0]
    return nrm(sp.simplify(vv.subs(so).subs({c1: 1, c2: 1})))
chiS, chiA = couple_half('S'), couple_half('A')
p = (kp(chiS, chiS) + kp(chiA, chiA)) / sp.sqrt(2)

# ---------- Test 1: fixed spaces of the two diagonal braid actions ----------
I8 = sp.eye(8)
T = [kp(R1, R1i), kp(R2, R2i)]          # mirror
Tp = [kp(R1, R1), kp(R2, R2)]           # same chirality
def fixed_dim(ops, qval):
    M = sp.Matrix.vstack(*[(op - sp.eye(64)).subs(s, qval) for op in ops])
    return 64 - M.rank()
res = {}
for label, qv in (("q=1", 1), ("q=2", sp.sqrt(2)), ("q=3/2", sp.sqrt(sp.Rational(3, 2)))):
    res[label] = {"mirror": fixed_dim(T, qv), "same": fixed_dim(Tp, qv)}
print("Test 1a/1b fixed-space dimensions:", res)
inv = [sp.simplify(op*p - p) == sp.zeros(64, 1) for op in T]
print("Test 1c: p invariant under mirror T_1, T_2:", inv)
# uniqueness at weight (1/2, 1/2): fixed vectors of mirror T that are also of that weight
H3 = cop(sp.diag(1, -1), 3, I2, I2)                # Delta(H) = sum sigma_z (undeformed, primitive)
Hs = kp(H3, sp.eye(8)); Hi = kp(sp.eye(8), H3)
qv = sp.sqrt(2)
M = sp.Matrix.vstack(*[(op - sp.eye(64)).subs(s, qv) for op in T], Hs - sp.eye(64), Hi - sp.eye(64))
ns = M.nullspace()
print("Test 1c: dim of mirror-fixed, weight (1/2,1/2) space at q=2:", len(ns))
# of those, how many are also spin and isospin highest weight (nucleon, not Delta m=1/2)?
Es = kp(dE(3), sp.eye(8)); Ei = kp(sp.eye(8), dE(3))
Nmat = sp.Matrix.hstack(*ns)
hw = (sp.Matrix.vstack(Es.subs(s, qv)*Nmat, Ei.subs(s, qv)*Nmat)).nullspace()
print("Test 1c: of which spin-hw and isospin-hw (nucleon):", len(hw))
if len(hw) == 1:
    v = Nmat*hw[0]; pv = p.subs(s, qv)
    par = sp.simplify(sp.Matrix.hstack(v, pv).rank())
    print("Test 1c: nucleon vector parallel to #10904 p:", par == 1)

# ---------- Test 2: axial operator ----------
sz = sp.diag(1, -1)
def at(op, k):
    return kp(*[op if j == k else I2 for j in range(6)])
X = [at(sz, i)*at(sz, 3+i) for i in range(3)]
O = X[0] + X[1] + X[2]
E3 = kp(dE(3), sp.eye(8)); Kh3 = kp(dKh(3), sp.eye(8))
def ad(Y):
    return E3*Y*Kh3.inv() - Kh3.inv()*Y*Kh3*E3*Kh3.inv()
adO = ad(O); ad2O = sp.simplify(ad(adO))
print("Test 2a: ad(E)^2 O == 0 at q=2:", ad2O.subs(s, sp.sqrt(2)) == sp.zeros(64))
print("Test 2a: ad(E)^2 O == 0 at q=1:", ad2O.subs(s, 1) == sp.zeros(64))
ex = lambda op, v: sp.simplify((v.T*op*v)[0] / (v.T*v)[0])
site = [ex(Xi, p) for Xi in X]
G = sp.simplify(sum(site))
print("Test 2b: per-site <X_i> =", site, "  G =", sp.factor(G))
# flips: spin down via Delta(F), isospin down via Delta(F)
Fs = kp(dF(3), sp.eye(8)); Fi = kp(sp.eye(8), dF(3))
Gs = {"++": G, "-+": ex(O, Fs*p), "+-": ex(O, Fi*p), "--": ex(O, Fs*Fi*p)}
Gs = {k: sp.simplify(v) for k, v in Gs.items()}
print("Test 2c:", Gs)

# ---------- Test 3 and 4: comparisons at proton q0 ----------
mp.dps = 40
q0 = +Q_MP  # proton pin (package constant, rounded to mp.dps)
Gq0 = mpf(str(sp.N(G.subs(s, sp.sqrt(sp.Float(str(q0), 45))), 35)))
site_q0 = [mpf(str(sp.N(x.subs(s, sp.sqrt(sp.Float(str(q0), 45))), 35))) for x in site]
ratio = (1 + 3*Gq0) / (1 - 3*Gq0)
mu_exp = mpf('2.79284734') / mpf('-1.91304276')
two = q0 + 1/q0; dep = 1 - 1/two**2
Greq = mpf('1.2754') / dep
frac = (Gq0 - mpf(5)/3) / (Greq - mpf(5)/3)
anchors = [3*x*dep for x in site_q0]
print("G(q0) =", mp.nstr(Gq0, 12), " site values:", [mp.nstr(x, 12) for x in site_q0])
print("g_A by anchor site (3<X_i> * depletion):", [mp.nstr(a, 10) for a in anchors])
print("mu_p/mu_n pred =", mp.nstr(ratio, 10), " exp =", mp.nstr(mu_exp, 10),
      " rel =", mp.nstr((ratio-mu_exp)/mu_exp*100, 5), "%  classical rel =",
      mp.nstr((mpf(-1.5)-mu_exp)/mu_exp*100, 5), "%")
print("G_required =", mp.nstr(Greq, 12), " fraction of gap supplied =", mp.nstr(frac, 6))

out = {
    "schema": "qou-probe-witness/v1",
    "description": "Derivation tests for ProtonQCGSpinFlavourState (bean qou-jbnv); see PREREGISTRATION.md",
    "q0Anchor": "proton", "q0Value": str(q0),
    "data": {
        "fixed_space_dims": res,
        "p_mirror_invariant": all(inv),
        "ad2_O_zero_q2": ad2O.subs(s, sp.sqrt(2)) == sp.zeros(64),
        "site_expectations_exact": [str(sp.factor(x)) for x in site],
        "G_exact": str(sp.factor(G)),
        "G_flips_exact": {k: str(sp.factor(v)) for k, v in Gs.items()},
        "G_q0": mp.nstr(Gq0, 25),
        "gA_by_anchor_site_q0": [mp.nstr(a, 20) for a in anchors],
        "mu_ratio_pred_q0": mp.nstr(ratio, 20),
        "mu_ratio_codata": mp.nstr(mu_exp, 20),
        "G_required_q0": mp.nstr(Greq, 20),
        "gap_fraction_supplied": mp.nstr(frac, 12),
    },
}
pth = os.path.join(os.path.dirname(os.path.abspath(__file__)), "qcg-state-derivation.witness.json")
with open(pth, "w") as fh:
    json.dump(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), fh, indent=2, default=str); fh.write("\n")
print("wrote", pth)
