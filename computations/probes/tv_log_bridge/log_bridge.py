"""Logarithmic Turaev-Viro bridge to additive cell weights (PREREGISTRATION.md, rule L).

Exact in q (sympy) via tv_hinge.py's Kauffman-Lins functions; evaluated at q0 in mpmath. No float64.
"""
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
BCD = HERE.parent / "bulk_coefficients_derived"
sys.path.insert(0, str(BCD))
import tv_hinge as tv  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402


def main():
    set_compute_dps(85)
    q0 = q_at(85)
    ev = lambda e: tv._ev(e, q0)  # noqa: E731
    D = json.loads((BCD / "derive.json").read_text(), parse_float=str)["weights_MeV"]
    b = mp.mpf(D["b_pair"])
    target = {"face": mp.mpf(D["w_face"]) / b, "tet": mp.mpf(D["w_tet"]) / b,
              "hinge_over_tet": mp.mpf(D["w_hinge"]) / mp.mpf(D["w_tet"])}
    d2, th, te = ev(tv.delta(2)), ev(tv.theta(2, 2, 2)), ev(tv.tet(2, 2, 2, 2, 2, 2))
    s = b / mp.log(abs(d2))
    js = (0, 2, 4)
    g = {j: ev(tv.tet(2, 2, j, 2, 2, 2) / tv.theta(2, 2, j) ** 2) for j in js}
    dj = {j: ev(tv.delta(j)) for j in js}
    ze = mp.fsum(dj[j] for j in js)
    zt = mp.fsum(dj[j] * g[j] for j in js)
    zh = mp.fsum(dj[j] * g[j] ** 2 for j in js)
    zo = mp.fsum(dj[j] * g[j] ** 4 for j in js)
    L0 = {"bond": mp.mpf(1), "face": -mp.log(abs(th)) / mp.log(abs(d2)),
          "tet": mp.log(abs(te)) / mp.log(abs(d2)), "hinge": mp.mpf(0)}
    eta1 = zh * ze / zt ** 2
    L1_hinge = s * mp.log(abs(eta1))
    oct_cum = s * mp.log(abs(zo * ze ** 3 / zt ** 4))
    within = lambda x, t: abs(x / t - 1) <= mp.mpf("0.1")  # noqa: E731
    P = {"P1_face_negative_L0": bool(L0["face"] < 0),
         "P2_tet_not_within_10pct": not within(L0["tet"], target["tet"]),
         "P3_L1_hinge_gt_3x": bool(L1_hinge > 3 * mp.mpf(D["w_hinge"])),
         "P4_no_variant_all_three": not (within(L0["face"], target["face"]) and within(L0["tet"], target["tet"]))}
    out = {"q0": q0, "Delta2": d2, "theta222": th, "Tet_all2": te, "scale_s_MeV": s,
           "targets_over_b_pair": target, "L0_over_b_pair": L0,
           "L0_MeV": {k: v * b for k, v in L0.items()},
           "L1_hinge_MeV": L1_hinge, "w_hinge_prod_MeV": mp.mpf(D["w_hinge"]),
           "L1_oct_MeV_reported_not_scored": oct_cum, "w_oct_prod_MeV": mp.mpf(D.get("w_oct", "nan")),
           "eta1": eta1, "predictions": P}
    for k, v in out.items():
        print(k, v if not isinstance(v, mp.mpf) else mp.nstr(v, 12))
    (HERE / "log-bridge.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 20)) + "\n")


if __name__ == "__main__":
    main()
