"""Q_beta epsilon, y3: blind conditional expectation through the corpus beta word V0^3 V3^2 V4.

Owner choice 2026-12-03 ("9-strand blind expectation"). Coupler = betaFinalFold readout
(PR #11081), not chosen. Lepton factor cancels by Ocneanu multiplicativity (Jones 1987, cited),
so phi(x) = tau(x V^3)/tau(V^3) on H3. Lean: QOU/Confinement/QBetaNineStrandBlindExpectation.lean.
Probe only: no witness, no row. CODATA and m_e appear only in the comparison block.
"""
import sympy as sp
import mpmath as mp
from qou_substrate.constants import q_at

checks = []
def check(name, ok):
    checks.append(bool(ok)); print(("PASS " if ok else "FAIL ") + name)

q = sp.symbols("q", positive=True); qi = 1/q; h = q - qi; b2 = q + qi
S1 = (q, sp.Matrix([[q, 0], [1, -qi]]), -qi)
S2 = (q, sp.Matrix([[-qi, 1], [0, q]]), -qi)
mul = lambda a, b: (a[0]*b[0], a[1]*b[1], a[2]*b[2])
add = lambda a, b: (a[0]+b[0], a[1]+b[1], a[2]+b[2])
sc = lambda c: (c, c*sp.eye(2), c)
smul = lambda c, a: (c*a[0], c*a[1], c*a[2])
V = mul(S1, add(S2, sc(-h)))
V3 = mul(mul(V, V), V)
dS = add(sc(h**2/2), smul(-h/2, add(S1, S2)))
tau = lambda a, y: sp.simplify(y[0]*a[0] + y[1]*a[1].trace() + y[2]*a[2])
check("V = 1 on trivial and sign blocks", sp.simplify(V[0] - 1) == 0 and sp.simplify(V[2] - 1) == 0)
y3, y21, y111 = sp.symbols("y3 y21 y111")
check("tau(dS V^3) = tau(dS) for every block weight", sp.simplify(tau(mul(dS, V3), (y3, y21, y111)) - tau(dS, (y3, y21, y111))) == 0)
c21 = -(q**4 - q**2 + 1)*(q**8 - 2*q**6 - 2*q**2 + 1)/q**6
check("chi21(V^3) closed form", sp.simplify(V3[1].trace() - c21) == 0)
yD = ((q**4 + 1)/(q**2 + 1)**2, q**2/(q**2 + 1)**2, 0)
y3eff = sp.simplify(tau(mul(dS, V3), yD)/tau(V3, yD)/(-h*b2/2))
check("y3_eff = y_D / tau_D(V^3)", sp.simplify(y3eff - yD[0]/tau(V3, yD)) == 0)

with mp.workdps(max(40, mp.mp.dps)):
    qq = mp.mpf(str(q_at()))
    f = lambda e: sp.lambdify(q, e, "mpmath")(qq)
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me = +_CODATA_M_E; Qc = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))
    pref = (qq - 1/qq)*(qq + 1/qq)/2
    E00 = me/(qq*(qq - 1)); E0t = E00/(1 - (1 - 1/qq)**2)
    print("\ntau_D(V^3) =", mp.nstr(f(tau(V3, yD)), 15))
    for name, e in [("y_D (ruled)", yD[0]), ("y3_eff, beta-word coupler at z_D", y3eff), ("y3_eff, augmentation", sp.Integer(1))]:
        y = f(e) if e.free_symbols else mp.mpf(e)
        print("%-36s %s   Q_b %s %% / %s %%" % (name, mp.nstr(y, 15), mp.nstr((pref*y*E00/Qc - 1)*100, 6), mp.nstr((pref*y*E0t/Qc - 1)*100, 6)))
    print("\n%d/%d checks" % (sum(checks), len(checks)))
    raise SystemExit(0 if all(checks) else 1)
