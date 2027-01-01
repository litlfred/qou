"""Non-abelian Stokes round one tetrahedron, with one charge through it.

The walk 0 -> 1 -> 2 -> 3 -> 0 splits the four faces into two above and two below. Both pairs give
the value of the walk: f012 f023 = f123 f013 (f123 carried to vertex 0 along the edge 01).
Checked exactly (free group on the six edges, rational positions) before drawing.
Usage: python3 draw_tetrahedron.py OUTDIR
"""
import json, os, sys
from fractions import Fraction as F
import numpy as np
from draw import NEAR, artin, turns, reduce, braid, arrow, plt, ACC, GREY, INK

# the edges 02 (above) and 13 (below) cross at right angles when seen from above; 1 is nearest the viewer
V = {0: (-1, 0, 1), 1: (0, -1, -1), 2: (1, 0, 1), 3: (0, 1, -1)}     # heights in units of 1/sqrt 2
WALK = [0, 1, 2, 3, 0]
N = (F(-2, 5), F(-1, 5))                                              # the vertical charge line

def g(*path):
    return reduce([(10 * min(a, b) + max(a, b)) * (1 if a < b else -1) for a, b in zip(path, path[1:])])
f012, f023, f013, f123 = g(0, 1, 2, 0), g(0, 2, 3, 0), g(0, 1, 3, 0), g(0, 1, 2, 3, 1, 0)
assert reduce(f012 + f023) == reduce(f123 + f013) == g(*WALK)
assert reduce(f012 + f023) != reduce(f023 + f012)

def pierced(face):
    a, b, c = (V[i] for i in face); det = (b[0]-a[0])*(c[1]-a[1]) - (c[0]-a[0])*(b[1]-a[1])
    u = F((N[0]-a[0])*(c[1]-a[1]) - (c[0]-a[0])*(N[1]-a[1])) / det; v = F((b[0]-a[0])*(N[1]-a[1]) - (N[0]-a[0])*(b[1]-a[1])) / det
    return (min(u, v, 1 - u - v) > 0), a[2] + u * (b[2] - a[2]) + v * (c[2] - a[2])
HIT = {f: pierced(f) for f in ((0, 1, 2), (0, 2, 3), (1, 2, 3), (0, 1, 3))}
assert [h[0] for h in HIT.values()] == [True, False, False, True]
TOP, BOT = HIT[(0, 1, 2)][1], HIT[(0, 1, 3)][1]
assert BOT < TOP

def crossings():
    out = []
    for p, q in zip(WALK, WALK[1:]):
        (x0, y0, _), (x1, y1, _) = V[p], V[q]
        if min(x0, x1) < N[0] < max(x0, x1):
            t = F(N[0] - x0) / (x1 - x0); out.append(((p, q), 1 if (y0 + t * (y1 - y0) < N[1]) == (x1 > x0) else -1))
    return out
X = crossings(); WORD = [(0, e) for _, e in X]
assert WORD == NEAR and artin(WORD) == artin(NEAR) and turns(WORD)["m*n1"] == 1

AZ, EL, S = np.radians(-10), np.radians(62), 2.3
def P(x, y, z):
    x, y, z = float(x), float(y), float(z) / np.sqrt(2)
    u, v = x * np.cos(AZ) + y * np.sin(AZ), -x * np.sin(AZ) + y * np.cos(AZ)
    return S * np.array([u, z * np.cos(EL) + v * np.sin(EL)])
TINT = "#e9d5cb"

def num(ax, p, k):
    ax.text(*p, 'AB'[k - 1], fontsize=12, ha="center", va="center", color="white", zorder=12,
            bbox=dict(boxstyle="circle,pad=.22", fc=INK, ec="white", lw=1.2))

def main(out):
    fig, ax = plt.subplots(figsize=(11.4, 8.2)); ax.set_aspect("equal"); ax.axis("off")
    T = dict(ha="center", va="center", color=INK)
    # (a) the tetrahedron
    O = np.array([2.8, 7.6]); pt = lambda p: O + P(*p); v = {i: pt(V[i]) for i in V}
    for f, c in (((0, 1, 3), TINT), ((0, 1, 2), GREY), ((0, 2, 3), GREY)):
        ax.fill(*np.array([v[i] for i in f]).T, color=c, alpha=.8 if c == TINT else (.2 if 1 in f else .09), lw=0, zorder=0 if c == TINT else 5)
    at = lambda z: pt((N[0], N[1], z))
    line = lambda a, b, z, d=False: ax.plot(*np.array([at(a), at(b)]).T, color=GREY, lw=3 if not d else 2.4, ls=(0, (2, 1.6)) if d else "-", zorder=z, solid_capstyle="round")
    line(-3.1, float(BOT), 1, False); line(float(BOT), float(TOP), 4, True); line(float(TOP), 3.9, 8)
    ax.plot(*np.array([v[0], v[2]]).T, color=GREY, lw=2, zorder=6); ax.plot(*np.array([v[1], v[3]]).T, color=GREY, lw=1.8, ls=(0, (4, 3)), zorder=3)
    for p, q in zip(WALK, WALK[1:]):
        back = 3 in (p, q); ax.plot(*np.array([v[p], v[q]]).T, color="white", lw=8, zorder=6.5 if not back else 6.2)
        ax.plot(*np.array([v[p], v[q]]).T, color=ACC, lw=3.6, zorder=7, solid_capstyle="round")
        u = (v[q] - v[p]) / np.linalg.norm(v[q] - v[p]); m = v[p] + (.3 if (p, q) not in [x[0] for x in X] else .25) * (v[q] - v[p]); arrow(ax, m, m + .34 * u)
    for i, o in ((0, (-.35, 0)), (1, (.1, -.4)), (2, (.35, 0)), (3, (.3, .36))): ax.text(*(v[i] + o), str(i), fontsize=16, **T)
    ax.plot(*v[0], "o", color=ACC, ms=8, zorder=10)
    ax.plot(*at(float(BOT)), "o", color=INK, ms=6, zorder=9); ax.plot(*at(float(TOP)), "o", mfc="white", mec=INK, ms=7, zorder=9)
    for k, ((p, q), _) in enumerate(X, 1):                            # where the walk passes the line, as drawn
        t = (at(0)[0] - v[p][0]) / (v[q][0] - v[p][0]); assert 0 < t < 1; num(ax, v[p] + t * (v[q] - v[p]), k)
    ax.text(*(at(3.9) + [-.4, -.1]), "$L^{n}$", fontsize=18, **T); ax.text(*(v[0] + [-.25, .55]), "$L^{m}$", fontsize=18, ha="center", va="center", color=ACC)
    # (b) the braid
    bx, by, h = 9.2, 6.0, 1.6
    braid(ax, NEAR, bx, by, h, n=2); arrow(ax, (bx, by + 2 * h - .1), (bx, by + 2 * h + .32))
    for k in (0, 1): num(ax, (bx + 1.6, by + h * (k + .5)), k + 1); ax.text(bx + 2.05, by + h * (k + .5), ("in front", "behind")[k], fontsize=14, ha="left", va="center", color=INK)
    ax.text(bx, by - .42, "$L^{m}$", fontsize=18, ha="center", va="center", color=ACC); ax.text(bx + 1, by - .42, "$L^{n}$", fontsize=18, **T)
    # (c), (d) the two halves from above
    U = 1.75
    for cx, diag, faces, hit, z, name, rule in ((2.8, (0, 2), ((0, 1, 2), (0, 2, 3)), (0, 1, 2), TOP, "(c) over the top: two faces", r"$f_{012}\,f_{023}=\lambda^{mn}\cdot 1$"),
                                            (10.1, (1, 3), ((1, 2, 3), (0, 1, 3)), (0, 1, 3), BOT, "(d) under the bottom: the other two", r"$f_{123}\,f_{013}=1\cdot\lambda^{mn}$")):
        c = np.array([cx, 1.2]); w = {i: c + U * np.array(V[i][:2], float) for i in V}
        for f in faces:
            ax.fill(*np.array([w[i] for i in f]).T, color=TINT if f == hit else "white", lw=0, zorder=0)
            m = np.mean([w[i] for i in f], axis=0)
            off = {(0, 1, 2): (.35, -.12), (0, 2, 3): (0, 0), (1, 2, 3): (0, 0), (0, 1, 3): (-.02, .42)}[f]
            ax.text(*(m + off), r"$\lambda^{mn}$" if f == hit else "$1$", fontsize=19, ha="center", va="center", color=ACC if f == hit else INK)
        ax.plot(*np.array([w[diag[0]], w[diag[1]]]).T, color=GREY, lw=2, zorder=2)
        for p, q in zip(WALK, WALK[1:]):
            ax.plot(*np.array([w[p], w[q]]).T, color=ACC, lw=3.6, zorder=3, solid_capstyle="round"); d = w[q] - w[p]; arrow(ax, w[p] + .45 * d, w[p] + .6 * d)
        for i, o in ((0, (-.3, 0)), (1, (0, -.32)), (2, (.3, 0)), (3, (0, .3))): ax.text(*(w[i] + o), str(i), fontsize=14, **T)
        ax.plot(*w[0], "o", color=ACC, ms=7, zorder=5)
        e = c + U * np.array([float(N[0]), float(N[1])]); ax.plot(*e, "o", mfc="white" if hit == (0, 1, 2) else INK, mec=INK, ms=8, zorder=5)
        ax.text(cx, -1.35, rule, fontsize=18, **T); ax.text(cx, 3.75, name, fontsize=14.5, **T)
    ax.text(6.45, 1.2, "$=$", fontsize=28, **T)
    ax.text(2.8, 11.0, "(a) the walk round one tetrahedron", fontsize=14.5, **T); ax.text(10.1, 11.0, "(b) the same walk as a braid", fontsize=14.5, **T)
    ax.set_xlim(-.9, 13.4); ax.set_ylim(-1.8, 11.35)
    os.makedirs(out, exist_ok=True)
    for ext, meta in (("svg", {"Date": None}), ("pdf", {"CreationDate": None})):
        fig.savefig(f"{out}/fig-charge-line-stokes-tetrahedron.{ext}", bbox_inches="tight", metadata=meta)
    if "--png" in sys.argv: fig.savefig(sys.argv[-1], dpi=170, bbox_inches="tight")
    json.dump({"walk": WALK, "identity": "f012 f023 = f123 f013 = walk, in the free group on six edges; f123 based at 0 along 01",
               "charge": [str(c) for c in N], "pierced": {"".join(map(str, f)): h[0] for f, h in HIT.items()},
               "heights": [str(BOT), str(TOP)], "word": WORD, "turns": turns(WORD)["m*n1"]},
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "charge-line-stokes-tetrahedron.json"), "w"), indent=2)

main(sys.argv[1])
