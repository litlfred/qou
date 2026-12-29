#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean nuclear binding readout at proton-pinned q_0.
"""Exact maximum of the strong readout by 0-1 integer programming (Addendum 4).

For the 28 sampled nuclides with A > 16 in ground-state-readout.witness.json, solve
max_P S_P over charge-min(Z, N) arrangements with HiGHS, re-score its arrangement exactly in mpmath,
and compare with the swap-search value.

Precision: HiGHS is floating point. It is used only to (a) propose an arrangement, which is then
scored exactly, and (b) supply a dual bound, reported as a floating-point certificate with HiGHS's
default tolerances. No float value enters a reported S.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path

import highspy

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import (  # noqa: E402
    mp, fmt, set_compute_dps, mtc, TetrahedralSimplicialEvaluator, coulomb_energy_mev, ShellTerm, BANDS, band_of)
from ground_state_check import Cells  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

# Deterministic node limit (PREREGISTRATION.md, preregistration 2026-12-26): one thread, fixed seed,
# no time limit, so a rerun gives the same rows on any machine.
MIP_MAX_NODES = 1757
THREADS = 1
RANDOM_SEED = 0


def solve(C: Cells, z: int):
    """Return (is_p from the IP, HiGHS status string, dual bound as decimal string)."""
    h = highspy.Highs()
    h.setOptionValue("output_flag", False)
    h.setOptionValue("mip_max_nodes", MIP_MAX_NODES)
    h.setOptionValue("threads", THREADS)
    h.setOptionValue("random_seed", RANDOM_SEED)
    inf = highspy.kHighsInf
    a = C.a
    # Build columns with objective coefficients given as decimal strings converted by HiGHS
    # (the objective is only a search device; values are re-scored exactly below).
    lp = highspy.HighsLp()
    cols_cost, cols_int = [], []
    rows = []  # (lower, upper, [(col, coef)])

    def new_col(cost):
        cols_cost.append(cost)
        cols_int.append(1)
        return len(cols_cost) - 1

    const = mp.mpf(0)
    xs = [new_col(0.0) for _ in range(a)]
    rows.append((z, z, [(c, 1.0) for c in xs]))
    tet_var = {}
    for kind, vs, w in C.cells:
        if kind == "e":
            const += C.b_like
            u = new_col(float(C.b_un - C.b_like))
            i, j = vs
            rows.append((-inf, 0.0, [(u, 1.0), (xs[i], -1.0), (xs[j], -1.0)]))
            rows.append((-inf, 2.0, [(u, 1.0), (xs[i], 1.0), (xs[j], 1.0)]))
        elif kind == "f":
            y = new_col(float(w))
            rows.append((-inf, 0.0, [(y, 1.0)] + [(xs[v], -1.0) for v in vs]))
            rows.append((-inf, 3.0, [(y, 1.0)] + [(xs[v], 1.0) for v in vs]))
        elif kind == "t":
            y = new_col(float(w))
            tet_var[tuple(sorted(vs))] = y
            rows.append((-inf, 0.0, [(y, 2.0)] + [(xs[v], -1.0) for v in vs]))
            rows.append((-inf, 4.0, [(y, 2.0)] + [(xs[v], 1.0) for v in vs]))
    for kind, vs, w in C.cells:
        if kind == "h":
            hv = new_col(float(w))
            for t in vs:
                key = tuple(sorted(t))
                if key not in tet_var:  # hinge tetrahedron without its own cell: add an indicator
                    y = new_col(0.0)
                    tet_var[key] = y
                    rows.append((-inf, 0.0, [(y, 2.0)] + [(xs[v], -1.0) for v in t]))
                    rows.append((-inf, 4.0, [(y, 2.0)] + [(xs[v], 1.0) for v in t]))
                rows.append((-inf, 0.0, [(hv, 1.0), (tet_var[key], -1.0)]))
    n = len(cols_cost)
    lp.num_col_ = n
    lp.num_row_ = len(rows)
    lp.col_cost_ = cols_cost
    lp.col_lower_ = [0.0] * n
    lp.col_upper_ = [1.0] * n
    lp.row_lower_ = [r[0] for r in rows]
    lp.row_upper_ = [r[1] for r in rows]
    lp.sense_ = highspy.ObjSense.kMaximize
    lp.integrality_ = [highspy.HighsVarType.kInteger] * n
    starts, idx, val = [], [], []
    by_col = [[] for _ in range(n)]
    for ri, (_lo, _up, ent) in enumerate(rows):
        for c, v in ent:
            by_col[c].append((ri, v))
    for c in range(n):
        starts.append(len(idx))
        for ri, v in by_col[c]:
            idx.append(ri)
            val.append(v)
    lp.a_matrix_.format_ = highspy.MatrixFormat.kColwise
    lp.a_matrix_.start_ = starts + [len(idx)]
    lp.a_matrix_.index_ = idx
    lp.a_matrix_.value_ = val
    h.passModel(lp)
    h.run()
    status = h.modelStatusToString(h.getModelStatus())
    sol = h.getSolution().col_value
    info = h.getInfo()
    is_p = [sol[c] > 0.5 for c in xs]
    # dual bound (float) + the constant like-bond baseline, as a decimal string for the report
    dual = repr(info.mip_dual_bound)
    return is_p, status, dual, const


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)
    m_p = nucleon["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    gs = json.loads((HERE / "ground-state-readout.witness.json").read_text())
    rows_in = [r for r in gs["rows"] if not r["exact"]]
    print(f"{len(rows_in)} nuclides", flush=True)
    ckpt = Path(os.environ.get("IP_CHECKPOINT", str(HERE / "ground-state-exact-maximum.checkpoint.jsonl")))
    done = {}
    if ckpt.exists():
        for line in ckpt.read_text().splitlines():
            if line.strip():
                row = json.loads(line)
                done[(row["Z"], row["N"])] = row
    print(f"checkpoint {ckpt}: {len(done)} done", flush=True)
    out_rows = []
    for r in rows_in:
        z, n = r["Z"], r["N"]
        if (z, n) in done:
            out_rows.append(done[(z, n)])
            continue
        C = Cells(ev, z + n)
        zl = min(z, n)
        s_swap = mp.mpf(r["S_gs_MeV"])
        is_p, status, dual, const = solve(C, zl)
        assert sum(is_p) == zl
        s_ip = C.total(is_p)
        dual_total = const + mp.mpf(dual)
        optimal_swap = (s_ip <= s_swap + mp.mpf(10) ** -9) and (dual_total <= s_swap + mp.mpf(10) ** -6)
        out_rows.append({"Z": z, "N": n, "S_prod_MeV": r["S_MeV"], "S_swap_MeV": r["S_gs_MeV"],
                         "S_ip_exact_MeV": fmt(s_ip, 15), "ip_minus_swap_MeV": fmt(s_ip - s_swap, 10),
                         "highs_status": status, "highs_dual_bound_total_float": fmt(dual_total, 12),
                         "swap_search_optimal": optimal_swap})
        with ckpt.open("a") as fh:
            fh.write(json.dumps(out_rows[-1]) + "\n")
        print(f"Z={z} N={n} swap={mp.nstr(s_swap, 10)} ip={mp.nstr(s_ip, 10)} "
              f"diff={mp.nstr(s_ip - s_swap, 4)} bound={mp.nstr(dual_total, 10)} {status} "
              f"opt={optimal_swap} {time.time()-t0:.0f}s", flush=True)
    out = {
        "schema": "ground-state-exact-maximum/v1",
        "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 4; node limit per preregistration 2026-12-26)",
        "solver": f"HiGHS {highspy.Highs().version() if hasattr(highspy.Highs(), 'version') else ''}".strip(),
        "time_limit_s": None,
        "mip_max_nodes": MIP_MAX_NODES, "threads": THREADS, "random_seed": RANDOM_SEED,
        "certificate_note": "dual bound is floating point with HiGHS default tolerances; S values are exact",
        "n_swap_optimal": sum(1 for r in out_rows if r["swap_search_optimal"]),
        "rows": out_rows,
        "wall_seconds": int(time.time() - t0),
    }
    out = q0_stamped(out, "proton")
    out["q0AnchorReason"] = "evaluates at mtc.q_at, the proton default"
    atomic_write_json(HERE / "ground-state-exact-maximum.witness.json", out, indent=1)  # fills engine/scriptFile/commitSha (I14)
    print(f"done: {out['n_swap_optimal']}/{len(out_rows)} swap-search optimal, {time.time()-t0:.0f}s", flush=True)


if __name__ == "__main__":
    main()
