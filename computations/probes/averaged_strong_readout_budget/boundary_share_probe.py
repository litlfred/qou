"""Boundary-share probe (PREREGISTRATION.md Addendum 6).

Does the share of the strong part carried by surface cells track the shortfall B_AME - B above A = 16?
Surface site: edge-degree < 12 in the occupied FCC complex. Surface cell: touches a surface site.
B values are read from ground-state-readout.witness.json (Addendum 3); this script recomputes S in both
arrangements and checks it against that witness before using it.

    python3 -u boundary_share_probe.py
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

BULK_DEGREE = 12


def split(C: Cells, is_p):
    deg = [0] * C.a
    for kind, vs, _w in C.cells:
        if kind == "e":
            deg[vs[0]] += 1
            deg[vs[1]] += 1
    surf_site = [d < BULK_DEGREE for d in deg]
    s_surf, s_bulk = mp.mpf(0), mp.mpf(0)
    for idx, (kind, vs, _w) in enumerate(C.cells):
        verts = set(vs[0] + vs[1]) if kind == "h" else set(vs)
        v = C.val(idx, is_p)
        if any(surf_site[x] for x in verts):
            s_surf += v
        else:
            s_bulk += v
    return s_surf, s_bulk, sum(surf_site)


def cv(xs):
    m = mp.fsum(xs) / len(xs)
    var = mp.fsum((x - m) ** 2 for x in xs) / len(xs)
    return mp.sqrt(var) / abs(m)


def pearson(xs, ys):
    mx, my = mp.fsum(xs) / len(xs), mp.fsum(ys) / len(ys)
    sxy = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys))
    sxx = mp.fsum((x - mx) ** 2 for x in xs)
    syy = mp.fsum((y - my) ** 2 for y in ys)
    return sxy / mp.sqrt(sxx * syy)


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)
    m_p = nucleon["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    gs = json.loads((HERE / "ground-state-readout.witness.json").read_text())["rows"]
    rows = []
    for g in gs:
        z, n = g["Z"], g["N"]
        a = z + n
        C = Cells(ev, a)
        is_p = C.production_isp(min(z, n))
        sp, bp, nsurf = split(C, is_p)
        assert abs(sp + bp - mp.mpf(g["S_MeV"])) < mp.mpf("1e-9"), (z, n)
        row = {"Z": z, "N": n, "A": a, "n_surface_sites": nsurf, "B_AME": mp.mpf(g["B_AME_MeV"]),
               "P": {"S_surf": sp, "S_bulk": bp, "B": mp.mpf(g["B_prod_MeV"])}}
        if a > 16:
            ascend(C, is_p)
            sg, bg, _ = split(C, is_p)
            assert abs(sg + bg - mp.mpf(g["S_gs_MeV"])) < mp.mpf("1e-9"), (z, n)
            row["G"] = {"S_surf": sg, "S_bulk": bg, "B": mp.mpf(g["B_gs_MeV"])}
        rows.append(row)
        print(f"Z={z} N={n} surface sites {nsurf}/{a} sigma_P={mp.nstr(sp / (sp + bp), 4)} {time.time()-t0:.0f}s",
              flush=True)

    heavy = [r for r in rows if r["A"] > 16]
    results = {}
    for arm in ("P", "G"):
        db = [r["B_AME"] - r[arm]["B"] for r in heavy]
        ss = [r[arm]["S_surf"] for r in heavy]
        sb = [r[arm]["S_bulk"] for r in heavy]
        st = [x + y for x, y in zip(ss, sb)]
        sig = [x / y for x, y in zip(ss, st)]
        err = [(r[arm]["B"] - r["B_AME"]) / r["B_AME"] for r in heavy]
        a23 = [mp.mpf(r["A"]) ** (mp.mpf(2) / 3) for r in heavy]
        cvs = {"surf": cv([d / s for d, s in zip(db, ss)]), "bulk": cv([d / s for d, s in zip(db, sb)]) if all(x > 0 for x in sb) else mp.inf,
               "total": cv([d / s for d, s in zip(db, st)]), "A23_reference": cv([d / s for d, s in zip(db, a23)])}
        cond = {"i_all_dB_positive": all(d > 0 for d in db), "ii_cv_surf_below_0.25": cvs["surf"] < mp.mpf("0.25"),
                "iii_cv_surf_below_bulk_and_total": cvs["surf"] < cvs["bulk"] and cvs["surf"] < cvs["total"]}
        results[arm] = {"verdict": "SUPPORTED" if all(cond.values()) else "NOT SUPPORTED",
                        "conditions": cond, "n_dB_negative": sum(d <= 0 for d in db),
                        "cv": {k: (fmt(v, 6) if v != mp.inf else "undefined: S_bulk = 0 for some nuclide") for k, v in cvs.items()}, "n_S_bulk_zero": sum(x == 0 for x in sb),
                        "pearson_sigma_vs_signed_error": fmt(pearson(sig, err), 6),
                        "sigma_range": [fmt(min(sig), 6), fmt(max(sig), 6)]}
        print(arm, json.dumps(results[arm]), flush=True)
    light = [r for r in rows if r["A"] <= 16]
    lsig = [r["P"]["S_surf"] / (r["P"]["S_surf"] + r["P"]["S_bulk"]) for r in light if r["P"]["S_surf"] + r["P"]["S_bulk"] > 0]
    out = {"schema": "boundary-share-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 6)",
           "q0Anchor": "proton", "q0Value": fmt(q, 50), "results_A_gt_16": results,
           "light_band_sigma_range_P": [fmt(min(lsig), 6), fmt(max(lsig), 6)] if lsig else None,
           "rows": [{"Z": r["Z"], "N": r["N"], "n_surface_sites": r["n_surface_sites"], "B_AME_MeV": fmt(r["B_AME"], 12),
                     **{arm: {k: fmt(v, 12) for k, v in r[arm].items()} for arm in ("P", "G") if arm in r}}
                    for r in rows],
           "wall_seconds": int(time.time() - t0)}
    (HERE / "boundary-share.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
