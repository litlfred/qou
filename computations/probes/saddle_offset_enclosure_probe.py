#!/usr/bin/env python3
"""saddle_offset_enclosure_probe.py — the 5₂ offset o(q) = c⁺ − c⁻ evaluated as
convergent sums at the two ends of its rational cut (bean qou-sdx1).

Preregistration: docs/audits/2026-12-07-sdx1-offset-enclosure-prereg.md (committed first).
Towers, c-slots and sandwiches as in qbeta_g3_5two_stokes_sandwich.py, but evaluated
analytically at a rational q with mpmath (100 digits), not as truncated q-series.
"""
from __future__ import annotations

import importlib.util
import sys
from fractions import Fraction as Fr
from pathlib import Path

import mpmath as mp

mp.mp.dps = 100
_HERE = Path(__file__).resolve().parent

L_P = [[0, 1, 0], [0, 1, 1], [-1, 0, 0]]
R_P = [[0, 0, -1], [1, 1, 0], [0, 1, 0]]
L_M = [[0, 3, -1], [0, -1, 0], [1, 0, 0]]
R_M = [[0, 0, 1], [3, -1, 0], [-1, 0, 0]]
J2M = [[0, 0, 1], [0, -2, 0], [1, 0, 0]]


def poch(q, n):
    p = mp.mpf(1)
    for j in range(1, n + 1):
        p *= 1 - q ** j
    return p


def E(q, l, n, S):
    return mp.fsum(mp.mpf(s) ** (l - 1) * q ** (s * (n + 1)) / (1 - q ** s)
                   for s in range(1, S + 1))


def tower(q, eps, k, m, N, S):
    e2hat = E(q, 2, 0, S)
    a, b = (mp.mpf(1) / 6, -4) if eps == 1 else (mp.mpf(1) / 12, -2)
    cslot = a + b * e2hat
    tot = mp.mpf(0)
    for n in range(N + 1):
        if eps == 1:
            w = q ** (n * (n + 1) + n * m) / poch(q, n) ** 3
            base = 1 + 2 * n + m
        else:
            w = (-1) ** n * q ** (mp.mpf(n * (n + 1)) / 2 + n * m) / poch(q, n) ** 3
            base = mp.mpf(1) / 2 + n + m
        p1 = base - 3 * E(q, 1, n, S)
        P = [mp.mpf(1), p1, p1 * p1 - 3 * E(q, 2, n, S)][k]
        if k == 2:
            P -= cslot
        tot += w * P
    return tot


def offset(q, N=30, S=400):
    W = [[tower(q, 1, 2, m, N, S), tower(q, 1, 1, m, N, S), tower(q, 1, 0, m, N, S)]
         for m in (-1, 0, 1)]
    Wi = [[tower(q, -1, 2, -m, N, S), -tower(q, -1, 1, -m, N, S), tower(q, -1, 0, -m, N, S)]
          for m in (-1, 0, 1)]
    M = lambda A, B: mp.matrix(A) * mp.matrix(B)
    T = lambda A: mp.matrix(A).T
    Sp = M(L_P, M(Wi, M(J2M, M(T(W), R_P)))) / 2
    Sm = M(L_M, M(W, M(J2M, M(T(Wi), R_M)))) / 2
    return Sp[0, 1] - Sm[0, 2]


def series_coeffs():
    spec = importlib.util.spec_from_file_location("p", _HERE / "saddle_offset_zero_location_probe.py")
    sys.argv = [sys.argv[0]]
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    _, _, o = mod.build_offset_series()
    return o


def main() -> int:
    lo, hi = mp.mpf(893108) / 10 ** 7, mp.mpf(893109) / 10 ** 7
    poly18 = [1, -9, -28, 25, 126, 224, 107, -255, -926, -1778, -2247, -1888, 150, 4365,
              11238, 19435, 27648, 31929, 27844]
    ok = True
    for name, q in (("cutLo", lo), ("cutHi", hi)):
        full = offset(q)
        trunc = offset(q, N=4, S=14)
        p18 = mp.fsum(c * q ** k for k, c in enumerate(poly18))
        print(f"{name}: o = {mp.nstr(full, 30)}")
        print(f"   |o - o18| = {mp.nstr(abs(full - p18), 5)}   (E1 < 1e-12)")
        print(f"   |o - o(N<=4,S<=14)| = {mp.nstr(abs(full - trunc), 5)}   (E2 < 1e-10)")
        ok &= abs(full - p18) < mp.mpf(10) ** -12 and abs(full - trunc) < mp.mpf(10) ** -10
        ok &= (full > 0) if name == "cutLo" else (full < 0)
    print("E1/E2:", "PASS" if ok else "MISS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
