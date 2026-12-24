"""Exact face-centred cubic lattice Green function at the band edge (Watson integral).

Normalisation (Asad arXiv:1210.4725, w = 3):

    G(l, m, n) = (1/pi^3) int_[0,pi]^3 cos(l a) cos(m b) cos(n c)
                 / (3 - cos a cos b - cos b cos c - cos c cos a) da db dc,

so that 12 G(r) - sum_{e in N_12} G(r + e) = 4 delta_{r,0}, and
G(0,0,0) = (sqrt 3 / pi^2) K(k)^2 with k = (sqrt 3 - 1) / (2 sqrt 2) (Watson 1939).

Every lattice value is r1 * G0 + r2 / (pi^2 G0) + r3 with rational r_i (Joyce 1998,
Joyce-Delves-Zucker 2003, Asad 2012). This module computes the r_i exactly over Q.

Derivation. Let H(r) = (1/pi^3) int cos(...) / (3 - lambda)^2, defined up to an additive
constant (it diverges at the band edge by an r-independent amount; every relation below
is invariant under H -> H + const, so we fix H(0) = 0). Integrating
d/dk_i [ e^{i k.r} / (3 - lambda(k)) ] over the torus, with
lambda = (1/4) sum_{e in N_12} e^{i k.e}, gives, for each i in {1, 2, 3},

    (D_i)   4 r_i G(r) + sum_{e in N_12} e_i H(r + e) = 0,

and H obeys its own Poisson equation

    (P_H)   12 H(r) - sum_e H(r + e) = 4 G(r).

Together with (P_G) 12 G(r) - sum_e G(r + e) = 4 delta_{r,0}, the system on the box
max|r_i| <= L determines every site with max|r_i| < L from the two seeds G(0,0,0) and
G(2,0,0) (measured: the only undetermined values lie on the outer face). This plays the
role of the Inoue (1974) / Morita (1975) relations, without needing G(2,2,0) as a seed.
G(2,0,0) = -G0/3 + 1/(pi^2 G0) (Asad eq. 11-12, n = 1).

Checks carried by the probe that uses this module: (P_G) holds exactly over Q on every
returned site; the axis values agree exactly with Asad's three-term recurrence
(2n+1) U_{n+1} - 12 n U_n - 3 (2n-1) U_{n-1} = 0; and the values agree with an
independent 110 x 220 polar Gauss-Legendre quadrature to < 1e-100 at all 489 sites with
max|r_i| <= 16 (measured 2026-12-04, `--reference-quadrature`).
"""

from __future__ import annotations

from fractions import Fraction
from itertools import product

import mpmath as mp
from mpmath import mpf

FCC_NN_12: list[tuple[int, int, int]] = [
    v for v in product((-1, 0, 1), repeat=3) if abs(v[0]) + abs(v[1]) + abs(v[2]) == 2
]

Triple = tuple[Fraction, Fraction, Fraction]


def _rep(x: tuple[int, int, int]) -> tuple[int, int, int]:
    a, b, c = sorted((abs(x[0]), abs(x[1]), abs(x[2])), reverse=True)
    return (a, b, c)


def exact_fcc_green_table(max_coord: int) -> dict[tuple[int, int, int], Triple]:
    """Return {(l, m, n): (r1, r2, r3)} for l >= m >= n >= 0, l + m + n even, l <= max_coord,
    with G(l, m, n) = r1 G0 + r2 / (pi^2 G0) + r3 exactly."""
    box = max_coord + 1
    reps = sorted(
        {_rep(x) for x in product(range(box + 1), repeat=3) if sum(x) % 2 == 0}
    )
    seeds = {("G", (0, 0, 0)): 0, ("G", (2, 0, 0)): 1}
    gauge = ("H", (0, 0, 0))

    rows: list[tuple[dict, list[Fraction]]] = []

    def emit(coef: dict, rhs_const: int) -> None:
        rhs = [Fraction(0), Fraction(0), Fraction(rhs_const)]  # coeffs of (G0, G200, 1)
        d: dict = {}
        for k, v in coef.items():
            if v == 0 or k == gauge:
                continue
            if k in seeds:
                rhs[seeds[k]] -= v
            else:
                d[k] = d.get(k, Fraction(0)) + v
        d = {k: v for k, v in d.items() if v}
        rows.append((d, rhs))

    for x in reps:
        nb = [(x[0] + e[0], x[1] + e[1], x[2] + e[2]) for e in FCC_NN_12]
        if max(max(abs(t) for t in y) for y in nb) > box:
            continue
        c: dict = {("G", x): Fraction(12)}
        for y in nb:
            c[("G", _rep(y))] = c.get(("G", _rep(y)), Fraction(0)) - 1
        emit(c, 4 if x == (0, 0, 0) else 0)
        c = {("H", x): Fraction(12)}
        for y in nb:
            c[("H", _rep(y))] = c.get(("H", _rep(y)), Fraction(0)) - 1
        c[("G", x)] = c.get(("G", x), Fraction(0)) - 4
        emit(c, 0)
        for i in range(3):
            c = {("G", x): Fraction(4 * x[i])}
            for e, y in zip(FCC_NN_12, nb):
                if e[i]:
                    c[("H", _rep(y))] = c.get(("H", _rep(y)), Fraction(0)) + e[i]
            emit(c, 0)

    def order(k):
        t, r = k
        return (r[0], r[1], r[2], t)

    piv: dict = {}
    for d, rhs in rows:
        d = dict(d)
        rhs = list(rhs)
        while True:
            hit = next((k for k in d if k in piv), None)
            if hit is None:
                break
            f = d[hit]
            pd, pr = piv[hit]
            for kk, vv in pd.items():
                nv = d.get(kk, 0) - f * vv
                if nv:
                    d[kk] = nv
                else:
                    d.pop(kk, None)
            rhs = [a - f * b for a, b in zip(rhs, pr)]
        if not d:
            if any(rhs):
                raise ArithmeticError("inconsistent FCC Green system")
            continue
        p = max(d, key=order)
        f = d[p]
        d = {k: v / f for k, v in d.items()}
        rhs = [a / f for a in rhs]
        for k, (pd, pr) in piv.items():
            if p in pd:
                g = pd[p]
                for kk, vv in d.items():
                    nv = pd.get(kk, 0) - g * vv
                    if nv:
                        pd[kk] = nv
                    else:
                        pd.pop(kk, None)
                piv[k] = (pd, [a - g * b for a, b in zip(pr, rhs)])
        piv[p] = (d, rhs)

    # (G0, G200, 1) coefficients -> (G0, 1/(pi^2 G0), 1) with G200 = -G0/3 + 1/(pi^2 G0)
    def to_triple(v: list[Fraction]) -> Triple:
        return (v[0] - v[1] / 3, v[1], v[2])

    out: dict[tuple[int, int, int], Triple] = {
        (0, 0, 0): (Fraction(1), Fraction(0), Fraction(0)),
        (2, 0, 0): (Fraction(-1, 3), Fraction(1), Fraction(0)),
    }
    for k, (d, rhs) in piv.items():
        if k[0] == "G" and len(d) == 1 and k[1][0] <= max_coord:
            out[k[1]] = to_triple(rhs)
    missing = [r for r in reps if r[0] <= max_coord and r not in out]
    if missing:
        raise ArithmeticError(f"undetermined FCC sites: {missing[:5]}")
    return out


def poisson_residual_exact(table: dict[tuple[int, int, int], Triple]) -> int:
    """Number of sites (all neighbours in table) where 12 G - sum G != 4 delta over Q."""
    bad = 0
    for x in table:
        nb = [_rep((x[0] + e[0], x[1] + e[1], x[2] + e[2])) for e in FCC_NN_12]
        if not all(y in table for y in nb):
            continue
        res = [12 * table[x][j] - sum(table[y][j] for y in nb) for j in range(3)]
        # The delta sits in the constant slot: 12 G0 - 12 G(1,1,0) = 4, G(1,1,0) = G0 - 1/3.
        want = [Fraction(0), Fraction(0), Fraction(4) if x == (0, 0, 0) else Fraction(0)]
        if res != want:
            bad += 1
    return bad


def asad_axis_triple(n: int) -> Triple:
    """G(2n, 0, 0) from Asad (arXiv:1210.4725) eq. 11-12, as (r1, r2, r3)."""
    u1 = [Fraction(1), Fraction(1)]
    u2 = [Fraction(0), Fraction(1)]
    for k in range(1, n):
        for u in (u1, u2):
            u.append((12 * k * u[k] + 3 * (2 * k - 1) * u[k - 1]) / (2 * k + 1))
    sign = 1 if n % 2 == 0 else -1
    return (
        sign * u1[n] ** 2 / Fraction(3) ** n,
        -sign * u2[n] ** 2 * Fraction(3) / Fraction(3) ** n,
        Fraction(0),
    )


class WatsonFccExactEvaluator:
    """Drop-in replacement for the polar-quadrature evaluator: I_FCC(l, m, n) from the exact
    rational table, evaluated at the active mpmath precision plus a guard for the
    cancellation between the (large) rational coefficients."""

    def __init__(self, max_coord: int = 16) -> None:
        self.max_coord = max_coord
        self.table = exact_fcc_green_table(max_coord)
        height = max(
            max(abs(c.numerator), c.denominator) for t in self.table.values() for c in t
        )
        self.guard_digits = len(str(height)) + 10
        with mp.workdps(mp.mp.dps + self.guard_digits):
            one, two = mpf(1), mpf(2)
            k3 = (mp.sqrt(mpf(3)) - one) / (two * mp.sqrt(two))
            kk = mp.ellipk(k3**2)
            g0 = (mp.sqrt(mpf(3)) / (mp.pi**2)) * kk**2
            self._g0_hi = g0
            self._inv_hi = one / (mp.pi**2 * g0)
        self.k3 = +k3
        self.K_k3 = +kk
        self.I_exact_000 = +self._g0_hi
        self.I_exact_110 = self.I_exact_000 - mpf(1) / mpf(3)
        self._cache: dict[tuple[int, int, int], mpf] = {}

    def I_fcc(self, dx: int, dy: int, dz: int) -> mpf:
        key = _rep((dx, dy, dz))
        if sum(key) % 2:
            raise ValueError(f"({dx}, {dy}, {dz}) is not in D_3 (odd sum)")
        if key[0] > self.max_coord:
            raise ValueError(f"coordinate {key[0]} exceeds max_coord={self.max_coord}")
        if key not in self._cache:
            r1, r2, r3 = self.table[key]
            with mp.workdps(mp.mp.dps + self.guard_digits):
                val = (
                    mpf(r1.numerator) / r1.denominator * self._g0_hi
                    + mpf(r2.numerator) / r2.denominator * self._inv_hi
                    + mpf(r3.numerator) / r3.denominator
                )
            self._cache[key] = +val
        return self._cache[key]
