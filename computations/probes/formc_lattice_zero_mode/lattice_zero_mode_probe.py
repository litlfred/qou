#!/usr/bin/env python3
"""Lattice zero-mode check of the Form C plane Bose sum (bean qou-l4t2).

Recipe: docs/audits/2026-12-19-qou-l4t2-lattice-zero-mode-preregistration.md
(7384bb819, amendment A1 7fbe3350b), committed before this script was run.
No measured value is used; nothing is selected or ranked.

    S_L(x; s) = sum_{N>=1} (1/N)(1 - e^{-Nx}) s^2 J_L(N s),
    J_L(t)    = int_{[-pi,pi]^2} exp(-t g_L(u)) d^2u,
    continuum S_c(x) = 2 pi (zeta(3) - Li3(e^{-x})).

Symbols g_L: naive sqrt(sin^2 u1 + sin^2 u2); Wilson r = 1
sqrt(sin^2 u1 + sin^2 u2 + (2 - cos u1 - cos u2)^2); root
sqrt(sin^2 u1 + sin^2 u2 + h^2/2), h = 2 sinh(x/2).

Arithmetic: mpmath, 30 dps quadrature, 80 dps polylogarithms. No float64.
"""
from __future__ import annotations

import json
import sys
import time
from multiprocessing import Pool
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "computations", ROOT / "computations" / "substrate",
          ROOT / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))

from qou_substrate.constants import Q_50_DIGIT_STR, q_at  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

QDPS, PDPS = 30, 80
T_STAR = 400
S_GRID = [2, 4, 8, 16, 32]
T0 = time.time()


def log(msg):
    print(f"[{time.time() - T0:7.1f}s] {msg}", flush=True)


# ------------------------------------------------- symbols and their jets
U1, U2, R, TH = sp.symbols("u1 u2 r theta", real=True)
G2 = {
    "naive": sp.sin(U1)**2 + sp.sin(U2)**2,
    "wilson": sp.sin(U1)**2 + sp.sin(U2)**2 + (2 - sp.cos(U1) - sp.cos(U2))**2,
    "root": sp.sin(U1)**2 + sp.sin(U2)**2,          # + h^2/2, a constant
}
MINIMA = {"naive": [(0, 0), (0, sp.pi), (sp.pi, 0), (sp.pi, sp.pi)],
          "wilson": [(0, 0)],
          "root": [(0, 0), (0, sp.pi), (sp.pi, 0), (sp.pi, sp.pi)]}


def jet(name):
    """n_z and the mean B over theta of the r^4 coefficient of g^2 at each minimum."""
    bs = []
    for a, b in MINIMA[name]:
        e = G2[name].subs({U1: a + R * sp.cos(TH), U2: b + R * sp.sin(TH)})
        ser = sp.series(e, R, 0, 5).removeO()
        c2 = sp.simplify(ser.coeff(R, 2))
        c4 = sp.simplify(ser.coeff(R, 4))
        assert sp.simplify(c2 - 1) == 0, (name, a, b, c2)
        bs.append(sp.simplify(sp.integrate(c4, (TH, 0, 2 * sp.pi)) / (2 * sp.pi)))
    assert all(sp.simplify(x - bs[0]) == 0 for x in bs)
    return len(bs), bs[0]


# ---------------------------------------------------------- quadratures
def J_sub(t, c):
    """naive (c = 0) / root (c = h^2/2): exact subordination, 1D."""
    mp.mp.dps = QDPS
    t, c = mp.mpf(t), mp.mpf(c)
    I = lambda s: 2 * mp.pi * mp.exp(-s / 2) * mp.besseli(0, s / 2)
    f = lambda s: s**(-mp.mpf(3) / 2) * mp.exp(-t**2 / (4 * s) - s * c) * I(s)**2
    return t / (2 * mp.sqrt(mp.pi)) * mp.quad(f, [0, t**2 / 8, t**2 / 4, t**2, mp.inf])


def J_2d(t, which):
    mp.mp.dps = QDPS
    t = mp.mpf(t)
    if which == "wilson":
        g = lambda a, b: mp.sqrt(mp.sin(a)**2 + mp.sin(b)**2 + (2 - mp.cos(a) - mp.cos(b))**2)
    else:
        g = lambda a, b: mp.sqrt(mp.sin(a)**2 + mp.sin(b)**2)
    f = lambda a, b: mp.exp(-t * g(a, b))
    return 4 * mp.quad(f, [0, mp.pi / 2, mp.pi], [0, mp.pi / 2, mp.pi])


def job(args):
    kind, t, c = args
    v = J_2d(t, "wilson") if kind == "wilson" else J_sub(t, c)
    return (kind, str(t), str(c), str(v))


# --------------------------------------------------------------- sums
def tail(nz, B, m, s, x, nstar):
    """sum_{N>=nstar} (1/N)(1-e^{-Nx}) s^2 J_tail(N s), exact in polylogs."""
    mp.mp.dps = PDPS
    mu = s * m

    def P(k):
        full = mp.polylog(k, mp.exp(-mu)) - mp.polylog(k, mp.exp(-mu - x)) if mu > 0 \
            else mp.zeta(k) - mp.polylog(k, mp.exp(-x))
        part = mp.fsum(mp.exp(-n * mu) * (1 - mp.exp(-n * x)) / mp.mpf(n)**k
                       for n in range(1, nstar))
        return full - part

    return nz * (2 * mp.pi * P(3) + 2 * mp.pi * mu * P(2)
                 - mp.pi * B * (8 * m**2 * P(3) + 24 * m / s * P(4) + 24 / s**2 * P(5)))


def S_lat(Jvals, nz, B, m, s, x):
    mp.mp.dps = PDPS
    nstar = -(-T_STAR // s)
    head = mp.fsum((1 - mp.exp(-n * x)) / n * s**2 * Jvals[n] for n in range(1, nstar))
    return head + tail(nz, B, m, s, x, nstar)


def S_c(x):
    mp.mp.dps = PDPS
    return 2 * mp.pi * (mp.zeta(3) - mp.polylog(3, mp.exp(-x)))


def D(Sfun, x):
    return (3 * Sfun(2 * x) - 2 * Sfun(x) - Sfun(4 * x)) / x**2


def main():
    mp.mp.dps = PDPS
    q0 = q_at(PDPS)
    x0 = 2 * mp.log(q0)
    xg = [mp.mpf(1), mp.mpf(1) / 4, mp.mpf(1) / 16, mp.mpf(1) / 64]
    xl3 = [mp.mpf(2)**(-k) for k in range(4, 15)]
    xall = sorted(set(xg + [x0] + [c * x for x in xl3 for c in (1, 2, 4)]))
    jets = {k: jet(k) for k in G2}
    log(f"jets {jets}")

    # quadrature jobs
    tasks = []
    for s in S_GRID:
        nstar = -(-T_STAR // s)
        for n in range(1, nstar):
            tasks.append(("naive", n * s, 0))
            tasks.append(("wilson", n * s, 0))
            for x in xall:
                h = 2 * mp.sinh(x / 2)
                tasks.append(("root", n * s, mp.nstr(h**2 / 2, 40)))
    # tail checks at t = 100, 400
    for t in (100, 400):
        tasks.append(("naive", t, 0))
        tasks.append(("wilson", t, 0))
    tasks = sorted(set((k, int(t), str(c)) for k, t, c in tasks), key=lambda z: -z[1])
    log(f"{len(tasks)} quadratures")
    with Pool(4) as pool:
        res = {}
        for i, (k, t, c, v) in enumerate(pool.imap_unordered(job, tasks, chunksize=4)):
            res[(k, int(t), c)] = mp.mpf(v)
            if i % 200 == 0:
                log(f"  {i}/{len(tasks)}")
    mp.mp.dps = PDPS

    def Jtail(name, t, m=mp.mpf(0)):
        nz, B = jets[name]
        B = mp.mpf(sp.Rational(B).p) / sp.Rational(B).q
        return nz * (2 * mp.pi * mp.exp(-t * m) * (1 + t * m) / t**2
                     - mp.pi * t * B * mp.exp(-t * m) * (8 * m**2 / t**3 + 24 * m / t**4 + 24 / t**5))

    tailcheck = {f"{k} t={t}": {"quad": mp.nstr(res[(k, t, '0')], 25),
                                "expansion": mp.nstr(Jtail(k, mp.mpf(t)), 25),
                                "rel_diff": mp.nstr(res[(k, t, '0')] / Jtail(k, mp.mpf(t)) - 1, 5)}
                 for k in ("naive", "wilson") for t in (100, 400)}

    def Sfun(name, s):
        nz, B = jets[name]
        B = mp.mpf(sp.Rational(B).p) / sp.Rational(B).q
        nstar = -(-T_STAR // s)

        def f(x):
            if name == "root":
                h = 2 * mp.sinh(x / 2)
                c = mp.nstr(h**2 / 2, 40)
                m = h / mp.sqrt(2)
            else:
                c, m = "0", mp.mpf(0)
            Jv = {n: res[(name, n * s, c)] for n in range(1, nstar)}
            return S_lat(Jv, nz, B, m, s, x)
        return f

    out_grid, l3 = {}, {}
    for name in ("naive", "wilson", "root"):
        for s in S_GRID:
            f = Sfun(name, s)
            for x in xg + [x0]:
                lab = "x0" if x == x0 else mp.nstr(x, 6)
                out_grid[f"{name} s={s} x={lab}"] = {
                    "S": mp.nstr(f(x), 30), "ratio_to_continuum": mp.nstr(f(x) / S_c(x), 20)}
            l3[f"{name} s={s}"] = [mp.nstr(D(f, x), 20) for x in xl3]
    l3["continuum"] = [mp.nstr(D(S_c, x), 20) for x in xl3]
    # IR closed form for the root row (per minimum, times n_z = 4)
    ir = {}
    for s in S_GRID:
        for x in xg + [x0]:
            h = 2 * mp.sinh(x / 2)
            mu = s * h / mp.sqrt(2)
            irv = 4 * 2 * mp.pi * (mp.polylog(3, mp.exp(-mu)) - mp.polylog(3, mp.exp(-mu - x))
                                   + mu * (mp.polylog(2, mp.exp(-mu)) - mp.polylog(2, mp.exp(-mu - x))))
            full = Sfun("root", s)(x)
            lab = "x0" if x == x0 else mp.nstr(x, 6)
            ir[f"s={s} x={lab}"] = {"IR_closed_form": mp.nstr(irv, 25),
                                     "full_over_IR": mp.nstr(full / irv, 20)}
    out = {
        "computation": "lattice zero-mode check of the Form C plane Bose sum (qou-l4t2)",
        "scriptFile": "computations/probes/formc_lattice_zero_mode/lattice_zero_mode_probe.py",
        "recipe": "docs/audits/2026-12-19-qou-l4t2-lattice-zero-mode-preregistration.md "
                  "(7384bb819, amendment A1 7fbe3350b)",
        "beans": ["qou-l4t2"],
        "q0Anchor": "proton",
        "q0Value": Q_50_DIGIT_STR,
        "x0": mp.nstr(x0, 40),
        "jets_nz_Bbar": {k: [v[0], str(v[1])] for k, v in jets.items()},
        "tail_check": tailcheck,
        "grid": out_grid,
        "continuum": {("x0" if x == x0 else mp.nstr(x, 6)): mp.nstr(S_c(x), 30) for x in xg + [x0]},
        "L3_D_over_x2": {"x": [mp.nstr(x, 10) for x in xl3], **l3},
        "L4_root_IR": ir,
        "wall_seconds": int(time.time() - T0),
    }
    (HERE / "lattice-zero-mode.witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    log("done")


if __name__ == "__main__":
    main()
