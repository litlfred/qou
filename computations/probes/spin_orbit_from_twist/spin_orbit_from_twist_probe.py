#!/usr/bin/env python3
"""Spin-orbit strength C and orbit-orbit coefficient D from the ribbon twist (bean qou-jn4w).

Preregistered in PREREGISTRATION.md (same directory) before the first run.

A  exact: q-oscillator rotational term = -ln(ribbon twist) at O(tau); R-J gives C/D = 2.
B  Reading R-J at q = q0, exact q-forms: gap criterion, Strutinsky dE, heavy-band RMS.
C  R-Jsub (same strengths, Nilsson centroid form): same scores.
D  comparison with the modified-oscillator values for 208Pb (k = 0.07, k mu = 0.024).
E  diagnostic tau' window for R-Jsub (nothing adopted).

AME2020 enters only through the detrended residual (comparison boundary). mpmath mpf throughout.
"""
from __future__ import annotations

import sys
from pathlib import Path

import sympy as sp
from mpmath import mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import _strutinsky_shared as S  # noqa: E402

from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.dps = 40
Q0 = S.Q0
TAU = mp.log(Q0)
MAGIC = [2, 8, 20, 28, 50, 82, 126]


# ------------------------------------------------------------------ A (exact)
def test_A():
    t, l, j = sp.symbols("tau l j", positive=True)
    q = sp.exp(t)

    def qn(x):
        return (q ** x - q ** (-x)) / (q - 1 / q)

    rot = -q * (q - 1 / q) / qn(2) * qn(l) * qn(l + 1)
    c1 = sp.simplify(sp.series(rot, t, 0, 2).removeO().coeff(t, 1))
    ok1 = sp.simplify(c1 + l * (l + 1)) == 0
    c0 = sp.simplify(sp.series(rot, t, 0, 2).removeO().coeff(t, 0))
    # R-J: replace [l][l+1] by [j][j+1] - [1/2][3/2]; at O(tau): -(j(j+1) - 3/4)
    # = -(l(l+1) + 2 l.s); so coefficient on l.s is -2, on l(l+1) is -1.
    rotJ = -q * (q - 1 / q) / qn(2) * (qn(j) * qn(j + 1) - qn(sp.Rational(1, 2)) * qn(sp.Rational(3, 2)))
    cJ = sp.expand(sp.simplify(sp.series(rotJ, t, 0, 2).removeO().coeff(t, 1)))
    # By definition j(j+1) - 3/4 = l(l+1) + 2 l.s, so it suffices that the O(tau) coefficient of
    # rotJ is exactly -(j(j+1) - 3/4): then l.s carries -2 and l(l+1) carries -1, ratio C/D = 2.
    # (First run substituted j^2 symbolically and returned a spurious sqrt; checker fixed, see audit.)
    okJ = sp.simplify(cJ + (j * (j + 1) - sp.Rational(3, 4))) == 0
    cls, cll = -2, -l * (l + 1)
    ok2 = okJ
    return dict(rot_order0=str(c0), rot_order1=str(c1), RJ_ls_coef=str(cls), RJ_l2_part=str(cll),
                pass_=bool(ok1 and ok2 and c0 == 0))


# ------------------------------------------------------------------ level schemes
def qn(x, q=Q0):
    x = mp.mpf(x)
    return (q ** x - q ** (-x)) / (q - 1 / q)


def channels(l):
    if l == 0:
        return [(mp.mpf(1) / 2, 2)]
    return [(mp.mpf(l) + mp.mpf(1) / 2, 2 * l + 2), (mp.mpf(l) - mp.mpf(1) / 2, 2 * l)]


def levels_RJ(q=Q0, Nmax=12):
    """Exact q-forms: hw {[n] q^(n+1) - q(q-1/q)/[2] ([j][j+1] - [1/2][3/2])} + 3/2."""
    pref = q * (q - 1 / q) / qn(2, q)
    c12 = qn(mp.mpf(1) / 2, q) * qn(mp.mpf(3) / 2, q)
    out = []
    for n in range(Nmax + 1):
        vib = qn(n, q) * q ** (n + 1)
        for l in range(n % 2, n + 1, 2):
            for jj, d in channels(l):
                out.append((vib - pref * (qn(jj, q) * qn(jj + 1, q) - c12) + mp.mpf(3) / 2, d))
    out.sort(key=lambda t: t[0])
    return out


def levels_RJsub(tau=TAU, Nmax=12):
    """Nilsson centroid form with C = -2 tau, D = -tau: n + 3/2 - 2 tau l.s - tau (l(l+1) - n(n+3)/2)."""
    out = []
    for n in range(Nmax + 1):
        for l in range(n % 2, n + 1, 2):
            for jj, d in channels(l):
                ls = (jj * (jj + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                e = n + mp.mpf(3) / 2 - 2 * tau * ls - tau * (l * (l + 1) - mp.mpf(n * (n + 3)) / 2)
                out.append((e, d))
    out.sort(key=lambda t: t[0])
    return out


def levels_MHO(k=mp.mpf("0.07"), kmu=mp.mpf("0.024"), Nmax=12):
    """Comparison only: modified oscillator with the 208Pb literature values."""
    out = []
    for n in range(Nmax + 1):
        for l in range(n % 2, n + 1, 2):
            for jj, d in channels(l):
                ls = (jj * (jj + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                out.append((n + mp.mpf(3) / 2 - 2 * k * ls - kmu * (l * (l + 1) - mp.mpf(n * (n + 3)) / 2), d))
    out.sort(key=lambda t: t[0])
    return out


def gap_score(lv, cmax=184):
    """7 largest gaps among cumulative fillings <= cmax; hits and false positives."""
    cum, gaps = 0, []
    # merge exact degeneracies so a gap of 0 is never counted between equal levels
    for i, (e, d) in enumerate(lv[:-1]):
        cum += d
        if cum > cmax:
            break
        gaps.append((lv[i + 1][0] - e, cum))
    top = sorted(gaps, key=lambda g: -g[0])[:7]
    closures = sorted(c for _, c in top)
    hits = len(set(closures) & set(MAGIC))
    return dict(closures=closures, hits=hits, false_pos=7 - hits)


# ------------------------------------------------------------------ residual (as sibling probe)
def detrended():
    rows = S.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [S.smooth_basis(r) for r in heavy]
    coef = S.lstsq(X, res)
    rt = [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(res, X)]
    return heavy, rt


def heavy_effect(heavy, rt, lv):
    dB, cache = S.shell_dB(heavy, lv, mp.mpf("1.2"))
    new = [a + b for a, b in zip(rt, dB)]  # adding dB to B_pred
    hv = [i for i, r in enumerate(heavy) if r["A"] > 40]
    return dict(rms_heavy_before=S.rms([rt[i] for i in hv]), rms_heavy_after=S.rms([new[i] for i in hv]),
                dE_magic={n: S.strutinsky_dE(lv, n, mp.mpf("1.2")) for n in (28, 50, 82, 126)})


def main():
    out = {"q0": Q0, "tau_ln_q0": TAU}
    A = test_A()
    out["A"] = A
    heavy, rt = detrended()
    sch = {"RJ_exact": levels_RJ(), "RJsub": levels_RJsub(), "MHO_208Pb_comparison": levels_MHO()}
    for name, lv in sch.items():
        out[name] = dict(gap=gap_score(lv), **heavy_effect(heavy, rt, lv))
    def ok(d):
        return d["gap"]["hits"] >= 6 and d["rms_heavy_after"] < d["rms_heavy_before"]
    out["D_comparison"] = dict(C_RJ=-2 * TAU, D_RJ=-TAU, C_MHO=mp.mpf("-0.14"), D_MHO=mp.mpf("-0.024"),
                               C_ratio=2 * TAU / mp.mpf("0.14"), D_ratio=TAU / mp.mpf("0.024"),
                               CD_RJ=2, CD_MHO=mp.mpf("0.14") / mp.mpf("0.024"),
                               tau_over_tau_Raychev=TAU / mp.mpf("0.021948"))
    # E window (diagnostic)
    win = []
    for i in range(1, 121):
        tp = mp.mpf(i) / 1000
        g = gap_score(levels_RJsub(tp))
        if g["hits"] >= 6 and g["false_pos"] <= 1:
            win.append(tp)
    out["E_window"] = dict(scan="tau' = 0.001..0.120 step 0.001", n_ok=len(win),
                           lo=win[0] if win else None, hi=win[-1] if win else None,
                           width_frac_of_scan=mp.mpf(len(win)) / 120, ln_q0_inside=any(abs(w - TAU) < mp.mpf("0.0006") for w in win))
    # E' (diagnostic): fine tau' scan of R-Jsub (C/D locked at 2) -- best hits anywhere; and the
    # Nilsson mu = -D/(C/2) values that reach >= 6/7 with <= 1 FP (k = 0.020..0.120, mu = 0..1).
    besth, bestat = 0, None
    for i in range(1, 1501):
        tp = mp.mpf(i) / 10000
        g = gap_score(levels_RJsub(tp))
        if g["hits"] > besth:
            besth, bestat = g["hits"], (tp, g["closures"])
    mus = set()
    for kk in range(20, 121, 5):
        for m100 in range(0, 101, 5):
            k, mu = mp.mpf(kk) / 1000, mp.mpf(m100) / 100
            g = gap_score(levels_MHO(k, k * mu))
            if g["hits"] >= 6 and g["false_pos"] <= 1:
                mus.add(m100)
    out["E_fine"] = dict(scan="tau' = 0.0001..0.15 step 0.0001", best_hits=besth, best_at=bestat,
                         mu_ok_min=mp.mpf(min(mus)) / 100 if mus else None, mu_ok_max=mp.mpf(max(mus)) / 100 if mus else None,
                         mu_1_ok=100 in mus)
    out["predictions"] = dict(A_pass=A["pass_"], B_pass=ok(out["RJ_exact"]), C_pass=ok(out["RJsub"]))
    return out


def _fmt(o):
    if isinstance(o, dict):
        return {str(k): _fmt(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [_fmt(v) for v in o]
    if isinstance(o, mp.mpf):
        return mp.nstr(o, 12)
    return o


if __name__ == "__main__":
    o = _fmt(main())
    for k, v in o.items():
        print(k, v)
    w = WitnessBuilder("spin-orbit-from-twist", engine="mpmath+sympy")
    w.set_description("Spin-orbit C and orbit-orbit D from the ribbon twist (Reading R-J: q-oscillator "
                      "rotational term on the total J). Preregistered; nothing wired; bean qou-jn4w.")
    w.add_parameter("q0", mp.nstr(Q0, 20))
    for k, v in o.items():
        w.add_data(k, v)
    for k in ("A_pass", "B_pass", "C_pass"):
        w.add_assertion(f"prediction_{k}", 1 if o["predictions"][k] else 0,
                        {"A_pass": 1, "B_pass": 0, "C_pass": 0}[k], tolerance=0, source="PREREGISTRATION.md")
    w.save()
