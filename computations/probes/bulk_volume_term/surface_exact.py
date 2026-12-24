#!/usr/bin/env python3
"""The surface coefficient of the production simplicial energy as a finite sum of arcs.

Cut the lattice by a half-space with outward normal n. A site at depth t sees the pattern {u : n.u < t}, so its
energy e(t) is constant between consecutive values n.u. The deficit per unit area,
    gamma(n) = (1/2) * integral_0^oo (a_vol - e(t)) dt        (one site per volume 2),
is a sum of terms (energy step) * (n.u): it is linear in n on each cone where the order of the numbers n.u is
fixed. On a cone with unit normals m_i on its sides (pointing in) and side arcs theta_i,
    integral of n over the spherical polygon = (1/2) * sum_i theta_i m_i,
so the mean over a sphere is a finite sum of arcs, and a_surf = (3/(2 pi))^(2/3) * integral of gamma over S^2.

Next order, for a ball of radius R: u is inside for a site at depth t when n.u + |u - (n.u) n|^2 / (2R) < t, and the
shell at depth t has area (R - t)^2. So each step also adds (|u|^2 - 3 (n.u)^2) / (2R), a harmonic quadratic form Y.
On the sphere the Laplacian of Y is -6 Y, so its integral over the polygon is -(1/6) of the flux of its gradient,
a sum over the corners. This gives the curvature coefficient, B = a_vol A - a_surf A^(2/3) - a_curv A^(1/3) - ...
The cones are cut in exact integers; only the last sum uses mpmath.
"""
from __future__ import annotations

import itertools
import json
import sys
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from math import gcd

import bulk_volume as V
import mpmath as mp

NN, add = V.NN, V.add
O = (0, 0, 0)
# neighbours of the neighbours, and of the opposite corners of the octahedra at the origin
BALL = sorted({add(a, b) for a in NN + [(2 * x, 2 * y, 2 * z) for x, y, z in V.AX] for b in NN})
dot = lambda a, b: a[0] * b[0] + a[1] * b[1] + a[2] * b[2]  # noqa: E731
cross = lambda a, b: (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])  # noqa: E731


def prim(v):
    g = gcd(gcd(abs(v[0]), abs(v[1])), abs(v[2]))
    return (v[0] // g, v[1] // g, v[2] // g) if g > 1 else v


@lru_cache(None)
def site_cells(pattern):
    """Cells at the origin for the pattern `pattern` of present sites, each divided by its number of sites."""
    s = set(pattern) | {O}
    nb = lambda p: [r for v in NN if (r := add(p, v)) in s]  # noqa: E731
    n0 = nb(O)
    eff = {p: max(V.PORTS, len(nb(p))) for p in n0 + [O]}
    six = {}
    for a in V.AX:
        pts = [add(a, b) for b in V.AX]
        if all(p in s for p in pts):
            six[a] = pts
    cnt = Counter()
    like = lambda *ps: sum(p[2] % 2 == 0 for p in ps)  # noqa: E731
    for pts in six.values():
        den = 1
        for p in pts:
            den *= max(V.PORTS, len(nb(p)))
        cnt["oct", den] += Fraction(1, 6)
    for v in n0:
        common = [w for w in n0 if w in set(nb(v))]
        tets = [(a, b) for a, b in itertools.combinations(common, 2) if b in set(nb(a))]
        n_oct = sum(v in pts for pts in six.values())
        lone = len(n0) <= V.PORTS and len(nb(v)) <= V.PORTS
        cnt["edge", like(O, v) != 1, -1 if lone else len(tets) + n_oct] += Fraction(1, 2)
        den = eff[O] * eff[v]
        k = like(O, v)
        for t1, t2 in itertools.combinations(tets, 2):
            cnt["hinge", like(*t1) == 2 - k and like(*t2) == 2 - k, den] += Fraction(1, 2)
        for w in common:
            if w > v:
                cnt["tri", like(O, v, w) in (1, 2), den * eff[w]] += Fraction(1, 3)
        for a, b in tets:
            if min(a, b) > v:
                cnt["tet", like(O, v, a, b) == 2, den * eff[a] * eff[b]] += Fraction(1, 4)
    return cnt


def cut(cones, m):
    out = []
    for c in cones:
        s = [dot(m, r) for r in c]
        if min(s) >= 0 or max(s) <= 0:
            out.append(c)
            continue
        for sg in (1, -1):
            new = []
            for i, r in enumerate(c):
                j = (i + 1) % len(c)
                if sg * s[i] >= 0:
                    new.append(r)
                if s[i] * s[j] < 0:
                    a, b = abs(s[j]), abs(s[i])
                    new.append(prim(tuple(a * x + b * y for x, y in zip(r, c[j]))))
            out.append(new)
    return out


def main():
    w = V.weights()
    bulk = (2 * w["like"] + 4 * w["pair"]) / w["n2"] + (8 * w["face"] + 2 * w["tet"] + 6 * w["hinge"] + w["oct"]) / 4
    memo = {}

    def e(pat):
        if pat not in memo:
            memo[pat] = V.energy({k: mp.mpf(c.numerator) / c.denominator for k, c in site_cells(pat).items()}, w)
        return memo[pat]

    assert abs(e(tuple(BALL)) - bulk) < mp.mpf(10) ** -40
    # x >= y >= 0, z >= 0: one of 16 equal parts (the proton planes single out z)
    cones = [[(1, 0, 0), (1, 1, 0), (0, 0, 1)]]
    pts = [u for u in BALL if u != O] + [O]
    planes = {max(m, tuple(-x for x in m)) for a, b in itertools.combinations(pts, 2)
              if (m := prim(tuple(x - y for x, y in zip(a, b))))}
    planes = [m for m in planes if len({dot(m, r) > 0 for r in cones[0] if dot(m, r)}) == 2]
    for m in planes:
        cones = cut(cones, m)
    total = curv = mp.mpf(0)
    norm = lambda v: mp.sqrt(dot(v, v))  # noqa: E731
    solid = mp.mpf(0)
    for c in cones:
        n = tuple(sum(r[i] for r in c) for i in range(3))
        order = sorted((dot(n, u), u) for u in BALL if u != O)
        present = [u for d, u in order if d < 0]
        g, hq = [mp.mpf(0)] * 3, []
        prev, k = O, 0
        up = [(d, u) for d, u in order if d >= 0]
        assert all(d > 0 for d, _ in up) and len({d for d, _ in up}) == len(up) or parallel_ok(up, c)
        while k < len(up):
            d0 = up[k][0]
            step = bulk - e(tuple(sorted(present)))
            for i in range(3):
                g[i] += step * (up[k][1][i] - prev[i])
            hq.append((step, prev, up[k][1]))
            prev = up[k][1]
            while k < len(up) and up[k][0] == d0:
                present.append(up[k][1])
                k += 1
        arc, side = [mp.mpf(0)] * 3, []
        orient = 1 if dot(cross(c[0], c[1]), n) > 0 else -1
        for i, r in enumerate(c):
            s = c[(i + 1) % len(c)]
            m = cross(r, s)
            if m == (0, 0, 0):
                continue
            th = mp.atan2(norm(m), dot(r, s))
            nu = [orient * x / norm(m) for x in m]  # unit, pointing into the cone
            tau = cross(nu, [y / norm(s) - x / norm(r) for x, y in zip(r, s)])
            side.append((nu, [-orient * x for x in tau]))  # integral of n along the side
            for j in range(3):
                arc[j] += orient * th * m[j] / norm(m)
        for step, a, b in hq:
            for u, sg in ((b, 1), (a, -1)):
                # Y = n.Qn, Q = |u|^2 - 3 u u^T; outward flux through a side = -2 nu.Q.(integral of n)
                flux = mp.fsum(-2 * (dot(u, u) * dot(nu, t) - 3 * dot(u, nu) * dot(u, t)) for nu, t in side)
                curv += sg * step * (-flux / 6) / 2
        total += mp.fsum(a * b for a, b in zip(g, arc)) / 2
        solid += mp.fsum(mp.mpf(a) * b for a, b in zip((0, 0, 1), arc)) / 2
    assert abs(solid * 16 - 2 * mp.pi) < mp.mpf(10) ** -35  # integral of |n_z| over the sphere is 2 pi
    a_surf = (3 / (2 * mp.pi)) ** (mp.mpf(2) / 3) * 16 * total / 2
    a_curv = (3 / (2 * mp.pi)) ** (mp.mpf(1) / 3) * 16 * curv / 2
    out = {"a_vol": V.fmt(bulk), "a_surf": V.fmt(a_surf), "a_curv": V.fmt(a_curv), "cones": len(cones), "planes": len(planes), "patterns": len(memo)}
    (V.HERE / "surface_exact.out.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
    print(out)


def parallel_ok(up, c):
    """Equal values n.u at the interior point are allowed only when they are equal on the whole cone."""
    for (d, u), (e_, v) in zip(up, up[1:]):
        if d == e_ and any(dot(r, u) != dot(r, v) for r in c):
            return False
    return all(d > 0 or all(dot(r, u) == 0 for r in c) for d, u in up)


if __name__ == "__main__":
    sys.exit(main())
