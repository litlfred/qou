"""Arms S, S' of PREREGISTRATION-drip-symmetry.md (mpmath 30 digits). Base: QL-L2."""
import json, os
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)


def _median(xs):
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    return s[mid] if n % 2 else (s[mid - 1] + s[mid]) / 2
def main():
    with mp.workdps(30):
        H = os.path.dirname(os.path.abspath(__file__))
        from qou_substrate.constants import q_at
        q0 = q_at(30); qs = q0 ** 2; two = (q0 ** 2 + 1) / q0; ub = 2 / two ** 2; D = 2 / two - ub
        cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        cL = lambda A: cf + (qs - cf) * mp.mpf(A) ** (-mp.mpf(1) / 3)
        b = mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
        wl = mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
        ak = {"S": mp.mpf("11.6732"), "S'": mp.mpf(json.load(open(os.path.join(H, "..", "..", "nuclear", "canted-isovector-rmf-2548-binding-collapse.witness.json")))["data"]["derived_constants_85dps"]["a_kin_fcc_MeV"])}
        c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
        groups = {"all": lambda A, d: True, "light |N-Z|>=5": lambda A, d: A <= 20 and d >= 5, "light |N-Z|<=2": lambda A, d: A <= 20 and d <= 2,
                  "21-40": lambda A, d: 21 <= A <= 40, "41-100": lambda A, d: 41 <= A <= 100, "101-150": lambda A, d: 101 <= A <= 150, "151-300": lambda A, d: A >= 151}
        E = {g: {a: [] for a in ("QL-L2", "S", "S'")} for g in groups}
        for r in c["rows"]:
            Z, N = r["Z"], r["N"]; A = Z + N; d = abs(N - Z); nq = min(Z // 2, N // 2)
            e, f, t, h, C, sh, Ba = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
            B0 = e * ub + f + t + h - C * qs / cL(A) + sh + nq * D * (4 + 2 * wl) * b
            vals = {"QL-L2": B0, "S": B0 - ak["S"] * d * d / A, "S'": B0 - ak["S'"] * d * d / A}
            for g, fn in groups.items():
                if fn(A, d):
                    for a, Bv in vals.items(): E[g][a].append(100 * (Bv - Ba) / Ba)
        out = {g: {a: {"n": len(v), "mean_abs_pct": sum(abs(x) for x in v) / len(v), "median_signed_pct": _median(v)} for a, v in E[g].items()} for g in groups}
        out["pred1"] = out["light |N-Z|>=5"]["S"]["median_signed_pct"] < 10
        out["pred2"] = out["151-300"]["S"]["median_signed_pct"] < -4
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        atomic_write_json(os.path.join(H, "drip-symmetry.witness.json"), _str_f64(out), indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
        for g in groups: print(g, {a: (mp.nstr(v["mean_abs_pct"], 4), mp.nstr(v["median_signed_pct"], 4)) for a, v in out[g].items()})
        print("pred1", out["pred1"], "pred2", out["pred2"])


if __name__ == "__main__":
    main()
