#!/usr/bin/env python3
"""pi+- vs pi0 splitting from the typed crossing operator (pre-registered).

Pre-registration: PREREGISTRATION.md beside this file (read its disclosure).
Exact algebra in sympy over Q(q) on H_2(q) (sigma^2 = 1 + h sigma); numbers in
mpmath at 80 dps at the proton q0.  No float64 in any reported value.

Run from the repository root:
    python3 computations/probes/pion_em_splitting/pion_em_splitting_probe.py
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import json
from pathlib import Path

import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
import sympy as sp

with mp.workdps(max(80, mp.mp.dps)):
    q = sp.symbols("q", positive=True)
    h = q - 1 / q
    zD = q ** 3 / (q ** 2 + 1)

    # H_2 element a + b*sigma, stored as (a, b).  sigma^2 = 1 + h*sigma.


    def mul(x, y):
        a, b = x
        c, d = y
        return (sp.simplify(a * c + b * d), sp.simplify(a * d + b * c + b * d * h))


    def add(x, y, wx=1, wy=1):
        return (sp.simplify(wx * x[0] + wy * y[0]), sp.simplify(wx * x[1] + wy * y[1]))


    def tr(x):
        return sp.simplify(x[0] + x[1] * zD)


    SIG = (sp.Integer(0), sp.Integer(1))
    SIGINV = (-h, sp.Integer(1))                     # sigma^-1 = sigma - h
    MIX = add(SIG, SIGINV, sp.Rational(1, 2), sp.Rational(1, 2))
    assert sp.simplify(mul(SIG, SIGINV)[0] - 1) == 0 and sp.simplify(mul(SIG, SIGINV)[1]) == 0

    # R2: orientation pairs -> types
    pi_plus = mul(SIG, SIG)          # u dbar = (+,+)
    pi_minus = mul(SIGINV, SIGINV)   # d ubar = (-,-)
    uubar = mul(MIX, MIX)            # mixed
    ddbar = mul(MIX, MIX)            # mixed
    pi0 = add(uubar, ddbar, sp.Rational(1, 2), sp.Rational(1, 2))

    T = {k: sp.factor(tr(v)) for k, v in dict(pi_plus=pi_plus, pi_minus=pi_minus, pi0=pi0).items()}
    T_avg = sp.factor((T["pi_plus"] + T["pi_minus"]) / 2)

    # closed forms
    assert sp.simplify(T["pi0"] - (1 + h ** 2 / 4)) == 0            # scalar: trace-independent
    assert sp.simplify(T_avg - (1 + h ** 2 / 2)) == 0
    assert sp.simplify(T["pi_plus"] - (1 + h * zD)) == 0
    assert sp.simplify(T["pi_minus"] - (1 + h ** 2 - h * zD)) == 0
    G1_gap = sp.factor(T["pi_plus"] - T["pi_minus"])                 # C-violation of tr_M

    r_m2 = {k: sp.simplify(1 - T["pi0"] / v) for k, v in
            dict(C_average=T_avg, pi_plus_only=T["pi_plus"], pi_minus_only=T["pi_minus"]).items()}
    assert sp.simplify(r_m2["C_average"] - (h ** 2 / 4) / (1 + h ** 2 / 2)) == 0

    # numbers
    q0 = +Q_MP  # proton pin (registry)
    mpc, mp0 = mp.mpf("139.57039"), mp.mpf("134.9768")
    r_exp = 1 - mp0 ** 2 / mpc ** 2


    def ev(expr):
        return mp.mpf(str(sp.N(expr.subs(q, sp.Rational(str(q0))), 90)))


    out = {
        "closed_forms": {k: str(v) for k, v in T.items()} | {"C_average": str(T_avg), "G1_gap_tr_piplus_minus_piminus": str(G1_gap)},
        "r_closed_C_average": "(h^2/4)/(1 + h^2/2)",
        "q0": mp.nstr(q0, 40),
        "traces_at_q0": {k: mp.nstr(ev(v), 25) for k, v in T.items()} | {"C_average": mp.nstr(ev(T_avg), 25)},
        "G1_passes": bool(abs(ev(G1_gap)) < mp.mpf("1e-60")),
        "G1_gap_at_q0": mp.nstr(ev(G1_gap), 20),
        "r_exp": mp.nstr(r_exp, 20),
        "arms_m2_propto_trace": {},
        "arms_m_propto_trace": {},
    }
    for k, v in r_m2.items():
        rv = ev(v)
        out["arms_m2_propto_trace"][k] = dict(r=mp.nstr(rv, 20), r_over_exp=mp.nstr(rv / r_exp, 12),
                                              sign_pi_pm_heavier=bool(rv > 0))
    for k, den in dict(C_average=T_avg, pi_plus_only=T["pi_plus"], pi_minus_only=T["pi_minus"]).items():
        rv = 1 - (ev(T["pi0"]) / ev(den)) ** 2
        out["arms_m_propto_trace"][k] = dict(r=mp.nstr(rv, 20), r_over_exp=mp.nstr(rv / r_exp, 12),
                                             sign_pi_pm_heavier=bool(rv > 0))
    # what the C-average arm implies for m_pi0 given the pin m_pi+-, and the Delta in MeV^2
    r_ca = ev(r_m2["C_average"])
    out["C_average_implied"] = dict(
        m_pi0_MeV=mp.nstr(mpc * mp.sqrt(1 - r_ca), 15),
        m_pi0_err_pct=mp.nstr((mpc * mp.sqrt(1 - r_ca) / mp0 - 1) * 100, 10),
        Delta_m2_MeV2=mp.nstr(r_ca * mpc ** 2, 12),
        Delta_m2_exp_MeV2=mp.nstr(mpc ** 2 - mp0 ** 2, 12),
        m_split_MeV=mp.nstr(mpc - mpc * mp.sqrt(1 - r_ca), 12),
        m_split_exp_MeV=mp.nstr(mpc - mp0, 12),
    )
    # at q = 1 everything collapses (r -> 0): the split is O(h^2)
    out["r_C_average_series"] = str(sp.series(r_m2["C_average"].subs(q, 1 + sp.Symbol("e")), sp.Symbol("e"), 0, 4))

    if __name__ == "__main__":
        s = json.dumps(out, indent=1, ensure_ascii=False, default=_mpf_strict_json_default)
        print(s)
        Path(__file__).with_suffix(".out.json").write_text(s + "\n")
