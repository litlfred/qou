"""Figure: Bring's {5,4} tiling on the hyperbolic plane, and the icosahedral sphere below it.

The group is computed exactly, as permutations. All coordinates, of the tiling and of the icosahedron,
lie in Q(sqrt 5) and are computed exactly; a float appears only when a point is drawn. Every fact the picture shows is asserted before drawing and
written to the witness. No value of q and no measured value enters.

Drawn by bring_covers.py in this folder.
"""
import itertools
import math
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, FancyArrowPatch, Polygon
from matplotlib.patheffects import withStroke

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [HERE, os.path.join(HERE, "..")]
import qou_figure_style as st
from exact import PHI, Q, Q5, ROOT5, combine, cross, dot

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


# --- the hyperbolic plane, on the hyperboloid -X0^2 + X1^2 + X2^2 = -1. The centre of a pentagon is
# (1, 0, 0) and the midpoint of one of its sides lies in the direction of X1. In the coordinates
#     X0 = x0,  X1 = b x1,  X2 = b k x2,   with b^2 = (1 + sqrt 5)/5 and k = sin(2 pi/5),
# the three reflections that generate the {5,4} group have entries in Q(sqrt 5).
C5 = (ROOT5 - 1) / 4               # cos(2 pi/5)
K2 = (5 + ROOT5) / 8               # k^2 = sin(2 pi/5)^2
COSH2 = 1 + ROOT5 / 5              # cosh^2 of the distance from the centre to a side
SINH2 = ROOT5 / 5
B2 = COSH2 * SINH2                 # b^2
FORM = (Q5(-1), B2, B2 * K2)
ZERO, ONE = Q5(0), Q5(1)
assert C5 * C5 + K2 == 1 and COSH2 - SINH2 == 1


def mmul(m, n):
    return tuple(tuple(m[i][0] * n[0][j] + m[i][1] * n[1][j] + m[i][2] * n[2][j] for j in range(3)) for i in range(3))


def act(m, x):
    return tuple(m[i][0] * x[0] + m[i][1] * x[1] + m[i][2] * x[2] for i in range(3))


def inverse(m):
    """An isometry preserves the form, so its inverse is its adjoint."""
    return tuple(tuple(m[j][i] * FORM[j] / FORM[i] for j in range(3)) for i in range(3))


def norm(x):
    return sum((f * c * c for f, c in zip(FORM, x)), Q5(0))


IDM = ((ONE, ZERO, ZERO), (ZERO, ONE, ZERO), (ZERO, ZERO, ONE))
ALONG = ((ONE, ZERO, ZERO), (ZERO, ONE, ZERO), (ZERO, ZERO, -ONE))          # mirror through centre and midpoint
SLANT = ((ONE, ZERO, ZERO), (ZERO, C5, -K2), (ZERO, -ONE, -C5))            # mirror through centre and corner
ACROSS = ((1 + 2 * SINH2, -2 * B2, ZERO), (Q5(2), 1 - 2 * COSH2, ZERO), (ZERO, ZERO, ONE))  # mirror along the side
O = (ONE, ZERO, ZERO)
E0 = (COSH2, ONE, ZERO)
V0 = (COSH2, ONE, (C5 - 1) / K2)
for mirror in (ALONG, SLANT, ACROSS):
    assert mmul(mirror, mirror) == IDM and inverse(mirror) == mirror
assert act(ALONG, O) == act(SLANT, O) == O and act(ALONG, E0) == act(ACROSS, E0) == E0
assert act(SLANT, V0) == act(ACROSS, V0) == V0 and norm(O) == -1 and norm(V0) < 0 and norm(E0) < 0
r, s, e = mmul(ALONG, SLANT), mmul(SLANT, ACROSS), mmul(ALONG, ACROSS)


def mpower(m, n):
    out = IDM
    for _ in range(n):
        out = mmul(out, m)
    return out


assert mpower(r, 5) == mpower(s, 4) == mpower(e, 2) == mmul(mmul(r, s), e) == IDM  # so r s = e
assert IDM not in (r, mpower(s, 2), e)
assert mul(R, inv(S)) == A  # so r -> R, s -> S^-1, e -> A is a homomorphism
TURNS = [mpower(r, k) for k in range(5)]
CORNERS = [act(t, V0) for t in TURNS]
TURNS_OF_GROUP = [power(R, k) for k in range(5)]


def inside(x, radius):
    """Whether a point of the hyperboloid lies within the given (rational) radius of the Poincare disc."""
    q = Q(radius)
    return x[0] < (1 + q * q) / (1 - q * q)


def poincare(x0, x1, x2):
    """Ink: the point of the Poincare disc for floats x0, x1, x2 evaluated from an exact point."""
    x1, x2 = math.sqrt(float(B2)) * x1, math.sqrt(float(B2 * K2)) * x2
    scale = x0 + math.sqrt(x0 * x0 - x1 * x1 - x2 * x2)
    return x1 / scale, x2 / scale


def fl(x):
    return poincare(*map(float, x))


# --- grow the tiling: a tile is (Moebius map, permutation); its pentagon is conj(perm, R)
tiles, order, front = {}, [], [(IDM, ID)]
tiles[O] = (IDM, ID)
order.append(O)
while front:
    new = []
    for m, g in front:
        if not inside(act(m, O), "0.985"):
            continue
        for k in range(5):
            centre = act(m, act(TURNS[k], act(e, O)))
            if centre not in tiles:
                mk, gk = mmul(m, mmul(TURNS[k], e)), mul(mul(g, TURNS_OF_GROUP[k]), A)
                tiles[centre] = (mk, gk)
                order.append(centre)
                new.append((mk, gk))
    front = new


def neighbours(kk):
    """The centres across the five sides of a tile."""
    m, _ = tiles[kk]
    return [act(m, act(t, act(e, O))) for t in TURNS]


# One copy of Bring's surface: grow from the centre, always taking the nearest pentagon of a new kind.
patch, seen = [O], {R}
while len(patch) < 24:
    near = {k for p in patch for k in neighbours(p) if k in tiles and conj(tiles[k][1], R) not in seen}
    best = min(near)  # x0 is the cosh of the distance from the centre; ties go by x1, then x2
    patch.append(best)
    seen.add(conj(tiles[best][1], R))
assert seen == FIVE
PATCH = set(patch)

# --- the icosahedron, and the labelling of its vertices by equivariance
VERT = []
for a, b in itertools.product((1, -1), repeat=2):
    VERT += [(ZERO, a * ONE, b * PHI), (a * ONE, b * PHI, ZERO), (b * PHI, ZERO, a * ONE)]
SIZE2 = PHI * PHI + 1              # |v|^2 for a vertex v
assert all(dot(v, v) == SIZE2 for v in VERT)


def turn(v, x):
    """The turn by 2 pi/5 about the vertex v (Rodrigues); sin(2 pi/5)/|v| is exactly 1/2."""
    return combine((C5, x), (Q5(Q(1, 2)), cross(v, x)), ((1 - C5) * dot(v, x) / SIZE2, v))


assert K2 / SIZE2 == Q(1, 4)


def parallel(u, v):
    return all(c == 0 for c in cross(u, v))


EDGES = [(i, j) for i, j in itertools.combinations(range(12), 2) if dot(VERT[i], VERT[j]) == PHI]
assert len(EDGES) == 30
AXES = []
for i, j in EDGES:
    m = combine((1, VERT[i]), (1, VERT[j]))
    if not any(parallel(m, t) for t in AXES):
        AXES.append(m)
TRIADS = [t for t in itertools.combinations(range(15), 3)
          if all(dot(AXES[i], AXES[j]) == 0 for i, j in itertools.combinations(t, 2))]
assert len(AXES) == 15 and len(TRIADS) == 5


def triad_perm(v, relabel):
    out = [0] * 5
    for i, t in enumerate(TRIADS):
        im = [turn(VERT[v], AXES[a]) for a in t]
        hit = [j for j, u in enumerate(TRIADS) if all(any(parallel(x, AXES[a]) for a in u) for x in im)]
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
        out.append((act(m, O), conj(g, R)))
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
def segment(z, w, n=24):
    """Points of the geodesic from z to w (equal norms): the plane through both and 0 cuts it out."""
    z, w = tuple(map(float, z)), tuple(map(float, w))
    return [poincare(*((n - i) * a + i * b for a, b in zip(z, w))) for i in range(n + 1)]


def view(eye, up):
    """The orthographic view from the direction `eye`, with `up` drawn upright: (flat, depth)."""
    right = cross(up, eye)
    top = cross(eye, right)
    assert dot(right, eye) == dot(top, eye) == dot(right, top) == dot(up, right) == 0
    a, b = math.sqrt(float(dot(right, right) * SIZE2)), math.sqrt(float(dot(top, top) * SIZE2))
    return lambda p: (float(dot(p, right)) / a, float(dot(p, top)) / b), lambda p: dot(p, eye)


# look at the vertex below the central pentagon, a little from the side
HUB = VERT[below[R]]
SIDE = next(VERT[j] for i, j in EDGES + [(j, i) for i, j in EDGES] if i == below[R])
OFF = cross(HUB, SIDE)
flat, depth = view(combine((1, HUB), (Q("0.58"), SIDE), (Q("0.32"), OFF)), OFF)


def spread(where, gap):
    """The positions nearest to `where` (least squares, increasing) with the given gap: pool neighbours that clash."""
    blocks = []
    for i, a in enumerate(where):
        blocks.append((a - i * gap, 1))
        while len(blocks) > 1 and blocks[-2][0] > blocks[-1][0]:
            (a1, n1), (a0, n0) = blocks.pop(), blocks.pop()
            blocks.append(((a0 * n0 + a1 * n1) / (n0 + n1), n0 + n1))
    even = [a for a, n in blocks for _ in range(n)]
    return [a + i * gap for i, a in enumerate(even)]


def number_tiles(ax, items):
    """Numbers on the pentagons; those too small for 8 pt print get their number outside, on a leader line."""
    rim = []
    for z, text, bold, fill in items:
        x, y = fl(z)
        size = 15 * (1 - x * x - y * y) ** 0.55
        if size < 9.2:
            rim.append((math.atan2(y, x) % (2 * math.pi), x, y, text, bold))
            continue
        ax.text(x, y, text, ha="center", va="center", fontsize=max(10, size), zorder=9,
                fontweight="bold" if bold else "normal", bbox=dict(boxstyle="circle,pad=0.12", fc=fill, ec="none"))
    rim.sort()
    for a, (_, zx, zy, text, bold) in zip(spread([it[0] for it in rim], 0.115), rim):
        x, y = math.cos(a), math.sin(a)
        ax.plot([zx, 1.05 * x], [zy, 1.05 * y], color=st.CONTEXT, lw=0.7, zorder=8)
        ax.plot(zx, zy, "o", color=st.INK, ms=2.2, zorder=9)
        ax.text(1.12 * x, 1.12 * y, text, ha="center", va="center", fontsize=10, fontweight="bold" if bold else "normal", zorder=9)


def outline(m):
    """The boundary of a pentagon, ten points to a side."""
    c = [act(m, v) for v in CORNERS]
    return [p for k in range(5) for p in segment(c[k], c[(k + 1) % 5], 10)[:-1]]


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

    for kk in order:
        m, g = tiles[kk]
        x = conj(g, R)
        here = kk in PATCH
        ax.add_patch(Polygon(outline(m), closed=True, facecolor=ram_fill if x in RAM else un_fill,
                             edgecolor=st.INK if here else st.CONTEXT, linewidth=0.9 if here else 0.35,
                             alpha=1 if here else 0.42, zorder=2 if here else 1))
    # outline of the patch: sides whose other pentagon is not in it
    for kk in patch:
        m, g = tiles[kk]
        for k in range(5):
            mk = mmul(m, TURNS[k])
            if act(mk, act(e, O)) not in PATCH:
                a, b = act(mk, V0), act(mk, act(r, V0))
                ax.plot(*zip(*segment(a, b, 10)), color=st.INK, lw=2.2, zorder=4, solid_capstyle="round")

    face = pick_face()
    corner_tiles = set()
    for tri in over[face]:
        best = None
        for kk in order:
            m, g = tiles[kk]
            for k in range(5):
                gk = mul(g, TURNS_OF_GROUP[k])
                if tuple(x for _, x in corners(IDM, gk)[:3]) == tri:
                    c = [z for z, _ in corners(mmul(m, TURNS[k]), gk)][:3]
                    if not all(z in tiles for z in c):
                        continue
                    miss = sum(z not in PATCH for z in c)
                    size = max(z[0] for z in c)
                    if best is None or (miss, size) < best[0]:
                        best = ((miss, size), c)
        c = best[1]
        corner_tiles |= set(c)
        pts = segment(c[0], c[1])[:-1] + segment(c[1], c[2])[:-1] + segment(c[2], c[0])
        ax.add_patch(Polygon(pts, closed=True, facecolor=mark, alpha=0.22, edgecolor="none", zorder=5))
        ax.plot(*zip(*pts), color=mark, lw=1.8, zorder=6)

    items = []
    for kk in patch + sorted(corner_tiles - PATCH):
        m, g = tiles[kk]
        x = conj(g, R)
        items.append((act(m, O), str(NAME[proj(x)]), x in RAM, ram_fill if x in RAM else un_fill))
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
    "coordinates": "exact in Q(sqrt 5)",
    "checks": ["r s = half-turn", "homomorphism to S5", "one ramified and one unramified pentagon over each vertex",
               "each triangle maps to one face, keeping orientation"],
}
