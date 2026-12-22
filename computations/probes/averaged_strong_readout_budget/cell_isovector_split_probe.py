"""Which cells carry the isovector stiffness; x0 implied by the edge weights (PREREGISTRATION.md Addendum 12).

    python3 -u cell_isovector_split_probe.py
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import mp, fmt, set_compute_dps, mtc, TetrahedralSimplicialEvaluator  # noqa: E402
from ground_state_check import Cells  # noqa: E402
from ground_state_readout import ascend  # noqa: E402
from virial_half_probe import ols  # noqa: E402

KINDS = ("e", "f", "t", "h")


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    m_p = mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    set_compute_dps(base.COMPUTE_DPS)
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    vir = json.loads((HERE / "virial-half.witness.json").read_text())
    a_kin = mp.mpf(vir["a_kin_MeV"])
    a_vol = mp.mpf(vir["results"]["a_vol_MeV"])
    c_need = mp.mpf(vir["results"]["c_need_MeV"])
    s_ref = {(r["Z"], r["N"]): mp.mpf(r["S_G_MeV"]) for r in vir["rows"]}
    rows = [{"Z": z, "N": n} for z, n in s_ref]
    by_a = {}
    for r in rows:
        by_a.setdefault(r["Z"] + r["N"], []).append(r)
    maxdev = mp.mpf(0)
    for a, g in sorted(by_a.items()):
        C = Cells(ev, a)
        for r in g:
            is_p = C.production_isp(min(r["Z"], r["N"]))
            ascend(C, is_p)
            parts = {k: mp.mpf(0) for k in KINDS}
            for i, (kind, _vs, _w) in enumerate(C.cells):
                parts[kind] += C.val(i, is_p)
            r.update(parts)
            maxdev = max(maxdev, abs(mp.fsum(parts.values()) - s_ref[(r["Z"], r["N"])]))
        print(f"A={a} {time.time()-t0:.0f}s", flush=True)
    print("reproduction", mp.nstr(maxdev, 5), flush=True)
    if maxdev > mp.mpf("1e-8"):
        raise SystemExit("reproduction failed; stop (Addendum 12)")
    A = [mp.mpf(r["Z"] + r["N"]) for r in rows]
    A23 = [x ** (mp.mpf(2) / 3) for x in A]
    X = [mp.mpf((r["N"] - r["Z"]) ** 2) / (r["Z"] + r["N"]) for r in rows]
    part = {}
    for k in KINDS:
        av, asf, cx = ols([r[k] for r in rows], [A, A23, X])
        part[k] = {"a_MeV": fmt(av, 8), "surf_MeV": fmt(asf, 8), "c_MeV": fmt(-cx, 8)}
    c_sum = mp.fsum(mp.mpf(part[k]["c_MeV"]) for k in KINDS)
    r_ratio = mp.mpf(ev.w_like_ratio)
    x0e = (1 - 2 * r_ratio) / (1 + r_ratio)
    c_pot = (2 * x0e + 1) / 3 * (a_vol + mp.mpf(9) / 5 * a_kin)
    ce, ae = mp.mpf(part["e"]["c_MeV"]), mp.mpf(part["e"]["a_MeV"])
    edge_ratio, pred = ce / ae, (2 * x0e + 1) / 3
    res = {"cells": part, "c_sum_MeV": fmt(c_sum, 8), "w_like_ratio": fmt(r_ratio, 15),
           "x0_edges": fmt(x0e, 10), "c_pot_x0e_MeV": fmt(c_pot, 8), "c_need_MeV": fmt(c_need, 8),
           "part2": "CONSISTENT" if abs(c_pot - c_need) <= 2 else ("TOO SOFT" if c_pot < c_need else "TOO STIFF"),
           "edge_c_over_a": fmt(edge_ratio, 8), "zero_range_pred": fmt(pred, 8),
           "part3": "EDGES FOLLOW ZERO-RANGE" if abs(edge_ratio - pred) <= mp.mpf("0.05") else "EDGES DO NOT FOLLOW",
           "reproduction_max_abs_MeV": mp.nstr(maxdev, 5)}
    print(json.dumps(res, indent=1), flush=True)
    out = {"schema": "cell-isovector-split-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 12)",
           "q0Anchor": vir["q0Anchor"], "q0Value": vir["q0Value"], "results": res,
           "rows": [{"Z": r["Z"], "N": r["N"], **{k: fmt(r[k], 12) for k in KINDS}} for r in rows],
           "wall_seconds": int(time.time() - t0)}
    (HERE / "cell-isovector-split.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
