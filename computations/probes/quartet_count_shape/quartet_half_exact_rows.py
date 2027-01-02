"""Rows QH-H, QH-L2 of PREREGISTRATION-quartet-half-exact.md: QL rows with the cell at exactly 1/2 (mpmath 50 digits)."""
import json, os
from statistics import median
import mpmath as mp
def main():
    with mp.workdps(50):
        H = os.path.dirname(os.path.abspath(__file__))
        from qou_substrate.constants import q_at
        q0 = q_at(30); qs = q0 ** 2
        two = (q0 ** 2 + 1) / q0
        ub = 2 / two ** 2; uQ = 2 / two; Delta = uQ - ub
        cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        cH = lambda A: mp.sqrt(cf ** 2 + (qs ** 2 - cf ** 2) * (mp.mpf(3) / A) ** (mp.mpf(2) / 3))
        cL = lambda A: cf + (qs - cf) * mp.mpf(A) ** (-mp.mpf(1) / 3)
        b = mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
        wl = mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
        cellL = Delta * (4 + 2 * wl) * b
        cell = mp.mpf(1) / 2 * (4 + 2 * wl) * b
        import sys
        sys.path.insert(0, os.path.join(H, "..", "binding_error_budget"))
        from other_side import sides  # a nucleus takes the better-bound of its two placements (owner card 2027-01-01 20:19Z)
        c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
        bands = {"all": (2, 400), "light A<=20": (2, 20), "21-40": (21, 40), "41-60": (41, 60), "61-100": (61, 100), "101-150": (101, 150), "151-300": (151, 400)}
        E = {k: {a: [] for a in ("QL-H", "QL-L2", "QH-H", "QH-L2")} for k in bands}
        for r in c["rows"]:
            Z, N = r["Z"], r["N"]; A = Z + N; nq = min(Z // 2, N // 2)
            r = max(sides(r), key=lambda s: ub * mp.mpf(s["edge_unc"]) + mp.mpf(s["face"]) + mp.mpf(s["tet"]) + mp.mpf(s["hinge"]))
            e, f, t, h, C, sh, Ba = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
            B0 = e * ub + f + t + h - C + sh
            BQ, BH = B0 + nq * cellL, B0 + nq * cell
            rows = {"QL-H": BQ - C * (qs / cH(A) - 1), "QL-L2": BQ - C * (qs / cL(A) - 1),
                    "QH-H": BH - C * (qs / cH(A) - 1), "QH-L2": BH - C * (qs / cL(A) - 1)}
            for k, (lo, hi) in bands.items():
                if lo <= A <= hi:
                    for a, Bv in rows.items(): E[k][a].append(100 * (Bv - Ba) / Ba)
        out = {"Delta": mp.nstr(Delta, 20), "Delta_rel_dev_from_half_pct": mp.nstr(100 * (mp.mpf(1) / 2 - Delta) / (mp.mpf(1) / 2), 6),
               "cell_MeV_Delta": mp.nstr(cellL, 15), "rows": {}}
        for k in bands:
            out["rows"][k] = {a: {"n": len(v), "mean_abs_pct": float(mp.fsum(abs(x) for x in v) / len(v)), "median_signed_pct": float(median(v))} for a, v in E[k].items()}
        p = out["rows"]
        out["cell_half_MeV"] = mp.nstr(cell, 15)
        d = {k: {x: abs(p[k]["QH-" + x]["mean_abs_pct"] - p[k]["QL-" + x]["mean_abs_pct"]) for x in ("H", "L2")} for k in bands}
        out["mean_abs_shift_pct_points"] = d
        out["pred1"] = all(v < 0.001 for k in d for v in d[k].values())
        out["pred2"] = all(p[k]["QH-" + x]["median_signed_pct"] >= p[k]["QL-" + x]["median_signed_pct"] for k in bands for x in ("H", "L2"))
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        json.dump(_str_f64(out), open(os.path.join(H, "quartet-half-exact.witness.json"), "w"), indent=1, default=str)
        for k in bands: print(k, {a: (round(v["mean_abs_pct"], 3), round(v["median_signed_pct"], 3)) for a, v in p[k].items()})
        print("shift", d); print("pred1", out["pred1"], "pred2", out["pred2"])


if __name__ == "__main__":
    main()
