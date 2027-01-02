"""Coulomb radius endpoint bracket of PREREGISTRATION-coulomb-radius.md (mpmath 50 digits)."""
import json, os
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)


def _median(xs):
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    return s[mid] if n % 2 else (s[mid - 1] + s[mid]) / 2
def main():
    with mp.workdps(50):
        H = os.path.dirname(os.path.abspath(__file__))
        from qou_substrate.constants import q_at
        q0 = q_at(30)
        c_fcc = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        k = q0 ** 2 / c_fcc - 1
        c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
        out = {"c_fcc": mp.nstr(c_fcc, 15), "q0sq": mp.nstr(q0 ** 2, 15), "extra_factor": mp.nstr(k, 15), "bands": {}}
        for lo, hi in [(21, 40), (41, 60), (61, 100), (101, 150), (151, 300)]:
            P, F = [], []
            for r in c["rows"]:
                Z, N = r["Z"], r["N"]; A = Z + N; nq = min(Z // 2, N // 2)
                if not (lo <= A <= hi) or nq == 0: continue
                e, f, t, h, C, sh, B = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
                R = B - (e / 2 + f + t + h - C + sh)
                P.append(R / nq); F.append((R + C * k) / nq)
            out["bands"][f"{lo}-{hi}"] = {"n": len(P), "P_median": _median(P), "F_median": _median(F)}
        Pm = [b["P_median"] for b in out["bands"].values()]; Fm = [b["F_median"] for b in out["bands"].values()]
        out["pred1_F_rises"] = out["bands"]["151-300"]["F_median"] > out["bands"]["41-60"]["F_median"]
        out["pred2_flat_level_admitted"] = max(Pm) <= min(Fm)
        out["max_P"], out["min_F"] = max(Pm), min(Fm)
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        atomic_write_json(os.path.join(H, "coulomb-radius-bracket.witness.json"), _str_f64(out), indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
