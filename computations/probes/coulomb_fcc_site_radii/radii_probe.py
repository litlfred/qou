#!/usr/bin/env python3
"""Charge radius, effective c and mirror splits from the FCC site sum (gap 3). See PREREGISTRATION.md.

Usage: radii_probe.py PATH_TO_ANGELI_MARINOVA_2013_CSV
The radius table is comparison only: it never enters a model number. Its SHA-256 and source are recorded.
CSV columns: z,symbol,n,a,radius_val,radius_unc,... (the IAEA radii table layout, '#' comment lines).
"""
from __future__ import annotations

import csv
import hashlib
import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
sys.path.insert(0, str(_HERE.parent / "coulomb_site_sum_all_mirror"))
import sitesum as S  # noqa: E402

mp = S.mp
from qou_substrate.witness import q0_stamped, atomic_write_json  # noqa: E402
import site_sum_all_mirror_probe as M  # noqa: E402  (measured(), median, spearman, AME loader)


def load_am(path: Path):
    rows = []
    with path.open() as fh:
        for line in fh:
            if line.startswith("#") or not line.strip():
                continue
            f = next(csv.reader([line]))
            z, n, a = int(f[0]), int(f[2]), int(f[3])
            if z >= 2 and f[4]:
                rows.append({"Z": z, "N": n, "A": a, "R": mp.mpf(f[4]), "dR": mp.mpf(f[5] or "0")})
    return rows


def lsq_slope(xs, ys):
    n = len(xs)
    mx, my = mp.fsum(xs) / n, mp.fsum(ys) / n
    return mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.fsum((x - mx) ** 2 for x in xs)


def main() -> int:
    src = Path(sys.argv[1])
    sha = hashlib.sha256(src.read_bytes()).hexdigest()
    X = S.SiteSum(S.A_MAX)
    C = X.C
    sp, ds = S.spreads(C), S.spacings(C)
    data = [r for r in load_am(src) if r["A"] <= S.A_MAX]
    arms = [(s, "D2") for s in ("Y_half", "Y4", "Y0")] + [(s, d) for d in ("D1", "D3") for s in ("Y_half", "Y4")]
    key = lambda s, d: f"{s}.{d}"  # noqa: E731
    for r in data:
        r["model"] = {key(s, d): X.R_ch(r["A"], ds[d], sp[s]) for s, d in arms}
        r["err"] = {k: v / r["R"] - 1 for k, v in r["model"].items()}

    bands = {"A<=4": (1, 4), "A5-39": (5, 39), "A40-99": (40, 99), "A100-199": (100, 199), "A>=200": (200, 999),
             "A>=40": (40, 999)}
    stats = {}
    for k in (key(s, d) for s, d in arms):
        stats[k] = {}
        for b, (lo, hi) in bands.items():
            e = [r["err"][k] for r in data if lo <= r["A"] <= hi]
            stats[k][b] = {"n": len(e), "median_signed": M.median(e), "median_abs": M.median([abs(x) for x in e])}
        h = [r for r in data if r["A"] >= 40]
        stats[k]["spearman_A>=40"] = M.spearman([r["A"] for r in h], [r["err"][k] for r in h])

    # R5: isotope-chain slopes dR/dA (least squares over each chain; a slope summary of data, not a model fit)
    chains = {}
    for r in data:
        chains.setdefault(r["Z"], []).append(r)
    slope_rows = []
    for z, rs in sorted(chains.items()):
        if len(rs) < 5:
            continue
        As = [mp.mpf(r["A"]) for r in rs]
        meas = lsq_slope(As, [r["R"] for r in rs])
        mod = lsq_slope(As, [r["model"]["Y_half.D2"] for r in rs])
        slope_rows.append({"Z": z, "n": len(rs), "meas": meas, "model": mod})
    med_meas = M.median([s["meas"] for s in slope_rows])
    med_mod = M.median([s["model"] for s in slope_rows])

    # effective c tables
    c_tab = []
    for A in (4, 12, 16, 40, 56, 90, 120, 160, 208, 238, 300):
        c_tab.append({"A": A, **{f"c_E.{s}": X.c_E(A, ds["D2"], sp[s]) for s in ("Y_half", "Y4", "Y0")},
                      **{f"c_R.{s}": X.c_R(A, ds["D2"], sp[s]) for s in ("Y_half", "Y4", "Y0")}})
    c_meas = {}
    for A in (208, 238):
        m = [r for r in data if r["A"] == A]
        if m:
            c_meas[A] = m[0]["R"] / (mp.sqrt(mp.mpf(3) / 5) * C["lam"] * mp.cbrt(A))

    # mirror splits on the #12608 set, Y_half and Y4 at D2 (Y_half reproduces #12608's S_half)
    mir = []
    for zl in range(2, 60):
        A = 2 * zl + 1
        if not (M.measured(zl, A) and M.measured(zl + 1, A)):
            continue
        split = mp.mpf(M._ame_binding_mev(zl, A)) - mp.mpf(M._ame_binding_mev(zl + 1, A))
        pred = {s: X.E_C(zl + 1, A, ds["D2"], sp[s]) - X.E_C(zl, A, ds["D2"], sp[s]) for s in ("Y_half", "Y4", "Y0")}
        mir.append({"A": A, "Z": zl, "split": split, "err": {s: v / split - 1 for s, v in pred.items()}})
    m7 = [m for m in mir if m["A"] >= 7]
    mir_stats = {s: {"median_abs_A>=7": M.median([abs(m["err"][s]) for m in m7]),
                     "median_signed_A>=7": M.median([m["err"][s] for m in m7])} for s in ("Y_half", "Y4", "Y0")}

    st = stats
    c208 = next(c for c in c_tab if c["A"] == 208)["c_E.Y_half"]
    checks = {
        "R1_Yhalf_signed_A40_in_+1_+6pct": mp.mpf("0.01") <= st["Y_half.D2"]["A>=40"]["median_signed"] <= mp.mpf("0.06"),
        "R2_Y4_abs_A40_below_3pct": st["Y4.D2"]["A>=40"]["median_abs"] < mp.mpf("0.03"),
        "R3_Y4_spearman_A40_below_0.4": abs(st["Y4.D2"]["spearman_A>=40"]) < mp.mpf("0.4"),
        "R4_light_worse_all_D2_arms": all(st[key(s, "D2")]["A5-39"]["median_abs"] > st[key(s, "D2")]["A>=40"]["median_abs"]
                                         for s in ("Y_half", "Y4", "Y0")),
        "R5_model_isotope_slope_gt_1.5x": med_mod > mp.mpf("1.5") * med_meas,
        "R6_cE_A208_Yhalf_in_0.84_0.90": mp.mpf("0.84") <= c208 <= mp.mpf("0.90"),
        "R8_Y4_mirror_between_and_positive": (mp.mpf("0.01783") < mir_stats["Y4"]["median_abs_A>=7"] < mp.mpf("0.04219"))
                                              and mir_stats["Y4"]["median_signed_A>=7"] > 0,
    }

    n = lambda x, k=4: mp.nstr(x, k)  # noqa: E731
    print(f"source sha256 {sha}; nuclides Z>=2, A<={S.A_MAX}: {len(data)}")
    print(f"lam_pi {n(C['lam'], 8)} fm; r_p: Y_half {n(mp.sqrt(6) * sp['Y_half'], 5)} fm, Y4 {n(mp.sqrt(6) * sp['Y4'], 5)} fm")
    print("\nR_ch relative error, median signed / median |.| (%)")
    print(f"{'arm':<12}" + "".join(f"{b:>18}" for b in bands) + "   rho(A>=40)")
    for k in stats:
        print(f"{k:<12}" + "".join(f"{n(100 * stats[k][b]['median_signed'], 3):>9}/{n(100 * stats[k][b]['median_abs'], 3):<8}" for b in bands)
              + f"   {n(stats[k]['spearman_A>=40'], 3)}")
    print("\nselected nuclides (Y_half.D2 / Y4.D2 / Y0.D2 model fm, measured fm)")
    for z, a in ((2, 4), (6, 12), (8, 16), (20, 40), (20, 48), (26, 56), (50, 120), (82, 208), (92, 238)):
        for r in data:
            if r["Z"] == z and r["A"] == a:
                mm = r["model"]
                print(f"  Z={z:<3} A={a:<4} {n(mm['Y_half.D2'], 5):>7} {n(mm['Y4.D2'], 5):>7} {n(mm['Y0.D2'], 5):>7}   meas {n(r['R'], 5)}")
    print(f"\nisotope chains (>=5 isotopes): {len(slope_rows)}; median dR/dA measured {n(med_meas, 4)} fm, model {n(med_mod, 4)} fm, ratio {n(med_mod / med_meas, 3)}")
    print("\neffective c at D2:  c_E (energy) and c_R (radius), per spread")
    for c in c_tab:
        print(f"  A={c['A']:<4} c_E: " + " ".join(f"{s}={n(c['c_E.' + s], 4)}" for s in ("Y_half", "Y4", "Y0"))
              + "   c_R: " + " ".join(f"{s}={n(c['c_R.' + s], 4)}" for s in ("Y_half", "Y4", "Y0")))
    print("  measured-radius c (comparison):", {A: n(v, 4) for A, v in c_meas.items()})
    print(f"\nmirror pairs: {len(mir)}; A>=7 median |err| / signed (%):",
          {s: f"{n(100 * v['median_abs_A>=7'], 4)} / {n(100 * v['median_signed_A>=7'], 4)}" for s, v in mir_stats.items()})
    print(json.dumps({k: bool(v) for k, v in checks.items()}, indent=1))

    out = {
        "id": "coulomb-fcc-site-radii", "prereg": "PREREGISTRATION.md",
        "comparison_data": {"name": "Angeli & Marinova, ADNDT 99 (2013) 69, ground-state rms charge radii",
                            "copy": "nucleardatapy 1.0.2 wheel, data/nuclei/radch/2013-Angeli.csv (from https://www-nds.iaea.org/radii/)",
                            "sha256": sha, "n_used": len(data)},
        "constants": {"lambda_pi_fm": n(C["lam"], 20), "r_p_fm": {s: n(mp.sqrt(6) * a, 15) for s, a in sp.items()},
                      "d_fm": {k: n(v, 15) for k, v in ds.items()}},
        "radius_stats": {k: {b: ({kk: (n(vv, 12) if not isinstance(vv, int) else vv) for kk, vv in v.items()} if isinstance(v, dict) else n(v, 12))
                             for b, v in s_.items()} for k, s_ in stats.items()},
        "isotope_slopes": {"n_chains": len(slope_rows), "median_measured_fm": n(med_meas, 12), "median_model_fm": n(med_mod, 12),
                           "chains": [{"Z": s["Z"], "n": s["n"], "measured": n(s["meas"], 8), "model": n(s["model"], 8)} for s in slope_rows]},
        "effective_c": [{k: (v if k == "A" else n(v, 12)) for k, v in c.items()} for c in c_tab],
        "measured_radius_c_comparison": {str(A): n(v, 12) for A, v in c_meas.items()},
        "mirror": {"n_pairs": len(mir), "stats": {s: {k: n(v, 12) for k, v in d.items()} for s, d in mir_stats.items()},
                   "rows": [{"A": m["A"], "Z_light": m["Z"], "split_mev": n(m["split"], 12),
                             "err": {s: n(v, 10) for s, v in m["err"].items()}} for m in mir]},
        "nuclides": [{"Z": r["Z"], "A": r["A"], "R_meas_fm": n(r["R"], 6), "R_model_fm": {k: n(v, 10) for k, v in r["model"].items()}}
                     for r in data],
        "checks": {k: bool(v) for k, v in checks.items()},
    }
    atomic_write_json(_HERE / "site-radii.witness.json", q0_stamped(out, "proton"), indent=1, ensure_ascii=False)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
