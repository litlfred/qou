#!/usr/bin/env python3
"""Where the production binding error comes from, structurally (diagnostic only).

Production: B_pred = b_strong(min(Z,N) protons) - E_C, b_strong = edge + face + tetra + hinge
(TetrahedralSimplicialEvaluator; mirror rule for Z > N, PR 11776).

Literature frame: the liquid-drop (Weizsaecker / Bethe-Bacher) basis
  volume A, surface A^(2/3), Coulomb Z(Z-1)/A^(1/3), asymmetry (N-Z)^2/A, pairing delta/sqrt(A).
Each of B_AME, B_pred, and every model piece is projected on that basis by least squares.
Comparing the coefficients says which structural term the model carries too much / too little of.
The projection is a DIAGNOSTIC; no coefficient is wired anywhere.  mpf throughout.
"""
import os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
sys.path.insert(0, os.path.join(ROOT, "computations", "probes", "beta_conversion_strong_split"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf, sqrt, cbrt, matrix, lu_solve, nstr  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json  # noqa: E402
import mass_table_comprehensive as mtc  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from beta_conversion_strong_split_probe import pieces, ols, median  # noqa: E402

set_compute_dps(40)
MAGIC = (2, 8, 20, 28, 50, 82, 126)


def basis(Z, N):
    A = Z + N
    d = 0 if A % 2 else (1 if Z % 2 == 0 else -1)
    return [mpf(A), cbrt(mpf(A)) ** 2, mpf(Z * (Z - 1)) / cbrt(mpf(A)), mpf((N - Z) ** 2) / A, d / sqrt(mpf(A))]


def main():
    w = json.load(open(os.path.join(ROOT, "computations", "mass-table-comprehensive.witness.json")))
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    bame = {}
    for e in ame["entries"]:
        if e.get("binding_energy_total_keV") is not None and not e.get("binding_energy_per_A_estimated", False):
            bame[(int(e["A"]), int(e["Z"]))] = mpf(str(e["binding_energy_total_keV"])) / 1000
    rows = []
    for r in w["data"]["rows"]:
        k = (r["A"], r["Z"])
        if r["A"] >= 16 and k in bame and bame[k] > 0 and r.get("B_pred_MeV") is not None:
            r = dict(r); r["B_AME_MeV"] = bame[k]; rows.append(r)
    q = mtc.q_at()
    m_p = mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    X, cols = [], {k: [] for k in ("AME", "pred", "E", "F", "T", "H", "C", "resid")}
    chk = []
    for r in rows:
        Z, N = r["Z"], r["N"]
        p = pieces(ev, min(Z, N), max(Z, N)) if Z > N else pieces(ev, Z, N)
        p["C"] = pieces(ev, Z, N)["C"]
        bp = mpf(r["B_pred_MeV"])
        chk.append(abs(p["E"] + p["F"] + p["T"] + p["H"] - p["C"] - bp))
        X.append(basis(Z, N))
        ba = mpf(r["B_AME_MeV"])
        for k in "EFTHC":
            cols[k].append(p[k])
        cols["AME"].append(ba); cols["pred"].append(bp); cols["resid"].append(ba - bp)
    names = ["a_v", "a_s", "a_c", "a_a", "a_p"]
    out = {"n": len(rows), "A_min": 16, "max_piece_sum_vs_B_pred_MeV": nstr(max(chk), 6), "fits": {}}
    for k, y in cols.items():
        b, rms = ols(X, y)
        out["fits"][k] = {names[i]: nstr(b[i], 6) for i in range(5)}
        out["fits"][k]["rms_MeV"] = nstr(rms, 5)
    # non-liquid-drop parts: does the model's wiggle track AME's shell wiggle?
    bA, _ = ols(X, cols["AME"]); bP, _ = ols(X, cols["pred"])
    uA = [cols["AME"][i] - mp.fsum(bA[j] * X[i][j] for j in range(5)) for i in range(len(rows))]
    uP = [cols["pred"][i] - mp.fsum(bP[j] * X[i][j] for j in range(5)) for i in range(len(rows))]
    cov = mp.fsum(a * b for a, b in zip(uA, uP)); corr = cov / sqrt(mp.fsum(a * a for a in uA) * mp.fsum(b * b for b in uP))
    out["corr_nonLD_pred_vs_AME"] = nstr(corr, 4)
    # per-term deficit at reference nuclei, % of B_AME (coefficient gap x shape)
    ref = {}
    for (Z, N) in ((8, 8), (20, 20), (26, 30), (50, 70), (82, 126)):
        bx = basis(Z, N); ba = [cols["AME"][i] for i, r in enumerate(rows) if (r["Z"], r["N"]) == (Z, N)][0]
        ref[f"Z{Z}N{N}"] = {names[j]: nstr((bA[j] - bP[j]) * bx[j] / ba * 100, 4) for j in range(5)}
    out["deficit_pct_of_B_AME_by_term"] = ref
    # residual by shell: mean residual near magic N or Z vs elsewhere
    def near(x):
        return min(abs(x - m) for m in MAGIC) <= 1
    mag = [cols["resid"][i] for i, r in enumerate(rows) if near(r["N"]) or near(r["Z"])]
    non = [cols["resid"][i] for i, r in enumerate(rows) if not (near(r["N"]) or near(r["Z"]))]
    out["resid_mean_near_magic_MeV"] = nstr(mp.fsum(mag) / len(mag), 5)
    out["resid_mean_off_magic_MeV"] = nstr(mp.fsum(non) / len(non), 5)
    out["resid_rel_median_pct"] = nstr(median([abs(cols["resid"][i]) / cols["AME"][i] * 100 for i in range(len(rows))]), 5)
    atomic_write_json(os.path.join(HERE, "binding-error-structure.witness.json"), q0_stamped(out, "proton"))
    for kk, vv in out.items():
        print(kk, vv)


if __name__ == "__main__":
    main()
