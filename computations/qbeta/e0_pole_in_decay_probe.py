"""T4: does E0's pole belong to the decay amplitude? (issue #11264;
preregistered in docs/audits/2026-12-04-e0-pole-in-decay-preregistration.md, commit 15fb16b44).

eps = eps_flavour(V^3) = (q^2-1) P / (q^4 (q^2+1)^3)   (owner ruling 2026-11-20)
tau_e = q^3 (q^4+1)/(q^2+1)^2                          (qbeta_e0.tau_electron)
Exact algebra in sympy; numbers at the proton q0 in mpmath (70 dps). CODATA Q_beta is a
comparison only.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
import mpmath as mp
import sympy as sp
from qou_substrate import constants as C

q = sp.symbols("q", positive=True)
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
tau_e = q**3 * (q**4 + 1) / (q**2 + 1)**2
R = {}

# T4a: order of vanishing at q = 1
order, f = 0, eps
while sp.simplify(f.subs(q, 1)) == 0:
    order += 1
    f = sp.cancel(f / (q - 1))
R["T4a_order_at_1"] = order
R["T4a_P_at_1"] = int(P.subs(q, 1))

# T4b: Q_beta/m_e in the E0 pipeline, at q -> 1
qb_e0 = sp.cancel(eps / (q * (q - 1)))
R["T4b_Qbeta_over_me_E0_closed"] = str(sp.factor(qb_e0))
R["T4b_limit_q1"] = str(sp.limit(qb_e0, q, 1))

# T4c: units m_e/((q-1) g) give the limit (eps/(q-1))(1)/g(1); only g(1) enters
R["T4c_eps_over_qm1_at_1"] = str(sp.cancel(eps / (q - 1)).subs(q, 1))

# T4d: free-electron unit m_e/tau_e
qb_free = sp.cancel(eps / tau_e)
R["T4d_Qbeta_over_me_free_closed"] = str(sp.factor(qb_free))
R["T4d_limit_q1"] = str(sp.limit(qb_free, q, 1))

with mp.workdps(max(70, mp.mp.dps)):
    me = mp.mpf(C.M_E_MEV_STR)
    q0 = mp.mpf(C.Q_50_DIGIT_STR)
    codata = mp.mpf("0.78233")
    f_e0 = sp.lambdify(q, qb_e0, "mpmath")
    f_free = sp.lambdify(q, qb_free, "mpmath")
    hb = 1 - 1 / q0
    for name, val in {
        "E0_order_zero": me * abs(f_e0(q0)),
        "E0_tower": me * abs(f_e0(q0)) / (1 - hb**2),
        "free_electron_unit": me * abs(f_free(q0)),
    }.items():
        R[f"Qbeta_MeV_{name}"] = mp.nstr(val, 12)
        R[f"miss_pct_{name}"] = mp.nstr(100 * (val / codata - 1), 6)
    # what g(q0) would make E0-style unit exact (comparison only, not a proposal)
    R["g_needed_at_q0_for_exact"] = mp.nstr(me * abs(sp.lambdify(q, sp.cancel(eps/(q-1)), "mpmath")(q0)) / codata, 12)

if __name__ == "__main__":
    import json
    print(json.dumps(R, indent=1, default=str))
    assert R["T4a_order_at_1"] == 1
