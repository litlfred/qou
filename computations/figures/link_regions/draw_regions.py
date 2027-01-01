#!/usr/bin/env python3
"""Two figures: the factors of one crossing, and the regions of the figure-eight knot as a closed braid.

Checked before drawing: in Z[w]/(w^2 - w + 1), with denominators, the factors at each of the six regions multiply to 1.
The factors are those of `MathlibExt.TileIntegral.Crossing.regNum` and `regDen`; the values are `figureEightPoint`.

    python3 computations/figures/link_regions/draw_regions.py        # writes figures/link-regions/*.svg, *.pdf and the witness
"""
import json
import math
import sys
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import qou_figure_style as st  # noqa: E402

st.apply()
import matplotlib.pyplot as plt  # noqa: E402

OUT = HERE.parents[2] / "figures" / "link-regions"

# ---- exact part: pairs (a, b) = a + b w, w^2 = w - 1
el = lambda a, b=0: (Fr(a), Fr(b))
sub = lambda x, y: (x[0] - y[0], x[1] - y[1])
mul = lambda x, y: (x[0] * y[0] - x[1] * y[1], x[0] * y[1] + x[1] * y[0] + x[1] * y[1])


def inv(x):
    n = x[0] ** 2 + x[0] * x[1] + x[1] ** 2          # norm; the conjugate of w is 1 - w
    return ((x[0] + x[1]) / n, -x[1] / n)


VALUES = [el(1), el(0, 2), el(1, -2), el(0, -2), el(1, 1), el(1, -1)]
LABELS = [r"$1$", r"$2\omega$", r"$1-2\omega$", r"$-2\omega$", r"$1+\omega$", r"$1-\omega$"]
CROSSINGS = [(1, 3, 2, 0, 1), (3, 5, 4, 2, -1), (2, 4, 1, 0, 1), (4, 5, 3, 1, -1)]   # below, right, above, left, sign


def factors():
    out = [[] for _ in VALUES]
    for b, r, t, l, s in CROSSINGS:
        B, R, T, L = (VALUES[i] for i in (b, r, t, l))
        x = sub(mul(L, R), mul(T, B))
        for i, n, d in ((t, x, mul(sub(L, T), sub(R, T))), (b, x, mul(sub(B, R), sub(B, L))),
                        (r, mul(sub(B, R), sub(R, T)), x), (l, mul(sub(B, L), sub(L, T)), x)):
            out[i].append(mul(n, inv(d)) if s == 1 else mul(d, inv(n)))
    return out


FACTORS = factors()
for fs in FACTORS:
    p = el(1)
    for f in fs:
        p = mul(p, f)
    assert p == el(1)


# ---- drawing
def save(fig, name):
    for ext in ("svg", "pdf"):
        fig.savefig(OUT / f"{name}.{ext}", bbox_inches="tight", metadata={"Date": None} if ext == "svg" else {"CreationDate": None})
    plt.close(fig)


def strand(ax, xy, over=False):
    x, y = zip(*xy)
    if over:
        ax.plot(x, y, color="white", lw=9, solid_capstyle="butt", zorder=3)
    ax.plot(x, y, color=st.INK, lw=2.2, solid_capstyle="round", zorder=4 if over else 2)


def one_crossing():
    fig, ax = plt.subplots(figsize=(4.6, 3.1))
    strand(ax, [(1, -1), (-1, 1)])
    strand(ax, [(-1, -1), (1, 1)], over=True)
    for x, y, name, f in ((0, .95, "above, $t$", r"$\frac{x}{(l-t)(r-t)}$"), (0, -.75, "below, $b$", r"$\frac{x}{(b-r)(b-l)}$"),
                          (-1.25, .1, "left, $l$", r"$\frac{(b-l)(l-t)}{x}$"), (1.25, .1, "right, $r$", r"$\frac{(b-r)(r-t)}{x}$")):
        ax.text(x, y, name, ha="center", va="center", fontsize=11)
        ax.text(x, y - .3, f, ha="center", va="center", fontsize=15, color=st.ACCENT)
    ax.set_xlim(-2, 2); ax.set_ylim(-1.3, 1.2); ax.set_aspect("equal"); ax.axis("off")
    save(fig, "fig-crossing-factors")


def closed_braid():
    """Strand 1 is outside. The braid is read clockwise, so its left is the outside."""
    radii, half = (3.56, 2.56, 1.56), 20
    at = lambda r, a: (r * math.sin(math.radians(a)), r * math.cos(math.radians(a)))    # clockwise from the top
    fig, ax = plt.subplots(figsize=(4.8, 4.8))
    gens = [0, 1, 0, 1]
    centre = lambda k: 45 + 90 * k
    for tr, r in enumerate(radii):
        ks = [k for k, g in enumerate(gens) if tr in (g, g + 1)]
        for i, k in enumerate(ks):
            a, b = centre(k) + half, centre(ks[(i + 1) % len(ks)]) - half
            b += 360 if b <= a else 0
            strand(ax, [at(r, a + (b - a) * u / 90) for u in range(91)])
    for k, (g, c) in enumerate(zip(gens, CROSSINGS)):
        o, i = radii[g], radii[g + 1]
        path = lambda p, q: [at(p + (q - p) * (3 * u * u - 2 * u ** 3), centre(k) - half + 2 * half * u) for u in (n / 30 for n in range(31))]
        inward, outward = path(o, i), path(i, o)        # left to right, right to left
        over, under = (inward, outward) if c[4] == 1 else (outward, inward)
        strand(ax, under)
        strand(ax, over, over=True)
        x, y = at(4.15 if g == 0 else 1.0, centre(k))
        ax.text(x, y, r"$\sigma_0$" if g == 0 else r"$\sigma_1^{-1}$", ha="center", va="center", fontsize=10, color="#5b6068")
    for i, (r, a) in enumerate(((4.75, -45), (3.06, -45), (2.9, 143), (2.06, 45), (2.06, 225), (0, 0))):
        x, y = at(r, a)
        ax.text(x, y + .16, f"$w_{i}$", ha="center", va="center", fontsize=12)
        ax.text(x, y - .22, LABELS[i], ha="center", va="center", fontsize=10, color=st.ACCENT)
    ax.set_xlim(-4, 4); ax.set_ylim(-3.8, 4); ax.set_aspect("equal"); ax.axis("off")
    save(fig, "fig-figure-eight-regions")


if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    one_crossing()
    closed_braid()
    (HERE / "link-regions.json").write_text(json.dumps({
        "ring": "Z[w]/(w^2 - w + 1), pairs [a, b] = a + b w",
        "crossings (below, right, above, left, sign)": CROSSINGS,
        "values": [[str(c) for c in v] for v in VALUES],
        "factors": [[[str(c) for c in f] for f in fs] for fs in FACTORS],
        "product at every region": "1",
    }, indent=2) + "\n")
