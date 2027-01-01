#!/usr/bin/env python3
"""D14 (preregistered addendum 2026-12-05): depth rule versus missing deformation.

D14a: shell energy with V0 = E_F (S_bar = 0) against today's V0 = E_F + S_bar.
D14b: s* and mean shell energy split near-closed / mid-shell on the shell-free radial baseline.
D12a geometry (folded Yukawa, range lambda_bar_pi/2, production radius, corpus C, gamma 1.2 hw).
Level positions are float64 (diagnostic, as D11-D13); statistics are mpmath.
AME2020 is the comparison boundary only. Nothing is wired; s* is a labelled size diagnostic.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import shell_energy_scale_probe as S  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)
MAG = [m for m in P.MAGIC if m >= 28]


def dist(x, mags):
    return min(abs(x - m) for m in mags)


def s_star(rt, dB, idx):
    den = mp.fsum(dB[i] ** 2 for i in idx)
    return -mp.fsum(rt[i] * dB[i] for i in idx) / den if den else None


def split(rows, rt, dB):
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    near = [i for i in hv if dist(rows[i]["Z"], MAG) <= 2 or dist(rows[i]["N"], MAG) <= 2]
    mids = [m for m in P.MAGIC if m >= 8]
    mid = [i for i in hv if dist(rows[i]["Z"], mids) >= 6 and dist(rows[i]["N"], mids) >= 6]
    out = {}
    for name, idx in (("near_closed", near), ("mid_shell", mid)):
        out[name] = dict(n=len(idx), s_star_DIAGNOSTIC=s_star(rt, dB, idx),
                         mean_shell_energy_MeV=-P.mean([dB[i] for i in idx]),
                         frac_positive_shell_energy=mp.mpf(sum(1 for i in idx if dB[i] < 0)) / len(idx))
    return out


def main():
    rng = F.LAM / 2
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    sbar = {A: sum(v) / len(v) for A, v in acc.items()}
    rad = S.rows_at(S.RADIAL_SHA)
    key = {(r["Z"], r["N"]): i for i, r in enumerate(f1)}
    rad = [r for r in rad if (r["Z"], r["N"]) in key]
    rt_rad, rt_f1 = S.detrend(rad), S.detrend(f1)
    out = {}
    dBs = {}
    for name, sb in (("depth_EF_plus_Sbar", sbar), ("depth_EF_only", {A: 0.0 for A in sbar})):
        print(name, flush=True)
        K.SBAR.clear()
        K.SBAR.update(sb)
        dB, mag = S.shell_dB(f1, 1.2, rng)
        dBs[name] = dB
        d_rad = [dB[key[(r["Z"], r["N"])]] for r in rad]
        out["D14a_" + name] = dict(dE_magic_A208_hw=mag, radial=S.stats(rad, rt_rad, d_rad),
                                   F1=S.stats(f1, rt_f1, dB))
    d_rad = [dBs["depth_EF_plus_Sbar"][key[(r["Z"], r["N"])]] for r in rad]
    out["D14b_radial"] = split(rad, rt_rad, d_rad)
    out["D14b_F1"] = split(f1, rt_f1, dBs["depth_EF_plus_Sbar"])
    for k, v in out.items():
        print(k, P._fmt(v))
    a = out["D14a_depth_EF_plus_Sbar"]["radial"]
    b = out["D14a_depth_EF_only"]["radial"]
    dr = out["D14b_radial"]
    preds = {
        "P22": abs(a["s_star_heavy_DIAGNOSTIC"] - b["s_star_heavy_DIAGNOSTIC"]) < mp.mpf("0.15")
        and abs(a["dB_Pb208"] - b["dB_Pb208"]) / abs(a["dB_Pb208"]) < mp.mpf("0.2"),
        "P23": dr["near_closed"]["s_star_DIAGNOSTIC"] >= mp.mpf("0.75")
        and dr["mid_shell"]["s_star_DIAGNOSTIC"] < mp.mpf("0.5")
        and dr["mid_shell"]["frac_positive_shell_energy"] > mp.mpf("0.5"),
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-depth-and-deformation", engine="mpmath")
    w.set_description("D14: depth rule (E_F vs E_F + S_bar) and near-closed / mid-shell split of the "
                      "D12a shell energy on the radial and F1 baselines; nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D14")
    w.save()


if __name__ == "__main__":
    main()
