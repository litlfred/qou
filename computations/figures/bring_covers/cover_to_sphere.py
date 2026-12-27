"""Figure: Bring's {5,4} tiling on the hyperbolic plane, and the icosahedral sphere below it.

The group is computed exactly, as permutations. Coordinates use mpmath at 40 digits and become
floats only when they are drawn. Every fact the picture shows is asserted before drawing and
written to the witness. No value of q and no measured value enters.

Drawn by bring_covers.py in this folder.
"""
import itertools
import os
import sys

import numpy as np
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, FancyArrowPatch, Polygon
from matplotlib.patheffects import withStroke
from mpmath import atan2, matrix, mp, mpc, mpf, cos, cosh, acosh, exp, pi, sin, sqrt, tanh

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import qou_figure_style as st

mp.dps = 40
EPS = mpf(10) ** -25

# --- permutations of {0..4}, composed as functions, as in QOU.BringsSurface.BringPentagonsFiveCycles
ID = (0, 1, 2, 3, 4)


def mul(a, b):
    return tuple(a[b[i]] for i in range(5))


def inv(a):
    return tuple(sorted(range(5), key=lambda i: a[i]))


def power(a, n):
    out = ID
    for _ in range(n):
        out = mul(out, a)
    return out


def swap(i, j):
    p = list(ID)
    p[i], p[j] = j, i
    return tuple(p)


def even(a):
    return sum(a[i] > a[j] for i, j in itertools.combinations(range(5), 2)) % 2 == 0


S = mul(mul(swap(1, 2), swap(2, 3)), swap(3, 4))
A = swap(0, 1)
R = mul(A, S)
S5 = list(itertools.permutations(range(5)))


def conj(g, x):
    return mul(mul(g, x), inv(g))


FIVE = {conj(g, R) for g in S5}
RAM = {conj(g, R) for g in S5 if even(g)}
assert len(FIVE) == 24 and len(RAM) == 12


def proj(x):
    """The vertex of the sphere below a pentagon, named by a ramified five-cycle."""
    return x if x in RAM else mul(x, x)


for v in RAM:
    above = [x for x in FIVE if proj(x) == v]
    assert len(above) == 2 and sum(x in RAM for x in above) == 1
# the numbering of `QOU.BringsSurface.BringPentagonsFiveCycles.names`, counted from 1
NAMES = ["24310", "32410", "20413", "32041", "40123", "14302", "24103", "12340", "30421", "43021", "43102", "13042"]
NAME = {tuple(map(int, n)): i + 1 for i, n in enumerate(NAMES)}
assert set(NAME) == RAM


# --- the hyperbolic plane: Moebius maps of the disc as pairs (a, b), z -> (a z + b)/(b* z + a*)
def mmul(m, n):
    (a, b), (c, d) = m, n
    return a * c + b * d.conjugate(), a * d + b * c.conjugate()


def act(m, z):
    a, b = m
    return (a * z + b) / (b.conjugate() * z + a.conjugate())


def rot(z0, angle):
    n = sqrt(1 - abs(z0) ** 2)
    t, tb = (mpc(1) / n, z0 / n), (mpc(1) / n, -z0 / n)
    return mmul(mmul(t, (exp(1j * angle / 2), mpc(0))), tb)


# triangle with angles pi/5 at P = 0, pi/4 at V, pi/2 at E
PV = tanh(acosh((cos(pi / 5) * cos(pi / 4)) / (sin(pi / 5) * sin(pi / 4))) / 2)
PE = tanh(acosh(cos(pi / 4) / sin(pi / 5)) / 2)
V0, E0 = PV * exp(-1j * pi / 5), mpc(PE)
r, s, e = rot(mpc(0), 2 * pi / 5), rot(V0, pi / 2), rot(E0, pi)
rs = mmul(r, s)
assert min(abs(rs[0] - k * e[0]) + abs(rs[1] - k * e[1]) for k in (1, -1)) < EPS  # r s = e
assert mul(R, inv(S)) == A  # so r -> R, s -> S^-1, e -> A is a homomorphism


def key(z):
    return round(float(z.real), 7), round(float(z.imag), 7)


# --- grow the tiling: a tile is (Moebius map, permutation); its pentagon is conj(perm, R)
IDM = (mpc(1), mpc(0))
tiles, order, front = {}, [], [(IDM, ID)]
tiles[key(mpc(0))] = (IDM, ID)
order.append(key(mpc(0)))
while front:
    new = []
    for m, g in front:
        if abs(act(m, mpc(0))) > mpf("0.985"):
            continue
        for k in range(5):
            mk, gk = m, g
            for _ in range(k):
                mk, gk = mmul(mk, r), mul(gk, R)
            mk, gk = mmul(mk, e), mul(gk, A)
            kk = key(act(mk, mpc(0)))
            if kk not in tiles:
                tiles[kk] = (mk, gk)
                order.append(kk)
                new.append((mk, gk))
    front = new


def neighbours(kk):
    """The tiles across the five sides of a tile."""
    m, _ = tiles[kk]
    out = []
    for _ in range(5):
        out.append(key(act(mmul(m, e), mpc(0))))
        m = mmul(m, r)
    return out


# One copy of Bring's surface: grow from the centre, always taking the nearest pentagon of a new kind.
patch, seen = [order[0]], {R}
while len(patch) < 24:
    near = {k for p in patch for k in neighbours(p) if k in tiles and conj(tiles[k][1], R) not in seen}
    best = min(near, key=lambda k: (round(k[0] ** 2 + k[1] ** 2, 6), k))
    patch.append(best)
    seen.add(conj(tiles[best][1], R))
assert seen == FIVE
PATCH = set(patch)

# --- the icosahedron, and the labelling of its vertices by equivariance
phi = (1 + sqrt(5)) / 2
VERT = []
for a, b in itertools.product((1, -1), repeat=2):
    VERT += [(mpf(0), a, b * phi), (a, b * phi, mpf(0)), (b * phi, mpf(0), a)]


def dot(u, v):
    return sum(x * y for x, y in zip(u, v))


def cross(u, v):
    return (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])


def turn(axis, angle, x):
    n = sqrt(dot(axis, axis))
    k = tuple(t / n for t in axis)
    kx, kd = cross(k, x), dot(k, x)
    return tuple(x[i] * cos(angle) + kx[i] * sin(angle) + k[i] * kd * (1 - cos(angle)) for i in range(3))


EDGES = [(i, j) for i, j in itertools.combinations(range(12), 2) if abs(dot(VERT[i], VERT[j]) - phi) < EPS]
assert len(EDGES) == 30
AXES = []
for i, j in EDGES:
    m = tuple(x + y for x, y in zip(VERT[i], VERT[j]))
    n = sqrt(dot(m, m))
    m = tuple(x / n for x in m)
    if not any(abs(abs(dot(m, t)) - 1) < EPS for t in AXES):
        AXES.append(m)
TRIADS = [t for t in itertools.combinations(range(15), 3)
          if all(abs(dot(AXES[i], AXES[j])) < EPS for i, j in itertools.combinations(t, 2))]
assert len(TRIADS) == 5


def triad_perm(v, relabel):
    out = [0] * 5
    for i, t in enumerate(TRIADS):
        im = [turn(VERT[v], 2 * pi / 5, AXES[a]) for a in t]
        hit = [j for j, u in enumerate(TRIADS)
               if all(any(abs(abs(dot(x, AXES[a])) - 1) < EPS for a in u) for x in im)]
        assert len(hit) == 1
        out[relabel[i]] = relabel[hit[0]]
    return tuple(out)


# The turn by 2 pi/5 about a vertex must be the five-cycle of the unramified pentagon above it.
relabel = ID if triad_perm(0, ID) not in RAM else A
below = {}
for v in range(12):
    y = triad_perm(v, relabel)
    assert y in FIVE and y not in RAM
    below[mul(y, y)] = v
assert len(below) == 12

# --- the 60 triangles: two ramified corners and one unramified, each over one face of the icosahedron
FACES = {frozenset(f) for f in itertools.combinations(range(12), 3)
         if all(tuple(sorted(p)) in EDGES for p in itertools.combinations(f, 2))}
assert len(FACES) == 20


def corners(m, g):
    """Centres round the tiling vertex g V0, as (point, five-cycle), in counterclockwise order."""
    out = []
    for _ in range(4):
        out.append((act(m, mpc(0)), conj(g, R)))
        m, g = mmul(m, s), mul(g, inv(S))
    return out


over = {f: set() for f in FACES}
for g in S5:
    if not even(g):
        continue
    c = [x for _, x in corners(IDM, g)][:3]
    assert [x in RAM for x in c] == [True, False, True]
    ids = [below[proj(x)] for x in c]
    assert frozenset(ids) in FACES
    a, b, d = (VERT[i] for i in ids)
    assert dot(cross(a, b), d) > 0  # orientation is kept
    over[frozenset(ids)].add(tuple(c))
assert all(len(v) == 3 for v in over.values())


# --- drawing
def fl(z):
    return float(z.real), float(z.imag)


def segment(z, w, n=24):
    """The geodesic from z to w."""
    t = (w - z) / (1 - z.conjugate() * w)
    h = acosh((1 + abs(t) ** 2) / (1 - abs(t) ** 2))
    u = t / abs(t)
    pts = []
    for i in range(n + 1):
        p = u * tanh(h * i / n / 2)
        pts.append(fl((p + z) / (1 + z.conjugate() * p)))
    return pts


# look at the vertex below the central pentagon, a little from the side
HUB = VERT[below[R]]
SIDE = next(VERT[j] for i, j in EDGES + [(j, i) for i, j in EDGES] if i == below[R])
OFF = cross(HUB, SIDE)
EYE = tuple(HUB[i] + mpf("0.58") * SIDE[i] + mpf("0.32") * OFF[i] for i in range(3))
n0 = sqrt(dot(EYE, EYE))
EYE = tuple(x / n0 for x in EYE)
UP = OFF
RIGHT = cross(UP, EYE)
n1 = sqrt(dot(RIGHT, RIGHT))
RIGHT = tuple(x / n1 for x in RIGHT)
UP = cross(EYE, RIGHT)
RAD = sqrt(1 + phi ** 2)


def flat(p):
    return float(dot(p, RIGHT) / RAD), float(dot(p, UP) / RAD)


def depth(p):
    return dot(p, EYE)


def number_tiles(ax, items):
    """Numbers on the pentagons; those too small for 8 pt print get their number outside, on a leader line."""
    rim = []
    for z, text, bold, fill in items:
        size = 15 * float(1 - abs(z) ** 2) ** 0.55
        if size < 9.2:
            rim.append([float(atan2(z.imag, z.real)) % float(2 * pi), z, text, bold])
            continue
        ax.text(*fl(z), text, ha="center", va="center", fontsize=max(10, size), zorder=9,
                fontweight="bold" if bold else "normal", bbox=dict(boxstyle="circle,pad=0.12", fc=fill, ec="none"))
    rim.sort(key=lambda it: it[0])
    where, gap = [it[0] for it in rim], 0.115
    for _ in range(400):
        for i in range(len(where) - 1):
            lack = gap - (where[i + 1] - where[i])
            if lack > 0:
                where[i] -= lack / 2
                where[i + 1] += lack / 2
    for a, (_, z, text, bold) in zip(where, rim):
        x, y = np.cos(a), np.sin(a)
        ax.plot([float(z.real), 1.05 * x], [float(z.imag), 1.05 * y], color=st.CONTEXT, lw=0.7, zorder=8)
        ax.plot(float(z.real), float(z.imag), "o", color=st.INK, ms=2.2, zorder=9)
        ax.text(1.12 * x, 1.12 * y, text, ha="center", va="center", fontsize=10, fontweight="bold" if bold else "normal", zorder=9)


def draw():
    st.apply()
    ram_fill, un_fill, mark = "#d5d7da", "#ffffff", st.ACCENT
    fig, (ax, bx) = plt.subplots(1, 2, figsize=(8, 5.7), gridspec_kw={"width_ratios": [1.5, 1]})
    fig.subplots_adjust(left=0.01, right=0.99, top=0.87, bottom=0.13, wspace=0.10)
    for x in (ax, bx):
        x.set_aspect("equal")
        x.axis("off")
    ax.set_xlim(-1.2, 1.05)
    ax.set_ylim(-1.17, 1.17)
    bx.set_xlim(-1.18, 1.18)
    bx.set_ylim(-1.4, 1.4)

    side = segment(V0, V0 * exp(2j * pi / 5), 10)
    for kk in order:
        m, g = tiles[kk]
        x = conj(g, R)
        here = kk in PATCH
        pts = []
        for k in range(5):
            w = exp(2j * pi * k / 5)
            pts += [fl(act(m, mpc(*p) * w)) for p in side[:-1]]
        ax.add_patch(Polygon(pts, closed=True, facecolor=ram_fill if x in RAM else un_fill,
                             edgecolor=st.INK if here else st.CONTEXT, linewidth=0.9 if here else 0.35,
                             alpha=1 if here else 0.42, zorder=2 if here else 1))
    # outline of the patch: sides whose other pentagon is not in it
    for kk in patch:
        m, g = tiles[kk]
        for k in range(5):
            mk = m
            for _ in range(k):
                mk = mmul(mk, r)
            if key(act(mmul(mk, e), mpc(0))) not in PATCH:
                a, b = act(mk, V0), act(mk, V0 * exp(2j * pi / 5))
                ax.plot(*zip(*segment(a, b, 10)), color=st.INK, lw=2.2, zorder=4, solid_capstyle="round")

    face = pick_face()
    corner_tiles = set()
    for tri in over[face]:
        best = None
        for kk in order:
            m, g = tiles[kk]
            for k in range(5):
                mk, gk = m, g
                for _ in range(k):
                    mk, gk = mmul(mk, r), mul(gk, R)
                if tuple(x for _, x in corners(IDM, gk)[:3]) == tri:
                    c = [z for z, _ in corners(mk, gk)][:3]
                    if not all(key(z) in tiles for z in c):
                        continue
                    miss = sum(key(z) not in PATCH for z in c)
                    size = max(float(abs(z)) for z in c)
                    if best is None or (miss, size) < best[0]:
                        best = ((miss, size), c)
        c = best[1]
        corner_tiles |= {key(z) for z in c}
        pts = segment(c[0], c[1])[:-1] + segment(c[1], c[2])[:-1] + segment(c[2], c[0])
        ax.add_patch(Polygon(pts, closed=True, facecolor=mark, alpha=0.22, edgecolor="none", zorder=5))
        ax.plot(*zip(*pts), color=mark, lw=1.8, zorder=6)

    items = []
    for kk in patch + sorted(corner_tiles - PATCH):
        m, g = tiles[kk]
        x = conj(g, R)
        items.append((act(m, mpc(0)), str(NAME[proj(x)]), x in RAM, ram_fill if x in RAM else un_fill))
    number_tiles(ax, items)
    ax.add_patch(Circle((0, 0), 1, fill=False, edgecolor=st.INK, lw=1.0, zorder=7))

    # the sphere side
    bx.add_patch(Circle((0, 0), 1, fill=False, edgecolor=st.GHOST, lw=1.0))
    shown = [f for f in FACES if depth([sum(VERT[i][k] for i in f) for k in range(3)]) > 0]
    for f in shown:
        hot = f == face
        bx.add_patch(Polygon([flat(VERT[i]) for i in f], closed=True, facecolor=mark if hot else "white",
                             alpha=0.22 if hot else 1, edgecolor="none", zorder=5 if hot else 2))
    front_edges = {tuple(sorted(p)) for f in shown for p in itertools.combinations(f, 2)}
    for i, j in EDGES:
        a, b = flat(VERT[i]), flat(VERT[j])
        if (i, j) in front_edges:
            hot = {i, j} <= face
            bx.plot(*zip(a, b), color=mark if hot else st.INK, lw=1.8 if hot else 1.2, zorder=7 if hot else 6)
        else:
            bx.plot(*zip(a, b), color=st.CONTEXT, lw=0.7, ls=st.DASH, zorder=3)
    front_verts = {i for p in front_edges for i in p}
    for five, v in below.items():
        x, y = flat(VERT[v])
        near = v in front_verts
        bx.text(x, y, str(NAME[five]), ha="center", va="center", fontsize=12 if near else 10,
                color=st.INK if near else "#6b7077", zorder=9 if near else 4,
                bbox=dict(boxstyle="circle,pad=0.18", fc="white", ec=st.INK if near else st.CONTEXT,
                          lw=1.0 if near else 0.6))

    fig.text(0.30, 0.955, "Above: the hyperbolic plane", ha="center", fontsize=12)
    fig.text(0.30, 0.89, "inside the heavy line, one copy of Bring’s surface:\n24 pentagons, two over each corner below", ha="center", fontsize=10)
    fig.text(0.81, 0.955, "Below: the sphere", ha="center", fontsize=12)
    fig.text(0.81, 0.89, "the 12 corners\nof an icosahedron", ha="center", fontsize=10)
    fig.text(0.30, 0.065, "bold, shaded: the surface winds twice round the corner\n"
             "plain, white: it passes once\n"
             "blue outside the line is glued back inside", ha="center", va="center", fontsize=10)
    fig.text(0.81, 0.065, "three triangles above\nlie over each face;\none face is marked", ha="center", va="center", fontsize=10)
    fig.add_artist(FancyArrowPatch((0.572, 0.33), (0.632, 0.33), transform=fig.transFigure, arrowstyle="-|>",
                                   mutation_scale=16, color=st.INK, lw=1.4))
    fig.text(0.602, 0.35, "3 to 1", ha="center", fontsize=10.5)
    return fig


def pick_face():
    """The face nearest the viewer among those at the vertex below the central pentagon."""
    return max((f for f in FACES if below[R] in f), key=lambda f: (depth([sum(VERT[i][k] for i in f) for k in range(3)]), sorted(f)))


WITNESS = {
    "pentagons": len(FIVE), "ramified": len(RAM), "unramified": len(FIVE - RAM),
    "sphere_vertices": len(below), "triangles_over_each_face": sorted({len(v) for v in over.values()}),
    "faces": len(FACES), "tiles_drawn": len(tiles),
    "vertex_names": {str(NAME[v]): list(v) for v in sorted(RAM)},
    "checks": ["r s = half-turn", "homomorphism to S5", "one ramified and one unramified pentagon over each vertex",
               "each triangle maps to one face, keeping orientation"],
}
