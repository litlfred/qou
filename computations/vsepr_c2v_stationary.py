"""
Stationary points of the weighted points-on-a-sphere (VSEPR) energy for the
symmetric domain sets, as certified cuts.

Four probes (`h2o_angle_gb_truncation_inverse`, `h2o_angle_activeset_gb`,
`h2o_bond_angle_magnitude_vsepr`, `crystal_lattice_geometry`) minimised this
energy with scipy Nelder–Mead. The energy has kernel 1/dⁿ, and for the
symmetric sets it reduces to one or two angles:

- AX₂E₂ (C2v). Bonds w_H at half-angle a in one plane and lone pairs w_L at
  half-angle b in the perpendicular plane. Every H–L chord is
  √(2 + 2 cos a cos b), so
      E(a, b) = w_H²/(2 sin a)ⁿ + w_L²/(2 sin b)ⁿ + 4 w_H w_L/(2 + 2 cos a cos b)^(n/2),
  with θ_HAH = 2a and φ_LAL = 2b.
- AX₃E (C3v). Three bonds w_b at polar angle α from a lone pair w_l on the
  axis. |X − X| = √3 sin α and |X − E| = 2 sin(α/2), so
      E(α) = 3 w_b²/(√3 sin α)ⁿ + 3 w_b w_l/(2 sin(α/2))ⁿ,  θ = arccos((3cos²α − 1)/2).
- Planar AX₂Y (C₂H₄). Two singles w_1 at angle θ, with Y on the bisector
  opposite, so
      E(θ) = w_1²/(2 sin(θ/2))ⁿ + 2 w_1 w_2/(2 cos(θ/4))ⁿ.
- AX₄ is the regular tetrahedron, arccos(−1/3).

The answer is the stationary point ∇E = 0. It is given as a certified cut:
an Arb ball (python-flint) that provably contains exactly one zero of ∇E, on
which the Hessian is provably positive definite (so the point is a strict
local minimum). The proof is Krawczyk's test (Moore, Kearfott & Cloud,
*Introduction to Interval Analysis*, §8.2). With m the centre, X = m ± r,
and Y any fixed matrix,

    K(X) = m − Y ∇E(m) + (I − Y H(X))(X − m)

Krawczyk's theorem says that if K(X) lies in the interior of X, then X holds
exactly one zero of ∇E, and the zero lies in K(X). ∇E and H are evaluated in
ball arithmetic by forward-mode differentiation of E. That is exact
calculus: no finite differences.

The centre m comes from the equal-weight point, where the stationary point is
known exactly (the tetrahedral half-angle, or 2π/3). It is improved by the
correction m ← m − H(m)⁻¹∇E(m) until the step is below the target radius.
The centre only places the box; the certificate is the Krawczyk test. A
failed test raises, so no uncertified number is ever returned.

Inputs are exact rationals: a float weight is read as the binary rational it
is. Outputs are mpf degrees at `dps` digits, the midpoint of a ball of radius
below 10^(−dps).
"""
from __future__ import annotations

from fractions import Fraction

import mpmath as mp
from flint import arb, ctx, fmpq

__all__ = ["c2v_vsepr_stationary", "c2v_vsepr_bond_angle_deg",
           "c3v_vsepr_bond_angle_deg", "planar3_vsepr_bond_angle_deg",
           "tetrahedral_angle_deg"]


# ── exact inputs ────────────────────────────────────────────────────────────
def _q(x) -> arb:
    """Exact Arb ball for an int / Fraction / decimal string / mpf / float (as its rational)."""
    if isinstance(x, arb):
        return x
    if isinstance(x, mp.mpf):
        man, exp = x.man_exp
        f = Fraction(int(man)) * (Fraction(2) ** int(exp))
    else:
        f = Fraction(x)
    return arb(fmpq(f.numerator, f.denominator))


# ── forward-mode differentiation over Arb balls ────────────────────────────
class _D:
    """Value plus gradient; the value may itself be a _D (second order)."""
    __slots__ = ("v", "d")

    def __init__(self, v, d):
        self.v, self.d = v, d

    @staticmethod
    def _lift(o, k):
        return o if isinstance(o, _D) else _D(o, [0] * k)

    def __add__(self, o):
        o = self._lift(o, len(self.d))
        return _D(self.v + o.v, [a + b for a, b in zip(self.d, o.d)])
    __radd__ = __add__

    def __neg__(self):
        return _D(-self.v, [-a for a in self.d])

    def __sub__(self, o):
        return self + (-self._lift(o, len(self.d)))

    def __rsub__(self, o):
        return self._lift(o, len(self.d)) - self

    def __mul__(self, o):
        o = self._lift(o, len(self.d))
        return _D(self.v * o.v, [a * o.v + self.v * b for a, b in zip(self.d, o.d)])
    __rmul__ = __mul__

    def __truediv__(self, o):
        if not isinstance(o, _D):
            return _D(self.v / o, [a / o for a in self.d])
        return self * _pow(o, -1)

    def __rtruediv__(self, o):
        return self._lift(o, len(self.d)) / self


def _sin(x):
    if isinstance(x, _D):
        return _D(_sin(x.v), [_cos(x.v) * a for a in x.d])
    return x.sin()


def _cos(x):
    if isinstance(x, _D):
        return _D(_cos(x.v), [-_sin(x.v) * a for a in x.d])
    return x.cos()


def _pow(x, p):
    """x**p for a constant exponent p and x > 0."""
    if isinstance(x, _D):
        return _D(_pow(x.v, p), [p * _pow(x.v, p - 1) * a for a in x.d])
    return x ** p


def _grad_hess(E, x):
    """∇E and H at the point or box x (list of balls)."""
    k = len(x)
    zero = [arb(0)] * k
    seed = [_D(_D(x[i], [arb(1) if j == i else arb(0) for j in range(k)]),
               [_D(arb(1) if j == i else arb(0), list(zero)) for j in range(k)])
            for i in range(k)]
    e = E(seed)
    g = [e.d[j].v for j in range(k)]
    H = [[e.d[j].d[i] for i in range(k)] for j in range(k)]
    return g, H


def _inv(M):
    if len(M) == 1:
        return [[1 / M[0][0]]]
    det = M[0][0] * M[1][1] - M[0][1] * M[1][0]
    return [[M[1][1] / det, -M[0][1] / det], [-M[1][0] / det, M[0][0] / det]]


def _mid(M):
    return [[c.mid() for c in row] for row in M]


def _certified_min(E, start, dps: int):
    """Certified stationary minimum of E near `start` (list of exact balls)."""
    k = len(start)
    tol = arb(10) ** (-dps - 5)
    m = [s.mid() for s in start]
    for _ in range(200):                      # places the centre; the proof is below
        g, H = _grad_hess(E, m)
        Y = _inv(_mid(H))
        step = [sum(Y[i][j] * g[j] for j in range(k)).mid() for i in range(k)]
        m = [(m[i] - step[i]).mid() for i in range(k)]
        if all(abs(s) < tol for s in step):
            break
    r = arb(10) ** (-dps - 2)
    X = [arb(mi, r) for mi in m]
    gm, Hm = _grad_hess(E, m)
    _, HX = _grad_hess(E, X)
    Y = _inv(_mid(Hm))
    K = []
    for i in range(k):
        v = m[i] - sum(Y[i][j] * gm[j] for j in range(k))
        for j in range(k):
            c = (arb(1) if i == j else arb(0)) - sum(Y[i][l] * HX[l][j] for l in range(k))
            v = v + c * (X[j] - m[j])
        K.append(v)
    if not all(X[i].contains_interior(K[i]) for i in range(k)):
        raise ValueError("Krawczyk test failed: no certified stationary point")
    ok_min = HX[0][0] > 0 if k == 1 else (
        HX[0][0] > 0 and HX[0][0] * HX[1][1] - HX[0][1] * HX[1][0] > 0)
    if not ok_min:
        raise ValueError("stationary point not certified as a minimum")
    return K


def _deg(x: arb) -> arb:
    return x * 180 / arb.pi()


def _out(x: arb, dps: int) -> mp.mpf:
    if not x.rad() < arb(10) ** (-dps):
        raise ValueError("cut wider than requested digits")
    man, exp = x.mid().man_exp()
    with mp.workdps(dps):
        return +mp.mpf((int(man), int(exp)))


def _bits(dps: int) -> int:
    return dps * 4 + 64


# ── the four domain sets ────────────────────────────────────────────────────
def tetrahedral_angle_deg(dps: int = 40) -> mp.mpf:
    """AX₄: arccos(−1/3) in degrees."""
    with ctx.workprec(_bits(dps)):
        return _out(_deg(arb(fmpq(-1, 3)).acos()), dps)


def c2v_vsepr_stationary(w_H, w_L, n=1, dps: int = 40):
    """(θ_HAH, φ_LAL) in degrees (mpf) at the certified energy minimum."""
    with ctx.workprec(_bits(dps)):
        wH, wL, nn = _q(w_H), _q(w_L), _q(n)
        two = arb(2)

        def E(x):
            a, b = x
            D = two + two * _cos(a) * _cos(b)
            return (wH * wH * _pow(two * _sin(a), -nn) + wL * wL * _pow(two * _sin(b), -nn)
                    + 4 * wH * wL * _pow(D, -nn / 2))
        a0 = arb(fmpq(-1, 3)).acos() / 2
        a, b = _certified_min(E, [a0, a0], dps + 5)
        return _out(_deg(2 * a), dps), _out(_deg(2 * b), dps)


def c2v_vsepr_bond_angle_deg(w_H, w_L, n=1, dps: int = 40) -> mp.mpf:
    """θ = H–A–H in degrees (mpf)."""
    return c2v_vsepr_stationary(w_H, w_L, n, dps)[0]


def c3v_vsepr_bond_angle_deg(w_b, w_l, n=1, dps: int = 40) -> mp.mpf:
    """X–A–X angle (deg) for three bonds w_b and one axial lone pair w_l."""
    with ctx.workprec(_bits(dps)):
        wb, wl, nn = _q(w_b), _q(w_l), _q(n)
        s3, two = arb(3).sqrt(), arb(2)

        def E(x):
            (a,) = x
            return (3 * wb * wb * _pow(s3 * _sin(a), -nn)
                    + 3 * wb * wl * _pow(two * _sin(a / 2), -nn))
        (a,) = _certified_min(E, [arb(fmpq(-1, 3)).acos()], dps + 5)
        c = a.cos()
        return _out(_deg(((3 * c * c - 1) / 2).acos()), dps)


def planar3_vsepr_bond_angle_deg(w_1, w_2, n=1, dps: int = 40) -> mp.mpf:
    """Angle (deg) between the two w_1 domains of a planar AX₂Y set."""
    with ctx.workprec(_bits(dps)):
        w1, w2, nn = _q(w_1), _q(w_2), _q(n)
        two = arb(2)

        def E(x):
            (t,) = x
            return (w1 * w1 * _pow(two * _sin(t / 2), -nn)
                    + 2 * w1 * w2 * _pow(two * _cos(t / 4), -nn))
        (t,) = _certified_min(E, [2 * arb.pi() / 3], dps + 5)
        return _out(_deg(t), dps)
