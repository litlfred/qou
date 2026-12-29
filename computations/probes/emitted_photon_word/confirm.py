#!/usr/bin/env python3
"""Exact check over ℤ[q] of the shortest hits, the class of γ(0,0,c), and the sign test S4.

For each word: B on the photon strands is computed with polynomial entries (each letter is scaled by q).
`b` is the part of B seen by qtr(· x), x in the image of H₃, in the basis 1, σ₀, σ₁, σ₀σ₁, σ₁σ₀.
"""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp
import numpy as np
from sympy import Poly, QQ, cancel, factor, symbols
from sympy.polys.matrices import DomainMatrix

_HERE = Path(__file__).resolve().parent
for _p in ("computations", "tools/qou-substrate/python"):
    sys.path.insert(0, str(_HERE.parents[2] / _p))

import qou_substrate.constants as C  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

from emitted_photon_word_probe import N, NUC_N, ROWS, Rep, vertices  # noqa: E402

q = symbols("q")
R = QQ[q]
F = QQ.frac_field(q)


class Exact(Rep):
    """The matrices of Rep, each multiplied by q, over any ring (`one`, `qv`)."""

    def __init__(self, qv, n, one, scale=True):
        super().__init__(2, n)
        self.qv, self.one, self.scale = qv, one, scale

    def gen(self, T, g):
        i, inv = (g, False) if g >= 0 else (-g - 1, True)
        same, diff, du, swap = self.idx[i]
        s = self.qv if self.scale else self.one        # common factor
        h = self.qv * self.qv - self.one if self.scale else self.qv - self.one / self.qv
        out = np.empty_like(T)
        out[same] = T[same] * (s * self.qv)
        out[diff] = T[swap[diff]] * s
        out[du] = out[du] + T[du] * h
        return out - T * h if inv else out


def eye(n, one):
    out = np.empty((n, n), dtype=object)
    out[:] = one - one
    for i in range(n):
        out[i, i] = one
    return out


def neutral_part(word):
    """The nonzero rows of (qtr(B x_a))_a, and whether B itself is invariant."""
    Q, one = R(q), R(1)
    rep = Exact(Q, N, one)
    T = eye(128, one)[:, [(n << 4) | t for n in NUC_N for t in range(8)]]
    T = rep.word(T, word + (0, -2) * 3)
    B = T[ROWS].reshape(3, 8, 3, 8).transpose(0, 2, 1, 3).reshape(9, 8, 8)
    small = Exact(F(q), 3, F(1), scale=False)
    X = [small.word(eye(8, F(1)), w) for w in [(), (0,), (1,), (0, 1), (1, 0)]]
    K = [F(q) ** (3 - 2 * bin(s).count("1")) for s in range(8)]

    def qtr(m):
        return sum((m[s, s] * K[s] for s in range(8)), F(0))

    gram = DomainMatrix([[qtr(a.dot(b)) for b in X] for a in X], (5, 5), F).inv().to_Matrix()
    rows, invariant = [], True
    for b in B:
        if not any(x != 0 for x in b.flat):
            continue
        bf = np.vectorize(lambda x: F.convert(x, R), otypes=[object])(b)
        t = [F.to_sympy(qtr(bf.dot(x))) for x in X]
        c = [cancel(sum(gram[i, j] * t[j] for j in range(5))) for i in range(5)]
        rows.append(c)
        el = sum((x * F.from_sympy(ci) for ci, x in zip(c, X)), eye(8, F(1)) * F(0))
        invariant &= not any(x != 0 for x in (el - bf).flat)
    return rows, invariant


def characters(word):
    """χ_λ for the two-row shapes of 7 at the pinned q₀ (70 digits)."""
    with mp.workdps(70):
        rep = Exact(C.q_at(70), N, mp.mpf(1), scale=False)
        M = rep.word(eye(128, mp.mpf(1)), word + (0, -2) * 3)
        tr = [mp.fsum(M[s, s] for s in range(128) if bin(s).count("1") == k) for k in range(4)]
        chi = [tr[0]] + [tr[k] - tr[k - 1] for k in range(1, 4)]
        return {f"({7 - k},{k})": mp.nstr(c, 20) for k, c in enumerate(chi)}


if __name__ == "__main__":
    out = {}
    for name in sys.argv[1:]:
        w = sum((vertices(True)[v] for v in name.split()), ())
        rows, inv = neutral_part(w)
        ref = next(r for r in rows if r[0] != 0)
        same = all(cancel(r[k] * ref[0] - ref[k] * r[0]) == 0 for r in rows for k in range(5))
        c = [factor(cancel(x / ref[0])) for x in ref]
        h = q - 1 / q
        phi = [factor(cancel(c[1] + h * c[3])), c[2], c[3]]
        out[name] = {"nonzero entries": len(rows), "B invariant": inv, "one photon for all entries": same,
                     "coefficient of s1 s0": str(c[4]), "phi0, phi1, phi01": [str(x) for x in phi],
                     "characters at q0": characters(w)}
        print(name, out[name], flush=True)
    wb = WitnessBuilder("confirm", output_dir=_HERE)
    wb.set_description("Exact check of three neutral-part hits over Z[q], and their characters at the pinned q0.")
    wb.add_data("results", out)
    wb.save({"q0Anchor": "proton"})
