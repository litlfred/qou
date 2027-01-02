"""Row LQ of PREREGISTRATION-layer-quantum-ladder.md (mpmath 30 digits)."""
import json, os, sys
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)


def _median(xs):
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    return s[mid] if n % 2 else (s[mid - 1] + s[mid]) / 2
def main():
    with mp.workdps(30):
        H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
        sys.path[:0] = [COMP, os.path.join(COMP, "qbeta")]
        import tetrahedral_3d_simplicial_binding as T
        from qou_substrate.constants import q_at
        import qbeta_e0
        q0 = q_at(30); Lam = mp.mpf(str(qbeta_e0.canonical(q=q0)))
        from nuclear_shell_term import ShellTerm
        from mass_table_comprehensive import borromean_mass_prediction
        ST = ShellTerm(borromean_mass_prediction(q0, 1, 0)["m_p_pred_MeV"], q0)
        step_of = lambda A: mp.mpf(repr(ST.hbar_omega(A)))
        pts = T.build_fcc_shell_ordering(430, layers=True)
        def layer(p): return (abs(2 * p[0] - 1) + abs(2 * p[1] - 1) + abs(2 * p[2] - 1) - 3) // 2
        cos = {(0, 0, 0): "p0", (1, 1, 0): "p1", (1, 0, 1): "n1", (0, 1, 1): "n0"}
        lev = {k: [] for k in cos.values()}
        for p in pts: lev[cos[(p[0] % 2, p[1] % 2, p[2] % 2)]].append(layer(p))
        for k in lev: lev[k].sort()
        cum = {k: [0] for k in lev}
        for k, L in lev.items():
            for x in L: cum[k].append(cum[k][-1] + x)
        def E(occ): return sum(cum[k][n] for k, n in occ.items())
        def occ_of(Z, N): return {"p0": (Z + 1) // 2, "p1": Z // 2, "n0": (N + 1) // 2, "n1": N // 2}
        def bal(A):
            b = {k: A // 4 for k in ("p0", "n0", "p1", "n1")}
            for k in ("p0", "n0", "p1", "n1")[: A % 4]: b[k] += 1
            return b
        qs = q0 ** 2; two = (q0 ** 2 + 1) / q0; ub = 2 / two ** 2; D = 2 / two - ub
        cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
        cL = lambda A: cf + (qs - cf) * mp.mpf(A) ** (-mp.mpf(1) / 3)
        b = mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
        wl = mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
        c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
        groups = {"all": lambda A, d: True, "light A<=20": lambda A, d: A <= 20, "light |N-Z|>=5": lambda A, d: A <= 20 and d >= 5,
                  "21-40": lambda A, d: 21 <= A <= 40, "41-100": lambda A, d: 41 <= A <= 100, "101-150": lambda A, d: 101 <= A <= 150, "151-300": lambda A, d: A >= 151}
        R = {g: {a: [] for a in ("QL-L2", "LQ")} for g in groups}
        costs = []
        for r in c["rows"]:
            Z, N = r["Z"], r["N"]; A = Z + N; d = abs(N - Z); nq = min(Z // 2, N // 2)
            e, f, t, h, C, sh, Ba = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
            B0 = e * ub + f + t + h - C * qs / cL(A) + sh + nq * D * (4 + 2 * wl) * b
            cost = step_of(A) * (E(occ_of(Z, N)) - E(bal(A)))
            costs.append([Z, N, cost])
            for g, fn in groups.items():
                if fn(A, d):
                    for a, Bv in (("QL-L2", B0), ("LQ", B0 - cost)): R[g][a].append(100 * (Bv - Ba) / Ba)
        out = {"hw16_MeV": ST.hbar_omega(16), "hw208_MeV": ST.hbar_omega(208), "Lambda_MeV": mp.nstr(Lam, 15), "levels_per_label_first6": {k: [lev[k].count(i) for i in range(6)] for k in lev}}
        out["rows"] = {g: {a: {"n": len(v), "mean_abs_pct": sum(abs(x) for x in v) / len(v), "median_signed_pct": _median(v)} for a, v in R[g].items()} for g in groups}
        p = out["rows"]
        out["pred1"] = abs(p["light |N-Z|>=5"]["LQ"]["median_signed_pct"]) <= 10
        out["pred2"] = abs(p["151-300"]["LQ"]["median_signed_pct"]) <= 3
        out["pred3"] = p["all"]["LQ"]["mean_abs_pct"] < p["all"]["QL-L2"]["mean_abs_pct"]
        out["costs"] = costs
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        atomic_write_json(os.path.join(H, "layer-quantum-ladder.witness.json"), _str_f64(out), indent=0, ensure_ascii=True, default=_mpf_strict_json_default)
        print("hw16", out["hw16_MeV"], "hw208", out["hw208_MeV"], "Lambda", out["Lambda_MeV"], out["levels_per_label_first6"])
        for g in groups: print(g, {a: (mp.nstr(v["mean_abs_pct"], 4), mp.nstr(v["median_signed_pct"], 4)) for a, v in p[g].items()})
        print({k: out[k] for k in ("pred1", "pred2", "pred3")})
        print("cost Pb208", [x for x in costs if x[0] == 82 and x[1] == 126], "He8", [x for x in costs if x[0] == 2 and x[1] == 6])


if __name__ == "__main__":
    main()
