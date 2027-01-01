"""Six steps from one crossing to the volume, in one visual language.

Red: the walk L^m. Grey: the charge line L^n. Shaded: a face with the charge through it.
Every identity is checked exactly before drawing; step 6 is evaluated with mpmath at 40 digits.
Usage: python3 series.py OUTDIR [PNGDIR]
"""
import json, os, sys
import numpy as np, mpmath as mp, sympy as sp
from draw import NEAR, turns, reduce, braid, plt, ACC, GREY, INK
mp.mp.dps = 40
TINT, PALE = "#e9d5cb", "#eceef0"

# ---------- exact checks ----------
IDX = {}
def g(path):
    """An edge path as a reduced word in the free group on the edges."""
    w = []
    for a, b in zip(path, path[1:]):
        k = "".join(sorted(a + b)); i = IDX.setdefault(k, len(IDX) + 1); w.append(i if a + b == k else -i)
    return reduce(w)
mul = lambda *w: reduce(sum(w, ()))
assert mul(g("0120"), g("0230")) == mul(g("012310"), g("0130")) == g("01230")                  # step 2
for apex in "TS":                                                                             # step 3
    assert mul(g("ab" + apex + "a"), g("a" + apex + "bc" + apex + "a"), g("a" + apex + "ca")) == g("abca")
assert turns(NEAR)["m*n1"] == 1
R, L = sp.Matrix([[1, 1], [0, 1]]), sp.Matrix([[1, 0], [1, 1]])                               # step 4
T0 = {(1, 0), (0, 1), (1, 1)}
img = lambda M: {tuple(M * sp.Matrix(v)) for v in T0}
T1, T2 = img(R), img(R * L)
assert T1 == {(1, 0), (1, 1), (2, 1)} and T2 == {(1, 1), (2, 1), (3, 2)} and R * L == sp.Matrix([[2, 1], [1, 1]])
FLIPS = [((1, 0), (1, 1), T0 - T1, T1 - T0, "R"), ((1, 1), (2, 1), T1 - T2, T2 - T1, "L")]
for s1, s2, old, new, _ in FLIPS:
    assert new == {(s1[0] + s2[0], s1[1] + s2[1])} and old <= {(s1[0] - s2[0], s1[1] - s2[1]), (s2[0] - s1[0], s2[1] - s1[1])}
w6 = sp.Rational(1, 2) + sp.sqrt(3) * sp.I / 2                                                 # step 5
OPEN = sp.Rational(4, 5) + sp.Rational(3, 5) * sp.I
assert sp.expand(w6 ** 6) == 1 and sp.simplify(1 / (1 - w6) - w6) == 0 and sp.expand(OPEN ** 6) != 1
VOL = 2 * mp.im(mp.polylog(2, mp.expjpi(mp.mpf(1) / 3)))                                       # step 6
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
EL, AZ = np.radians(50), np.radians(-9)
def P(x, y, z, S=1.75):
    u, v = x * np.cos(AZ) + y * np.sin(AZ), -x * np.sin(AZ) + y * np.cos(AZ)
    return S * np.array([u, z * np.cos(EL) + v * np.sin(EL)])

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

def line_up(ax, x, parts, top, label=True):
    """The charge line as visible and hidden pieces, with its direction."""
    for a, b, hid, z in parts: ln(ax, (x, a), (x, b), GREY, 2.3 if hid else 3.2, z, (0, (2, 1.5)) if hid else "-")
    tip(ax, (x, top - .05), (x, top + .35), GREY)
    if label: ax.text(x - .42, top, "$L^{n}$", fontsize=17, **T)

def smooth(ax, o, kind):
    """A round rim with nothing, a cap or a cup on it."""
    rx, ry, h = 1.35, .46, 1.25; t = np.linspace(0, np.pi, 80); x = o[0] + .15
    up, lo = o + np.c_[rx * np.cos(t), ry * np.sin(t)], o + np.c_[rx * np.cos(t), -ry * np.sin(t)]
    if kind == "cap":
        dome = o + np.c_[rx * np.cos(t), h * np.sin(t)]; ax.fill(*np.r_[dome, lo[::-1]].T, color=TINT, lw=0, zorder=2); ax.plot(*dome.T, color=GREY, lw=1.8, zorder=3)
        ax.plot(*up.T, color=ACC, lw=1.8, ls=(0, (3, 2)), zorder=3); ax.plot(*lo.T, color=ACC, lw=3.4, zorder=7)
        p = o[1] + .8; line_up(ax, x, [(o[1] - 2, o[1] - ry - .1, False, 1), (o[1] - ry + .1, p, True, 4), (p, o[1] + 1.95, False, 8)], o[1] + 1.95); dot(ax, (x, p), False)
    elif kind == "cup":
        bowl = o + np.c_[rx * np.cos(t), -h * np.sin(t)]; ax.fill(*np.r_[bowl, up[::-1]].T, color=TINT, lw=0, zorder=2); ax.fill(*np.r_[up, lo[::-1]].T, color="#f4e8e2", lw=0, zorder=3)
        ax.plot(*bowl.T, color=GREY, lw=1.8, zorder=3); ax.plot(*up.T, color=ACC, lw=3.4, zorder=4); ax.plot(*lo.T, color=ACC, lw=3.4, zorder=9)
        p = o[1] - .95; line_up(ax, x, [(o[1] - 2, p, False, 1), (p, o[1] - ry - .1, True, 5), (o[1] - ry + .1, o[1] + 1.95, False, 8)], o[1] + 1.95); dot(ax, (x, p))
    else:
        ax.plot(*up.T, color=ACC, lw=3.4, zorder=2); ln(ax, (x, o[1] + .2), (x, o[1] + .7), "white", 9, 3); ax.plot(*lo.T, color="white", lw=9, zorder=5); ax.plot(*lo.T, color=ACC, lw=3.4, zorder=6)
        line_up(ax, x, [(o[1] - 2, o[1] + 1.95, False, 4)], o[1] + 1.95)
        ax.text(o[0] - 1.6, o[1] - .45, "$L^{m}$", fontsize=17, ha="center", va="center", color=ACC)
    a, b = o + [.62 * rx, -ry * .785], o + [.80 * rx, -ry * .6]; tip(ax, a, b)
    if kind != "cap": tip(ax, o + [-.62 * rx, ry * .785], o + [-.80 * rx, ry * .6])

def flat(ax, o, kind):
    """The same with flat faces: rim 0-1-2-3 of a tetrahedron."""
    V = {0: (-1, 0, .36), 1: (0, -1, -.36), 2: (1, 0, .36), 3: (0, 1, -.36)}; N = (-.36, -.24)
    v = {i: o + P(*V[i], S=1.45) for i in V}; x = (o + P(*N, 0, S=1.45))[0]
    rim = (v[0] + (v[1] - v[0]) * ((x - v[0][0]) / (v[1][0] - v[0][0])))[1]
    for f, c in {"cap": (((0, 2, 3), PALE), ((0, 1, 2), TINT)), "cup": (((1, 2, 3), PALE), ((0, 1, 3), TINT)), "": ()}[kind]:
        ax.fill(*np.array([v[i] for i in f]).T, color=c, lw=0, zorder=2)
    hi, low = o[1] + 2.05, o[1] - 2
    if kind:
        a, b = (0, 2) if kind == "cap" else (1, 3); ln(ax, v[a], v[b], GREY, 2.2, 4)
        p = (o + P(*N, .36 + .72 * N[1] if kind == "cap" else -.36 - .72 * N[0], S=1.45))[1]
        line_up(ax, x, [(low, rim - .1, False, 1), (rim + .1, p, True, 5), (p, hi, False, 8)], hi); dot(ax, (x, p), kind == "cup")
    else:
        line_up(ax, x, [(low, rim - .12, False, 1), (rim + .12, hi, False, 8)], hi); ax.text(v[0][0] - .35, v[0][1] - .3, "$L^{m}$", fontsize=17, ha="center", va="center", color=ACC)
    walk(ax, [v[i] for i in (0, 1, 2, 3, 0)], at=.45)

def step2(ax):
    flat(ax, np.array([1.6, 2.4]), "cap"); flat(ax, np.array([5.6, 2.4]), "cup")
    ax.text(3.6, 2.4, "$=$", fontsize=26, **T)
    for x, s in ((1.6, "cap: the two upper faces"), (5.6, "cup: the two lower faces")): ax.text(x, -.1, s, fontsize=13, **T)
    ax.text(3.6, -.75, r"$f_{012}\,f_{023}\;=\;f_{123}\,f_{013}\;=\;\lambda^{mn}$", fontsize=15, **T)

def capcup(out, png):
    fig, ax = plt.subplots(figsize=(12, 9)); ax.set_aspect("equal"); ax.axis("off")
    for y, draw in ((7.3, smooth), (2.2, flat)):
        for x, k in ((1.9, ""), (6.3, "cap"), (10.7, "cup")): draw(ax, np.array([x, y]), k)
        ax.text(8.5, y, "$=$", fontsize=30, **T)
    for x, s in ((1.9, "walk and line"), (6.3, "cap: over the top"), (10.7, "cup: underneath")): ax.text(x, 10.15, s, fontsize=15, **T)
    ax.text(-.55, 7.3, "round", fontsize=14, rotation=90, **T); ax.text(-.55, 2.2, "flat faces: a tetrahedron", fontsize=14, rotation=90, **T)
    ax.text(6.3, -.45, r"Same rim. The line goes once through the cap and once through the cup, so both give $\lambda^{mn}$.", fontsize=15, **T)
    ax.set_xlim(-.9, 12.6); ax.set_ylim(-.8, 10.5); save(fig, out, "fig-cap-and-cup", png)

def step3(ax):
    B = {"a": (-.87, -.5, 0), "b": (.87, -.5, 0), "c": (0, 1, 0)}; N = (-.12, -.1); O = np.array([2.1, 2.3]); gap = 1.55
    up = {k: O + [0, gap] + P(*v) for k, v in B.items()}; dn = {k: O - [0, gap] + P(*v) for k, v in B.items()}
    A, Z = O + [0, gap] + P(0, 0, 1.25), O - [0, gap] + P(0, 0, -1.25)
    for v, X, hid in ((up, A, ("c",)), (dn, Z, ("c",))):
        ax.fill(*np.array([v[k] for k in "abc"]).T, color=TINT, lw=0, zorder=2)
        ax.fill(*np.array([v["a"], v["b"], X]).T, color=GREY, alpha=.13, lw=0, zorder=5)
        for k in "abc": ln(ax, v[k], X, GREY, 1.8, 4, (0, (4, 3)) if k in hid else "-")
        walk(ax, [v[k] for k in "abca"], at=.3)
        for k, o in (("a", (-.25, 0)), ("b", (.25, 0)), ("c", (.25, .15))): ax.text(*(v[k] + o), f"${k}$", fontsize=14, **T)
    x = (O + P(*N, 0))[0]; u, d = O + [0, gap] + P(*N, 0), O - [0, gap] + P(*N, 0)
    ln(ax, (x, Z[1] - .75), (x, d[1] - 1.05), GREY, 3, 1); ln(ax, (x, d[1] - 1.05), d, GREY, 2.2, 3, (0, (2, 1.5))); ln(ax, d, u, GREY, 3, 6)
    ln(ax, u, (x, u[1] + .95), GREY, 2.2, 6, (0, (2, 1.5))); ln(ax, (x, u[1] + .95), (x, A[1] + .6), GREY, 3, 8); tip(ax, (x, A[1] + .55), (x, A[1] + .95), GREY)
    dot(ax, d); dot(ax, u, False); ax.text(x - .5, A[1] + .6, "$L^{n}$", fontsize=17, **T)
    for y, s in ((u[1] + 1.15, "three lids of the upper one: $\\lambda^{mn}$"), (O[1], "shared face, left and entered:\n$\\lambda^{mn}\\cdot\\lambda^{-mn}=1$"), (d[1] - 1.15, "three lids of the lower one: $\\lambda^{mn}$")):
        ax.text(4.1, y, s, fontsize=13, ha="left", va="center", color=INK, linespacing=1.5)

def step4(ax):
    braid(ax, [(0, 1), (1, -1)], 0, .8, 1.5, red=None)
    for k, s in enumerate((r"$\sigma_0\to R$", r"$\sigma_1^{-1}\to L$")): ax.text(2.35, .8 + 1.5 * (k + .5), s, fontsize=14, ha="left", va="center", color=INK)
    for (s1, s2, old, new, nm), o, sc in zip(FLIPS, (np.array([4.5, 2.95]), np.array([4.5, .2])), (1.25, 1.0)):
        q = lambda v: o + sc * np.array([float(v[0]), float(v[1])]); a, b, n = s1, s2, next(iter(new))
        ax.fill(*np.array([q((0, 0)), q(a), q(n), q(b)]).T, color=TINT, lw=0, zorder=1)
        for p, r in (((0, 0), a), (a, n), (n, b), (b, (0, 0))): ln(ax, q(p), q(r), GREY, 2, 3)
        ln(ax, q(a), q(b), GREY, 2, 3, (0, (4, 3))); ln(ax, q((0, 0)), q(n), ACC, 3.2, 4)
        for v in ((0, 0), a, b, n): ax.plot(*q(v), "o", color=INK, ms=5, zorder=6)
        ax.text(*(q(n) + [.3, 0]), f"${nm}$", fontsize=17, ha="left", va="center", color=ACC)
    ax.text(4.1, -.55, "from above: fold of the cup dashed, fold of the cap red", fontsize=12.5, **T)

def step5(ax):
    for o, z, title in ((np.array([1.8, 2.3]), complex(.5, 3 ** .5 / 2), r"$z^{6}=1$: closes"), (np.array([6.0, 2.3]), complex(.8, .6), r"$z^{6}\neq 1$: a gap")):
        r = 1.5; w = 1 + 0j
        for k in range(6):
            a, b = o + r * np.array([w.real, w.imag]), o + r * np.array([(w * z).real, (w * z).imag])
            ax.fill(*np.array([o, a, b]).T, color=TINT if k % 2 == 0 else PALE, lw=0, zorder=1); ln(ax, o, a, GREY, 1.8, 3); ln(ax, o, b, GREY, 1.8, 3)
            m = (w + w * z) / abs(w + w * z); ax.text(*(o + .62 * r * np.array([m.real, m.imag])), "$z$", fontsize=13, **T)
            walk(ax, [a, b], at=.5); w *= z
        ax.plot(*o, "o", color=INK, ms=7, zorder=8); ax.text(o[0], .2, title, fontsize=14.5, **T)
    ax.text(3.9, -.55, "along an edge where six tetrahedra meet, corners at infinity", fontsize=12.5, **T)

def step6(ax):
    ax.axis("on"); ax.set_aspect("auto"); ax.set_xscale("log")
    ax.axhline(float(VOL), color=GREY, lw=2, zorder=1); ax.plot(NS, [float(x) for x in GROW], "o-", color=ACC, lw=2, ms=6, zorder=3)
    ax.text(5, float(VOL) - .02, r"volume of two regular ideal tetrahedra, $2.0299$", fontsize=12.5, ha="left", va="top", color=INK)
    ax.text(95, 2.66, r"$\frac{2\pi}{N}\,\log\,|J_N(e^{2\pi i/N})|$", fontsize=17, ha="left", va="center", color=ACC)
    ax.set_ylim(1.85, float(max(GROW)) + .1); ax.set_xlabel("colour $N$", fontsize=13, color=INK); ax.set_xticks([5, 20, 80, 320, 1280], ["5", "20", "80", "320", "1280"]); ax.minorticks_off()
    for s in ("top", "right"): ax.spines[s].set_visible(False)
    ax.tick_params(labelsize=11, colors=INK)

STEPS = [(step1, "1. A crossing is a step past a charge", (-.5, 8), (-.9, 5.1)), (step2, "2. Stokes round one tetrahedron", (-.4, 7.8), (-1.2, 5.4)),
         (step3, "3. Two tetrahedra: the shared face cancels", (-.4, 8.4), (-2.3, 7.4)), (step4, "4. Each letter of the word is one tetrahedron", (-.6, 8.8), (-.9, 5.8)),
         (step5, "5. Round an edge the shapes must close up", (-.1, 8), (-.9, 4.3)), (step6, "6. Figure-eight knot: growth of the colours and volume", None, None)]

def put(ax, k):
    f, title, xl, yl = STEPS[k]; ax.set_aspect("equal"); ax.axis("off"); f(ax); ax.set_title(title, fontsize=15, color=INK, pad=12)
    if xl: ax.set_xlim(*xl); ax.set_ylim(*yl)

def save(fig, out, name, png):
    os.makedirs(out, exist_ok=True)
    fig.savefig(f"{out}/{name}.svg", bbox_inches="tight", metadata={"Date": None}); fig.savefig(f"{out}/{name}.pdf", bbox_inches="tight", metadata={"CreationDate": None})
    if png: fig.savefig(f"{png}/{name}.png", dpi=130, bbox_inches="tight")
    plt.close(fig)

def main(out, png=None):
    for k in range(6):
        fig, ax = plt.subplots(figsize=(7.4, 6.2)); put(ax, k); save(fig, out, f"fig-stokes-to-volume-{k + 1}", png)
    capcup(out, png)
    fig, axs = plt.subplots(2, 3, figsize=(22, 13), gridspec_kw=dict(wspace=.12, hspace=.2))
    for k, ax in enumerate(axs.flat): put(ax, k)
    save(fig, out, "fig-stokes-to-volume", png)
    json.dump({"step2": "f012 f023 = f123 f013 = walk (free group on the edges)", "step3": "three lids = base, for both tetrahedra (free group on the edges)",
               "step4": {"R": R.tolist(), "L": L.tolist(), "triangulations": [sorted(map(list, t)) for t in (T0, T1, T2)]},
               "step5": {"closed_shape": "exp(i pi/3)", "illustrative_open_shape": str(OPEN), "open_product": str(sp.expand(OPEN ** 6))},
               "step6": {"knot": "figure-eight", "N": NS, "growth": [mp.nstr(x, 15) for x in GROW], "volume": mp.nstr(VOL, 20), "digits": mp.mp.dps}},
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "stokes-to-volume.json"), "w"), indent=2, default=str)

if __name__ == "__main__": main(*sys.argv[1:3])
