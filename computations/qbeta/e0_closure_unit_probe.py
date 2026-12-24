"""E0 closure-unit probe C1-C4 (prereg docs/audits/2026-12-12-e0-closure-unit-preregistration.md).
sympy exact for limits; mpmath 70 dps for the q0 comparison (information only, not scored)."""
import sympy as sp, mpmath as mp
q = sp.symbols('q', positive=True)
h = q - 1/q
z = q**3/(q**2+1)
tau = q**3*(q**4+1)/(q**2+1)**2
P = q**12-3*q**10+3*q**8-5*q**6+3*q**4-3*q**2+1
eps = (q**2-1)*P/(q**4*(q**2+1)**3)
units = {  # u/m_e
 'K0 1/(q(q-1))': 1/(q*(q-1)),
 'K1 1/(h z^2)': 1/(h*z**2),
 'K2 1/(h z)': 1/(h*z),
 'K3 1/h': 1/h,
 'K4 1/tau_e': 1/tau,
}
lim = {}
for k, u in units.items():
    L = sp.limit(sp.simplify(eps*u), q, 1)
    lim[k] = L
    print("C1", k, "limit Q_beta/m_e at q=1:", L)
assert lim['K4 1/tau_e'] == 0
for k in ('K0 1/(q(q-1))','K1 1/(h z^2)','K2 1/(h z)','K3 1/h'):
    assert lim[k] != 0
# C3: ratios of limits
print("C3 K1/K2 limit ratio:", sp.simplify(lim['K1 1/(h z^2)']/lim['K2 1/(h z)']),
      " K2/K3:", sp.simplify(lim['K2 1/(h z)']/lim['K3 1/h']), " z(1)=", z.subs(q,1))
assert sp.simplify(lim['K1 1/(h z^2)']/lim['K2 1/(h z)']) == 1/z.subs(q,1)
assert sp.simplify(lim['K2 1/(h z)']/lim['K3 1/h']) == 1/z.subs(q,1)
# C4 info only
with mp.workdps(70):
    from qou_substrate.constants import q_muon_at
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV
    q0 = q_muon_at(70)  # live CODATA-2022 muon pin (was a literal)
    mE = M_E_MEV
    for k, u in units.items():
        f = sp.lambdify(q, eps*u, 'mpmath')
        print("C4 (info) %-18s Q_beta = %s MeV" % (k, mp.nstr(abs(f(q0))*mE, 6)))
    print("ok")
