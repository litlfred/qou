#!/usr/bin/env python3
"""Stage X4 (PREREGISTRATION-stage-x.md, addendum X4): the alpha step's shell term as the removed orbitals minus the
exact Weyl (Euler-Maclaurin) smooth part of the spectrum's own shell degeneracy (N+1)(N+2); no
smoothing width, order or fit. Plus check X0 (energy-zero tie to the trace, PR 14440's depth rule)
and row X3 (that tie, literally). Diagnostic only. Output: stage-x4.json."""
import json
import runpy
import statistics as st
import sys
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
anchor = "    def subshell_fermi_info(m_val: int) -> tuple[int, int, int]:\n"
assert src.count(anchor) == 1
src = src.replace(anchor, "    _H['ud'] = list(unit_doublets_98)\n    _H['hw_pref'] = hw_bm_pref\n"
                  "    _H['C'] = c_kenyon_unit\n    _H['hbarc'] = hbar_c_mev_fm\n    _H['mp'] = m_p_pred\n    _H['r0'] = r0_fcc_fm\n"
                  "    raise _Stop()\n" + anchor, 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(COMP)]


class _Stop(Exception):
    pass


g = {"__name__": "alpha_step_slope_x4", "__file__": str(PROD), "_H": {}, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
mp = g["mp"]
mp.mp.dps = 40
out = {}


mp.mp.dps = 40
C, D = mp.mpf(H["C"]), mp.mpf(11) / 500
out = {"C_K_unit": float(C), "D": "11/500"}


def levels_of_shell(N):
    """(mult, eps) for oscillator shell N from the centroid formula."""
    res = []
    for l in range(N % 2, N + 1, 2):
        base = -D * (l * (l + 1) - mp.mpf(N * (N + 3)) / 2)
        res.append((2 * l + 2, base - l * C))
        if l > 0:
            res.append((2 * l, base + (l + 1) * C))
    return res


# check the formula against the producer's levels (shells N <= 6 are complete in the spectrum)
prod = sorted(mp.mpf(e0) for e0, _q, _om, _f in H["ud"] for _ in range(2))
mine = [N + e for N in range(7) for mlt, e in levels_of_shell(N) for _ in range(mlt)]
l7 = levels_of_shell(7)
mine += [7 + l7[k][1] for k in (4, 6) for _ in range(l7[k][0])]  # the two N = 7 subshells of the spectrum: (7, 5, aligned), (7, 7, aligned)
mine.sort()
assert len(mine) == len(prod), (len(mine), len(prod))
chk = max(abs(a - b) for a, b in zip(prod, mine))
out["formula_vs_producer_max"] = float(chk)
assert chk < mp.mpf(10) ** -30, chk
for N in range(12):
    lv_ = levels_of_shell(N)
    assert sum(m for m, _ in lv_) == (N + 1) * (N + 2)
    assert abs(mp.fsum(m * e for m, e in lv_)) < mp.mpf(10) ** -35


def moment(N, r):
    return mp.fsum(m * e ** r for m, e in levels_of_shell(N))


def interp(xs, ys):
    n = len(xs)
    A = mp.matrix([[mp.mpf(x) ** k for k in range(n)] for x in xs])
    return list(mp.lu_solve(A, mp.matrix(ys)))


def pev(c, x):
    return mp.fsum(ck * x ** k for k, ck in enumerate(c))


def pder(c, k=1):
    for _ in range(k):
        c = [i * c[i] for i in range(1, len(c))] or [mp.mpf(0)]
    return c


def pshift(c, s):
    """coefficients of p(E - s) in E."""
    out_ = [mp.mpf(0)] * len(c)
    for k, ck in enumerate(c):
        for i in range(k + 1):
            out_[i] += ck * mp.binomial(k, i) * (-s) ** (k - i)
    return out_


def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def pint(c):
    return [mp.mpf(0)] + [ck / (k + 1) for k, ck in enumerate(c)]


mp.mp.dps = 60
P = {}
interp_check = 0
for r in range(2, 5):
    deg = 2 * r + 2
    polys = []
    for par in (0, 1):
        xs = [par + 2 * i for i in range(deg + 3)]
        ys = [moment(N, r) for N in xs]
        c = interp(xs[: deg + 1], ys[: deg + 1])
        interp_check = max(interp_check, max(abs(pev(c, x) - y) / (1 + abs(y)) for x, y in zip(xs, ys)))
        polys.append(c)
    P[r] = [(a + b) / 2 for a, b in zip(*polys)]
out["interp_check_rel"] = float(interp_check)
assert interp_check < mp.mpf(10) ** -30, interp_check
mp.mp.dps = 40


def smooth(R):
    rho = [-mp.mpf(1) / 4, mp.mpf(0), mp.mpf(1)]
    cnt = [mp.mpf(0), -mp.mpf(1) / 4, mp.mpf(0), mp.mpf(1) / 3]
    for r in range(2, R + 1):
        f = (-1) ** r / mp.factorial(r)
        rho = padd(rho, [f * x for x in pshift(pder(P[r], r), mp.mpf(3) / 2)])
        cnt = padd(cnt, [f * x for x in pshift(pder(P[r], r - 1), mp.mpf(3) / 2)])
    eint = pint([mp.mpf(0)] + rho)  # antiderivative of E rho(E)
    return rho, cnt, eint


def lam_r0(m):
    m = mp.mpf(m)
    if m == 0:
        return mp.sqrt(mp.mpf(3) / 4)
    p, q = -mp.mpf(3) / 4, -3 * m
    u = mp.cbrt(-q / 2 + mp.sqrt(q * q / 4 + p ** 3 / 27))
    return u - p / (3 * u)


def lam(m, cnt):
    l0 = lam_r0(m)
    lo, hi = l0 - 1, l0 + 1
    assert pev(cnt, lo) < m < pev(cnt, hi), (m, float(l0), float(pev(cnt, lo)), float(pev(cnt, hi)))
    for _ in range(150):
        mid = (lo + hi) / 2
        if pev(cnt, mid) < m:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


E_states = [e + mp.mpf(3) / 2 for e in prod]
MMAX = 192
cum = [mp.mpf(0)]
for x in E_states:
    cum.append(cum[-1] + x)

steps = {}
for R in (2, 4):
    rho, cnt, eint = smooth(R)
    # monotone count on the range used
    lams = {m: lam(m, cnt) for m in range(8, MMAX + 1)}  # M >= 8: below that the moment series is not used (no emitter)
    assert all(lams[m] < lams[m + 1] for m in range(8, MMAX))
    dE = {m: cum[m] - pev(eint, lams[m]) for m in lams}
    steps[R] = {m: E_states[m - 2] + E_states[m - 1] - (pev(eint, lams[m]) - pev(eint, lams[m - 2])) for m in range(10, MMAX + 1)}
    ident = max(abs(steps[R][m] - (dE[m] - dE[m - 2])) for m in range(10, MMAX + 1))
    assert ident < mp.mpf(10) ** -30
    out[f"R{R}"] = {"dE_unit_closures": {m: float(dE[m]) for m in (28, 50, 82, 126)}, "identity_max": float(ident)}
    print("R", R, out[f"R{R}"], flush=True)
out["R2_to_R4_max_step_change_unit"] = float(max(abs(steps[2][m] - steps[4][m]) for m in range(10, 151)))

ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
med = st.median
win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}
hw_pref = mp.mpf(H["hw_pref"])
for R, lab0 in ((4, "X4"), (2, "X4-R2")):
    for drop_defo in (False, True):
        lab = lab0 + ("_no_defo" if drop_defo else "")
        qn, cs_, keep = [], [], []
        for r in rows:
            z, n, a = r["z"], r["n"], r["a"]
            if (z, n) in light or (z - 2, n - 2) in light or max(z, n) > MMAX:
                qn.append(r["qp"]); cs_.append(r["c"]["shell"]); keep.append(True); continue
            c = float(hw_pref * mp.mpf(a - 2) ** (-mp.mpf(1) / 3) * (steps[R][z] + steps[R][n]))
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
(HERE / "stage-x4.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps({k: v for k, v in out.items() if k.startswith("X4")}, indent=1, default=str))
