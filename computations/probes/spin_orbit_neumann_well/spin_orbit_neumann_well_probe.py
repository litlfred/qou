#!/usr/bin/env python3
"""l-resolved Neumann ball and finite-depth sharp well plus corpus spin-orbit C, closure test.
Preregistered in PREREGISTRATION.md. mpmath mpf only. Zeros by sign-change isolation (IVT) with
refinement to width < 1e-25, signs checked at 60 and 80 digits, completeness by interlacing
(Neumann) or by the bound-state counting theorem (finite well)."""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from pathlib import Path
from mpmath import mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))
from q_parameter import Q_MP as Q0  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
MAGIC = [2, 8, 20, 28, 50, 82, 126]
H = Q0 - 1
STEP = mp.mpf(1) / 20
TOL = mp.mpf(10) ** -25
HALF = mp.mpf(1) / 2


def sgn_at(f, x):
    """Sign of f(x) at 60 and 80 digits; refuse if they disagree."""
    out = []
    for d in (60, 80):
        with mp.workdps(d):
            out.append(mp.sign(f(mp.mpf(x))))
    if out[0] != out[1] or out[0] == 0:
        raise RuntimeError("sign not certified")
    return out[0]


def zeros(f, a, b):
    """All sign-change zeros of f in (a, b) on a grid of STEP, each refined to width < TOL."""
    zs, x, sx = [], a, sgn_at(f, a)
    while x < b:
        y = min(x + STEP, b)
        sy = sgn_at(f, y)
        if sy != sx:
            lo, hi, slo = x, y, sx
            while hi - lo > TOL:
                m = (lo + hi) / 2
                sm = sgn_at(f, m)
                if sm == slo:
                    lo = m
                else:
                    hi = m
            zs.append((lo + hi) / 2)
        x, sx = y, sy
    return zs


def jl(l, x):
    return mp.sqrt(mp.pi / (2 * x)) * mp.besselj(l + HALF, x)


def djl(l, x):
    return l * jl(l, x) / x - jl(l + 1, x)


def neumann_zeros(l, xmax):
    zs = zeros(lambda x: djl(l, x), mp.mpf(1) / 10, xmax)
    # completeness: interlacing with the Dirichlet zeros of j_l (l=0: d_k < n_k < d_{k+1})
    ds = [mp.besseljzero(l + HALF, k) for k in range(1, len(zs) + 3)]
    for k, n in enumerate(zs):
        if l == 0:
            ok = ds[k] < n < ds[k + 1]
        else:
            ok = (n < ds[k]) and (k == 0 or ds[k - 1] < n)
        assert ok, f"interlacing fails l={l} k={k}"
    return zs


def finite_zeros(l, U):
    nu = l + HALF

    def Hf(u):
        w = mp.sqrt(U ** 2 - u ** 2)
        return u * mp.besselj(nu - 1, u) * mp.besselk(nu, w) + w * mp.besselk(nu - 1, w) * mp.besselj(nu, u)
    zs = zeros(Hf, mp.mpf(1) / 20, U - mp.mpf(1) / 1000)
    if l == 0:
        cnt = sum(1 for k in range(1, 40) if (k - HALF) * mp.pi < U)
    else:
        cnt = sum(1 for k in range(1, 40) if mp.besseljzero(l - HALF, k) < U)
    return zs, cnt


def score(lv, cmax=184):
    tot = sum(d for _, d in lv)
    cum, gaps = 0, []
    for i, (e, d) in enumerate(lv[:-1]):
        cum += d
        if cum > cmax:
            break
        gaps.append((lv[i + 1][0] - e, cum))
    top = sorted(gaps, key=lambda g: -g[0])[:7]
    cl = sorted(c for _, c in top)
    return len(set(cl) & set(MAGIC)), cl, tot


def build(xs_by_l, A, C, cap):
    den = 2 * mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * mp.cbrt(mp.mpf(A))
    out = []
    for l, xs in xs_by_l.items():
        chans = [(HALF, 2)] if l == 0 else [(l + HALF, 2 * l + 2), (l - HALF, 2 * l)]
        for x in xs:
            e0 = x ** 2 / den
            for j, d in chans:
                ls = (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                out.append((e0 + C * ls, d))
    out.sort(key=lambda t: t[0])
    return out


def main():
    res = {}
    LM = 12
    NX = mp.mpf(18)
    neu = {l: neumann_zeros(l, NX) for l in range(LM + 1)}
    for A in (40, 100, 208):
        U = mp.sqrt((9 * mp.pi / 8) ** (mp.mpf(2) / 3) * mp.mpf(A) ** (mp.mpf(2) / 3))
        fin, cert = {}, {}
        for l in range(LM + 1):
            zs, cnt = finite_zeros(l, U)
            assert len(zs) == cnt, f"bound-state count fails A={A} l={l}: {len(zs)} vs {cnt}"
            fin[l] = zs
        for name, C in (("0", mp.mpf(0)), ("-(q-1)", -H), ("-(q-1)/2", -H / 2)):
            h, cl, tot = score(build(neu, A, C, NX))
            res[f"Neumann ball, A={A}, C={name}"] = dict(hits=h, closures=cl, filled_states=tot)
            h, cl, tot = score(build(fin, A, C, U))
            res[f"finite well, A={A}, C={name}"] = dict(hits=h, closures=cl, bound_states=tot, U=mp.nstr(U, 6))
    # EXPLORATORY (not preregistered): sensitivity of the A = 208 finite-well result to the depth
    sens = {}
    U0 = mp.sqrt((9 * mp.pi / 8) ** (mp.mpf(2) / 3) * mp.mpf(208) ** (mp.mpf(2) / 3))
    for fac in ("0.8", "0.9", "1.0", "1.1", "1.2"):
        U = U0 * mp.sqrt(mp.mpf(fac))
        fin = {}
        for l in range(LM + 1):
            zs, cnt = finite_zeros(l, U)
            assert len(zs) == cnt
            fin[l] = zs
        for name, C in (("-(q-1)", -H), ("-(q-1)/2", -H / 2)):
            h, cl, tot = score(build(fin, 208, C, U))
            sens[f"depth x{fac}, C={name}"] = dict(hits=h, closures=cl, bound_states=tot)
    res["EXPLORATORY depth sensitivity, A=208"] = sens
    print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
    (HERE / "result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
