#!/usr/bin/env python3
"""Stage X4 (PREREGISTRATION-stage-x.md, addendum X4): the alpha step's shell term as the removed orbitals minus the
exact Weyl (Euler-Maclaurin) smooth part of the spectrum's own shell degeneracy (N+1)(N+2); no
smoothing width, order or fit. Plus check X0 (energy-zero tie to the trace, PR 14440's depth rule)
and row X3 (that tie, literally). Diagnostic only. Output: stage-x4.json.

Exact (owner card 2026-12-15, "Rewrite with exact intervals"): the producer's values are read as the
exact rationals they denote (exact_iv.fr); the shell moments, their interpolating polynomials and the
smooth density are exact rationals, and the smooth chemical potential and cube roots are proved
rational intervals (exact_iv.Iv). Reported floats are interval midpoints, for display."""
import json
import runpy
import sys
from fractions import Fraction as Fr
from pathlib import Path

from exact_iv import Iv, cbrt, fr, median_iv, poly_eval, root_incr, show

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
WMAX = [Fr(0)]


def track(x):
    if isinstance(x, Iv):
        WMAX[0] = max(WMAX[0], x.width)
    return x


C, D = fr(H["C"]), Fr(11, 500)
out = {"C_K_unit": show(C), "D": "11/500"}


def levels_of_shell(N):
    """(mult, eps) for oscillator shell N from the centroid formula, exact in C and D."""
    res = []
    for l in range(N % 2, N + 1, 2):
        base = -D * (l * (l + 1) - Fr(N * (N + 3), 2))
        res.append((2 * l + 2, base - l * C))
        if l > 0:
            res.append((2 * l, base + (l + 1) * C))
    return res


# check the formula against the producer's levels (shells N <= 6 are complete in the spectrum). The
# producer evaluates its levels in 95-digit arithmetic from the same C, so they agree to that
# arithmetic, not exactly; the levels used below are the producer's own, read exactly.
prod = sorted(fr(e0) for e0, _q, _om, _f in H["ud"] for _ in range(2))
mine = [N + e for N in range(7) for mlt, e in levels_of_shell(N) for _ in range(mlt)]
l7 = levels_of_shell(7)
mine += [7 + l7[k][1] for k in (4, 6) for _ in range(l7[k][0])]  # the two N = 7 subshells of the spectrum: (7, 5, aligned), (7, 7, aligned)
mine.sort()
assert len(mine) == len(prod), (len(mine), len(prod))
chk = max(abs(a - b) for a, b in zip(prod, mine))
out["formula_vs_producer_max"] = show(chk)
assert chk < Fr(1, 10 ** 80), show(chk)
for N in range(12):
    lv_ = levels_of_shell(N)
    assert sum(m for m, _ in lv_) == (N + 1) * (N + 2)
    assert sum(m * e for m, e in lv_) == 0  # every shell's centroid is exactly N


def moment(N, r):
    return sum((m * e ** r for m, e in levels_of_shell(N)), Fr(0))


def interp(xs, ys):
    """Exact coefficients of the interpolating polynomial (Gauss-Jordan over Q)."""
    n = len(xs)
    A = [[Fr(x) ** k for k in range(n)] + [ys[i]] for i, x in enumerate(xs)]
    for col in range(n):
        piv = next(i for i in range(col, n) if A[i][col] != 0)
        A[col], A[piv] = A[piv], A[col]
        pv = A[col][col]
        A[col] = [v / pv for v in A[col]]
        for i in range(n):
            if i != col and A[i][col] != 0:
                f = A[i][col]
                A[i] = [v - f * w for v, w in zip(A[i], A[col])]
    return [A[i][n] for i in range(n)]


def pder(c, k=1):
    for _ in range(k):
        c = [i * c[i] for i in range(1, len(c))] or [Fr(0)]
    return c


def binom(k, i):
    r = 1
    for j in range(i):
        r = r * (k - j) // (j + 1)
    return r


def pshift(c, s):
    """coefficients of p(E - s) in E."""
    out_ = [Fr(0)] * len(c)
    for k, ck in enumerate(c):
        for i in range(k + 1):
            out_[i] += ck * binom(k, i) * (-s) ** (k - i)
    return out_


def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def pint(c):
    return [Fr(0)] + [ck / (k + 1) for k, ck in enumerate(c)]


def fact(r):
    f = 1
    for j in range(2, r + 1):
        f *= j
    return f


P = {}
for r in range(2, 5):
    deg = 2 * r + 2
    polys = []
    for par in (0, 1):
        xs = [par + 2 * i for i in range(deg + 3)]
        ys = [moment(N, r) for N in xs]
        c = interp(xs[: deg + 1], ys[: deg + 1])
        assert all(poly_eval(c, x) == y for x, y in zip(xs, ys)), (r, par)  # exact, two spare points
        polys.append(c)
    P[r] = [(a + b) / 2 for a, b in zip(*polys)]
out["interp_check"] = "exact (two spare points per parity)"


def smooth(R):
    rho = [-Fr(1, 4), Fr(0), Fr(1)]
    cnt = [Fr(0), -Fr(1, 4), Fr(0), Fr(1, 3)]
    for r in range(2, R + 1):
        f = Fr((-1) ** r, fact(r))
        rho = padd(rho, [f * x for x in pshift(pder(P[r], r), Fr(3, 2))])
        cnt = padd(cnt, [f * x for x in pshift(pder(P[r], r - 1), Fr(3, 2))])
    assert all(v == 0 for v in padd(pder(cnt), [-x for x in rho])), "count' = density"
    eint = pint([Fr(0)] + rho)  # antiderivative of E rho(E)
    return rho, cnt, eint


def iv_poly(c, x):
    """Interval enclosure of a polynomial over an interval (Horner in interval arithmetic)."""
    r = Iv(0)
    for ck in reversed(c):
        r = r * x + ck
    return r


def lam_r0(m):
    return root_incr(lambda x: x ** 3 / 3 - x / 4, Fr(1, 2), fr(m) + 2, m)


def positive_on(c, lo, hi, depth=0):
    """Proves c > 0 on [lo, hi] by interval Horner, bisecting where the enclosure is too loose."""
    if iv_poly(c, Iv(lo, hi)).lo > 0:
        return True
    assert depth < 30, (float(lo), float(hi))
    m = (lo + hi) / 2
    return positive_on(c, lo, m, depth + 1) and positive_on(c, m, hi, depth + 1)


def lam(m, rho, cnt):
    """Root of the smooth count = M on [l0 - 1, l0 + 1], l0 the R = 0 root; the count is increasing
    there because its derivative, the smooth density rho, is proved positive on the bracket."""
    l0 = lam_r0(m)
    lo, hi = l0.lo - 1, l0.hi + 1
    assert lo > 0 and positive_on(rho, lo, hi), m
    return track(root_incr(lambda x: poly_eval(cnt, x), lo, hi, m)), (lo, hi)


E_states = [e + Fr(3, 2) for e in prod]
MMAX = 192
cum = [Fr(0)]
for x in E_states:
    cum.append(cum[-1] + x)

steps = {}
for R in (2, 4):
    rho, cnt, eint = smooth(R)
    lams = {}
    for m in range(8, MMAX + 1):  # M >= 8: below that the moment series is not used (no emitter)
        lams[m], _bracket = lam(m, rho, cnt)  # E rho(E) > 0 on the bracket, so eint is increasing there
    assert all(lams[m].hi < lams[m + 1].lo for m in range(8, MMAX))
    EI = {m: Iv(poly_eval(eint, lams[m].lo), poly_eval(eint, lams[m].hi)) for m in lams}
    dE = {m: Iv(cum[m]) - EI[m] for m in lams}
    steps[R] = {m: track(E_states[m - 2] + E_states[m - 1] - (EI[m] - EI[m - 2])) for m in range(10, MMAX + 1)}
    for m in range(10, MMAX + 1):
        b_ = dE[m] - dE[m - 2]
        assert steps[R][m].lo <= b_.hi and b_.lo <= steps[R][m].hi, m
    out[f"R{R}"] = {"dE_unit_closures": {m: show(dE[m]) for m in (28, 50, 82, 126)}, "identity": "checked on intervals"}
    print("R", R, out[f"R{R}"], flush=True)
out["R2_to_R4_max_step_change_unit"] = show(max((abs(steps[2][m] - steps[4][m]) for m in range(10, 151)),
                                                key=lambda i: i.hi))

ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
bmap, T, Hd = ns["bmap"], ns["T"], ns["H"]
qe_of = {(z, n): fr(qe) for z, n, _a, _l, qe in Hd["emit"]}


def term(zn, t):
    return Fr(0) if zn in light else fr(T[zn][t])


ex = []
for r in rows:
    z, n = r["z"], r["n"]
    p, d = (z, n), (z - 2, n - 2)
    ex.append({"qp": fr(bmap[d]) + fr(bmap[(2, 2)]) - fr(bmap[p]) + fr(Hd["elec"](z)), "qe": qe_of[p],
               "shell": term(d, "shell") - term(p, "shell"), "defo": term(d, "defo") - term(p, "defo")})
med = median_iv
win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}
hw_pref = fr(H["hw_pref"])
_CB = {}


def cb(a):
    if a not in _CB:
        _CB[a] = track(cbrt(Fr(a)))
    return _CB[a]


for R, lab0 in ((4, "X4"), (2, "X4-R2")):
    for drop_defo in (False, True):
        lab = lab0 + ("_no_defo" if drop_defo else "")
        qn, cs_, keep = [], [], []
        for r, x in zip(rows, ex):
            z, n, a = r["z"], r["n"], r["a"]
            if (z, n) in light or (z - 2, n - 2) in light or max(z, n) > MMAX:
                qn.append(Iv(x["qp"])); cs_.append(Iv(x["shell"])); keep.append(True); continue
            c = track(hw_pref / cb(a - 2) * (steps[R][z] + steps[R][n]))
            qn.append(c + (x["qp"] - x["shell"] - (x["defo"] if drop_defo else 0)))
            cs_.append(c); keep.append(max(z, n) <= 150)
        e = [track(abs(q - x["qe"]) / x["qe"] * 100) for q, x in zip(qn, ex)]
        res = {"median_pct": show(med(e)), **{b: show(med([v for v, r in zip(e, rows) if f(r["a"])])) for b, f in bands.items()},
               "median_pct_ZN_le_150": show(med([v for v, k in zip(e, keep) if k]))}
        for jn, (fa, fb) in win.items():
            A_ = [(q, x, c) for q, r, x, c in zip(qn, rows, ex, cs_) if fa(r)]
            B_ = [(q, x, c) for q, r, x, c in zip(qn, rows, ex, cs_) if fb(r)]
            res[jn] = {"model_jump": show(med([q for q, _, _ in A_]) - med([q for q, _, _ in B_])),
                       "AME_jump": show(med([Iv(x["qe"]) for _, x, _ in A_]) - med([Iv(x["qe"]) for _, x, _ in B_])),
                       "shell_jump": show(med([c for _, _, c in A_]) - med([c for _, _, c in B_]))}
        res["150-209_shell_step_median"] = show(med([c for c, r in zip(cs_, rows) if 150 <= r["a"] <= 209]))
        out[lab] = res
out["max_enclosure_width"] = show(WMAX[0])
assert WMAX[0] < Fr(1, 10 ** 30), show(WMAX[0])
(HERE / "stage-x4.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps({k: v for k, v in out.items() if k.startswith("X4")}, indent=1, default=str))
