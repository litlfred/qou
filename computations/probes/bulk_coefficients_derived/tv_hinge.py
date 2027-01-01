#!/usr/bin/env python3
"""Addendum 14: Turaev-Viro-to-additive hinge bridge (B1). Exact in q (sympy rational functions), evaluated at q0.

Kauffman-Lins conventions, labels n = 2j: Delta_n = (-1)^n [n+1]; theta(a,b,c); Tet[A B E; C D F] (KL 1994, ch. 8-9).
B1: every edge n = 2 except the shared edge of the hinge, whose label j runs over {0, 2, 4};
g(j) = Tet[2 2 j; 2 2 2] / theta(2,2,j)^2; eta1 = (sum Delta_j g^2)(sum Delta_j) / (sum Delta_j g)^2;
w_hinge^B1 = w_tet (eta1 - 1). Scored by D6's exact linearity. No AME; no fit; nothing wired. Usage: tv_hinge.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parents[1]), str(HERE.parents[1] / "substrate")]
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402

q = sp.symbols("q", positive=True)


def qi(n):
    return sp.cancel((q ** n - q ** (-n)) / (q - 1 / q))


def qf(n):
    return sp.prod([qi(k) for k in range(1, n + 1)]) if n > 0 else sp.Integer(1)


def delta(n):
    return (-1) ** n * qi(n + 1)


def theta(a, b, c):
    m, n, p = (a + b - c) // 2, (b + c - a) // 2, (a + c - b) // 2
    assert min(m, n, p) >= 0 and (a + b + c) % 2 == 0
    return (-1) ** (m + n + p) * qf(m + n + p + 1) * qf(m) * qf(n) * qf(p) / (qf(m + n) * qf(n + p) * qf(m + p))


def tet(A, B, E, C, D, F):
    a = [(A + D + E) // 2, (B + C + E) // 2, (A + B + F) // 2, (C + D + F) // 2]
    b = [(B + D + E + F) // 2, (A + C + E + F) // 2, (A + B + C + D) // 2]
    inner = sp.prod([qf(bj - ai) for ai in a for bj in b])
    ext = qf(A) * qf(B) * qf(C) * qf(D) * qf(E) * qf(F)
    s_sum = sum((-1) ** s * qf(s + 1) / (sp.prod([qf(s - ai) for ai in a]) * sp.prod([qf(bj - s) for bj in b]))
                for s in range(max(a), min(b) + 1))
    return inner / ext * s_sum


def main():
    set_compute_dps(85)
    q0 = q_at(85)
    ev = lambda expr: _ev(expr, q0)  # noqa: E731
    checks = {"tet_all0": sp.simplify(tet(0, 0, 0, 0, 0, 0) - 1),
              "eta_TV_identity": sp.simplify(qi(2) ** 2 / (qi(3) ** 2 * qi(4)) + 1 / (delta(2) * theta(2, 2, 2)))}
    js = (0, 2, 4)
    g = {j: sp.cancel(tet(2, 2, j, 2, 2, 2) / theta(2, 2, j) ** 2) for j in js}
    zt = sum(delta(j) * g[j] for j in js)
    zh = sum(delta(j) * g[j] ** 2 for j in js)
    ze = sum(delta(j) for j in js)
    eta1 = sp.cancel(zh * ze / zt ** 2)
    D = json.loads((HERE / "derive.json").read_text(), parse_float=str)["weights_MeV"]
    d6 = json.loads((HERE / "d6.json").read_text())["classes"]["hinge"]
    w_tet, w_h = mp.mpf(D["w_tet"]), mp.mpf(D["w_hinge"])
    e1 = ev(eta1)
    w_b1 = w_tet * (e1 - 1)
    lam = w_b1 / w_h - 1
    dv, ds = lam * mp.mpf(d6["v"]), lam * mp.mpf(d6["s"])
    dem = (mp.mpf("0.0208") * mp.mpf("15.3787651787"), mp.mpf("0.0479") * mp.mpf("18.3601072482"))
    out = {"q0": q0, "checks": {k: str(v) for k, v in checks.items()},
           "Delta_j_at_q0": {j: ev(delta(j)) for j in js}, "g_j_at_q0": {j: ev(g[j]) for j in js},
           "eta1_rational": str(sp.factor(eta1)), "eta1_at_q0": e1, "eta_TV_at_q0": w_h / w_tet,
           "w_hinge_B1": w_b1, "w_hinge_prod": w_h, "ratio_B1_over_prod": w_b1 / w_h,
           "d_avol": dv, "d_asurf": ds, "demand": dem,
           "pass": bool(dem[0] / 2 <= dv <= 2 * dem[0] and dem[1] / 2 <= ds <= 2 * dem[1])}
    for k, v in out.items():
        print(k, v if not isinstance(v, mp.mpf) else mp.nstr(v, 12))
    (HERE / "tv_hinge.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 20)) + "\n")


def _ev(expr, q0):
    num, den = sp.fraction(sp.cancel(sp.together(expr)))
    pn, pd = sp.Poly(sp.expand(num * q ** 40), q), sp.Poly(sp.expand(den * q ** 40), q)
    val = lambda P: mp.fsum(mp.mpf(int(c.p)) / int(c.q) * q0 ** m[0] for m, c in zip(P.monoms(), P.coeffs()))  # noqa: E731
    return val(pn) / val(pd)


if __name__ == "__main__":
    main()
