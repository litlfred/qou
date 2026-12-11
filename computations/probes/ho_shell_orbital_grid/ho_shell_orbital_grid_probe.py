#!/usr/bin/env python3
"""QOU analogue of the hydrogen wave-function grid: 3D harmonic-oscillator shell states.

Scope (a): figure only, nothing wired. Reading, not a derivation: the corpus nuclear shell
structure (magic numbers 2, 8, 20, ... , intro-magic-shells.md, nuclear_shell_term.py) is
organised by oscillator shells N = 2 n_r + l; the spatial shapes of those states are the
undeformed 3D oscillator eigenfunctions psi = R_{n_r l}(r) Y_lm. The corpus q0 enters
the ENERGIES (l.s coupling C = -(q0-1), a Reading) and not these shapes.

PRECISION: radial and angular 1D tables are computed in mpmath at set_compute_dps() digits
(default 50); orthonormality residuals are printed. The 2D image is a downsampled
float64 interpolation of those tables, for rendering only. No number here is a result.
"""
import sys, os, json
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import mpmath as mp
import numpy as np
try:
    sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", "..", "tools", "qou-substrate", "python"))
    from qou_substrate.precision import set_compute_dps
    DPS = set_compute_dps()
except Exception:
    mp.mp.dps = 50; DPS = 50
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap

def R(nr, l, r):  # unnormalised-by-hand: closed form with exact norm, length b = 1
    nrm = mp.sqrt(2 * mp.factorial(nr) / mp.gamma(nr + l + mp.mpf(3) / 2))
    return nrm * r**l * mp.e**(-r * r / 2) * mp.laguerre(nr, l + mp.mpf(1) / 2, r * r)

def Th(l, m, th):  # real theta part (no Condon-Shortley phase), exact upward recurrence in mpf
    x = mp.cos(th); pmm = mp.fac2(2 * m - 1) * mp.sin(th)**m if m else mp.mpf(1)
    if l == m: p = pmm
    else:
        p1 = x * (2 * m + 1) * pmm
        if l == m + 1: p = p1
        else:
            a, b = pmm, p1
            for ll in range(m + 2, l + 1):
                a, b = b, ((2 * ll - 1) * x * b - (ll + m - 1) * a) / (ll - m)
            p = b
    c = mp.sqrt((2 * l + 1) / (4 * mp.pi) * mp.factorial(l - m) / mp.factorial(l + m))
    return c * p * (mp.sqrt(2) if m else 1)

def audit(nr, l):
    return abs(mp.quad(lambda r: R(nr, l, r)**2 * r * r, [0, 3, 8, mp.inf]) - 1)

def panels():
    out = []
    for N in range(0, 5):
        for l in range(N % 2, N + 1, 2):
            for m in range(0, l + 1):
                out.append((N, (N - l) // 2, l, m))
    return out

def main(path):
    P = panels(); L = 6.2; npx = 360
    rt = [mp.mpf(i) * L * 1.5 / 600 for i in range(601)]
    tt = [mp.pi * mp.mpf(i) / 600 for i in range(601)]
    maxres = 0
    cmap = LinearSegmentedColormap.from_list("sg", [(0, "#d6efff"), (0.2, "#4a86d8"), (0.38, "#1a1250"), (0.5, "#000000"), (0.62, "#5a1a00"), (0.8, "#f07a1a"), (0.92, "#ffd34d"), (1, "#fffbe8")])
    xs = np.linspace(-L, L, npx); X, Z = np.meshgrid(xs, xs[::-1]); rr = np.hypot(X, Z); th = np.arctan2(np.abs(X), Z)
    sx = np.where(X >= 0, 1.0, 1.0)  # phi = 0 for x>0, phi = pi for x<0
    byN = {}
    for p in P: byN.setdefault(p[0], []).append(p)
    ncol = max(len(v) for v in byN.values()); fig = plt.figure(figsize=(ncol * 2.1 + 1, 5 * 2.1 + 3), facecolor="black")
    rg = np.array([float(x) for x in rt]); tg = np.array([float(x) for x in tt])
    res = {}; cache = {}
    for N, lst in byN.items():
        for j, (N_, nr, l, m) in enumerate(lst):
            if (nr, l) not in res:
                res[(nr, l)] = audit(nr, l); maxres = max(maxres, res[(nr, l)])
            if ('R', nr, l) not in cache: cache[('R', nr, l)] = np.array([float(R(nr, l, r)) for r in rt])
            if ('T', l, m) not in cache: cache[('T', l, m)] = np.array([float(Th(l, m, t)) for t in tt])
            Rt = cache[('R', nr, l)]; Tt = cache[('T', l, m)]
            psi = np.interp(rr, rg, Rt) * np.interp(th, tg, Tt)
            if m: psi = psi * np.where(X >= 0, 1.0, (-1.0) ** m)
            z = np.sign(psi) * np.abs(psi / np.abs(psi).max()) ** 0.55
            ax = fig.add_axes([0.02 + j * (0.96 / ncol), 0.78 - N * 0.18 - 0.0, 0.96 / ncol - 0.01, 0.16], facecolor="black")
            ax.imshow(z, cmap=cmap, vmin=-1, vmax=1, extent=[-L, L, -L, L]); ax.set_xticks([]); ax.set_yticks([])
            for s in ax.spines.values(): s.set_color("#888"); s.set_linewidth(0.6)
            ax.text(0.97, 0.04, f"({nr},{l},{m})", transform=ax.transAxes, color="white", ha="right", fontsize=11, family="serif")
        fig.text(0.005, 0.78 - N * 0.18 + 0.08, "", color="white")
    cum = {0: 2, 1: 8, 2: 20, 3: 40, 4: 70}
    fig.text(0.62, 0.945, "QOU analogue: oscillator shell states", color="white", fontsize=22, family="serif", ha="left")
    fig.text(0.62, 0.915, "Signed wave function ψ, x–z slice. Labels (n_r, l, m), rows N = 2n_r + l = 0..4 (top to bottom).", color="white", fontsize=8.5, family="serif")
    fig.text(0.62, 0.885, r"$\psi_{n_r l m}=\sqrt{\frac{2\,n_r!}{b^{3}\,\Gamma(n_r+l+3/2)}}\;\rho^{\,l}e^{-\rho^{2}/2}\,L_{n_r}^{(l+1/2)}(\rho^{2})\,Y_{lm}(\vartheta,\varphi),\ \rho=r/b$", color="white", fontsize=12)
    fig.text(0.62, 0.845, "Reading: shapes are the undeformed oscillator; q0 enters energies only (l·s, C = −(q0−1)), not these shapes.\nShell closures 2, 8, 20, 40, 70 are cumulative 2·(N+1)(N+2)/2 with spin; 28, 50, 82, 126 need l·s (Reading, not drawn).\nRendered from mpmath tables (50 dps), 360 px float64 interpolation for display only.", color="#ccc", fontsize=7.5, family="serif", va="top")
    cax = fig.add_axes([0.62, 0.74, 0.34, 0.03]); g = np.linspace(-1, 1, 256)[None, :]
    cax.imshow(g, cmap=cmap, aspect="auto", extent=[-1, 1, 0, 1]); cax.set_xticks([-1, 0, 1]); cax.set_xticklabels(["−", "0", "+"], color="white"); cax.set_yticks([])
    fig.savefig(path, dpi=130, facecolor="black")
    return {"dps": DPS, "n_panels": len(P), "max_norm_residual": mp.nstr(maxres, 5), "panels": [list(p) for p in P]}

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else "ho_shell_orbitals.png"
    info = main(out); print(json.dumps({k: v for k, v in info.items() if k != "panels"}, default=_mpfj))
