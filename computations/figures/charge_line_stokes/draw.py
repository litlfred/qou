"""Non-abelian Stokes on a charge line: the line L^m goes once round L^n1 and L^n2.

Word s0 s1^2 s0, read left to right and drawn bottom to top; s_i is the crossing in which
the strand running bottom-left to top-right passes over. The identities are checked exactly
(Artin action on the free group, integer exponents) before anything is drawn.
Usage: python3 draw.py OUTDIR
"""
import json, os, sys
import numpy as np, matplotlib
matplotlib.use("Agg")
matplotlib.rcParams.update({"svg.hashsalt": "qou-charge-line-stokes", "mathtext.fontset": "cm",
                            "font.family": "serif", "svg.fonttype": "path"})
import matplotlib.pyplot as plt

LOOP = [(0, 1), (1, 1), (1, 1), (0, 1)]
FAR = [(0, 1), (1, 1), (1, 1), (0, -1)]      # s0 s1^2 s0^-1: round n2
NEAR = [(0, 1), (0, 1)]                      # s0^2: round n1


# ---------- exact checks ----------
def reduce(w):
    out = []
    for x in w:
        if out and out[-1] == -x: out.pop()
        else: out.append(x)
    return tuple(out)

def artin(word, n=3):
    """Images of the free generators 1..n; the action is faithful (Artin)."""
    img = [(j + 1,) for j in range(n)]
    sub = lambda w, g: reduce([y for x in w for y in (g[x - 1] if x > 0 else tuple(-z for z in reversed(g[-x - 1])))])
    for i, e in word:
        a, b = i + 1, i + 2
        g = [(j + 1,) for j in range(n)]
        if e > 0: g[i], g[i + 1] = (a, b, -a), (a,)
        else: g[i], g[i + 1] = (b,), (-b, a, b)
        img = [sub(w, g) for w in img]
    return tuple(img)

def meetings(word, n=3):
    """Signed number of crossings of each pair of strands (integers), and the end positions."""
    pos, c = list(range(n)), {}
    for i, e in word:
        k = tuple(sorted((pos[i], pos[i + 1]))); c[k] = c.get(k, 0) + e
        pos[i], pos[i + 1] = pos[i + 1], pos[i]
    return {k: v for k, v in c.items() if v}, pos

def turns(word):
    c, pos = meetings(word)
    assert pos == [0, 1, 2] and all(v % 2 == 0 for v in c.values())
    return {"m*n1": c.get((0, 1), 0) // 2, "m*n2": c.get((0, 2), 0) // 2, "n1*n2": c.get((1, 2), 0) // 2}

assert artin(LOOP) == artin(FAR + NEAR)
assert artin(FAR + NEAR) != artin(NEAR + FAR)
assert turns(LOOP) == turns(FAR + NEAR) == turns(NEAR + FAR) == {"m*n1": 1, "m*n2": 1, "n1*n2": 0}
assert turns(FAR) == {"m*n1": 0, "m*n2": 1, "n1*n2": 0}
assert turns(NEAR) == {"m*n1": 1, "m*n2": 0, "n1*n2": 0}

# ---------- drawing ----------
ACC, GREY, INK = "#b5332e", "#8a8f98", "#222222"

def braid(ax, word, x0, y0, h=1.0, n=3, bg="white", red=0):
    pos = list(range(n)); u = np.linspace(0, 1, 40); s = (1 - np.cos(np.pi * u)) / 2
    def line(xs, ys, st, z, halo):
        col, lw = (ACC, 3.4) if st == red else (GREY, 2.6)
        if halo: ax.plot(xs[6:-6], ys[6:-6], color=bg, lw=10, solid_capstyle="butt", zorder=z)
        ax.plot(xs, ys, color=col, lw=lw, solid_capstyle="round", zorder=z + .5)
    for k, (i, e) in enumerate(word):
        y = y0 + h * (k + u)
        for j in range(n):
            if j not in (i, i + 1): line(x0 + j + 0 * u, y, pos[j], 2, False)
        for start, xs, over in ((pos[i], i + s, e > 0), (pos[i + 1], i + 1 - s, e < 0)):
            line(x0 + xs, y, start, 4 if over else 2, over)
        pos[i], pos[i + 1] = pos[i + 1], pos[i]

def arrow(ax, p, q, col=ACC):
    ax.annotate("", xy=q, xytext=p, zorder=9,
                arrowprops=dict(arrowstyle="-|>", color=col, lw=0, mutation_scale=20))

def main(out):
    fig, ax = plt.subplots(figsize=(10.4, 6.0)); ax.set_aspect("equal"); ax.axis("off")
    T = dict(ha="center", va="center", color=INK)
    H = 6.0
    # (a) the loop
    braid(ax, LOOP, 0, 0, H / 4)
    # (b) the same braid as two cells
    xb = 5.0
    for lo, hi in ((0, 4), (4, 6)):
        ax.fill_between([xb - .4, xb + 2.4], lo + .07, hi - .07, color="#f3ebe6", lw=0, zorder=0)
    braid(ax, FAR + NEAR, xb, 0, 1.0, bg="#f3ebe6")
    ax.text(3.45, H / 2, "$=$", fontsize=26, **T)
    for x in (0, xb):
        for j, t in enumerate(("$L^{m}$", "$L^{n_1}$", "$L^{n_2}$")):
            ax.text(x + j, -.45, t, fontsize=17, ha="center", va="center", color=ACC if j == 0 else INK)
        arrow(ax, (x, H - .1), (x, H + .32))
    ax.text(xb + 2.6, 2, r"$\sigma_0\,\sigma_1^{2}\,\sigma_0^{-1}$", fontsize=16, ha="left", va="center", color=INK)
    ax.text(xb + 2.6, 5, r"$\sigma_0^{2}$", fontsize=16, ha="left", va="center", color=INK)
    # (c) from above: the two loops from the base point, front side at the bottom
    b, p1, p2 = np.array([10.2, 0]), np.array([11.9, 0]), np.array([13.7, 0])
    def lasso(y, c, r, whisker, fac, name, fy):
        o = np.array([0, y])
        B, C = b + o, c + o
        a0 = np.pi if not whisker else np.pi * 1.25
        t = np.linspace(a0, a0 + 2 * np.pi, 120)
        X, Y = C[0] + r * np.cos(t), C[1] + r * np.sin(t)
        ax.fill(X, Y, color="#f3ebe6", lw=0, zorder=0); ax.plot(X, Y, color=ACC, lw=3, zorder=3)
        e = np.array([X[0], Y[0]])
        if whisker:
            u = np.linspace(0, 1, 50)[:, None]; m1 = B + [.6, -1.05]; m2 = e + [-.9, -.75]
            w = (1-u)**3*B + 3*u*(1-u)**2*m1 + 3*u*u*(1-u)*m2 + u**3*e
            ax.plot(w[:, 0], w[:, 1], color=ACC, lw=3, zorder=3)
        else: ax.plot([B[0], e[0]], [B[1], e[1]], color=ACC, lw=3, zorder=3)
        k = 62; arrow(ax, (X[k - 14], Y[k - 14]), (X[k - 8], Y[k - 8]))
        ax.plot(*B, "o", color=ACC, ms=7, zorder=5)
        for q, nm in ((p1, "$n_1$"), (p2, "$n_2$")):
            ax.plot(q[0], q[1] + y, "o", color=GREY, ms=9, zorder=5)
            ax.text(q[0], q[1] + y + .36, nm, fontsize=14, **T)
        ax.text(15.6, y, fac, fontsize=21, ha="center", va="center", color=ACC)
    lasso(2, p2, .72, True, r"$\lambda^{m n_2}$", "", 0)
    lasso(5, p1, .72, False, r"$\lambda^{m n_1}$", "", 0)
    ax.plot([9.7, 16.3], [-.0, -.0], color=INK, lw=.8)
    ax.text(12.4, -.45, r"product: $\lambda^{m(n_1+n_2)}$", fontsize=17, **T)
    for x, t in ((1, "(a) once round both"), (xb + 1, "(b) two cells, in order"), (12.7, "(c) the same cells from above")):
        ax.text(x, H + .85, t, fontsize=14, **T)
    ax.set_xlim(-1.6, 16.6); ax.set_ylim(-.9, H + 1.2)
    os.makedirs(out, exist_ok=True)
    for ext, meta in (("svg", {"Date": None}), ("pdf", {"CreationDate": None})):
        fig.savefig(f"{out}/fig-charge-line-stokes.{ext}", bbox_inches="tight", metadata=meta)
    json.dump({"word": "s0 s1^2 s0", "cells_in_order": ["s0 s1^2 s0^-1", "s0^2"],
               "product_of_cells_equals_word": True, "other_order_equals_word": False,
               "turns": {"word": turns(LOOP), "far_cell": turns(FAR), "near_cell": turns(NEAR), "other_order": turns(NEAR + FAR)},
               "exponent_of_lambda": "m*n1 + m*n2", "checked_with": "Artin action on the free group of rank 3; integers"},
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "charge-line-stokes.json"), "w"), indent=2)

if __name__ == "__main__": main(sys.argv[1])
