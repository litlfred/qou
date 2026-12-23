"""T5 (post-hoc, owner prompt 2026-12-04 13:25Z: "Electron needs to close braid, three steps?").

Closing the electron word sigma_1 sigma_2 sigma_1 under the convention-D Markov trace takes three
steps: one Hecke rewrite sigma_2^2 -> h sigma_2 + 1 and two Markov peels (each a factor z).
tau_e = h z^2 + z. The rewrite channel h z^2 vanishes to order 1 at q = 1, so the unit
m_e / (h z^2) carries a pole of the order T4 showed the decay needs.

POST-HOC: this candidate was formed after the T4 numbers were known. It is a Reading, not scored.
Exact sympy; the q0 comparison uses mpmath at 70 dps and is comparison only.
"""
import json
import sympy as sp
import mpmath as mp

q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)

tau = sp.factor(h * z**2 + z)
assert sp.simplify(tau - q**3 * (q**4 + 1) / (q**2 + 1)**2) == 0
w = sp.factor(h * z**2)                      # rewrite channel of the closure
g = sp.factor(w / (q - 1))
assert sp.simplify(g.subs(q, 1) - sp.Rational(1, 2)) == 0
r = sp.factor(eps / w)
lim = sp.limit(r, q, 1)
assert lim == sp.Rational(-3, 2)

with mp.workdps(max(70, mp.mp.dps)):
    q0 = mp.mpf("1.1099785827513808075916690956107688798744991218736")
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me = +_CODATA_M_E
    codata = mp.mpf("0.78233")
    Q = abs(sp.lambdify(q, r, "mpmath")(q0)) * me
    out = {
        "tau_e": str(tau),
        "rewrite_channel": str(w),
        "g": str(g),
        "g_at_1": "1/2",
        "Qbeta_over_me_closed": str(r),
        "limit_q1": str(lim),
        "g_at_q0": mp.nstr(sp.lambdify(q, g, "mpmath")(q0), 12),
        "Qbeta_MeV": mp.nstr(Q, 12),
        "miss_pct": mp.nstr((Q / codata - 1) * 100, 6),
        "status": "Reading, post-hoc, unscored",
    }
    print(json.dumps(out, indent=1, default=str))
