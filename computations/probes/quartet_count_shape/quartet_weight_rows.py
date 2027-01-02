"""Rows P, H4, L4 of PREREGISTRATION-quartet-weight.md (mpmath 50 digits)."""
import json, os
from statistics import median
import mpmath as mp
def main():
    with mp.workdps(50):
        H = os.path.dirname(os.path.abspath(__file__))
        from qou_substrate.constants import q_at
        q0 = q_at(30); qs = q0 ** 2
        cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        cH = lambda A: mp.sqrt(cf ** 2 + (qs ** 2 - cf ** 2) * (mp.mpf(3) / A) ** (mp.mpf(2) / 3))
        cL = lambda A: cf + (qs - cf) * mp.mpf(A) ** (-mp.mpf(1) / 3)
        b = mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
        wl = mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
        w4 = (4 + 2 * wl) * b / 2
        import sys
        sys.path.insert(0, os.path.join(H, "..", "binding_error_budget"))
        from other_side import sides  # a nucleus takes the better-bound of its two placements (owner card 2027-01-01 20:19Z)
        c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
        bands = {"all": (2, 400), "light A<=20": (2, 20), "21-40": (21, 40), "41-60": (41, 60), "61-100": (61, 100), "101-150": (101, 150), "151-300": (151, 400)}
        E = {k: {a: [] for a in ("P", "H4", "L4")} for k in bands}
        for r in c["rows"]:
            Z, N = r["Z"], r["N"]; A = Z + N; nq = min(Z // 2, N // 2)
            r = max(sides(r), key=lambda s: mp.mpf(1) / 2 * mp.mpf(s["edge_unc"]) + mp.mpf(s["face"]) + mp.mpf(s["tet"]) + mp.mpf(s["hinge"]))
            e, f, t, h, C, sh, Ba = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
            BP = e / 2 + f + t + h - C + sh
            rows = {"P": BP, "H4": BP - C * (qs / cH(A) - 1) + nq * w4, "L4": BP - C * (qs / cL(A) - 1) + nq * w4}
            for k, (lo, hi) in bands.items():
                if lo <= A <= hi:
                    for a, Bv in rows.items(): E[k][a].append(float(100 * (Bv - Ba) / Ba))
        out = {"w4_MeV": mp.nstr(w4, 15), "rows": {}}
        for k in bands:
            out["rows"][k] = {a: {"n": len(v), "mean_abs_pct": sum(abs(x) for x in v) / len(v), "median_signed_pct": median(v)} for a, v in E[k].items()}
        p = out["rows"]
        out["pred1"] = {a: all(abs(p[k][a]["median_signed_pct"]) <= 2 for k in ("41-60", "61-100", "101-150", "151-300")) for a in ("H4", "L4")}
        out["pred2"] = {a: p["all"][a]["mean_abs_pct"] < p["all"]["P"]["mean_abs_pct"] for a in ("H4", "L4")}
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        from qou_substrate.witness import atomic_write_json  # fills engine/scriptFile/commitSha
        atomic_write_json(os.path.join(H, "quartet-weight-rows.witness.json"), _str_f64(out), indent=1)
        for k in bands: print(k, {a: (round(v["mean_abs_pct"], 3), round(v["median_signed_pct"], 3)) for a, v in p[k].items()})
        print("pred1", out["pred1"], "pred2", out["pred2"])


if __name__ == "__main__":
    main()
