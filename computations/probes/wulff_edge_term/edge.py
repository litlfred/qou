#!/usr/bin/env python3
"""Edge term of the lowest-energy lattice shape for the production cell energy at N = Z (PREREGISTRATION.md)."""
from __future__ import annotations

import itertools
import json
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bulk_volume_term"))
import bulk_volume as V  # noqa: E402
import mpmath as mp  # noqa: E402
import surface_exact as S  # noqa: E402

W = V.weights()
BULK = (2 * W["like"] + 4 * W["pair"]) / W["n2"] + (8 * W["face"] + 2 * W["tet"] + 6 * W["hinge"] + W["oct"]) / 4
BALL = [u for u in S.BALL if u != (0, 0, 0)]


@lru_cache(None)
def site_energy(mask):
    pat = tuple(sorted([u for i, u in enumerate(BALL) if mask >> i & 1] + [(0, 0, 0)]))
    return V.energy({k: mp.mpf(c.numerator) / c.denominator for k, c in S.site_cells(pat).items()}, W)


def deficit(pts):
    s, cnt = set(pts), {}
    for x, y, z in pts:
        m = 0
        for i, (a, b, c) in enumerate(BALL):
            if (x + a, y + b, z + c) in s:
                m |= 1 << i
        cnt[m] = cnt.get(m, 0) + 1
    return mp.fsum(c * (BULK - site_energy(m)) for m, c in cnt.items())


def shape(n, a, b, keep=lambda p: True):
    return [(x, y, z) for x in range(-a, a + 1) for y in range(-a, a + 1) for z in range(-b, b + 1)
            if (x + y + z) % 2 == 0 and abs(x) + abs(y) + abs(z) <= n and keep((x, y, z))]


MON = [(2, 0, 0), (0, 2, 0), (0, 0, 2), (1, 1, 0), (1, 0, 1), (0, 1, 1), (1, 0, 0), (0, 1, 0), (0, 0, 1), (0, 0, 0)]
MON3 = [m for m in itertools.product(range(4), repeat=3) if sum(m) <= 3]


def solve(mons, pts, val):
    M = mp.matrix([[mp.mpf(1) * p[0] ** m[0] * p[1] ** m[1] * p[2] ** m[2] for m in mons] for p in pts])
    return mp.lu_solve(M, mp.matrix(val))


def ev(mons, c, p):
    return mp.fsum(c[i] * mp.mpf(p[0]) ** m[0] * mp.mpf(p[1]) ** m[1] * mp.mpf(p[2]) ** m[2] for i, m in enumerate(mons))


def pick(mons, cand):
    """A subset of the candidates on which the monomials are independent (greedy elimination)."""
    rows, out = [], []
    for p in cand:
        r = [mp.mpf(p[0] ** m[0] * p[1] ** m[1] * p[2] ** m[2]) for m in mons]
        for q, j in rows:
            f = r[j] / q[j]
            r = [x - f * y for x, y in zip(r, q)]
        j = max(range(len(r)), key=lambda i: abs(r[i]))
        if abs(r[j]) > mp.mpf(10) ** -20:
            rows.append((r, j))
            out.append(p)
        if len(out) == len(mons):
            break
    return out


def big(g, ns):
    """Shapes all of whose edges have length at least g."""
    return [(n, a, b) for n in ns for a in range(n) for b in range(n)
            if min(n - a, n - b, 2 * a - n, a + b - n) >= g]


def fit_sharp():
    """The deficit of the sharp polyhedra as a polynomial, with the worst error on shapes not used."""
    cand = big(3, range(14, 26, 2))
    P = pick(MON, cand)
    c = solve(MON, P, [deficit(shape(*p)) for p in P])
    rest = [p for p in cand if p not in P][::29]
    return c, max(abs(ev(MON, c, p) - deficit(shape(*p))) for p in rest), len(rest)


def fit_cut(cD, keep, k):
    """Linear part of the deficit when k layers are cut from one kind of edge. The quadratic part does not change."""
    cand = big(2 * k + 3, range(4 * k + 10, 14 * k + 34, 2))
    lin = MON[6:]
    P = pick(lin, cand)
    quad = lambda p: ev(MON[:6], cD, p)  # noqa: E731
    val = lambda p: deficit(shape(*p, keep(*p))) - quad(p)  # noqa: E731
    c = solve(lin, P, [val(p) for p in P])
    rest = [p for p in cand if p not in P and max(p) <= max(map(max, P)) + 2][:4]
    err = max(abs(ev(lin, c, p) - val(p)) for p in rest)
    return [cD[i] for i in range(6)] + list(c), err


def optimum(cD, cA):
    """Minimise the quadratic deficit at fixed cubic volume; return (v0 at n = 1, a_surf, a_edge)."""
    q = lambda v: mp.fsum(cD[i] * mp.mpf(v[0]) ** m[0] * v[1] ** m[1] * v[2] ** m[2] for i, m in enumerate(MON) if sum(m) == 2)  # noqa: E731
    lin = lambda v: mp.fsum(cD[i] * v[m.index(1)] for i, m in enumerate(MON) if sum(m) == 1)  # noqa: E731
    vol = lambda v, d: mp.fsum(cA[i] * mp.mpf(v[0]) ** m[0] * v[1] ** m[1] * v[2] ** m[2] for i, m in enumerate(MON3) if sum(m) == d)  # noqa: E731
    ratio = lambda a, b: q((1, a, b)) / vol((1, a, b), 3) ** (mp.mpf(2) / 3)  # noqa: E731
    a, b = mp.findroot(lambda a, b: [mp.diff(ratio, (a, b), (1, 0)), mp.diff(ratio, (a, b), (0, 1))], (0.73, 0.74))
    v = (mp.mpf(1), a, b)
    size = vol(v, 3) ** (mp.mpf(1) / 3)
    a_s = q(v) / size ** 2
    return v, a_s, (lin(v) - mp.mpf(2) / 3 * a_s * vol(v, 2) / size) / size


# rows removed along one kind of edge; `n`, `a`, `b` are the plane positions, k the number of layers of the cut
CUTS = {
    "111/111, in the proton plane": lambda k: lambda n, a, b: lambda p: abs(p[0]) + abs(p[1]) <= n - k,
    "111/111, across the planes": lambda k: lambda n, a, b: lambda p: abs(p[2]) + max(abs(p[0]), abs(p[1])) <= n - k,
    "111/100": lambda k: lambda n, a, b: lambda p: 2 * max(abs(p[0]), abs(p[1])) + min(abs(p[0]), abs(p[1])) + abs(p[2]) <= n + a - k,
    "111/001": lambda k: lambda n, a, b: lambda p: 2 * abs(p[2]) + abs(p[0]) + abs(p[1]) <= n + b - k,
}


def main():
    cD, err, checked = fit_sharp()
    assert err < mp.mpf(10) ** -40
    cand = big(3, range(14, 26, 2))
    P = pick(MON3, cand)
    cA = solve(MON3, P, [len(shape(*p)) for p in P])
    v, a_s, a_e = optimum(cD, cA)
    s = mp.nstr
    out = {"deficit_polynomial": {str(MON[i]): s(cD[i], 15) for i in range(10)},
           "count_polynomial": {str(MON3[i]): s(cA[i], 10) for i in range(len(MON3)) if abs(cA[i]) > 1e-20},
           "shape_a_over_n": s(v[1], 12), "shape_b_over_n": s(v[2], 12),
           "a_surf": s(a_s, 15), "a_edge_sharp": s(a_e, 15), "cuts": {}}
    print("sharp", s(a_e, 12), "checked on", checked, flush=True)
    for name, mk in CUTS.items():
        rows = []
        for k in range(1, 4):
            c, err = fit_cut(cD, mk(k), k)
            assert err < mp.mpf(10) ** -40 and optimum(c, cA)[2] > a_e, (name, k)
            rows.append([k, s(optimum(c, cA)[2] - a_e, 12), s(err, 3)])
        out["cuts"][name] = rows
        print(name, rows, flush=True)
    # the same minimum over real (n, a, b) at fixed A, without expanding: its distance from the two terms tends to a constant
    vol = lambda x: ev(MON3, cA, x)  # noqa: E731
    con = []
    for A in (10 ** 3, 10 ** 5, 10 ** 7, 10 ** 9):
        def shape_eq(n, a, b, mu, A=A):
            d = lambda f, o: mp.diff(lambda *x: f(x), (n, a, b), o)  # noqa: E731
            return [d(lambda x: ev(MON, cD, x), o) - mu * d(vol, o) for o in ((1, 0, 0), (0, 1, 0), (0, 0, 1))] + [vol((n, a, b)) - A]
        n0 = (A / mp.fsum(cA[i] * v[0] ** m[0] * v[1] ** m[1] * v[2] ** m[2] for i, m in enumerate(MON3) if sum(m) == 3)) ** (mp.mpf(1) / 3)
        x = mp.findroot(shape_eq, (n0, n0 * v[1], n0 * v[2], a_s / n0), tol=mp.mpf(10) ** -40)
        con.append([A, s(ev(MON, cD, x[:3]) - a_s * mp.mpf(A) ** (mp.mpf(2) / 3) - a_e * mp.mpf(A) ** (mp.mpf(1) / 3), 12)])
    out["minimum_minus_two_terms"] = con
    # the best integer shapes: how far their deficit lies above the two terms
    tab = {}
    for q in big(1, range(4, 40, 2)):
        A = int(mp.nint(vol(q)))
        r = ev(MON, cD, q) - a_s * mp.mpf(A) ** (mp.mpf(2) / 3) - a_e * mp.mpf(A) ** (mp.mpf(1) / 3)
        w_ = int(mp.log(A, 2))
        if w_ not in tab or r < tab[w_][1]:
            tab[w_] = (A, r, q)
    out["best_integer_shapes"] = [[A, s(r, 6), list(q)] for A, r, q in tab.values()]
    print(json.dumps({k: x for k, x in out.items() if k != "cuts"}, indent=1))
    (HERE / "edge.out.json").write_text(json.dumps(out, indent=1, default=str) + "\n")


if __name__ == "__main__":
    main()
