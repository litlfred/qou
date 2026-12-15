"""Stage 2 of the anomalous-moment probe (see PREREGISTRATION.md, prediction P4).

Re-derive Delta sigma_1 = d/d kappa0 (sigma_{3/2} - sigma_{1/2}) at kappa0 = 0 from the two
tree Compton graphs (real photon in, real photon out) of a Dirac particle with a Pauli
vertex Gamma^mu(q) = gamma^mu + (i kappa0 / 2M) sigma^{mu nu} q_nu, and compare with
Pascalutsa-Holstein-Vanderhaeghen (2004) Eq. 12. Units M = 1, e = 1 (so alpha = 1/(4 pi));
the comparison is of Delta sigma_1 / (2 pi alpha^2 / x) against the bracket g(x).
Explicit Dirac-representation matrices, mpmath at 30 digits. No measured value is used.
"""
import mpmath as mp

mp.mp.dps = 30
I = mp.mpc(0, 1)
Z2 = mp.matrix(2, 2)
s0 = mp.eye(2)
sx = mp.matrix([[0, 1], [1, 0]])
sy = mp.matrix([[0, -I], [I, 0]])
sz = mp.matrix([[1, 0], [0, -1]])


def block(a, b, c, d):
    m = mp.matrix(4, 4)
    for i in range(2):
        for j in range(2):
            m[i, j] = a[i, j]; m[i, j+2] = b[i, j]
            m[i+2, j] = c[i, j]; m[i+2, j+2] = d[i, j]
    return m


g0 = block(s0, Z2, Z2, -s0)
gs = [block(Z2, s, -s, Z2) for s in (sx, sy, sz)]
G = [g0] + gs
eta = [1, -1, -1, -1]


def slash(p):  # p with upper indices
    return sum((G[m] * (eta[m] * p[m]) for m in range(4)), mp.zeros(4, 4))


def sigma(m, n):
    return (I / 2) * (G[m] * G[n] - G[n] * G[m])


def Gamma(eps, q, k0):
    """eps_mu Gamma^mu(q); eps, q with upper indices; q is the photon momentum INTO the vertex."""
    out = slash(eps)
    if k0 != 0:
        t = mp.zeros(4, 4)
        for m in range(4):
            for n in range(4):
                t += sigma(m, n) * (eta[m] * eps[m]) * (eta[n] * q[n])
        out += (I * k0 / 2) * t
    return out


def spinor(p3, E, chi):
    sp = sx * p3[0] + sy * p3[1] + sz * p3[2]
    up = chi * mp.sqrt(E + 1)
    lo = (sp * chi) / mp.sqrt(E + 1)
    return mp.matrix([up[0], up[1], lo[0], lo[1]])


def bar(u):
    return (u.H) * g0


def helicity_chi(n, h):
    """two-spinor with spin +-1/2 along unit vector n (h = +1 or -1)."""
    th = mp.acos(n[2]); ph = mp.atan2(n[1], n[0])
    if h > 0:
        return mp.matrix([mp.cos(th/2), mp.exp(I*ph)*mp.sin(th/2)])
    return mp.matrix([-mp.exp(-I*ph)*mp.sin(th/2), mp.cos(th/2)])


def pol(n, lam):
    """circular polarisation 4-vector (upper index) for a photon along unit vector n."""
    th = mp.acos(n[2]); ph = mp.atan2(n[1], n[0])
    e1 = [mp.cos(th)*mp.cos(ph), mp.cos(th)*mp.sin(ph), -mp.sin(th)]
    e2 = [-mp.sin(ph), mp.cos(ph), 0]
    v = [-(lam*e1[i] + I*e2[i]) / mp.sqrt(2) for i in range(3)]
    return [0] + v


def conjv(v):
    return [mp.conj(c) for c in v]


def dsigma(x, theta, phi, lam, sz_e, k0):
    """CM-frame dsigma/dOmega, photon along +z with helicity lam, electron along -z with
    spin projection sz_e on +z, summed over final electron spin and photon helicity."""
    s = 1 + 2*x
    w = (s - 1) / (2*mp.sqrt(s)); E = mp.sqrt(w**2 + 1)
    k = [w, 0, 0, w]; p = [E, 0, 0, -w]
    n = [mp.sin(theta)*mp.cos(phi), mp.sin(theta)*mp.sin(phi), mp.cos(theta)]
    kp = [w] + [w*c for c in n]; pp = [E] + [-w*c for c in n]
    u = spinor(p[1:], E, mp.matrix([1, 0]) if sz_e > 0 else mp.matrix([0, 1]))
    eps = pol([0, 0, 1], lam)
    Ps = [p[i] + k[i] for i in range(4)]; Pu = [p[i] - kp[i] for i in range(4)]
    Ss = (slash(Ps) + mp.eye(4)) / (s - 1)
    uu = (p[0]-kp[0])**2 - sum(Pu[i]**2 for i in (1, 2, 3))
    Su = (slash(Pu) + mp.eye(4)) / (uu - 1)
    mk = [-c for c in kp]
    tot = 0
    for hs in (1, -1):
        up = spinor(pp[1:], E, helicity_chi([-c for c in n], hs))
        for lp in (1, -1):
            ep = conjv(pol(n, lp))
            Mm = bar(up) * (Gamma(ep, mk, k0) * Ss * Gamma(eps, k, k0)
                            + Gamma(eps, k, k0) * Su * Gamma(ep, mk, k0)) * u
            tot += abs(Mm[0])**2
    return tot / (64 * mp.pi**2 * s)


def sigma_tot(x, lam, sz_e, k0):
    return 2*mp.pi*mp.quad(lambda t: dsigma(x, t, 0, lam, sz_e, k0)*mp.sin(t), [0, mp.pi/2, mp.pi])


def bracket(x):
    return 6 - 2*x/(1+2*x)**2 - (2 + 3/x)*mp.log(1+2*x)


if __name__ == "__main__":
    alpha = 1/(4*mp.pi)
    # azimuthal independence spot check
    a, b = dsigma(mp.mpf('0.7'), mp.mpf('1.1'), 0, 1, 1, mp.mpf('0.3')), \
        dsigma(mp.mpf('0.7'), mp.mpf('1.1'), mp.mpf('2.2'), 1, 1, mp.mpf('0.3'))
    print("phi-independence |a-b| =", mp.nstr(abs(a-b), 5), flush=True)
    # Thomson check: kappa0 = 0, x -> small, unpolarised sigma -> 8 pi alpha^2 / 3
    xs = mp.mpf('1e-6')
    unp = sum(sigma_tot(xs, l, se, 0) for l in (1, -1) for se in (1, -1)) / 4
    print("Thomson ratio sigma/(8 pi alpha^2/3) at x=1e-6:", mp.nstr(unp/(8*mp.pi*alpha**2/3), 12))
    h = mp.mpf('1e-12')  # |M|^2 is quartic in k0: central-difference error is O(h^2)
    for xv in ['0.05', '0.2', '0.5', '1', '2', '5', '20']:
        xv = mp.mpf(xv)
        def dsig(k0):  # sigma_{3/2} - sigma_{1/2}: lam = +1, electron spin +1/2 vs -1/2 along +z
            return sigma_tot(xv, 1, 1, k0) - sigma_tot(xv, 1, -1, k0)
        d1 = (dsig(h) - dsig(-h)) / (2*h)
        ratio = d1 / (2*mp.pi*alpha**2/xv)
        print("x=%-5s  re-derived/(2 pi a^2/x) = %s   Eq.12 bracket = %s   rel.diff %s" %
              (mp.nstr(xv, 3), mp.nstr(ratio, 15), mp.nstr(bracket(xv), 15),
               mp.nstr(abs(ratio/bracket(xv) - 1), 3)), flush=True)
