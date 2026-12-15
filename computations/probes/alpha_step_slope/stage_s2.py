#!/usr/bin/env python3
"""Stage S2 (PREREGISTRATION.md addendum 3): S1's shell step with curvature-corrected Strutinsky
smoothing of order 2p (p = 3 primary, p = 2 secondary) and one global width gamma* from the plateau
condition on the producer's spherical Nilsson spectrum. Diagnostic only. Output: stage-s2.json."""
import json
import runpy
import statistics as st
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
anchor = "    def subshell_fermi_info(m_val: int) -> tuple[int, int, int]:\n"
assert src.count(anchor) == 1
src = src.replace(anchor, "    _H['ud'] = list(unit_doublets_98)\n    _H['hw_pref'] = hw_bm_pref\n    _H['q0'] = q0\n"
                  "    raise _Stop()\n" + anchor, 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(COMP)]


class _Stop(Exception):
    pass


g = {"__name__": "alpha_step_slope_s2", "__file__": str(PROD), "_H": {}, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
mp = g["mp"]
mp.mp.dps = 20
q0 = mp.mpf(H["q0"])
hw_pref = mp.mpf(H["hw_pref"])
lv = sorted(((mp.mpf(e0), 2 * om) for e0, _qs, om, _fl in H["ud"]), key=lambda t: t[0])
states = [(e, d) for e, d in lv for _ in range(2)]
qint = lambda n: (q0 ** n - q0 ** (-n)) / (q0 - 1 / q0)  # noqa: E731
W = {"o": lambda d: mp.mpf(1), "q": lambda d: qint(d) / d}
SQPI = mp.sqrt(mp.pi)


def herm(nmax, x):
    h = [mp.mpf(1), 2 * x]
    for n in range(1, nmax):
        h.append(2 * x * h[n] - 2 * n * h[n - 1])
    return h


def coeffs(p):
    return [(-1) ** n / (mp.mpf(2) ** (2 * n) * mp.factorial(n)) for n in range(p + 1)]


def level_moments(e, lam, gam, p, cs):
    """Smooth occupation (per state) and energy moment (per state) of one level."""
    x = (lam - e) / gam
    h = herm(2 * p + 2, x)
    ex = mp.exp(-x * x)
    occ = mp.erfc(-x) / 2 + sum(cs[n] * (-ex * h[2 * n - 1]) for n in range(1, p + 1)) / SQPI
    mom = sum(cs[n] * (-ex * h[2 * n] / 2 - (2 * n * ex * h[2 * n - 2] if n >= 1 else 0)) for n in range(p + 1)) / SQPI
    return occ, e * occ + gam * mom


def n_s(lam, gam, p, cs):
    return mp.fsum(2 * level_moments(e, lam, gam, p, cs)[0] for e, _ in lv)


def lam_of(m, gam, p, cs):
    lo, hi = lv[0][0] - 8 * gam, lv[-1][0] + 8 * gam
    for _ in range(64):
        mid = (lo + hi) / 2
        if n_s(mid, gam, p, cs) < m:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def dE(m, gam, p, cs, wf):
    lam = lam_of(m, gam, p, cs)
    occ = mp.fsum(wf(d) * e for e, d in states[:m])
    sm = mp.fsum(2 * wf(d) * level_moments(e, lam, gam, p, cs)[1] for e, d in lv)
    return occ - sm


# quadrature check of the closed forms at one level
cs3 = coeffs(3)
e_t, lam_t, gam_t = lv[40][0], lv[40][0] + mp.mpf("0.37"), mp.mpf("1.2")
fq = lambda u: mp.exp(-u * u) * sum(cs3[n] * herm(8, u)[2 * n] for n in range(4)) / SQPI  # noqa: E731
xq = (lam_t - e_t) / gam_t
occ_q = mp.quad(fq, [-mp.inf, xq])
mom_q = e_t * occ_q + gam_t * mp.quad(lambda u: u * fq(u), [-mp.inf, xq])
occ_c, mom_c = level_moments(e_t, lam_t, gam_t, 3, cs3)
quad_check = float(max(abs(occ_q - occ_c), abs(mom_q - mom_c)))

out = {"quad_check": quad_check, "hw_pref_MeV": float(hw_pref)}
MMAX = 192
tables = {}
for p in (3, 2):
    cs = coeffs(p)
    grid = [mp.mpf(k) / 10 for k in range(8, 21)]
    plateau = {}
    for gm in grid:
        s = mp.mpf(0)
        for m in range(8, 149, 4):
            s += abs(dE(m, gm + mp.mpf("0.05"), p, cs, W["o"]) - dE(m, gm - mp.mpf("0.05"), p, cs, W["o"]))
        plateau[float(gm)] = float(s)
    g_star = min(plateau, key=plateau.get)
    gs = mp.mpf(g_star)
    for key, wf in W.items():
        tables[(p, key)] = {m: dE(m, gs, p, cs, wf) for m in range(0, MMAX + 1)}
    out[f"p{p}"] = {"plateau_sum_by_gamma": plateau, "gamma_star": g_star,
                    "dE_unit_closures": {k: {m: float(tables[(p, k)][m]) for m in (28, 50, 82, 126)} for k in W}}
    print("p", p, "gamma*", g_star, out[f"p{p}"]["dE_unit_closures"], flush=True)

ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
med = st.median
win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}
for (p, key), tab in tables.items():
    for drop_defo in (False, True):
        lab = f"S2-p{p}-{key}" + ("_no_defo" if drop_defo else "")
        qn, cs_, keep = [], [], []
        for r in rows:
            z, n, a = r["z"], r["n"], r["a"]
            if (z, n) in light or (z - 2, n - 2) in light or max(z, n) > MMAX:
                qn.append(r["qp"]); cs_.append(r["c"]["shell"]); keep.append(True); continue
            hw = hw_pref * mp.mpf(a - 2) ** (-mp.mpf(1) / 3)
            c = float(hw * ((tab[z] - tab[z - 2]) + (tab[n] - tab[n - 2])))
            qn.append(r["qp"] - r["c"]["shell"] + c - (r["c"]["defo"] if drop_defo else 0.0))
            cs_.append(c); keep.append(max(z, n) <= 150)
        e = [abs(q - r["qe"]) / r["qe"] * 100 for q, r in zip(qn, rows)]
        res = {"median_pct": med(e), **{b: med([x for x, r in zip(e, rows) if f(r["a"])]) for b, f in bands.items()},
               "median_pct_ZN_le_150": med([x for x, k in zip(e, keep) if k])}
        for jn, (fa, fb) in win.items():
            A_ = [(q, r, c) for q, r, c in zip(qn, rows, cs_) if fa(r)]
            B_ = [(q, r, c) for q, r, c in zip(qn, rows, cs_) if fb(r)]
            res[jn] = {"model_jump": med([q for q, _, _ in A_]) - med([q for q, _, _ in B_]),
                       "AME_jump": med([r["qe"] for _, r, _ in A_]) - med([r["qe"] for _, r, _ in B_]),
                       "shell_jump": med([c for _, _, c in A_]) - med([c for _, _, c in B_])}
        res["150-209_shell_step_median"] = med([c for c, r in zip(cs_, rows) if 150 <= r["a"] <= 209])
        out[lab] = res
(HERE / "stage-s2.json").write_text(json.dumps(out, indent=1))
print(json.dumps({k: v for k, v in out.items() if k.startswith("S2")}, indent=1))
