"""Five figures on the covers of Bring's surface and the spheres below them (bean qou-geos, issue 20415).

Greys with one blue accent (litlfred, 2026-12-27). The facts each picture shows are asserted before it
is drawn and written to figures/<name>.provenance.json. Coordinates are exact, in Q(sqrt 5), and the
schematic curves are polynomials with rational coefficients; floats appear only when a point is drawn.
Two of the figures are schematic and say so. No measured value and no calibrated q enters.

    python3 bring_covers.py              # check, and draw into figures/
    python3 bring_covers.py --provenance # also write the provenance records (run from a clean commit)
"""
import datetime
import hashlib
import itertools
import json
import math
import os
import subprocess
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import sympy as sp
from matplotlib.patches import Arc, Circle, Ellipse, FancyArrowPatch, Polygon
from matplotlib.patheffects import withStroke

HERE = os.path.dirname(os.path.abspath(__file__))
QOU = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [HERE, os.path.join(HERE, "..")]
import cover_to_sphere as B
import qou_figure_style as st
from exact import Q, bezier_part, combine, cross, dot, graph, ink, poly_at

SHADE, BLUE, INK, GREY, GHOST = "#d5d7da", st.ACCENT, st.INK, st.CONTEXT, st.GHOST
DIM = "#6b7077"  # grey for text
WITNESS = {}


def new(n, size, ratios=None):
    st.apply()
    fig, axes = plt.subplots(1, n, figsize=size, gridspec_kw={"width_ratios": ratios or [1] * n})
    axes = [axes] if n == 1 else list(axes)
    for ax in axes:
        ax.set_aspect("equal")
        ax.axis("off")
    return fig, axes


def halo(colour="white"):
    return [withStroke(linewidth=3, foreground=colour)]


def arrow(ax, a, b, **kw):
    style = dict(arrowstyle="-|>", mutation_scale=14, color=INK, lw=1.4, shrinkA=0, shrinkB=0)
    style.update(kw)
    if style.get("ls", "-") != "-":  # dash the shaft only, so that the head stays whole
        (x0, y0), (x1, y1) = a, b
        ax.plot([x0, x0 + 0.8 * (x1 - x0)], [y0, y0 + 0.8 * (y1 - y0)], color=style["color"], lw=style["lw"],
                ls=style.pop("ls"), zorder=style.get("zorder", 3))
        a = (x0 + 0.85 * (x1 - x0), y0 + 0.85 * (y1 - y0))
    ax.add_patch(FancyArrowPatch(a, b, **style))


# --- the tiling ------------------------------------------------------------------------------------
def tiles(move, reach):
    """Tiles whose centre, after the move, lies within the given (rational) radius of the disc."""
    for kk in B.order:
        m, g = B.tiles[kk]
        m = B.mmul(move, m)
        if B.inside(B.act(m, B.O), reach):
            yield m, g


def draw_tiles(ax, move, reach, swap=False):
    for m, g in tiles(move, reach):
        x = B.conj(g, B.R)
        dark = (x in B.RAM) != swap
        ax.add_patch(Polygon(B.outline(m), closed=True, facecolor=SHADE if dark else "white", edgecolor=GREY,
                             lw=0.7, zorder=1))


def icosahedron(ax, view, edge_colour=INK, scale=1.0, names=True, back=True):
    project, depth = view
    shown = [f for f in B.FACES if depth([sum(B.VERT[i][k] for i in f) for k in range(3)]) > 0]
    front = {tuple(sorted(p)) for f in shown for p in itertools.combinations(f, 2)}
    flat = [tuple(scale * c for c in project(v)) for v in B.VERT]
    for i, j in B.EDGES:
        on = (i, j) in front
        if on or back:
            ax.plot(*zip(flat[i], flat[j]), color=edge_colour if on else GREY, lw=1.2 if on else 0.6,
                    ls="-" if on else st.DASH, zorder=6 if on else 3)
    if names:
        near = {i for p in front for i in p}
        for five, v in B.below.items():
            if v in near:
                ax.text(*flat[v], str(B.NAME[five]), ha="center", va="center", fontsize=11, zorder=9,
                        bbox=dict(boxstyle="circle,pad=0.18", fc="white", ec=INK, lw=0.9))
    return flat, front


# --- round one corner ---------------------------------------------------------------------------
def round_one_corner():
    hub = B.below[B.R]
    faces = [f for f in B.FACES if hub in f]
    # the five faces at the corner, counterclockwise seen from outside
    order = [faces[0]]
    while len(order) < 5:
        f = order[-1]
        a, b = [i for i in f if i != hub]
        if dot(cross(B.VERT[hub], B.VERT[a]), B.VERT[b]) < 0:
            a, b = b, a
        order.append(next(h for h in faces if b in h and h != f))
    letter = {f: "abcde"[i] for i, f in enumerate(order)}

    def round_centre(m, g):
        """Triangles at a pentagon centre, in counterclockwise order: (corner points, face)."""
        out = []
        for _ in range(5):
            c = B.corners(m, g)
            ram = c[0][1] in B.RAM
            for tri in ([(0, 1, 2), (0, 2, 3)] if ram else [(0, 1, 3)]):
                ids = frozenset(B.below[B.proj(c[i][1])] for i in tri)
                out.append(([c[i][0] for i in tri], letter[ids]))
            m, g = B.mmul(m, B.r), B.mul(g, B.R)
        return out

    twice = round_centre(B.IDM, B.ID)
    kk = next(k for k in B.order if B.conj(B.tiles[k][1], B.R) not in B.RAM
              and B.proj(B.conj(B.tiles[k][1], B.R)) == B.R)
    m0, g0 = B.tiles[kk]
    back = B.inverse(m0)
    assert B.mmul(back, m0) == B.IDM
    once = round_centre(B.IDM, g0)

    def cyclic(word, base):
        return any(word == (base * 4)[i:i + len(word)] for i in range(5))

    w2, w1 = "".join(f for _, f in twice), "".join(f for _, f in once)
    assert len(w2) == 10 and len(w1) == 5 and cyclic(w2, "abcde") and cyclic(w1, "abcde")
    WITNESS["bring-round-one-corner"] = {"round the first kind": w2, "round the second kind": w1}

    fig, axs = new(3, (8, 4.0))
    fig.subplots_adjust(left=0.01, right=0.99, top=0.77, bottom=0.10, wspace=0.12)
    for ax, move, tris in ((axs[0], B.IDM, twice), (axs[2], back, once)):
        draw_tiles(ax, move, "0.8")
        for c, f in tris:
            pts = B.segment(c[0], c[1])[:-1] + B.segment(c[1], c[2])[:-1] + B.segment(c[2], c[0])
            hot = f == "a"
            ax.add_patch(Polygon(pts, closed=True, fc=BLUE if hot else "none", alpha=0.25 if hot else 1, ec="none", zorder=3))
            ax.plot(*zip(*pts), color=BLUE, lw=1.3, zorder=4)
        for c, f in tris:
            (x1, y1), (x2, y2) = B.fl(c[1]), B.fl(c[2])
            far = (0.225 if len(tris) == 10 else 0.2) / math.hypot(x1 + x2, y1 + y2)
            ax.text(far * (x1 + x2), far * (y1 + y2), f, ha="center", va="center", fontsize=11, style="italic", zorder=6,
                    path_effects=halo())
        ax.plot(0, 0, "o", color=INK, ms=6, zorder=7)
        ax.set_xlim(-0.86, 0.86)
        ax.set_ylim(-0.86, 0.86)
        ax.add_patch(Circle((0, 0), 0.86, fc="none", ec="none"))
    # the corner below, drawn flat
    ax = axs[1]
    for i in range(5):
        t0, t1 = 2 * math.pi * i / 5 + math.pi / 2, 2 * math.pi * (i + 1) / 5 + math.pi / 2
        p = [(0, 0), (0.7 * math.cos(t0), 0.7 * math.sin(t0)), (0.7 * math.cos(t1), 0.7 * math.sin(t1))]
        ax.add_patch(Polygon(p, closed=True, fc=BLUE if i == 0 else "none", alpha=0.25 if i == 0 else 1, ec="none"))
        ax.add_patch(Polygon(p, closed=True, fc="none", ec=INK, lw=1.4))
        t = (t0 + t1) / 2
        ax.text(0.36 * math.cos(t), 0.36 * math.sin(t), "abcde"[i], ha="center", va="center", fontsize=13, style="italic")
    ax.plot(0, 0, "o", color=INK, ms=7)
    ax.set_xlim(-0.9, 0.9)
    ax.set_ylim(-0.9, 0.9)
    arrow(ax, (-0.93, 0), (-0.74, 0), clip_on=False)
    arrow(ax, (0.93, 0), (0.74, 0), clip_on=False)
    for x, t, s in ((0.17, "Above: first kind of pentagon", "ten triangles:\nthe surface goes round twice"),
                    (0.5, "Below: one corner", "five faces\nof the icosahedron"),
                    (0.83, "Above: second kind", "five triangles:\nthe surface goes round once")):
        fig.text(x, 0.93, t, ha="center", fontsize=11)
        fig.text(x, 0.80, s, ha="center", fontsize=10)
    fig.text(0.5, 0.03, "An odd permutation of Bring’s five coordinates exchanges the two kinds.", ha="center", fontsize=10)
    return fig


# --- the fibre ----------------------------------------------------------------------------------
def fibre_orders():
    # right: unit quaternions with x^2 = y^3 = w^5 = xyw = -1, exactly over Q(sqrt 5)
    phi = (1 + sp.sqrt(5)) / 2
    x = sp.Quaternion(0, 1, 0, 0)
    w = sp.Quaternion(phi / 2, sp.Rational(1, 2), (phi - 1) / 2, 0)
    y = x * sp.Quaternion(w.a, -w.b, -w.c, -w.d)

    def power(q, n):
        out = sp.Quaternion(1, 0, 0, 0)
        for _ in range(n):
            out = out * q
        return [sp.simplify(sp.expand(c)) for c in (out.a, out.b, out.c, out.d)]

    assert power(x, 2) == power(y, 3) == power(w, 5) == power(x * y * w, 1) == [-1, 0, 0, 0]
    # left: 1/2 + 1/4 + 1/5 < 1, so the triangle is hyperbolic; that h has infinite order there is Lean's h_pow_ne_one
    assert sp.Rational(1, 2) + sp.Rational(1, 4) + sp.Rational(1, 5) < 1
    WITNESS["bring-fibre-orders"] = {"h in the binary icosahedral group": "-1", "order of h there": 2,
                                     "order of h over the plane": "infinite (Lean)"}
    fig, axs = new(2, (8, 4.5), [1.1, 1])
    fig.subplots_adjust(left=0.03, right=0.97, top=0.80, bottom=0.19, wspace=0.1)
    ax = axs[0]
    # one turn of a helix from the side: the front half and the back half are cubics
    a = Q("0.62")
    front = [(a, 0), (a, Q("-0.1")), (-a, Q("-0.1")), (-a, Q("0.3"))]
    behind = [(-a, Q("0.3")), (-a, Q("0.7")), (a, Q("0.7")), (a, Q("0.6"))]
    for k in range(-1, 5):
        up = (0, k * Q("0.6"))
        if k < 4:
            ink(ax, bezier_part(behind, Q("0.3") if k < 0 else 0, 1), up, color=GREY, lw=1.2, zorder=2)
        if k >= 0:
            half = bezier_part(front, 0, Q("0.7") if k == 4 else 1)
            ink(ax, half, up, color="white", lw=5, zorder=3, capstyle="butt")
            ink(ax, half, up, color=INK, lw=1.8, zorder=4)
    for k in range(5):
        ax.plot(0.62, 0.6 * k, "o", color=BLUE, ms=8, zorder=5)
        ax.text(0.78, 0.6 * k, ["1", "$h$", "$h^2$", "$h^3$", "$h^4$"][k], va="center", fontsize=13)
    ax.text(0, 2.95, "$\\vdots$", ha="center", va="center", fontsize=15)
    ax.text(0, -0.55, "$\\vdots$", ha="center", va="center", fontsize=15)
    ax.set_xlim(-1.6, 1.9)
    ax.set_ylim(-0.75, 3.15)
    ax = axs[1]
    ax.add_patch(Circle((0, 0), 1, fc="none", ec=INK, lw=1.8))
    ax.plot([1, -1], [0, 0], "o", color=BLUE, ms=8, zorder=5)
    ax.text(1.12, 0, "$1 = h^2$", va="center", fontsize=13)
    ax.text(-1.12, 0, "$h$", va="center", ha="right", fontsize=13)
    ax.set_xlim(-1.8, 2.1)
    ax.set_ylim(-1.45, 1.45)
    for x, t, rel, s in ((0.27, "Over the hyperbolic plane", "$x^2 = y^4 = w^5 = xyw = h$", "one full turn is $h$; the turns\n$h, h^2, h^3, \\ldots$ never come back to 1"),
                         (0.76, "Over the sphere", "$x^2 = y^3 = w^5 = xyw = h$", "a half turn is $h$; two of them come back to 1:\nthe binary icosahedral group in SU(2)")):
        fig.text(x, 0.93, t, ha="center", fontsize=12)
        fig.text(x, 0.86, rel, ha="center", fontsize=12)
        fig.text(x, 0.13, s, ha="center", va="center", fontsize=10)
    fig.text(0.5, 0.025, "Schematic.", ha="center", fontsize=10, color=DIM)
    return fig


# --- blow-ups -----------------------------------------------------------------------------------
def blow_ups():
    st.apply()
    fig, grid = plt.subplots(2, 2, figsize=(8, 8.2))
    axs = list(grid.flat)
    for ax in axs:
        ax.set_aspect("equal")
        ax.axis("off")
    fig.subplots_adjust(left=0.02, right=0.98, top=0.87, bottom=0.115, wspace=0.05, hspace=0.62)
    curve = graph([0, Q("0.58"), 0, Q("-0.36")], -1, 1)
    ax = axs[0]
    for dy in (0.55, -0.55):
        ink(ax, curve, (0, str(dy)), color=INK, lw=1.8)
        ax.plot(0, dy, "o", color=BLUE if dy > 0 else INK, ms=7, zorder=5)
    arrow(ax, (0, 0.28), (0, -0.28))
    # the plane at a point: a circle of directions, and a curve through one of them
    ax = axs[1]
    for k in range(8):
        a = math.pi * k / 8
        for s in (1, -1):
            ax.plot([s * 0.36 * math.cos(a), s * 0.95 * math.cos(a)], [s * 0.36 * math.sin(a), s * 0.95 * math.sin(a)],
                    color=GHOST, lw=1.0)
    ax.add_patch(Circle((0, 0), 0.36, fc="white", ec=BLUE, lw=2.4, zorder=3))
    for s in (1, -1):
        ink(ax, graph([0, 0, Q("0.88")], 0, Q("0.59")), (s * Q("0.36"), 0), (s, 1), color=INK, lw=1.8, zorder=4)
        ax.plot(s * 0.36, 0, "o", color=INK, ms=5, zorder=5)
    # the cone and its blow-up
    ax = axs[2]
    for s in (1, -1):
        ax.plot([-0.95, -0.95 + 0.42], [s * 0.75, 0], color=INK, lw=1.4)
        ax.plot([-0.11, -0.53], [s * 0.75, 0], color=INK, lw=1.4)
        ax.add_patch(Ellipse((-0.53, s * 0.75), 0.84, 0.2, fc="none", ec=INK, lw=1.0))
    ax.plot(-0.53, 0, "o", color=INK, ms=5)
    arrow(ax, (0.12, 0), (-0.14, 0))
    end = Q("0.75")
    side = graph([Q("0.19"), 0, Q("0.23") / end ** 2], -end, end)  # half-width 0.19 at the waist, 0.42 at the rims
    for s in (1, -1):
        ink(ax, side, ("0.58", 0), (s, 1), swap=True, color=INK, lw=1.4)
        ax.add_patch(Ellipse((0.58, s * 0.75), 0.84, 0.2, fc="none", ec=INK, lw=1.0))
    ax.add_patch(Ellipse((0.58, 0), 0.38, 0.12, fc="none", ec=BLUE, lw=2.6, zorder=5))
    # the product of two spheres
    ax = axs[3]
    ax.add_patch(Polygon([(-0.8, -0.8), (0.8, -0.8), (0.8, 0.8), (-0.8, 0.8)], closed=True, fc="#dfe6f2", ec=BLUE, lw=2.4))
    # the curve is x = 1/10 - (7/2) v (v^2 - (13/20)^2); it meets the line x = 1/10 exactly where v is 0 or 13/20 up to sign
    x0, h0 = Q(1, 10), Q(13, 20)
    poly = [x0, Q(7, 2) * h0 ** 2, 0, -Q(7, 2)]
    hits = [-h0, Q(0), h0]
    assert all(poly_at(poly, h) == x0 for h in hits) and len(set(hits)) == 3 == len(poly) - 1
    ink(ax, graph(poly, Q("-0.8"), Q("0.8")), swap=True, color=INK, lw=1.8, zorder=3)
    x0 = float(x0)
    ax.plot([x0, x0], [-0.8, 0.8], color=GREY, lw=1.6, zorder=2)
    WITNESS["bring-which-blow-up"] = {"meetings drawn on the line": len(hits),
                                      "bidegree of Bring's curve": [3, 3]}
    for h in hits:
        ax.plot(x0, float(h), "o", color=INK, ms=7, zorder=5)
    ax.text(0.86, 0.4, "Bring’s\nsurface", va="center", fontsize=10)
    ax.text(x0, -0.93, "a line", ha="center", va="center", fontsize=10)
    for ax in axs:
        ax.set_xlim(-1.3, 1.3)
        ax.set_ylim(-1.0, 1.0)
    top = ["A point of a smooth curve", "A point of the plane", "The vertex of Bring’s cone", "The vertex of the complex light cone"]
    low = ["Blowing up changes nothing:\nthe point stays a point.",
           "The point becomes a sphere of directions.\nA smooth curve meets it once: opposite\npoints of the circle are one direction.",
           "The vertex becomes Bring’s surface;\nnothing else changes.",
           "The vertex becomes sphere × sphere.\nEach line in it is a sphere, and meets Bring’s\nsurface three times, counted with multiplicity."]
    for i in range(4):
        cx, y0 = (0.26, 0.74)[i % 2], (0.905, 0.42)[i // 2]
        fig.text(cx, y0, top[i], ha="center", fontsize=11.5)
        fig.text(cx, y0 - 0.335, low[i], ha="center", va="top", fontsize=10, linespacing=1.3)
    fig.text(0.5, 0.965, "Schematic: one real dimension for each complex one. Blue: what replaces the point.", ha="center", fontsize=10, color=DIM)
    return fig


# --- what survives ------------------------------------------------------------------------------
def surviving_axis():
    # five of the sixty even permutations fix a vertex of the icosahedron, so five rotations keep its axis upright
    keep = [g for g in B.S5 if B.even(g) and B.conj(g, B.R) == B.R]
    assert len(keep) == 5
    # the bracket is f times the area form: f = 1 - z on the standard sphere, f = z on the equatorial one.
    # A half-turn about a horizontal axis keeps the area form and sends z to -z.
    z = sp.symbols("z")
    assert sp.expand(z.subs(z, -z) + z) == 0 and sp.expand((1 - z).subs(z, -z) + (1 - z)) != 0
    WITNESS["podles-surviving-axis"] = {"rotations about the upright axis": 5, "of": 60,
                                        "half-turn negates the bracket": {"standard": False, "equatorial": True}}
    fig, axs = new(3, (8, 4.0))
    fig.subplots_adjust(left=0.01, right=0.99, top=0.82, bottom=0.17, wspace=0.06)
    hub = B.below[B.R]
    # the five-fold axis that stays is drawn upright, tipped a little towards the reader
    up, other = B.VERT[hub], B.VERT[(hub + 1) % 12]
    eye = combine((Q("0.335"), up), (Q("-0.38"), other), (Q("0.215"), cross(up, other)))
    view = B.view(eye, up)
    for ax, keep in ((axs[0], None), (axs[1], hub)):
        flat, front = icosahedron(ax, view, names=False, edge_colour=GREY, scale=0.86, back=False)
        done = set()
        for v in range(12):
            w = next(i for i in range(12) if all(x + y == 0 for x, y in zip(B.VERT[i], B.VERT[v])))
            if (w, v) in done:
                continue
            done.add((v, w))
            if view[1](B.VERT[v]) < 0:
                v, w = w, v
            hot = keep is None or keep in (v, w)
            p, q = flat[v], flat[w]
            col = INK if keep is None else (BLUE if hot else GHOST)
            lw = 1.6 if keep is None else (2.8 if hot else 1.0)
            ax.plot(*zip(p, [1.3 * c for c in p]), color=col, lw=lw, zorder=8 if hot else 2)
            ax.plot(*zip(p, [1.3 * c for c in q]), color=col, lw=lw * 0.6, ls=st.DASH, zorder=2 if keep is None or not hot else 4)
            ax.plot(*p, "o", color=col, ms=7 if hot else 4, zorder=9 if hot else 7)
        assert len(done) == 6
        ax.set_xlim(-1.25, 1.25)
        ax.set_ylim(-1.25, 1.25)
    ax = axs[2]
    for cx, kind in ((-0.70, "standard"), (0.55, "equatorial")):
        ax.add_patch(Circle((cx, 0.05), 0.55, fc="none", ec=GREY, lw=1.2))
        ax.add_patch(Arc((cx, 0.05), 1.1, 0.3, theta1=0, theta2=180, ec=GHOST, lw=1.0, ls=st.DASH))
        if kind == "standard":
            ax.add_patch(Arc((cx, 0.05), 1.1, 0.3, theta1=180, theta2=360, ec=GHOST, lw=1.0))
            ax.plot(cx, 0.60, "o", color=BLUE, ms=9)
        else:
            ax.add_patch(Arc((cx, 0.05), 1.1, 0.3, theta1=0, theta2=180, ec=BLUE, lw=2.0, ls=st.DASH, zorder=4))
            ax.add_patch(Arc((cx, 0.05), 1.1, 0.3, theta1=180, theta2=360, ec=BLUE, lw=2.4, zorder=4))
            ax.add_patch(FancyArrowPatch((cx + 0.16, 0.68), (cx + 0.16, -0.58), connectionstyle="arc3,rad=-0.95", arrowstyle="<|-|>",
                                         mutation_scale=10, color=INK, lw=1.2))
            ax.plot([cx - 0.66, cx + 0.66], [0.05, 0.05], color=INK, lw=1.0, ls=(0, (6, 2, 1, 2)), zorder=5)  # axis of the half-turn
            ax.text(cx + 0.1, 0.82, "$q \\leftrightarrow 1/q$", ha="center", fontsize=11)
        ax.text(cx, -0.70, kind + ("\none pole" if kind == "standard" else "\na circle"), ha="center", va="top", fontsize=10.5)
    ax.set_xlim(-1.3, 1.4)
    ax.set_ylim(-1.25, 1.25)
    for cx, t, s in ((0.17, "q = 1", "all 60 rotations are left;\nthe six five-fold axes are drawn"),
                     (0.5, "q > 0, q ≠ 1", "with a five-fold axis upright,\nonly its five rotations are left"),
                     (0.83, "Where the Poisson\nbracket vanishes", "a half-turn about a horizontal axis\ntakes q to 1/q only on the equatorial")):
        fig.text(cx, 0.965, t, ha="center", va="top", fontsize=11.5)
        fig.text(cx, 0.125, s, ha="center", va="top", fontsize=10)
    return fig


# --- output ----------------------------------------------------------------------------------------
GEN = "computations/figures/bring_covers/bring_covers.py"
LEAN = "qou:QOU.BringsSurface."
FIGURES = {
    "bring-plane-to-sphere": (B.draw, "Bring's pentagons over the icosahedron", {"tiling": "{5,4}", "degree": 3}, [
        LEAN + "BringPentagonsFiveCycles.proj_fibre", LEAN + "BringPentagonsFiveCycles.label_proj"]),
    "bring-round-one-corner": (round_one_corner, "The two kinds of pentagon over one corner of the icosahedron",
                               {"triangles_first_kind": 10, "triangles_second_kind": 5}, [
        LEAN + "BringPentagonsFiveCycles.proj_fibre", LEAN + "BringPentagonsFiveCycles.ram_conj_odd"]),
    "bring-fibre-orders": (fibre_orders, "The fibre rotation over the hyperbolic plane and over the sphere",
                           {"left": "(2,4,5)", "right": "(2,3,5)"}, [
        LEAN + "BringCoverSide.h_central", LEAN + "BringCoverSide.Data.h_pow_ne_one"]),
    "bring-which-blow-up": (blow_ups, "What replaces a point under four blow-ups", {"schematic": True}, []),
    "podles-surviving-axis": (surviving_axis, "What is left of the icosahedral rotations on a Podleś sphere",
                              {"range": "q > 0, q ≠ 1"}, []),
}
EXTRA = {"bring-which-blow-up": ["computations/probes/bring_cover_sphere/divisor_checks.py"]}


def record(name, title, params, lean, uses):
    """The provenance record; generatedWith must match simulators/lib/figure-provenance.js."""
    def git(*a):
        return subprocess.run(["git", "-C", QOU, *a], capture_output=True, text=True, check=True).stdout

    def sha(p):
        with open(os.path.join(QOU, p), "rb") as f:
            return hashlib.sha256(f.read()).hexdigest()

    here = "computations/figures/bring_covers/"
    files = [GEN, here + "cover_to_sphere.py", here + "exact.py", "computations/figures/qou_figure_style.py"] + EXTRA.get(name, [])
    with open(os.path.join(QOU, "figures/collision-network-class.provenance.json")) as f:
        context = json.load(f)["@context"]
    svg, now = f"figures/{name}.svg", datetime.datetime.now(datetime.timezone.utc)
    commit = git("rev-parse", "HEAD").strip()
    rec = {
        "$schema": "qou-figure-provenance/v1", "@context": context, "id": f"fig:{name}", "type": "prov:Entity", "title": title,
        "generator": {"kind": "script", "title": "Bring covers figure", "path": GEN, "commit": commit,
                      "uncommittedChanges": [f for f in files if git("status", "--porcelain", "--", f).strip()],
                      "files": {f: sha(f) for f in files}, "engine": "python3 + matplotlib"},
        "view": None, "params": params, "seed": None, "lean": lean, "uses": uses, "empiricalInputs": False,
        "output": {"path": svg, "pdf": f"figures/{name}.pdf", "mime": "image/svg+xml", "sha256": sha(svg)},
        "witness": WITNESS[name],
        "generatedAt": now.strftime("%Y-%m-%dT%H:%M:%SZ"), "generatedBy": GEN + " --provenance",
    }

    def show(v):
        return ("on" if v else "off") if isinstance(v, bool) else str(v)

    values = ", ".join(f"{k} = {show(params[k])}" for k in sorted(params))
    rec["generatedWith"] = "; ".join([
        f"Generated with: Bring covers figure, {values}", f"{GEN} at {commit[:7]} (python3 + matplotlib)", "no random seed",
        f"output sha256 {rec['output']['sha256'][:12]}", rec["generatedAt"][:10]]) + "."
    with open(os.path.join(QOU, f"figures/{name}.provenance.json"), "w") as f:
        json.dump(rec, f, indent=2, ensure_ascii=False)
        f.write("\n")


USES = {
    "bring-plane-to-sphere": ["def:brings-surface", "rem:bring-and-exceptional-divisor"],
    "bring-round-one-corner": ["fig:bring-plane-to-sphere"],
    "bring-fibre-orders": ["rem:bring-cone-link-unit-tangent-bundle"],
    "bring-which-blow-up": ["rem:bring-and-exceptional-divisor"],
    "podles-surviving-axis": ["prop:podles-spinor-curvature-trace"],
}

if __name__ == "__main__":
    WITNESS["bring-plane-to-sphere"] = B.WITNESS
    for name, (draw, title, params, lean) in FIGURES.items():
        fig = draw()
        base = os.path.join(QOU, "figures", name)
        fig.savefig(base + ".svg", metadata={"Date": None})
        fig.savefig(base + ".pdf", metadata={"CreationDate": None, "ModDate": None})
        plt.close(fig)
        if "--provenance" in sys.argv:
            record(name, title, params, lean, USES[name])
    print(json.dumps(WITNESS, ensure_ascii=False))
