"""E0 scale readings probe (issue #11264, preregistered in
docs/audits/2026-12-04-e0-scale-preregistration.md).

T1  dimensional consistency of the "q-Planck" reading of E0 = m_e c_q^2 hbar_q
T2  resolvent reading E0/m_e = sum_{k>=2} q^{-k}: uniqueness among single-channel series
T3  natural electron weights vanishing to first order at q = 1, Lambda = m_e / w

Exact (sympy) for every structural claim; mpmath at 70 dps for the numbers at the proton q0.
The 4.155 MeV figure is a comparison only and enters no claim.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))

import mpmath as mp
import sympy as sp
from qou_substrate import constants as C

q = sp.symbols("q", positive=True)
results = {}

# ---------------- T1: dimensions as exponent vectors (M, L, T) ----------------
dim = {
    "m_e": (1, 0, 0),
    "c_q": (0, 1, -1),
    "hbar_q": (1, 2, -1),
    "G_q": (-1, 3, -2),
    "t_P": (0, 0, 1),
}
ENERGY = (1, 2, -2)


def mul(*vs):
    return tuple(sum(c) for c in zip(*vs))


def power(v, n):
    return tuple(n * x for x in v)


e0_dim = mul(dim["m_e"], power(dim["c_q"], 2), dim["hbar_q"])
results["T1a_E0_dimension"] = e0_dim
results["T1a_E0_is_energy"] = e0_dim == ENERGY
inv_hbar = power(dim["hbar_q"], -1)
results["T1b_tP_eq_inv_hbar_consistent"] = inv_hbar == dim["t_P"]
# m_e c^2 / t_P (the "rest energy per Planck time" wording)
results["T1b_mc2_over_tP_dimension"] = mul(dim["m_e"], power(dim["c_q"], 2), power(dim["t_P"], -1))

# T1c: the two corpus Planck times
c_q = 1 / (q - 1)
hbar = (q - 1) / q
G_q = c_q**2 / hbar**2  # from G_q (hbar_q/c_q)^2 = 1 (gravitational-coupling-routes)
tP_info = q / (q - 1)
tP_grav_sq = sp.simplify(hbar * G_q / c_q**5)
results["T1c_tP_grav_sq"] = str(sp.factor(tP_grav_sq))
results["T1c_tP_grav_sq_matches_corpus"] = sp.simplify(tP_grav_sq - q * (q - 1) ** 2) == 0
EP_sq = sp.simplify(hbar * c_q**5 / G_q)
results["T1c_planck_energy_sq"] = str(sp.factor(EP_sq))

# T1d: energy monomials m_e c^a hbar^b G^c (integer exponents)
a, b, cc = sp.symbols("a b c", integer=True)
sol = sp.solve(
    [sp.Eq(1 + b - cc, 1), sp.Eq(a + 2 * b + 3 * cc, 2), sp.Eq(-a - b - 2 * cc, -2)],
    [a, b, cc],
    dict=True,
)
results["T1d_energy_monomials"] = [{str(k): int(v) for k, v in s.items()} for s in sol]

# ---------------- T2: resolvent reading ----------------
target = 1 / (q * (q - 1))
eig = {"sigma:q": q, "sigma:-1/q": -1 / q, "sigma^-1:1/q": 1 / q, "sigma^-1:-q": -q}
q0 = sp.Rational(C.Q_50_DIGIT_STR)
t2 = []
for name, lam in eig.items():
    converges = bool(abs(sp.N(lam.subs(q, q0), 30)) < 1)
    for k0 in (0, 1, 2):
        val = sp.simplify(lam**k0 / (1 - lam)) if converges else None
        match = converges and sp.simplify(val - target) == 0
        t2.append({"channel": name, "k0": k0, "converges_at_q0": converges,
                   "sum": str(sp.factor(val)) if val is not None else None, "equals_E0_over_me": match})
results["T2_table"] = t2
results["T2_matches"] = [r for r in t2 if r["equals_E0_over_me"]]

# ---------------- T3: natural first-order weights ----------------
with mp.workdps(max(70, mp.mp.dps)):
    me = mp.mpf(C.M_E_MEV_STR)
    Q0 = mp.mpf(C.Q_50_DIGIT_STR)
    E0 = me / (Q0 * (Q0 - 1))
    weights = {
        "q(q-1)": q * (q - 1),
        "hbar_q=(q-1)/q": (q - 1) / q,
        "h=q-1/q": q - 1 / q,
        "u=q+1/q-2": q + 1 / q - 2,
        "s^2=(q^1/2-q^-1/2)^2": (sp.sqrt(q) - 1 / sp.sqrt(q)) ** 2,
        "q-1": q - 1,
    }
    t3 = []
    for name, w in weights.items():
        order = 0
        f = w
        while sp.simplify(f.subs(q, 1)) == 0:
            order += 1
            f = sp.simplify(f / (q - 1))
        wv = mp.mpf(sp.N(w.subs(q, q0), 80))
        lam = me / wv
        t3.append({"weight": name, "order_at_1": order, "Lambda_MeV": mp.nstr(lam, 12),
                   "vs_E0_pct": mp.nstr(100 * (lam / E0 - 1), 6),
                   "vs_4.155_pct": mp.nstr(100 * (lam / mp.mpf("4.155") - 1), 6)})
    results["T3_table"] = t3
    results["E0_MeV"] = mp.nstr(E0, 15)
    results["me_cq2_MeV"] = mp.nstr(me / (Q0 - 1) ** 2, 15)
    results["tP_info_at_q0"] = mp.nstr(Q0 / (Q0 - 1), 12)
    results["tP_grav_at_q0"] = mp.nstr(mp.sqrt(Q0) * (Q0 - 1), 12)

if __name__ == "__main__":
    import json
    print(json.dumps(results, indent=1, default=str))
    assert results["T1a_E0_is_energy"] is False
    assert results["T1b_tP_eq_inv_hbar_consistent"] is False
    assert results["T1c_tP_grav_sq_matches_corpus"]
    assert results["T1d_energy_monomials"] == [{"a": 2, "b": 0, "c": 0}]
    assert len(results["T2_matches"]) == 1
    print("all assertions as recorded")
