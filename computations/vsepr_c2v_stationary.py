"""
Stationary point of the two-weight C2v points-on-a-sphere energy, solved
exactly (to the working precision) from its analytic gradient.

Three H₂O probes (`h2o_angle_gb_truncation_inverse`, `h2o_angle_activeset_gb`,
`h2o_bond_angle_magnitude_vsepr`) minimised the same energy with scipy
Nelder–Mead (xatol 1e-7..1e-8 rad). The energy is: two bond domains of weight
w_H at polar half-angle a in one plane, and two lone domains of weight w_L at
half-angle b in the perpendicular plane, on the unit sphere, with kernel 1/dⁿ:

    E(a, b) = w_H² / (2 sin a)ⁿ + w_L² / (2 sin b)ⁿ + 4 w_H w_L / D^(n/2),
    D = 2 + 2 cos a cos b                       (|H − L|² for every H–L pair).

The bond angle is θ = 2a and the lone–lone angle is φ = 2b. Stationarity
∂E/∂a = ∂E/∂b = 0 reads

    n w_H² cos a / (2 sin a)^(n+1) · 2 = 4 n w_H w_L sin a cos b / D^(n/2+1),
    n w_L² cos b / (2 sin b)^(n+1) · 2 = 4 n w_H w_L sin b cos a / D^(n/2+1),

which is solved by Newton (mpmath `findroot`) from the tetrahedral point
a = b = ½ arccos(−1/3). That point is the exact solution when w_H = w_L, for
every n. The Hessian is checked to be positive definite, so the root is a
local minimum, which is the minimum the Nelder–Mead runs found (checked
against them over the probes' ranges: n ∈ {1, 2, 3, 6}, w_L/w_H ∈ [1, 4]).

Two one-parameter families are solved the same way (for
`crystal_lattice_geometry.BraidGeometry.vsepr_angle`):

- C3v (AX₃E): three bonds w_b at polar angle α from a lone pair w_l on the
  axis. |X − X| = √3 sin α, |X − E| = 2 sin(α/2), so
  E(α) = 3 w_b² / (√3 sin α)ⁿ + 3 w_b w_l / (2 sin(α/2))ⁿ, and the X–A–X
  angle is arccos((3 cos²α − 1)/2).
- Planar three domains (AX₂Y, e.g. C₂H₄ with the double bond Y): two
  singles w_1 at angle θ, Y on the bisector opposite, so
  E(θ) = w_1² / (2 sin(θ/2))ⁿ + 2 w_1 w_2 / (2 cos(θ/4))ⁿ.

Each is solved from dE = 0 (mpmath `findroot` on `mp.diff`, started at the
equal-weight point, where it is exact), with E'' > 0 checked.

Returns mpf degrees. The derivation is the energy's own first-order
condition, not a fit.
"""
from __future__ import annotations

from mpmath import mp

__all__ = ["c2v_vsepr_stationary", "c2v_vsepr_bond_angle_deg",
           "c3v_vsepr_bond_angle_deg", "planar3_vsepr_bond_angle_deg"]


def _grad(a, b, wH, wL, n):
    D = 2 + 2 * mp.cos(a) * mp.cos(b)
    pair = 4 * n * wH * wL / D ** (n / 2 + 1)
    ga = -2 * n * wH ** 2 * mp.cos(a) / (2 * mp.sin(a)) ** (n + 1) + pair * mp.sin(a) * mp.cos(b)
    gb = -2 * n * wL ** 2 * mp.cos(b) / (2 * mp.sin(b)) ** (n + 1) + pair * mp.sin(b) * mp.cos(a)
    return ga, gb


def _energy(a, b, wH, wL, n):
    D = 2 + 2 * mp.cos(a) * mp.cos(b)
    return (wH ** 2 / (2 * mp.sin(a)) ** n + wL ** 2 / (2 * mp.sin(b)) ** n
            + 4 * wH * wL / D ** (n / 2))


def c2v_vsepr_stationary(w_H, w_L, n=1, dps: int = 40):
    """(θ, φ) in degrees (mpf) at the energy minimum; θ = H–A–H, φ = L–A–L."""
    with mp.workdps(dps + 10):
        wH, wL, nn = mp.mpf(w_H), mp.mpf(w_L), mp.mpf(n)
        a0 = mp.acos(mp.mpf(-1) / 3) / 2
        a, b = mp.findroot(lambda x, y: _grad(x, y, wH, wL, nn), (a0, a0))
        H = mp.matrix(2, 2)
        H[0, 0] = mp.diff(lambda x: _energy(x, b, wH, wL, nn), a, 2)
        H[1, 1] = mp.diff(lambda y: _energy(a, y, wH, wL, nn), b, 2)
        H[0, 1] = H[1, 0] = mp.diff(lambda x, y: _energy(x, y, wH, wL, nn), (a, b), (1, 1))
        if not (H[0, 0] > 0 and H[0, 0] * H[1, 1] - H[0, 1] ** 2 > 0):
            raise ValueError("C2v stationary point is not a minimum")
        if not (0 < a < mp.pi / 2 and 0 < b < mp.pi / 2):
            raise ValueError("C2v stationary point left the physical chamber")
        th, ph = mp.degrees(2 * a), mp.degrees(2 * b)
    return +th, +ph


def c2v_vsepr_bond_angle_deg(w_H, w_L, n=1, dps: int = 40):
    """θ = H–A–H in degrees (mpf)."""
    return c2v_vsepr_stationary(w_H, w_L, n, dps)[0]


def _min_1d(E, x0, lo, hi):
    """Root of E' in (lo, hi) from x0, checked to be a minimum."""
    x = mp.findroot(lambda t: mp.diff(E, t), x0)
    if not (lo < x < hi):
        raise ValueError("stationary point left the physical chamber")
    if not mp.diff(E, x, 2) > 0:
        raise ValueError("stationary point is not a minimum")
    return x


def c3v_vsepr_bond_angle_deg(w_b, w_l, n=1, dps: int = 40):
    """X–A–X angle (deg, mpf) for three bonds w_b and one axial lone pair w_l."""
    with mp.workdps(dps + 10):
        wb, wl, nn = mp.mpf(w_b), mp.mpf(w_l), mp.mpf(n)
        E = lambda a: (3 * wb ** 2 / (mp.sqrt(3) * mp.sin(a)) ** nn
                       + 3 * wb * wl / (2 * mp.sin(a / 2)) ** nn)
        a = _min_1d(E, mp.acos(mp.mpf(-1) / 3), mp.pi / 2, mp.pi)
        th = mp.degrees(mp.acos((3 * mp.cos(a) ** 2 - 1) / 2))
    return +th


def planar3_vsepr_bond_angle_deg(w_1, w_2, n=1, dps: int = 40):
    """Angle (deg, mpf) between the two w_1 domains of a planar AX₂Y set."""
    with mp.workdps(dps + 10):
        w1, w2, nn = mp.mpf(w_1), mp.mpf(w_2), mp.mpf(n)
        E = lambda t: (w1 ** 2 / (2 * mp.sin(t / 2)) ** nn
                       + 2 * w1 * w2 / (2 * mp.cos(t / 4)) ** nn)
        t = _min_1d(E, 2 * mp.pi / 3, 0, mp.pi)
        th = mp.degrees(t)
    return +th
