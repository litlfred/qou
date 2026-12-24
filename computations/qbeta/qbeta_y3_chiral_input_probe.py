"""Q_beta epsilon (y3): derived inputs that break lambda <-> lambda' (ribbon twist / Molien weight).

Preregistration: /mnt/project-files/y3-symmetric-point/preregistration-chiral-input.md (C1, C2).
On Delta_S every functional reads tau(J) = y3 - y111 (QBetaChiralityReduction).
C1  Molien trace  y_lambda = q^{-kappa} dim_q(lambda) / [3]!   (and the mirror q^{+kappa}).
C2  convention-D Markov trace twisted by the full twist Delta^2, which acts on V_lambda by q^{2 kappa}.
Diagnostic only: twist power m as a free number (NOT admissible; reported to show nothing fixes it).
CODATA values enter only the comparison lines.  Probe only: writes no witness.
"""
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(40)
checks = []
q = sp.symbols("q", positive=True)
br = lambda n: (q**n - q**-n)/(q - q**-1)
fac3 = br(1)*br(2)*br(3)
kappa = {"3": 3, "21": 0, "111": -3}
f = {"3": 1, "21": 2, "111": 1}
qdim = {"3": sp.Integer(1), "21": br(2), "111": sp.Integer(1)}

# Molien identity at n = 3 (as in molien_qanalogue_n3)
checks.append(("Molien identity n=3",
               sp.simplify(sum(f[l]*q**(-kappa[l])*qdim[l] for l in f) - fac3) == 0))

def tauJ(y):
    return sp.simplify(y["3"] - y["111"])

C1 = {l: q**(-kappa[l])*qdim[l]/fac3 for l in f}
C1m = {l: q**(kappa[l])*qdim[l]/fac3 for l in f}
t1, t1m = tauJ(C1), tauJ(C1m)
checks.append(("C1 tau(J) = (q^-3 - q^3)/([2][3])", sp.simplify(t1 - (q**-3 - q**3)/(br(2)*br(3))) == 0))
checks.append(("C1 mirror is minus C1 (kappa is lambda<->lambda' odd)", sp.simplify(t1 + t1m) == 0))

yD3 = (q**4 + 1)/(q**2 + 1)**2
yD = {"3": yD3, "21": (1 - yD3)/2, "111": sp.Integer(0)}
m = sp.symbols("m")
def twisted(mm):
    w = {l: yD[l]*q**(2*kappa[l]*mm) for l in f}
    N = sum(f[l]*w[l] for l in f)
    return {l: sp.simplify(w[l]/N) for l in f}
t2 = tauJ(twisted(1))
checks.append(("C2 keeps y111 = 0", twisted(1)["111"] == 0))

from qou_substrate.constants import q_at  # noqa: E402
q0 = mp.mpf(str(q_at()))
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
me = +_CODATA_M_E; Qc = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))   # comparison only
hn = q0 - 1/q0; b2 = q0 + 1/q0
E0 = me/(q0*(q0 - 1)); E0t = E0/(1 - ((q0 - 1)/q0)**2)
pref = hn*b2/2
need0, needt = Qc/(pref*E0), Qc/(pref*E0t)
ev = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 45)), 45)))
print("needed tau(J): order-zero", mp.nstr(need0, 10), " tower", mp.nstr(needt, 10))
for name, e in (("C1 Molien q^-kappa", t1), ("C1 mirror q^+kappa", t1m), ("C2 D x full twist", t2),
                ("ref: convention D", yD3)):
    v = ev(e)
    print("%-22s tau(J) = %s   Q_beta %s %% (order-zero)  %s %% (tower)" % (
        name, mp.nstr(v, 10), mp.nstr((pref*v*E0/Qc - 1)*100, 6), mp.nstr((pref*v*E0t/Qc - 1)*100, 6)))
checks.append(("C1 misses: |tau(J)| < 0.2", abs(ev(t1)) < mp.mpf("0.2")))
checks.append(("C2 misses: tau(J) < 0.8", ev(t2) < mp.mpf("0.8")))

print("\nDIAGNOSTIC ONLY (m free, not admissible):")
for k in (0, 1, 2, 3, 4):
    v = ev(tauJ(twisted(k)))
    print("  m=%d  tau(J)=%s  order-zero %s %%" % (k, mp.nstr(v, 8), mp.nstr((pref*v*E0/Qc - 1)*100, 5)))
# m that would hit exactly
y = mp.mpf(ev(yD3))
mstar = mp.log(need0*(1 - y)/(y*(1 - need0)))/(6*mp.log(q0))
print("  m hitting order-zero target exactly:", mp.nstr(mstar, 8), "(not an integer)")
checks.append(("no integer m hits the target", abs(mstar - mp.nint(mstar)) > mp.mpf("0.05")))

for n, ok in checks:
    print(("PASS " if ok else "FAIL ") + n)
print("%d/%d" % (sum(o for _, o in checks), len(checks)))
