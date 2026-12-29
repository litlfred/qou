#!/usr/bin/env python3
"""D13 (preregistered addendum 2026-12-05 09:40Z): why the D12a shell energy is about twice too large.

D13a: Strutinsky width plateau, gamma/hbar*omega in {1.0, 1.2, 1.5, 1.8}, D12a geometry.
D13b: the same D12a shell energy on two production baselines that differ only in FCC placement:
F1 layer fill (mass-table witness at 673c10b84, today's main) and radial placement (985bae2e9).
Level positions and smoothing are float64 (diagnostic, as D11/D12); statistics are mpmath.
AME2020 is the comparison boundary only. Nothing is wired; s* is a labelled size diagnostic.
"""
from __future__ import annotations

from collections import defaultdict
import json
from pathlib import Path
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)
RADIAL_SHA, F1_SHA = "985bae2e9", "673c10b84"
GAMMAS = ("1.0", "1.2", "1.5", "1.8")


def rows_at(sha):
    """P.load_rows with the production table read from git at `sha` (AME as in P)."""
    blob = subprocess.run(["git", "show", f"{sha}:computations/mass-table-comprehensive.witness.json"],
                          cwd=P.COMP.parent, capture_output=True, text=True, check=True).stdout
    w = json.loads(blob)
    pred = {(r["Z"], r["N"]): r for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None}
    ame = json.loads((P.COMP / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]
    out = []
    for e in ame:
        Z, A = int(e["Z"]), int(e["A"])
        N = A - Z
        if A < 16 or e.get("binding_energy_per_A_estimated") or (Z, N) not in pred:
            continue
        out.append(dict(Z=Z, N=N, A=A, Bp=mp.mpf(pred[(Z, N)]["B_pred_MeV"]),
                        Ba=mp.mpf(str(e["binding_energy_total_keV"])) / 1000))
    return out


def detrend(rows):
    res = [r["Bp"] - r["Ba"] for r in rows]
    X = [P.smooth_basis(r) for r in rows]
    c = P.lstsq(X, res)
    return [a - mp.fsum(ci * x for ci, x in zip(c, xr)) for a, xr in zip(res, X)]


def magic_underbinding(rows, v):
    mg = [x for x in P.MAGIC if x >= 20]
    on = [v[i] for i, r in enumerate(rows) if r["Z"] in mg or r["N"] in mg]
    off = [v[i] for i, r in enumerate(rows) if 2 <= P.magic_dist(r["Z"]) <= 4 and 2 <= P.magic_dist(r["N"]) <= 4]
    return P.mean(on) - P.mean(off)


def shell_dB(rows, gamma_rel, rng):
    C = float(-(P.Q0 - 1))
    cache = {}

    def dE(A, n):
        if A not in cache:
            cache[A] = (K.box_levels(A, F.LAM, C, False, rng), K.box_levels(A, F.LAM, 0, True))
        return K.kruppa_dE(cache[A][0], cache[A][1], n, gamma_rel * float(P.hbar_omega(A)))[0]

    dB = [mp.mpf(repr(-(dE(r["A"], r["Z"]) + dE(r["A"], r["N"])))) for r in rows]
    lv = cache.get(208) or (K.box_levels(208, F.LAM, C, False, rng), K.box_levels(208, F.LAM, 0, True))
    hw = float(P.hbar_omega(208))
    mag = {n: mp.mpf(repr(K.kruppa_dE(lv[0], lv[1], n, gamma_rel * hw)[0] / hw)) for n in (28, 40, 50, 82, 126)}
    return dB, mag


def stats(rows, rt, dB):
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    lt = [i for i, r in enumerate(rows) if r["A"] <= 40]
    new = [a + b for a, b in zip(rt, dB)]
    pb = [i for i, r in enumerate(rows) if r["Z"] == 82 and r["N"] == 126]
    s = mp.fsum(rt[i] * dB[i] for i in hv) / mp.fsum(dB[i] ** 2 for i in hv)
    return dict(rms_heavy_before=P.rms([rt[i] for i in hv]), rms_heavy_after=P.rms([new[i] for i in hv]),
                rms_light_before=P.rms([rt[i] for i in lt]), rms_light_after=P.rms([new[i] for i in lt]),
                dB_Pb208=dB[pb[0]], rt_Pb208=rt[pb[0]],
                magic_underbinding=magic_underbinding(rows, rt),
                magic_underbinding_after=magic_underbinding(rows, new),
                s_star_heavy_DIAGNOSTIC=-s)


def main():
    rng = F.LAM / 2
    f1 = rows_at(F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})  # depth rule as D12 (F1 B/A)
    rt_f1 = detrend(f1)
    out = {"D13a_width_plateau": {}}
    dB12 = None
    for g in GAMMAS:
        print("gamma", g, flush=True)
        dB, mag = shell_dB(f1, float(g), rng)
        if g == "1.2":
            dB12 = dB
        out["D13a_width_plateau"][g] = dict(dE_magic_A208_hw=mag, **stats(f1, rt_f1, dB))
    rad = rows_at(RADIAL_SHA)
    key = {(r["Z"], r["N"]): i for i, r in enumerate(f1)}
    common = [r for r in rad if (r["Z"], r["N"]) in key]
    dB_rad = [dB12[key[(r["Z"], r["N"])]] for r in common]
    out["D13b_F1_baseline"] = stats(f1, rt_f1, dB12)
    out["D13b_radial_baseline"] = stats(common, detrend(common), dB_rad)
    out["n_rows"] = dict(F1=len(f1), radial=len(common))
    for k, v in out.items():
        print(k, P._fmt(v))
    pl = out["D13a_width_plateau"]
    pbs = [pl[g]["dB_Pb208"] for g in ("1.2", "1.5", "1.8")]
    rf, rr = out["D13b_F1_baseline"], out["D13b_radial_baseline"]
    preds = {
        "P20": (max(pbs) - min(pbs)) / abs(pl["1.2"]["dB_Pb208"]) < mp.mpf("0.25")
        and all(pl[g]["rms_heavy_after"] >= pl[g]["rms_heavy_before"] for g in GAMMAS),
        "P21": rr["rms_heavy_after"] < rr["rms_heavy_before"]
        and rf["rms_heavy_after"] >= rf["rms_heavy_before"]
        and abs(rf["magic_underbinding"]) < abs(rr["magic_underbinding"]),
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-shell-energy-scale", engine="mpmath")
    w.set_description("D13: Strutinsky width plateau and F1-vs-radial baseline for the D12a "
                      "(range lambda_bar_pi/2) shell energy; nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D13")
    w.save()


if __name__ == "__main__":
    main()
