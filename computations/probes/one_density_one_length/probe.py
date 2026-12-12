#!/usr/bin/env python3
"""One density, one length: score B with all three radius-reading terms on one density (PREREGISTRATION.md).

Scope (a); nothing wired. Reads PR #13141's per-nuclide raw counts and slot-1 ratios with `git show` at a fixed
commit (not copied), the production rows from the mass table, and the one-density helpers from
`one_density_three_radii`. AME2020 is the comparison side only.

Reproduce (from the repo root):
    OPENBLAS_NUM_THREADS=1 PYTHONPATH=computations:tools/qou-substrate/python \
      nice -n 15 python3 -u computations/probes/one_density_one_length/probe.py
"""
from __future__ import annotations

import hashlib
import importlib.util
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / "one_density_three_radii"))
import one_density_probe as OD  # noqa: E402
from one_density_probe import mp, mpf  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.exact import to_fraction  # noqa: E402
from pauli_ladder_conditional import ladder_shift  # noqa: E402

set_compute_dps(OD.WORK_DPS)
PR_COMMIT = "fc2d364905"
PR_DIR = "computations/probes/strong_fixes_isoscalar"
RAW_SHA = "2b890347e4ea29cfa049507e536f386be79897e5dbf2e6564f8c3cc4de0389d2"


def _git_show(path: str) -> bytes:
    return subprocess.run(["git", "show", f"{PR_COMMIT}:{path}"], cwd=REPO, check=True, capture_output=True).stdout


def load_pr_inputs():
    raw_b = _git_show(f"{PR_DIR}/raw-counts.json")
    assert hashlib.sha256(raw_b).hexdigest() == RAW_SHA
    src = _git_show(f"{PR_DIR}/slot1_variants.py").decode()
    spec = importlib.util.spec_from_loader("slot1_variants_pr13141", loader=None)
    mod = importlib.util.module_from_spec(spec)
    mod.__file__ = str(REPO / PR_DIR / "slot1_variants.py")  # its COMP path resolves to computations/
    exec(compile(src, mod.__file__, "exec"), mod.__dict__)
    return json.loads(raw_b), mod


def stats(t, ame, keys):
    err = {x: (t[x] - ame[x]) / ame[x] for x in keys}
    v = sorted(abs(e) for e in err.values()); n = len(v)
    res = {"mean_abs_pct": 100 * mp.fsum(v) / n, "median_abs_pct": 100 * (v[(n - 1) // 2] + v[n // 2]) / 2}
    for nm, lo, hi in OD.BANDS:
        sel = [err[x] for x in keys if lo <= x[0] <= hi]
        res["signed_" + nm] = 100 * mp.fsum(sel) / len(sel)
    return res


def main() -> int:
    raw, S1 = load_pr_inputs()
    meta = raw.pop("_meta")
    keys = sorted(tuple(map(int, k.split(","))) for k in raw)
    F = {k: {n: (v if isinstance(v, (int, list)) else mpf(v)) for n, v in raw[f"{k[0]},{k[1]}"].items()} for k in keys}
    ame = {k: F[k]["AME"] for k in keys}
    q = mpf(meta["q"]); b = mpf(meta["b_pair"])
    sl = S1.variants(to_fraction(q), 400); set_compute_dps(OD.WORK_DPS)
    R = mpf(sl["R_F12_markov_appended"].mid().str(40, radius=False))
    y2 = mp.exp(-3 * (mp.sqrt(2) - 1)) / mp.sqrt(2)

    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mpf(mt["summary"]["m_p_pred_MeV"]); m_n = (m_p + mpf(mt["summary"]["m_n_pred_MeV"])) / 2
    rows = {(int(r["A"]), int(r["Z"])): (mpf(r["B_pred_MeV"]), mpf(r["E_C_corpus_MeV"] or 0), mpf(r["B_shell_MeV"] or 0))
            for r in mt["rows"] if r.get("B_pred_MeV") is not None and int(r["A"]) >= 2}
    Q0 = OD.Q0; CF = OD.C_FCC
    eps = lambda c: (9 * mp.pi / 8) ** (mpf(2) / 3) * OD.ce.HBAR_C_MEV_FM ** 2 / (2 * m_n * (c * OD.LAM) ** 2)  # noqa: E731
    shells = {"fcc": OD.ShellAtCell(m_p, Q0, CF), "1": OD.ShellAtCell(m_p, Q0, 1), "q0sq": OD.ShellAtCell(m_p, Q0, Q0 ** 2)}
    set_compute_dps(OD.WORK_DPS)

    def strong_cstar(x, k2=False):
        d = F[x]
        s = d["rest"] + d["cells"] + d["oct"] + b * d["tf_pn"] + b * R * d["tf_like"]
        if k2:
            s += y2 * mpf(1) / 2 * (b * d["k2_pn"] + b * R * d["k2_like"])
        return s

    def strong_prod(x):
        bp, ec, bs = rows[x]
        return bp - bs + ec

    coul = {"site": lambda x: F[x]["ecv"], "q0sq": lambda x: rows[x][1], "c1": lambda x: rows[x][1] * Q0 ** 2}
    lad = {"none": lambda x: 0, "fccY": lambda x: F[x]["lad"],
           "fcc": lambda x: ladder_shift(x[0] - x[1], x[1], eps(CF)),
           "c1": lambda x: ladder_shift(x[0] - x[1], x[1], eps(mpf(1))),
           "q0sq": lambda x: ladder_shift(x[0] - x[1], x[1], eps(Q0 ** 2))}
    arms = {
        "A2_prod_strong_one_density": (strong_prod, "site", "fcc", "none"),
        "A3_Cstar_one_density": (strong_cstar, "site", "fcc", "fccY"),
        "A4_Cstar_three_densities": (strong_cstar, "q0sq", "1", "fcc"),
        "D1_Cstar_only_coulomb_q0sq": (strong_cstar, "q0sq", "fcc", "fccY"),
        "D2_Cstar_only_shell_c1": (strong_cstar, "site", "1", "fccY"),
        "D3_Cstar_only_ladder_noY": (strong_cstar, "site", "fcc", "fcc"),
        "D4_Cstar_one_c1_ball": (strong_cstar, "c1", "1", "c1"),
        "D5_Cstar_one_q0sq_ball": (strong_cstar, "q0sq", "q0sq", "q0sq"),
        "D6_CstarK2_one_density": (lambda x: strong_cstar(x, True), "site", "fcc", "fccY"),
    }
    out = {"id": "one-density-one-length", "prereg": "PREREGISTRATION.md", "pr13141_commit": PR_COMMIT,
           "n": len(keys), "R_F12": mp.nstr(R, 15), "c_fcc": mp.nstr(CF, 15), "q0_sq": mp.nstr(Q0 ** 2, 15), "arms": {}}
    T = {"A1_production": {x: rows[x][0] for x in keys}}
    for name, (st, co, sh, la) in arms.items():
        t = {}
        for x in keys:
            pre = st(x) - coul[co](x)
            t[x] = pre + mpf(shells[sh].delta_b(x[1], x[0] - x[1], pre)) - lad[la](x)
            set_compute_dps(OD.WORK_DPS)
        T[name] = t
    for name, t in T.items():
        out["arms"][name] = {k: mp.nstr(v, 6) for k, v in stats(t, ame, keys).items()}
        print(name, json.dumps(out["arms"][name]), flush=True)

    # sanity: ladder convention (lad = ladder_shift(eps_fcc) * g_Y) on three nuclides
    out["sanity_lad_over_shift_minus_gY"] = {f"{a},{z}": mp.nstr(F[(a, z)]["lad"] / lad["fcc"]((a, z)) - OD.g_yukawa(a), 5)
                                             for a, z in ((56, 26), (120, 50), (208, 82)) if (a, z) in F}
    set_compute_dps(OD.WORK_DPS)
    ce = {}
    for A in (16, 40, 56, 120, 208):
        x = min((k for k in keys if k[0] == A), key=lambda k: abs(2 * k[1] - k[0]))
        ce[f"{x[0]},{x[1]}"] = {"E_C_q0sq": mp.nstr(rows[x][1], 8), "E_C_site": mp.nstr(F[x]["ecv"], 8),
                                "c_eff": mp.nstr(Q0 ** 2 * rows[x][1] / F[x]["ecv"], 6)}
    out["coulomb_c_eff_of_site_sum"] = ce

    g = lambda n, k: mpf(out["arms"][n][k])  # noqa: E731
    out["predictions"] = {
        "P1_sanity": bool(abs(g("A2_prod_strong_one_density", "mean_abs_pct") - mpf("16.16")) <= mpf("0.05")
                          and abs(g("A3_Cstar_one_density", "mean_abs_pct") - mpf("3.94")) <= mpf("0.02")),
        "P2_A4_ge_A3_plus_3": bool(g("A4_Cstar_three_densities", "mean_abs_pct") - g("A3_Cstar_one_density", "mean_abs_pct") >= 3),
        "P3_A4_heavy_above_5": bool(g("A4_Cstar_three_densities", "signed_A_151_plus") > 5),
        "P4_D1_carries_70pct": bool((g("D1_Cstar_only_coulomb_q0sq", "mean_abs_pct") - g("A3_Cstar_one_density", "mean_abs_pct"))
                                    >= mpf("0.7") * (g("A4_Cstar_three_densities", "mean_abs_pct") - g("A3_Cstar_one_density", "mean_abs_pct"))),
        "P5_D4_D5_worse_than_A3": bool(min(g("D4_Cstar_one_c1_ball", "mean_abs_pct"), g("D5_Cstar_one_q0sq_ball", "mean_abs_pct"))
                                       > g("A3_Cstar_one_density", "mean_abs_pct")),
        "P6_A3_below_A1": bool(g("A3_Cstar_one_density", "mean_abs_pct") < g("A1_production", "mean_abs_pct")),
    }
    out["accuracy_falls_under_one_density"] = bool(
        g("A3_Cstar_one_density", "mean_abs_pct") > g("A4_Cstar_three_densities", "mean_abs_pct")
        or g("A3_Cstar_one_density", "mean_abs_pct") > g("A1_production", "mean_abs_pct"))
    print(json.dumps({k: v for k, v in out.items() if k != "arms"}, indent=1))
    from qou_substrate.witness import atomic_write_json, q0_stamped
    atomic_write_json(HERE / "one-density-one-length.witness.json", q0_stamped(out, "proton"), indent=1, ensure_ascii=False)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
