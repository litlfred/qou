"""Six steps from one crossing to the volume, in one visual language.

Red: the walk L^m, nothing else. Grey line: the charge line L^n. Light grey: the surface.
Every identity is checked exactly before drawing; step 7 is evaluated with mpmath at 40 digits.
Usage: python3 series.py OUTDIR [PNGDIR]
"""
import json, os, sys
import numpy as np, mpmath as mp, sympy as sp
from draw import NEAR, turns, reduce, braid, plt, ACC, GREY, INK
mp.mp.dps = 40
TINT = PALE = "#e8eaed"      # the surface; red is kept for the walk

# ---------- exact checks ----------
IDX = {}
def g(path):
    """An edge path as a reduced word in the free group on the edges."""
    w = []
    for a, b in zip(path, path[1:]):
        k = "".join(sorted(a + b)); i = IDX.setdefault(k, len(IDX) + 1); w.append(i if a + b == k else -i)
    return reduce(w)
mul = lambda *w: reduce(sum(w, ()))
for apex in "ts":                                          # steps 2, 3: base = three lids, for the walk a c b a
    assert mul(g("ac" + apex + "a"), g("a" + apex + "cb" + apex + "a"), g("a" + apex + "ba")) == g("acba")
Q = sp.Rational
BASE = {"a": (-sp.sqrt(3) / 2, Q(1, 2)), "b": (sp.sqrt(3) / 2, Q(1, 2)), "c": (0, -1)}      # c is nearest the viewer
LINE, TOPZ = (-Q(3, 10), -Q(1, 10)), sp.sqrt(2)                                             # the vertical line; regular height
_u = sp.symbols("u_a u_b u_c")
_b = sp.solve([sum(_u) - 1, sum(u * BASE[k][0] for u, k in zip(_u, "abc")) - LINE[0], sum(u * BASE[k][1] for u, k in zip(_u, "abc")) - LINE[1]], _u)
_b = {k: sp.nsimplify(_b[u]) for u, k in zip(_u, "abc")}
assert all(v > 0 for v in _b.values()) and min(_b, key=lambda k: _b[k]) == "b"              # leaves by the front lid a c t
EXIT = 3 * _b["b"] * TOPZ
assert turns(NEAR)["m*n1"] == 1
R, L = sp.Matrix([[1, 1], [0, 1]]), sp.Matrix([[1, 0], [1, 1]])                               # step 5
T0 = {(1, 0), (0, 1), (1, 1)}
img = lambda M: {tuple(M * sp.Matrix(v)) for v in T0}
T1, T2 = img(R), img(R * L)
assert T1 == {(1, 0), (1, 1), (2, 1)} and T2 == {(1, 1), (2, 1), (3, 2)} and R * L == sp.Matrix([[2, 1], [1, 1]])
FLIPS = [((1, 0), (1, 1), T0 - T1, T1 - T0, "R"), ((1, 1), (2, 1), T1 - T2, T2 - T1, "L")]
for s1, s2, old, new, _ in FLIPS:
    assert new == {(s1[0] + s2[0], s1[1] + s2[1])} and old <= {(s1[0] - s2[0], s1[1] - s2[1]), (s2[0] - s1[0], s2[1] - s1[1])}
w6 = sp.Rational(1, 2) + sp.sqrt(3) * sp.I / 2                                                 # step 6
OPEN = sp.Rational(4, 5) + sp.Rational(3, 5) * sp.I
assert sp.expand(w6 ** 6) == 1 and sp.simplify(1 / (1 - w6) - w6) == 0 and sp.expand(OPEN ** 6) != 1
VOL = 2 * mp.im(mp.polylog(2, mp.expjpi(mp.mpf(1) / 3)))                                       # step 7
def kashaev(N):
    s = p = mp.mpf(1)
    for j in range(1, N): p *= 4 * mp.sin(mp.pi * j / N) ** 2; s += p
    return s
assert abs(kashaev(2) - 5) < mp.mpf(10) ** -30 and abs(kashaev(3) - 13) < mp.mpf(10) ** -30
NS = [5, 10, 20, 40, 80, 160, 320, 640, 1280]
GROW = [2 * mp.pi * mp.log(kashaev(N)) / N for N in NS]
assert all(a > b > VOL for a, b in zip(GROW[1:], GROW[2:]))

# ---------- drawing ----------
T = dict(ha="center", va="center", color=INK)
def tip(ax, p, q, col=ACC, size=20):
    ax.annotate("", xy=q, xytext=p, zorder=11, arrowprops=dict(arrowstyle="-|>", color=col, lw=0, mutation_scale=size))
def ln(ax, p, q, col, lw, z, ls="-"): ax.plot([p[0], q[0]], [p[1], q[1]], color=col, lw=lw, zorder=z, ls=ls, solid_capstyle="round")
def walk(ax, pts, z=7, halo=None, at=.5):
    for p, q in zip(pts, pts[1:]):
        p, q = np.array(p), np.array(q); ln(ax, p, q, ACC, 3.4, z); d = (q - p) / np.linalg.norm(q - p); m = p + at * (q - p); tip(ax, m - .1 * d, m + .2 * d)
def dot(ax, p, full=True): ax.plot(*p, "o", mfc=INK if full else "white", mec=INK, ms=7, zorder=10)
EL, AZ = np.radians(24), np.radians(-13)
def P(x, y, z, S=1.5):
    u, v = x * np.cos(AZ) + y * np.sin(AZ), -x * np.sin(AZ) + y * np.cos(AZ)
    return S * np.array([u, z * np.cos(EL) + v * np.sin(EL)])

def tetra(ax, o, face=None, down=False, line=True, label=True, faint=False, S=1.5, lo=1.5, hi=1.1):
    """A regular tetrahedron on the walk a-c-b-a. face: "cap" (three lids), "cup" (base) or None."""
    pt = lambda p, z=0: o + P(float(p[0]), float(p[1]), float(z), S); v = {k: pt(p) for k, p in BASE.items()}
    sg = -1 if down else 1; t = pt((0, 0), sg * TOPZ); col = "#c3c7cc" if face == "cup" else GREY
    if face == "cap": ax.fill(*np.array([v["a"], v["c"], v["b"], t]).T, color=TINT, lw=0, zorder=1)
    if face == "cup": ax.fill(*np.array([v[k] for k in "abc"]).T, color=TINT, lw=0, zorder=1)
    for k in "abc": ln(ax, v[k], t, col, 2, 6)
    for p, q, hid in (("a", "c", 0), ("c", "b", 0), ("b", "a", not down)):
        p, q = v[p], v[q]; ln(ax, p, q, ACC, 3.4 if not hid else 2.6, 7 if not hid else 3, (0, (3, 2)) if hid and face != "cup" else "-")
        d = (q - p) / np.linalg.norm(q - p); m = p + .62 * (q - p); tip(ax, m - .1 * d, m + .2 * d)
    at = lambda z: pt(LINE, z); x, e = at(0)[0], sg * float(EXIT)
    rim = (v["a"] + (v["c"] - v["a"]) * ((x - v["a"][0]) / (v["c"][0] - v["a"][0])))[1]
    if line:
        top = t[1] + hi if not down else v["b"][1] + hi
        if not down: pcs = [(v["c"][1] - lo, rim - .1, False, 1), (rim + .1, at(e)[1], True, 5), (at(e)[1], top, False, 8)]
        else: pcs = [(t[1] - lo, at(e)[1], False, 8), (at(e)[1], rim - .1, True, 5), (rim + .1, at(0)[1], True, 5), (at(0)[1], top, False, 8)]
        if face == "cup": pcs[1] = (rim + .1, at(0)[1], True, 5); pcs[2] = (at(0)[1], top, False, 8)
        for a, b, hid, z in pcs: ln(ax, (x, a), (x, b), GREY, 2.3 if hid else 3.2, z, (0, (2, 1.5)) if hid else "-")
        tip(ax, (x, top - .05), (x, top + .35), GREY)
        if label: ax.text(x - .42, top, "$L^{n}$", fontsize=17, **T)
        if face != "cap": dot(ax, at(0)) if face else None
        if face == "cap": dot(ax, at(e), False)
    return v, t, at

def step1(ax):
    c = np.array([1.7, 2.3]); t = np.linspace(0, 2 * np.pi, 200); X, Y = c[0] + 1.5 * np.cos(t), c[1] + .55 * np.sin(t)
    back = np.sin(t) > 0
    ax.plot(np.where(back, X, np.nan), np.where(back, Y, np.nan), color=ACC, lw=3.4, zorder=2)
    ln(ax, (c[0], .2), (c[0], 4.5), "white", 10, 3); ln(ax, (c[0], .2), (c[0], 4.5), GREY, 3, 4); tip(ax, (c[0], 4.45), (c[0], 4.85), GREY)
    ax.plot(np.where(~back, X, np.nan), np.where(~back, Y, np.nan), color="white", lw=10, zorder=5)
    ax.plot(np.where(~back, X, np.nan), np.where(~back, Y, np.nan), color=ACC, lw=3.4, zorder=6)
    tip(ax, (c[0] + .75, c[1] - .48), (c[0] + 1.05, c[1] - .38)); tip(ax, (c[0] - .75, c[1] + .48), (c[0] - 1.05, c[1] + .38))
    ax.text(c[0] - .45, 4.5, "$L^{n}$", fontsize=17, **T); ax.text(.1, 1.45, "$L^{m}$", fontsize=17, ha="center", va="center", color=ACC)
    ax.text(c[0] + .75, c[1] - .9, "in front", fontsize=12.5, **T); ax.text(c[0] + .75, c[1] + .9, "behind", fontsize=12.5, **T)
    braid(ax, NEAR, 4.9, .6, 1.75, n=2); tip(ax, (4.9, 4.0), (4.9, 4.4)); tip(ax, (5.9, 4.0), (5.9, 4.4), GREY)
    for k, s in ((0, "in front"), (1, "behind")): ax.text(6.3, .6 + 1.75 * (k + .5), s, fontsize=12.5, ha="left", va="center", color=INK)
    ax.text(3.7, -.5, r"two crossings, one full turn: $\lambda^{mn}$", fontsize=14.5, **T)

def step2(ax):
    for x, k, s in ((1.5, "cap", "cap: three faces"), (5.6, "cup", "cup: the base")):
        tetra(ax, np.array([x, 1.7]), k, lo=.9, hi=.8); ax.text(x, -.95, s, fontsize=14, **T)
    ax.text(3.55, 2.2, "$=$", fontsize=26, **T); ax.text(3.55, -1.6, r"both give $\lambda^{mn}$", fontsize=14.5, **T)

def capcup(out, png):
    fig, ax = plt.subplots(figsize=(12, 5.6)); ax.set_aspect("equal"); ax.axis("off")
    for x, k, s in ((1.6, None, "walk and line"), (6.1, "cap", "cap: three faces"), (10.6, "cup", "cup: the base")):
        v, _, _ = tetra(ax, np.array([x, 1.8]), k); ax.text(x, 6.2, s, fontsize=15, **T)
        if k is None: ax.text(v["a"][0] - .25, v["a"][1] - .4, "$L^{m}$", fontsize=17, ha="center", va="center", color=ACC)
    ax.text(8.35, 2.5, "$=$", fontsize=30, **T)
    ax.text(6.1, -1.5, r"The line goes once through the cap and once through the cup, so both give $\lambda^{mn}$.", fontsize=15, **T)
    ax.set_xlim(-.6, 12.6); ax.set_ylim(-1.9, 6.6); save(fig, out, "fig-cap-and-cup", png)

def step3(ax):
    o, gap = np.array([1.7, 2.2]), 1.15
    tetra(ax, o - [0, gap], None, down=True, line=False); tetra(ax, o + [0, gap], None, line=False)
    for s in (-1, 1):
        ax.fill(*np.array([o + [0, s * gap] + P(float(BASE[k][0]), float(BASE[k][1]), 0) for k in "abc"]).T, color=TINT, lw=0, zorder=0)
    at = lambda s, z: o + [0, s * gap] + P(float(LINE[0]), float(LINE[1]), float(z)); x = at(1, 0)[0]
    rim = lambda s: (lambda a, c: (a + (c - a) * ((x - a[0]) / (c[0] - a[0])))[1])(*(o + [0, s * gap] + P(float(BASE[k][0]), float(BASE[k][1]), 0) for k in "ac"))
    for a, b, hid, z in ((-2.3, at(-1, -EXIT)[1], 0, 8), (at(-1, -EXIT)[1], rim(-1) - .1, 1, 5), (rim(-1) + .1, at(-1, 0)[1], 1, 5), (at(-1, 0)[1], rim(1) - .1, 0, 8), (rim(1) + .1, at(1, EXIT)[1], 1, 5), (at(1, EXIT)[1], 6.3, 0, 8)):
        ln(ax, (x, a), (x, b), GREY, 2.3 if hid else 3.2, z, (0, (2, 1.5)) if hid else "-")
    tip(ax, (x, 6.25), (x, 6.65), GREY); ax.text(x - .45, 6.3, "$L^{n}$", fontsize=17, **T)
    for p, full in ((at(-1, -EXIT), True), (at(1, EXIT), False)): dot(ax, p, full)
    for y, s in ((4.6, "upper tetrahedron"), (o[1], "shared triangle (pulled apart):\nleft and entered, so it cancels"), (-.3, "lower tetrahedron")):
        ax.text(3.7, y, s, fontsize=13, ha="left", va="center", color=INK, linespacing=1.5)

def corners(ax):
    """The change of picture: from a line through the faces to the knot at the corners (at infinity)."""
    v, t, _ = tetra(ax, np.array([1.3, 1.6]), None, lo=.9, hi=.8, S=1.25); ax.text(1.3, -.75, "steps 1 to 3: the line\ngoes through the faces", fontsize=12.5, linespacing=1.4, **T)
    ax.annotate("", (4.0, 2.3), (3.1, 2.3), arrowprops=dict(arrowstyle="-|>", color=INK, lw=1.8, mutation_scale=20))
    o = np.array([6.1, 1.6]); v = {k: o + P(float(p[0]), float(p[1]), 0) for k, p in BASE.items()}; v["t"] = o + P(0, 0, float(TOPZ))
    ax.fill(*np.array([v[k] for k in "acbt"]).T, color=TINT, lw=0, zorder=1); mid = sum(v.values()) / 4
    for p, q in ("ac", "cb", "at", "bt", "ct"): ln(ax, v[p], v[q], GREY, 2, 4)
    ln(ax, v["a"], v["b"], GREY, 2, 3, (0, (4, 3)))
    for p in v.values():                                        # a piece of the knot through each corner, across the outward direction
        d = (p - mid) / np.linalg.norm(p - mid); n = np.array([-d[1], d[0]]); u = np.linspace(-.62, .62, 30)[:, None]
        ax.plot(*(p + u * n + .35 * u ** 2 * d).T, color="white", lw=10, zorder=6); ax.plot(*(p + u * n + .35 * u ** 2 * d).T, color=INK, lw=5.5, zorder=7, solid_capstyle="round")
    ax.text(v["t"][0] + .8, v["t"][1] + .1, "knot", fontsize=14, ha="left", va="center", color=INK)
    ax.text(6.1, -.75, "steps 5 to 7: the knot is\nat the corners, at infinity", fontsize=12.5, linespacing=1.4, **T)

def letters(ax):
    braid(ax, [(0, 1), (1, -1)], 0, .8, 1.9, red=None)
    for k, s in enumerate((r"$\sigma_0\to R$", r"$\sigma_1^{-1}\to L$")): ax.text(2.35, .8 + 1.9 * (k + .5), s, fontsize=14, ha="left", va="center", color=INK)
    for (s1, s2, old, new, nm), y in zip(FLIPS, (.75, 3.55)):
        o, S = np.array([6.2, y]), 1.15; n = next(iter(new)); pt = lambda p, z=0: o + P(float(p[0]), float(p[1]), float(z), S)
        v = {k: pt(p) for k, p in BASE.items()}; v["t"] = pt((0, 0), TOPZ)
        ax.fill(*np.array([v[k] for k in "acbt"]).T, color=TINT, lw=0, zorder=1)
        for p, q in ("ac", "cb", "at", "bt"): ln(ax, v[p], v[q], GREY, 2, 4)
        ln(ax, v["a"], v["b"], INK, 2.4, 3, (0, (4, 3))); ln(ax, v["c"], v["t"], INK, 3.6, 6)
        ax.text(v["b"][0] + .5, y + .6, f"${nm}$", fontsize=18, ha="left", va="center", color=INK)
    ax.text(4.2, -.75, "each letter: the dashed edge goes, the thick edge comes", fontsize=12.5, **T)

def round_edge(ax):
    for o, z, title in ((np.array([1.8, 2.3]), complex(.5, 3 ** .5 / 2), r"six equal corners, $z^{6}=1$: closes"), (np.array([6.0, 2.3]), complex(.8, .6), r"$z^{6}\neq 1$: a gap")):
        r = 1.5; w = 1 + 0j
        for k in range(6):
            a, b = o + r * np.array([w.real, w.imag]), o + r * np.array([(w * z).real, (w * z).imag])
            ax.fill(*np.array([o, a, b]).T, color=TINT, lw=0, zorder=1); ln(ax, o, a, GREY, 1.8, 3); ln(ax, o, b, GREY, 1.8, 3)
            m = (w + w * z) / abs(w + w * z); ax.text(*(o + .62 * r * np.array([m.real, m.imag])), "$z$", fontsize=13, **T)
            walk(ax, [a, b], at=.5); w *= z
        ax.plot(*o, "o", color=INK, ms=7, zorder=8); ax.text(o[0], .2, title, fontsize=14.5, **T)
    ax.text(3.9, -.55, "along an edge where six tetrahedra meet, corners at infinity", fontsize=12.5, **T)

def growth(ax):
    ax.axis("on"); ax.set_aspect("auto"); ax.set_xscale("log")
    ax.axhline(float(VOL), color=GREY, lw=2, zorder=1); ax.plot(NS, [float(x) for x in GROW], "o-", color=INK, lw=2, ms=6, zorder=3)
    ax.text(5, float(VOL) - .02, r"volume of two regular ideal tetrahedra, $2.0299$", fontsize=12.5, ha="left", va="top", color=INK)
    ax.text(95, 2.66, r"$\frac{2\pi}{N}\,\log\,|J_N(e^{2\pi i/N})|$", fontsize=17, ha="left", va="center", color=INK)
    ax.set_ylim(1.85, float(max(GROW)) + .1); ax.set_xlabel("colour $N$", fontsize=13, color=INK); ax.set_xticks([5, 20, 80, 320, 1280], ["5", "20", "80", "320", "1280"]); ax.minorticks_off()
    for s in ("top", "right"): ax.spines[s].set_visible(False)
    ax.tick_params(labelsize=11, colors=INK)

STEPS = [(step1, "1. A crossing is a step past a charge", (-.5, 8), (-.9, 5.1)), (step2, "2. Stokes round one tetrahedron", (-.4, 7.6), (-2, 5.6)),
         (step3, "3. Two tetrahedra: the shared face cancels", (-.3, 8.2), (-2.5, 7)), (corners, "4. The picture changes: the knot at the corners", (-.5, 8.5), (-1.3, 5.3)), (letters, "5. Each letter of the monodromy word is one tetrahedron", (-.6, 8.6), (-1.1, 5.8)),
         (round_edge, "6. Round an edge the shapes must close up", (-.1, 8), (-.9, 4.3)), (growth, "7. Figure-eight knot: growth of the colours and volume", None, None)]

def put(ax, k):
    f, title, xl, yl = STEPS[k]; ax.set_aspect("equal"); ax.axis("off"); f(ax); ax.set_title(title, fontsize=15, color=INK, pad=12)
    if xl: ax.set_xlim(*xl); ax.set_ylim(*yl)

def save(fig, out, name, png):
    os.makedirs(out, exist_ok=True)
    fig.savefig(f"{out}/{name}.svg", bbox_inches="tight", metadata={"Date": None}); fig.savefig(f"{out}/{name}.pdf", bbox_inches="tight", metadata={"CreationDate": None})
    if png: fig.savefig(f"{png}/{name}.png", dpi=130, bbox_inches="tight")
    plt.close(fig)

def main(out, png=None):
    for k in range(7):
        fig, ax = plt.subplots(figsize=(7.4, 6.2)); put(ax, k); save(fig, out, f"fig-stokes-to-volume-{k + 1}", png)
    capcup(out, png)
    fig, axs = plt.subplots(2, 4, figsize=(29, 13), gridspec_kw=dict(wspace=.12, hspace=.2))
    axs.flat[7].axis("off")
    for k, ax in zip(range(7), axs.flat): put(ax, k)
    save(fig, out, "fig-stokes-to-volume", png)
    json.dump({"step2": "three lids = base = walk a c b a (free group on the edges)", "line": [str(c) for c in LINE], "leaves_by": "lid a c t", "exit_height_over_apex": str(sp.nsimplify(EXIT / TOPZ)), "step3": "the same for both tetrahedra",
               "step5": {"R": R.tolist(), "L": L.tolist(), "triangulations": [sorted(map(list, t)) for t in (T0, T1, T2)]},
               "step6": {"closed_shape": "exp(i pi/3)", "illustrative_open_shape": str(OPEN), "open_product": str(sp.expand(OPEN ** 6))},
               "step7": {"knot": "figure-eight", "N": NS, "growth": [mp.nstr(x, 15) for x in GROW], "volume": mp.nstr(VOL, 20), "digits": mp.mp.dps}},
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "stokes-to-volume.json"), "w"), indent=2, default=str)

if __name__ == "__main__": main(*sys.argv[1:3])
