"""FCC lattice Green function: exact kx integral + mpmath 2D quadrature (no float64).

Cube normalisation: G(x) = (2pi)^-3 Int_[-pi,pi]^3 e^{ik.x}/(1-lam(k)) d^3k, so G(0)-G(1,1,0) = 1 and
G -> 3/(2 pi r) for |x| = r in integer coordinates (NN distance sqrt2).
"""
from mpmath import mp


def _integrand(ky, kz, n, y, z):
    cy, cz = mp.cos(ky), mp.cos(kz)
    sy2 = mp.sin(ky / 2) ** 2          # (1-cy)/2
    sz2 = mp.sin(kz / 2) ** 2
    u, v = 2 * sy2, 2 * sz2             # 1-cos
    up, vp = 2 * (1 - sy2), 2 * (1 - sz2)  # 1+cos
    A = 1 - cy * cz / 3
    B = (cy + cz) / 3
    amb = (2 * u + (1 + cy) * v) / 3      # A-B without cancellation
    apb = (2 * up + (1 - cy) * vp) / 3    # A+B without cancellation (cy,cz -> -cy,-cz)
    D = mp.sqrt(amb * apb)
    if D == 0:
        return mp.mpf(0)
    rho = B / (A + D)
    return rho ** n * mp.cos(ky * y) * mp.cos(kz * z) / D


def G(x, y, z):
    n, y, z = abs(x), abs(y), abs(z)
    f = lambda ky, kz: _integrand(ky, kz, n, y, z)
    val = mp.quad(f, [0, mp.pi / 2, mp.pi], [0, mp.pi / 2, mp.pi])
    # [0,pi]^2 is a quarter of the (ky,kz) square; the kx integral already carries 1/(2 pi)
    return 4 * val / (2 * mp.pi) ** 2
