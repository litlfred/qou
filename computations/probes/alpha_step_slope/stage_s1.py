#!/usr/bin/env python3
"""Stage S1 (PREREGISTRATION.md addendum 2): the shell part of the α step as one trace over the
removed orbitals minus the Strutinsky-smooth part, on the producer's spherical Nilsson spectrum.
Rows S1-o (ordinary trace) and S1-q (multiplet-averaged quantum trace, weight [d]_q/d per state).
Diagnostic only: nothing fitted, wired or adopted. Output: stage-s1.json."""
import json
import runpy
import statistics as st
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"

# 1. the producer's spectrum, read through a hook that stops right after it is built
src = PROD.read_text(encoding="utf-8")
anchor = "    def subshell_fermi_info(m_val: int) -> tuple[int, int, int]:\n"
assert src.count(anchor) == 1
src = src.replace(anchor, "    _H['ud'] = list(unit_doublets_98)\n    _H['hw_pref'] = hw_bm_pref\n    _H['q0'] = q0\n"
                  "    raise _Stop()\n" + anchor, 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(COMP)]


class _Stop(Exception):
    pass


g = {"__name__": "alpha_step_slope_s1", "__file__": str(PROD), "_H": {}, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
mp = g["mp"]
g["set_compute_dps"](30)
q0 = mp.mpf(H["q0"])
hw_pref = mp.mpf(H["hw_pref"])
# doublets: (unit energy, states-per-level d); each doublet holds 2 states
lv = sorted(((mp.mpf(e0), 2 * om) for e0, _qs, om, _fl in H["ud"]), key=lambda t: t[0])
qint = lambda n: (q0 ** n - q0 ** (-n)) / (q0 - 1 / q0)  # noqa: E731
GAM = mp.mpf(1)  # gamma = hbar*omega, in units of hbar*omega
SQPI = mp.sqrt(mp.pi)


def n_smooth(lam):
    return mp.fsum(mp.erfc((e - lam) / GAM) for e, _d in lv)  # 2 states x (1/2) erfc


def e_smooth(lam, wfun):
    tot = mp.mpf(0)
    for e, d in lv:
        u0 = (lam - e) / GAM
        tot += 2 * wfun(d) * (e * mp.erfc(-u0) / 2 - GAM * mp.exp(-u0 ** 2) / (2 * SQPI))
    return tot


def lam_of(m):
    lo, hi = lv[0][0] - 12 * GAM, lv[-1][0] + 12 * GAM
    for _ in range(105):
        mid = (lo + hi) / 2
        if n_smooth(mid) < m:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


states = [(e, d) for e, d in lv for _ in range(2)]
W = {"o": lambda d: mp.mpf(1), "q": lambda d: qint(d) / d}
MMAX = 192
import time as _t; _t0=_t.time()
lam_tab = {m: lam_of(m) for m in range(0, MMAX + 1)}
print('lam table', _t.time()-_t0, flush=True)
dE = {}
for key, wf in W.items():
    dE[key] = {}
    for m in range(0, MMAX + 1):
        occ = mp.fsum(wf(d) * e for e, d in states[:m])
        dE[key][m] = occ - e_smooth(lam_tab[m], wf)  # shell energy in units of hbar*omega

# identity (ordinary row): dE(M) - dE(M-2) == (e_{M-1}+e_M) - int_{M-2}^{M} lam(m) dm.
# It holds because dE~/dN = lam: per level, d/dlam [e erfc(-u)/2 - gam exp(-u^2)/(2 sqrt(pi))]
# equals lam * d/dlam [erfc(-u)/2] with u = (lam - e)/gam. Proved symbolically here (sympy, exact),
# replacing the earlier numeric quadrature check.
import sympy as _sp
_lam, _e = _sp.symbols("lam e", real=True)
_g = _sp.symbols("gam", positive=True)
_u = (_lam - _e) / _g
_E1 = _e * _sp.erfc(-_u) / 2 - _g * _sp.exp(-_u ** 2) / (2 * _sp.sqrt(_sp.pi))
_N1 = _sp.erfc(-_u) / 2
ident_symbolic = _sp.simplify(_sp.diff(_E1, _lam) - _lam * _sp.diff(_N1, _lam)) == 0
assert ident_symbolic
ident = []

# 2. arm_4 rows from stages D/T2
ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
med = st.median


def _spearman(x, y):
    def rk(v):
        o = sorted(range(len(v)), key=lambda i: v[i])
        r = [0.0] * len(v)
        for k, i in enumerate(o):
            r[i] = float(k)
        return r
    rx, ry = rk(x), rk(y)
    mx, my = st.mean(rx), st.mean(ry)
    num = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    den = (sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry)) ** 0.5
    return num / den if den else 0.0


def c_s1(r, key):
    z, n, a = r["z"], r["n"], r["a"]
    if (z, n) in light or (z - 2, n - 2) in light or max(z, n) > MMAX:
        return None
    hw = hw_pref * mp.mpf(a - 2) ** (-mp.mpf(1) / 3)
    # B_shell = -dE; alpha step contribution B_sh(d) - B_sh(p) = dE(M) - dE(M-2)
    return float(hw * ((dE[key][z] - dE[key][z - 2]) + (dE[key][n] - dE[key][n - 2])))


win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}
out = {"identity_symbolic_exact": bool(ident_symbolic), "q0": float(q0), "hw_pref_MeV": float(hw_pref),
       "dE_unit_at_closures": {k: {m: float(dE[k][m]) for m in (28, 50, 82, 126)} for k in W}}
for key in W:
    for drop_defo in (False, True):
        lab = f"S1-{key}" + ("_no_defo" if drop_defo else "")
        q_new, cs = [], []
        for r in rows:
            c = c_s1(r, key)
            if c is None:
                q_new.append(r["qp"]); cs.append(r["c"]["shell"]); continue
            q = r["qp"] - r["c"]["shell"] + c - (r["c"]["defo"] if drop_defo else 0.0)
            q_new.append(q); cs.append(c)
        e = [abs(q - r["qe"]) / r["qe"] * 100 for q, r in zip(q_new, rows)]
        res = {"median_pct": med(e), **{b: med([x for x, r in zip(e, rows) if f(r["a"])]) for b, f in bands.items()}}
        for jn, (fa, fb) in win.items():
            A = [(q, r, c) for q, r, c in zip(q_new, rows, cs) if fa(r)]
            B = [(q, r, c) for q, r, c in zip(q_new, rows, cs) if fb(r)]
            res[jn] = {"model_jump": med([q for q, _, _ in A]) - med([q for q, _, _ in B]),
                       "AME_jump": med([r["qe"] for _, r, _ in A]) - med([r["qe"] for _, r, _ in B]),
                       "shell_jump": med([c for _, _, c in A]) - med([c for _, _, c in B])}
        sel = [(q, r, c) for q, r, c in zip(q_new, rows, cs) if 150 <= r["a"] <= 209]
        resid = [q - r["qe"] for q, r, _ in sel]
        cc = [c for _, _, c in sel]
        res["150-209_spearman_resid_vs_shell"] = _spearman(resid, cc)
        best = min((sum(abs(-x - (s / 100 - 1) * c) for x, c in zip(resid, cc)), s / 100) for s in range(0, 201))
        res["150-209_s_best"] = best[1]
        res["150-209_shell_step_median"] = med(cc)
        out[lab] = res
(HERE / "stage-s1.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
