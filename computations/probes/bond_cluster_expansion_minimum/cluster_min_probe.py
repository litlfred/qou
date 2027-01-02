#!/usr/bin/env python3
"""Minimum of the strand-cluster-expansion bond V_N(y)=-sum_{k=2}^N (-1)^k w_k y^k, y=exp(-r/lam). See PREREGISTRATION.md (pushed first).
mpmath only; no datum read. Units eps=1, lam=1."""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json
from pathlib import Path
import mpmath as mp
import sympy as sp
set_compute_dps(40)
_HERE = Path(__file__).resolve().parent
W = {"C(k,2)": lambda k: mp.binomial(k, 2), "1": lambda k: mp.mpf(1), "k-1": lambda k: mp.mpf(k - 1)}


def minima(N, w):
    # dV/dy = -sum (-1)^k k w_k y^(k-1); roots in (0,1) -> r = -ln y; keep true minima in r (V'' > 0)
    coeffs = {k - 1: -((-1) ** k) * k * w(k) for k in range(2, N + 1)}
    deg = max(coeffs)
    # integer coefficients: exact real roots (sympy CRootOf, certified isolation), evaluated to 60 digits
    Y = sp.Symbol("y")
    P = sp.Poly(sum(sp.Integer(int(c)) * Y**e for e, c in coeffs.items()), Y)
    out = []
    for z in P.real_roots():
        if 0 < z < 1:
            y = mp.mpf(sp.N(z, 60).__str__())
            V = lambda r: -sum((-1) ** k * w(k) * mp.exp(-k * r) for k in range(2, N + 1))  # noqa: E731
            r = -mp.log(y)
            if mp.diff(V, r, 2) > 0:
                out.append(r)
    return out


def main():
    res = {}
    for name, w in W.items():
        rows = {}
        for N in range(3, 12):
            m = minima(N, w)
            rows[N] = [mp.nstr(r, 10) for r in m]
        res[name] = rows
        print(name, rows)
    r3 = mp.log(mp.mpf(9) / 2)
    odd = {N: res["C(k,2)"][N] for N in (3, 5, 7, 9)}
    p1 = len(odd[3]) == 1 and abs(mp.mpf(odd[3][0]) - r3) < mp.mpf("1e-9")
    p2 = all(len(odd[N]) == 0 or abs(mp.mpf(odd[N][0]) / r3 - 1) > mp.mpf("0.10") for N in (5, 7, 9))
    # resummed y^2/(1+y)^3: V'(y) > 0 on (0,1)  <=> V decreasing in r? V=-eps*f(y), f'(y)=y(2-y)/(1+y)^4>0 -> V monotone in r
    ys = [mp.mpf(i) / 1000 for i in range(1, 1000)]
    p3 = all(y * (2 - y) / (1 + y) ** 4 > 0 for y in ys)
    p4 = all(len(res["C(k,2)"][N]) == 0 for N in (4, 6, 8, 10))
    chk = {"P1": bool(p1), "P2": bool(p2), "P3": bool(p3), "P4": bool(p4)}
    print(chk, "ln(9/2)=", mp.nstr(r3, 10))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped({"id": "bond-cluster-expansion-minimum", "minima_r_over_lam": res, "ln_9_over_2": mp.nstr(r3, 20), "checks": chk, "note": "units eps=lam=1, mpmath 40 dps, no datum read"}, "independent", "pure polynomial minima in units eps=lam=1; never reads q0")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="independent")
    (_HERE / "cluster-min.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default) + "\n")


main()
