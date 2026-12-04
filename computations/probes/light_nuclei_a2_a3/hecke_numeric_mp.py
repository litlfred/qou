"""Ocneanu trace evaluated at a point (h0, z0), mpmath at high precision (no float64).

Same recursion and letter convention as a3_bonds_generic_z_probe.trace / hecke_flint.trT, but the
coefficients are mpf numbers instead of polynomials in (h, z), and permutations are stored as
bytes. Use when the exact polynomial trace does not fit in memory (A = 5, four bonds: OOM at 14 GB).
Letters: ('S', i) = σ_i, ('I', i) = σ_i − h, ('A', i) = σ_i − h/2; σ² = hσ + 1; tr(x σ_n) = z tr(x).
"""
from __future__ import annotations

from mpmath import mp, mpf


def _to_mpf(x):
    """Exact Fraction / int / str -> mpf at the current mp.dps (set dps BEFORE calling)."""
    if hasattr(x, "numerator") and hasattr(x, "denominator"):
        return mpf(x.numerator) / mpf(x.denominator)
    return mpf(x)


class PointTrace:
    def __init__(self, h0, z0, dps=80):
        mp.dps = dps
        self.h = _to_mpf(h0)
        self.z = _to_mpf(z0)
        self.B = {"S": None, "I": -self.h, "A": -self.h / 2}
        self.cache = {}

    def _mul_T(self, x, i):
        out = {}
        h = self.h
        for w, c in x.items():
            up = w[i] < w[i + 1]
            l = bytearray(w)
            l[i], l[i + 1] = l[i + 1], l[i]
            u = bytes(l)
            out[u] = out.get(u, 0) + c
            if not up:
                out[w] = out.get(w, 0) + c * h
        return out

    def trT(self, w):
        """Ocneanu trace of the basis element T_w (w a bytes permutation)."""
        r = self.cache.get(w)
        if r is not None:
            return r
        n = len(w)
        if n == 1:
            r = mpf(1)
        elif w[-1] == n - 1:
            r = self.trT(w[:-1])
        else:
            p = w.index(n - 1)
            l = bytearray(w)
            for i in range(p, n - 1):
                l[i], l[i + 1] = l[i + 1], l[i]
            x = {bytes(l[:-1]): mpf(1)}
            for i in range(n - 3, p - 1, -1):
                x = self._mul_T(x, i)
            r = self.z * sum((c * self.trT(u) for u, c in x.items()), mpf(0))
        self.cache[w] = r
        return r

    def trace(self, n, letters):
        x = {bytes(range(n)): mpf(1)}
        for kind, i in letters:
            b = self.B[kind]
            out = {}
            for w, c in x.items():
                if b is not None:
                    out[w] = out.get(w, 0) + c * b
                up = w[i] < w[i + 1]
                l = bytearray(w)
                l[i], l[i + 1] = l[i + 1], l[i]
                u = bytes(l)
                out[u] = out.get(u, 0) + c
                if not up:
                    out[w] = out.get(w, 0) + c * self.h
            x = {w: c for w, c in out.items() if c != 0}
        return sum((c * self.trT(w) for w, c in x.items()), mpf(0))
