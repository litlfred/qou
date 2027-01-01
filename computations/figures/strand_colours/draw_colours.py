"""The colours of a strand are its irreducible characters: one dot each, area = weight.

Degree two: one number. Degree three: two numbers, one for each bound state. Exact rationals at q = 1
(an illustrative value). Usage: python3 draw_colours.py OUTDIR [PNG]
"""
import json, os, sys
from fractions import Fraction as F
import numpy as np, matplotlib
matplotlib.use("Agg")
matplotlib.rcParams.update({"svg.hashsalt": "qou-strand-colours", "mathtext.fontset": "cm", "font.family": "serif", "svg.fonttype": "path"})
import matplotlib.pyplot as plt
GREY, INK = "#8a8f98", "#222222"
w2 = lambda j: F(j + 1, 2 ** j)
dim3 = lambda a, b: F((a + 1) * (b + 1) * (a + b + 2), 2)
w3 = lambda a, b: dim3(a, b) / 3 ** (a + b)
S = lambda a: dim3(a, 0) if a >= 0 else 0
for a in range(8):
    for b in range(8):
        assert w3(a, b) == w3(b, a) and dim3(a, b) == S(a) * S(b) - S(a - 1) * S(b - 1)   # dual; Pluecker
assert w2(0) == w2(1) == w3(0, 0) == w3(1, 0) == w3(0, 1) == 1                            # bound states have weight one
N = 5
def main(out, png=None):
    fig, ax = plt.subplots(figsize=(11, 6.6)); ax.set_aspect("equal"); ax.axis("off")
    area = lambda w: 620 * float(w); T = dict(ha="center", va="center", color=INK)
    e = (np.array([np.sqrt(3) / 2, .5]), np.array([-np.sqrt(3) / 2, .5])); up = np.array([0, 1.])
    o2, o3 = np.array([0, 0.]), np.array([7.0, 0.])
    for j in range(N + 1):
        p = o2 + up * j; ax.scatter(*p, s=area(w2(j)), color=INK, zorder=3, lw=0); ax.text(p[0] + .5, p[1], str(j), fontsize=14, **T)
    for a in range(N + 1):
        for b in range(N + 1 - a):
            p = o3 + a * e[0] + b * e[1]; row = b == 0
            ax.scatter(*p, s=area(w3(a, b)), facecolor=INK if row else "white", edgecolor=INK, lw=1.4, zorder=3)
    for k, v in enumerate(e): 
        q = o3 + (N + .25) * v; ax.plot([o3[0], q[0]], [o3[1], q[1]], color=GREY, lw=1.5, zorder=1)
    ax.plot([0, 0], [0, N + .25], color=GREY, lw=1.5, zorder=1); ax.plot([o3[0]] * 2, [-.1, N + .4], color=GREY, lw=1.2, ls=(0, (3, 3)), zorder=1)
    for p, t, dx in ((o3, "unit", 0), (o3 + e[0], r"$Y$", .0), (o3 + e[1], r"$\Lambda^2Y$", 0), (o2, "unit", -1.0), (o2 + up, "$Y$", -.75)):
        ax.text(p[0] + dx, p[1] - (.62 if dx == 0 else 0), t, fontsize=15, **T)
    ax.text(*(o3 + (N + .9) * e[0] + [.2, .1]), "one row:\nonly $Y$ counted", fontsize=13, color=INK, ha="center", va="center")
    ax.text(*(o3 + (N + .9) * e[1] + [.1, .2]), "its dual", fontsize=13, **T); ax.text(o3[0], N + .75, "mirror: $Y\\leftrightarrow\\Lambda^2Y$", fontsize=13, **T)
    ax.text(0, N + 1.6, "degree two: one number", fontsize=15, **T); ax.text(o3[0], N + 1.6, "degree three: two numbers", fontsize=15, **T)
    ax.set_xlim(-1.9, 13.3); ax.set_ylim(-1.1, N + 2); os.makedirs(out, exist_ok=True)
    fig.savefig(f"{out}/fig-strand-colours.svg", bbox_inches="tight", metadata={"Date": None}); fig.savefig(f"{out}/fig-strand-colours.pdf", bbox_inches="tight", metadata={"CreationDate": None})
    if png: fig.savefig(png, dpi=140, bbox_inches="tight")
    json.dump({"q": "1 (illustrative)", "degree2": [str(w2(j)) for j in range(N + 1)], "degree3": {f"{a},{b}": str(w3(a, b)) for a in range(N + 1) for b in range(N + 1 - a)}},
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "strand-colours.json"), "w"), indent=2)
main(*sys.argv[1:3])
