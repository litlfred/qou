"""Exact isospin lifts of the strong cell indicators and their projected kernels (PREREGISTRATION.md).

Basis on k sites: bit i = 1 means proton (isospin down), 0 neutron (up). Everything is exact (Fraction).
"""
from __future__ import annotations
import itertools
from fractions import Fraction
from functools import lru_cache


def swap_state(x: int, i: int, j: int) -> int:
    bi, bj = (x >> i) & 1, (x >> j) & 1
    if bi == bj:
        return x
    return x ^ ((1 << i) | (1 << j))


def apply_perm_sum(vec: dict, k: int, pairs) -> dict:
    """sum over listed transpositions of P_ij applied to vec."""
    out: dict = {}
    for x, a in vec.items():
        for i, j in pairs:
            y = swap_state(x, i, j)
            out[y] = out.get(y, 0) + a
    return out


def t2_apply(vec: dict, k: int) -> dict:
    """T^2 = 3k/4 + sum_{i<j} P_ij - k(k-1)/4."""
    pairs = list(itertools.combinations(range(k), 2))
    out = apply_perm_sum(vec, k, pairs)
    c0 = Fraction(3 * k, 4) - Fraction(k * (k - 1), 4)
    for x, a in vec.items():
        out[x] = out.get(x, 0) + c0 * a
    return {x: a for x, a in out.items() if a != 0}


def lincomb(*terms):
    out: dict = {}
    for coef, v in terms:
        for x, a in v.items():
            out[x] = out.get(x, 0) + coef * a
    return {x: a for x, a in out.items() if a != 0}


def project_T(vec: dict, k: int, T2x2: int) -> dict:
    """Projector on total isospin T (T2x2 = 2T) by the Casimir polynomial, applied to vec."""
    tz = {sum(1 for i in range(k) if not (x >> i) & 1) - sum(1 for i in range(k) if (x >> i) & 1) for x in vec}
    tmax2 = k
    v = dict(vec)
    target = Fraction(T2x2 * (T2x2 + 2), 4)
    for t2 in range(tmax2 % 2, tmax2 + 1, 2):
        if t2 == T2x2:
            continue
        lam = Fraction(t2 * (t2 + 2), 4)
        v = lincomb((Fraction(1) / (target - lam), t2_apply(v, k)), (-lam / (target - lam), v))
    return v


@lru_cache(maxsize=None)
def cell_op(kind: str):
    """Row map O[x] = {y: coef} for the lifted operator on k sites."""
    if kind == "edge":
        k = 2
        op = {}
        for x in range(4):
            r = {x: Fraction(1)}
            y = swap_state(x, 0, 1)
            r[y] = r.get(y, 0) - 1
            op[x] = {a: b for a, b in r.items() if b != 0}
        return k, op
    if kind == "face":
        k = 3
        op = {}
        for x in range(8):
            sym = project_T({x: Fraction(1)}, 3, 3)
            r = lincomb((Fraction(3, 2), {x: Fraction(1)}), (Fraction(-3, 2), sym))
            op[x] = r
        return k, op
    if kind == "tet":
        k = 4
        op = {x: lincomb((Fraction(3), project_T({x: Fraction(1)}, 4, 0))) for x in range(16)}
        return k, op
    raise ValueError(kind)


def tet_on_sites(vec: dict, sites) -> dict:
    """apply 3 Pi_0 on the given 4 sites of a larger register."""
    _k, op = cell_op("tet")
    out: dict = {}
    for x, a in vec.items():
        loc = sum(((x >> s) & 1) << n for n, s in enumerate(sites))
        rest = x & ~sum(1 << s for s in sites)
        for y, b in op[loc].items():
            z = rest | sum(((y >> n) & 1) << s for n, s in enumerate(sites))
            out[z] = out.get(z, 0) + a * b
    return {x: a for x, a in out.items() if a != 0}


def hinge_row(x: int) -> dict:
    """Reading: 9 * 1/2 {Pi0(t1), Pi0(t2)} on 6 sites; t1 = (0,1,2,3), t2 = (0,1,4,5); = 1/2 {3Pi0, 3Pi0}."""
    t1, t2 = (0, 1, 2, 3), (0, 1, 4, 5)
    v = {x: Fraction(1)}
    a = tet_on_sites(tet_on_sites(v, t2), t1)
    b = tet_on_sites(tet_on_sites(v, t1), t2)
    return lincomb((Fraction(1, 2), a), (Fraction(1, 2), b))


def poly_mul(p, q):
    out = {}
    for i, a in p.items():
        for j, b in q.items():
            out[i + j] = out.get(i + j, 0) + a * b
    return {i: a for i, a in out.items() if a != 0}


@lru_cache(maxsize=None)
def one_minus_c2_pow(j: int):
    p = {0: Fraction(1)}
    for _ in range(j):
        p = poly_mul(p, {0: Fraction(1), 2: Fraction(-1)})
    return tuple(sorted(p.items()))


def kernel_from_row(x: int, row: dict, k: int) -> dict:
    """K(c) = sum_y O[x,y] R[y,x], R = r(beta)^{(x)k}, r = [[c,-s],[s,c]] in (neutron=up, proton=down)."""
    poly = {}
    for y, o in row.items():
        same = sign = flips = 0
        for i in range(k):
            xi, yi = (x >> i) & 1, (y >> i) & 1
            if xi == yi:
                same += 1
            else:
                flips += 1
                if xi == 1 and yi == 0:  # phi down (proton), psi up: r[up][down] = -s
                    sign += 1
        assert flips % 2 == 0
        base = {same: o * (-1) ** sign}
        poly_ = poly_mul(base, dict(one_minus_c2_pow(flips // 2)))
        for p, a in poly_.items():
            poly[p] = poly.get(p, 0) + a
    return {p: a for p, a in poly.items() if a != 0}


@lru_cache(maxsize=None)
def kernel(kind: str, x: int) -> tuple:
    if kind == "hinge":
        return tuple(sorted(kernel_from_row(x, hinge_row(x), 6).items()))
    k, op = cell_op(kind)
    return tuple(sorted(kernel_from_row(x, op[x], k).items()))


def diag(kind: str, x: int) -> Fraction:
    if kind == "hinge":
        return hinge_row(x).get(x, Fraction(0))
    _k, op = cell_op(kind)
    return op[x].get(x, Fraction(0))


@lru_cache(maxsize=None)
def projected_factor(kind: str, x: int, a: int, t2x2: int) -> Fraction:
    """(2T + A + 2) * int_0^1 c^{1 + 2T + A - k} K(c) dc, exact."""
    k = {"edge": 2, "face": 3, "tet": 4, "hinge": 6}[kind]
    tot = Fraction(0)
    for p, coef in kernel(kind, x):
        tot += coef / (p + 2 + t2x2 + a - k)
    return (t2x2 + a + 2) * tot
