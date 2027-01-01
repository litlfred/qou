"""The charge line of draw.py on the tetrahedral-octahedral (face-centred cubic) honeycomb.

L^m walks along lattice edges; L^n1 and L^n2 are straight and pierce two triangles.
Positions are rational in lattice coordinates (a, b, c): a*e1 + b*e2 + c*e3, with e1, e2, e3
the edges of one regular tetrahedron. The braid word is read off from them and compared with draw.py.
Usage: python3 draw_lattice.py OUTDIR
"""
import json, os, sys
from fractions import Fraction as F
import numpy as np
from draw import LOOP, FAR, NEAR, artin, turns, reduce, braid, arrow, plt, ACC, GREY, INK

P0, P1, P2, Q0, Q1 = (0, 0), (1, 0), (2, 0), (0, 1), (1, 1)
T1, TM, T2 = (P0, P1, Q0), (P1, Q1, Q0), (P1, P2, Q1)
# seen from the front: x = a + b/2 to the right, b away from the viewer
def seen(p): return (F(p[0]) + F(p[1]) / 2, F(p[1]))
N1, N2 = (F(3, 10), F(1, 5)), (F(3, 2), F(1, 5))          # lattice coordinates of the two charges

def word(path):
    """Crossings of the walk with the two charges, in order: (generator, sign), and where."""
    w, where = [], []
    for p, q in zip(path, path[1:]):
        (x0, d0), (x1, d1) = seen(p), seen(q); hits = []
        for k, n in enumerate((N1, N2)):
            x, d = seen(n); assert x not in (x0, x1)
            if min(x0, x1) < x < max(x0, x1):
                t = (x - x0) / (x1 - x0); front = d0 + t * (d1 - d0) < d; right = x1 > x0
                hits.append((t, k, 1 if front == right else -1))
        for t, k, e in sorted(hits):
            w.append((k, e)); where.append((p[0] + t * (q[0] - p[0]), p[1] + t * (q[1] - p[1])))
    return w, where

def edges(path):
    ids = {}
    out = []
    for p, q in zip(path, path[1:]):
        k = tuple(sorted((p, q))); i = ids.setdefault(k, sum(1000 ** j * (c + 1) for j, c in enumerate(k[0] + k[1])))
        out.append(i if (p, q) == k else -i)
    return reduce(out)

def bary(tri, n):
    (a0, b0), (a1, b1), (a2, b2) = tri
    det = (a1 - a0) * (b2 - b0) - (a2 - a0) * (b1 - b0)
    u = F((n[0] - a0) * (b2 - b0) - (a2 - a0) * (n[1] - b0), det); v = F((a1 - a0) * (n[1] - b0) - (n[0] - a0) * (b1 - b0), det)
    return (1 - u - v, u, v)

WALK = [P0, P1, P2, Q1, Q0, P0]
FARW, MIDW, NEARW = [P0, P1, P2, Q1, P1, P0], [P0, P1, Q1, Q0, P1, P0], [P0, P1, Q0, P0]
W, AT = word(WALK)
assert W == LOOP and word(FARW)[0] == FAR and word(NEARW)[0] == NEAR
assert artin(word(MIDW)[0]) == artin([])
assert edges(WALK) == reduce(edges(FARW) + edges(MIDW) + edges(NEARW))      # edge paths, free group
inside = lambda t, n: min(bary(t, n)) > 0
assert [[inside(t, n) for n in (N1, N2)] for t in (T1, TM, T2)] == [[True, False], [False, False], [False, True]]
# a vertical line leaves an upright tetrahedron through the lid over the smallest base coordinate
def lid(t, n):
    b = bary(t, n); i = b.index(min(b)); assert b.count(min(b)) == 1
    return i, 3 * min(b)              # opposite vertex, height as a fraction of the apex
assert lid(T1, N1)[0] == 2 and lid(T2, N2)[0] == 2      # both leave through the front lid

# ---------- drawing ----------
R3, R23 = np.sqrt(3), np.sqrt(2 / 3)
AZ, EL = np.radians(-14), np.radians(27)
def xyz(a, b, c=0): return np.array([a + b / 2 + c / 2, b * R3 / 2 + c * R3 / 6, c * R23], float)
def proj(v, az=AZ, el=EL):
    x = v[0] * np.cos(az) + v[1] * np.sin(az); y = -v[0] * np.sin(az) + v[1] * np.cos(az)
    return np.array([x, v[2] * np.cos(el) + y * np.sin(el)])
SH, TINT = "#f3ebe6", "#e9d5cb"

def tip(p, q):
    """Where the arrow sits on a step: away from its crossing."""
    _, at = word([p, q])
    if not at: return .46
    i = 0 if p[0] != q[0] else 1
    return .7 if abs(float(at[0][i] - p[i])) < .5 else .2

def num(ax, p, k):
    ax.text(*p, str(k), fontsize=11.5, ha="center", va="center", color="white", zorder=12,
            bbox=dict(boxstyle="circle,pad=.22", fc=INK, ec="white", lw=1.2))

def seg(ax, p, q, **k): ax.plot([p[0], q[0]], [p[1], q[1]], solid_capstyle="round", **k)

def main(out):
    fig, ax = plt.subplots(figsize=(11.2, 9.4)); ax.set_aspect("equal"); ax.axis("off")
    T = dict(ha="center", va="center", color=INK)
    # (a) the lattice
    S, O = 2.7, np.array([.4, 6.3])
    pt = lambda a, b, c=0: O + S * proj(xyz(a, b, c))
    for b in range(0, 2):
        for a in range(0, 3 if b == 0 else 2):
            v = [pt(a, b), pt(a + 1, b), pt(a, b + 1)]; top = pt(a, b, 1); main_t = b == 0 and a in (0, 1)
            col, lw, z = (GREY, 1.5, 4) if main_t else ("#cfd2d6", 1.0, 1)
            if main_t:
                ax.fill(*np.array(v).T, color=TINT, lw=0, zorder=2)
                ax.fill(*np.array([v[0], v[1], top]).T, color=GREY, alpha=.13, lw=0, zorder=5)
            for i in range(3):
                seg(ax, v[i], v[(i + 1) % 3], color=col, lw=lw, zorder=z); seg(ax, v[i], top, color=col, lw=lw, zorder=z)
    for a in (0, 1, 2):                                     # edges joining the apices: the next layer
        if a < 2: seg(ax, pt(a, 0, 1), pt(a + 1, 0, 1), color="#cfd2d6", lw=1, zorder=1)
    for n, t, nm in ((N1, T1, "$L^{n_1}$"), (N2, T2, "$L^{n_2}$")):
        h = float(lid(t, n)[1]); g = xyz(float(n[0]), float(n[1]))
        at = lambda z: O + S * proj(g + np.array([0, 0, z * R23]))
        seg(ax, at(-.42), at(-.17), color=GREY, lw=3, zorder=3); ax.plot(*np.array([at(-.17), at(0)]).T, color=GREY, lw=2, ls=(0, (2, 1.6)), zorder=3)
        ax.plot(*np.array([at(0), at(h)]).T, color=GREY, lw=2.4, ls=(0, (2, 1.6)), zorder=6)
        seg(ax, at(h), at(1.5), color=GREY, lw=3, zorder=8)
        ax.plot(*at(0), "o", color=INK, ms=5, zorder=8); ax.plot(*at(h), "o", mfc="white", mec=INK, ms=6, zorder=9)
        ax.text(*(at(1.5) + [0, .25]), nm, fontsize=17, **T)
    pts = [pt(*p) for p in WALK]
    for (p, q), (i, j) in zip(zip(pts, pts[1:]), zip(WALK, WALK[1:])):
        seg(ax, p, q, color=ACC, lw=3.4, zorder=7)
        u = (q - p) / np.linalg.norm(q - p); m = p + tip(i, j) * (q - p); arrow(ax, m, m + .3 * u)
    ax.plot(*pts[0], "o", color=ACC, ms=8, zorder=10); ax.text(*(pts[0] + [-.38, -.05]), "$L^{m}$", fontsize=17, ha="center", va="center", color=ACC)
    for k, p in enumerate(AT, 1): num(ax, pt(float(p[0]), float(p[1])), k)
    # (b) the braid of the walk
    X, Y, h = 11.0, 5.9, 1.0
    braid(ax, LOOP, X, Y, h); arrow(ax, (X, Y + 4 * h - .1), (X, Y + 4 * h + .3))
    for j, t in enumerate(("$L^{m}$", "$L^{n_1}$", "$L^{n_2}$")):
        ax.text(X + j, Y - .4, t, fontsize=17, ha="center", va="center", color=ACC if j == 0 else INK)
    for k, (i, e) in enumerate(LOOP):
        num(ax, (X + 2.55, Y + h * (k + .5)), k + 1); ax.text(X + 3.0, Y + h * (k + .5), rf"$\sigma_{i}$", fontsize=16, ha="left", va="center", color=INK)
    # (c) the three triangles from above
    U, B = 2.75, np.array([0, .55])
    top = lambda p: B + U * np.array([float(p[0]) + float(p[1]) / 2, float(p[1]) * R3 / 2])
    for t, val, c in ((T1, r"$\lambda^{mn_1}$", TINT), (TM, "$1$", "white"), (T2, r"$\lambda^{mn_2}$", TINT)):
        v = np.array([top(p) for p in t]); ax.fill(*v.T, color=c, lw=0, zorder=0)
        ax.text(*(v.mean(0) + [0, .3 if t != TM else .1]), val, fontsize=19, ha="center", va="center", color=ACC if t != TM else INK)
    for p, q in ((P1, Q0), (P1, Q1)): seg(ax, top(p), top(q), color=GREY, lw=1.5, zorder=2)
    for p, q in zip(WALK, WALK[1:]):
        a, b = top(p), top(q); seg(ax, a, b, color=ACC, lw=3.4, zorder=3); m = a + tip(p, q) * (b - a); arrow(ax, m, m + .3 * (b - a) / U)
    for n, nm in ((N1, "$n_1$"), (N2, "$n_2$")):
        g = top(n); ax.plot(*g, "o", color=GREY, ms=9, zorder=5); ax.text(g[0] + .42, g[1] - .02, nm, fontsize=14, **T)
    for k, p in enumerate(AT, 1): num(ax, top(p), k)
    ax.plot(*top(P0), "o", color=ACC, ms=8, zorder=10)
    ax.text(top(P1)[0], -.35, r"product over the triangles: $\lambda^{m(n_1+n_2)}$", fontsize=16, **T)
    # (d) one tetrahedron: base against lids
    S2, O2 = 3.0, np.array([9.6, .4])
    pd = lambda a, b, c=0: O2 + S2 * proj(xyz(a, b, c), np.radians(-14), np.radians(24))
    v = [pd(0, 0), pd(1, 0), pd(0, 1)]; A = pd(0, 0, 1)
    ax.fill(*np.array(v).T, color=TINT, lw=0, zorder=0); ax.fill(*np.array([v[0], v[1], A]).T, color=GREY, alpha=.15, lw=0, zorder=3)
    for p, q, hid in ((v[0], v[1], 0), (v[1], v[2], 1), (v[2], v[0], 1), (v[0], A, 0), (v[1], A, 0), (v[2], A, 1)):
        ax.plot([p[0], q[0]], [p[1], q[1]], color=GREY, lw=1.8, ls=(0, (4, 3)) if hid else "-", zorder=2 if hid else 4)
    hh = float(lid(T1, N1)[1]); g = xyz(float(N1[0]), float(N1[1]))
    at = lambda z: O2 + S2 * proj(g + np.array([0, 0, z * R23]), np.radians(-14), np.radians(24))
    ax.plot(*np.array([at(-.28), at(hh)]).T, color=GREY, lw=2.4, ls=(0, (2, 1.6)), zorder=2); seg(ax, at(hh), at(.98), color=GREY, lw=3, zorder=6)
    ax.plot(*at(0), "o", color=INK, ms=6, zorder=7); ax.plot(*at(hh), "o", mfc="white", mec=INK, ms=7, zorder=8)
    ax.text(*(at(.98) + [-.45, -.1]), "$L^{n_1}$", fontsize=16, **T)
    for q, y, t in ((at(0), .75, r"in through the base: $\lambda^{mn_1}$"), (at(hh), 1.6, r"out through one lid: $\lambda^{mn_1}$")):
        seg(ax, q, (13.0, y), color=INK, lw=.7, zorder=9); ax.text(13.1, y, t, fontsize=14, ha="left", va="center", color=INK)
    ax.text(13.1, 2.45, "the other two lids: $1$", fontsize=14, ha="left", va="center", color=INK)
    for x, y, t in ((4.0, 10.95, "(a) the walk on the lattice of tetrahedra"), (X + 1.2, 10.95, "(b) the same walk as a braid"),
                    (top(P1)[0], 4.0, "(c) its three triangles from above"), (12.4, 4.0, "(d) base or lids: the same value")):
        ax.text(x, y, t, fontsize=14, **T)
    ax.set_xlim(-1.2, 17.2); ax.set_ylim(-.8, 11.3)
    os.makedirs(out, exist_ok=True)
    for ext, meta in (("svg", {"Date": None}), ("pdf", {"CreationDate": None})):
        fig.savefig(f"{out}/fig-charge-line-stokes-lattice.{ext}", bbox_inches="tight", metadata=meta)
    if "--png" in sys.argv: fig.savefig(sys.argv[-1], dpi=170, bbox_inches="tight")
    json.dump({"walk": WALK, "charges": [[str(c) for c in n] for n in (N1, N2)], "word_read_from_positions": W,
               "crossing_points": [[str(c) for c in p] for p in AT], "turns": turns(W),
               "pierced": {"near triangle": "n1", "middle triangle": None, "far triangle": "n2"},
               "edge_path": "walk = far . middle . near in the free group on the edges",
               "lid_pierced": "front", "exit_height": [str(lid(T1, N1)[1]), str(lid(T2, N2)[1])]},
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "charge-line-stokes-lattice.json"), "w"), indent=2)

main(sys.argv[1])
