"""Law H / L2 check of PREREGISTRATION-law-h.md (mpmath 50 digits)."""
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
        q0 = q_at(30); qs = q0 ** 2
        cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        cH = lambda A: mp.sqrt(cf ** 2 + (qs ** 2 - cf ** 2) * (mp.mpf(3) / A) ** (mp.mpf(2) / 3))
        cL = lambda A: cf + (qs - cf) * mp.mpf(A) ** (-mp.mpf(1) / 3)
        c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
        out = {"c_H_208": mp.nstr(cH(208), 10), "c_L2_208": mp.nstr(cL(208), 10), "bands": {}}
        for lo, hi in [(21, 40), (41, 60), (61, 100), (101, 150), (151, 300)]:
            P, Hh, L = [], [], []
            for r in c["rows"]:
                Z, N = r["Z"], r["N"]; A = Z + N; nq = min(Z // 2, N // 2)
                if not (lo <= A <= hi) or nq == 0: continue
                e, f, t, h, C, sh, B = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
                R = B - (e / 2 + f + t + h - C + sh)
                P.append(R / nq); Hh.append((R + C * (qs / cH(A) - 1)) / nq); L.append((R + C * (qs / cL(A) - 1)) / nq)
            out["bands"][f"{lo}-{hi}"] = {"n": len(P), "P": _median(P), "H": _median(Hh), "L2": _median(L)}
        for k in ("P", "H", "L2"):
            v = [b[k] for b in out["bands"].values()]; v41 = v[1:]
            out[f"S_{k}_all"] = max(v) / min(v) - 1; out[f"S_{k}_A41"] = max(v41) / min(v41) - 1
        out["pred1"] = out["S_H_A41"] <= mp.mpf("0.3")
        out["pred2"] = out["S_H_all"] < out["S_L2_all"] < out["S_P_all"]
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        atomic_write_json(os.path.join(H, "law-h-check.witness.json"), _str_f64(out), indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
