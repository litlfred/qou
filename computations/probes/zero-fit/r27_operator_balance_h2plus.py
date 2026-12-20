# R27: H2+ BO curve from the operator balance (prolate spheroidal separation); see preregistration-R27-operator-balance-h2plus.md
# Exact (rational arithmetic, sympy QQ), see exact_inputs.py. Finite exact bases, stated here:
# - Electronic (prolate spheroidal separation, sigma_g, E = -2 p^2/R^2): the angular equation
#   -[(1-eta^2)Y']' - p^2 eta^2 Y = A Y on the even orthonormal Legendre basis l = 0, 2, ..., 38
#   (a tridiagonal matrix whose entries and squared off-diagonals are rationals in p^2), and the
#   radial equation -[(xi^2-1)X']' + (p^2 xi^2 - 2 R xi) X = mu X on the basis xi^m e^{-p xi},
#   m = 0..15 (overlap, kinetic and potential integrals are e^{-2p} times rationals; the common
#   factor cancels, so the pencil is rational). For rational p both lowest eigenvalues are
#   algebraic numbers, located by exact inertia counts (Sturm sequence; LDL^T pivots); the
#   matching mu + A = 0 (increasing in p) is a rational cut in p (width 2^-50 R).
# - The curve U(R) = E(R) + 1/R is the exact rational polynomial interpolating it at 48 rational
#   nodes (Chebyshev points of [7/10, 6], node t rounded to 1e-4; the node values are the cuts above).
# - Nuclear motion J = 0 on [7/10, 6] with Dirichlet ends: Rayleigh-Ritz on (1-t^2) t^n,
#   n = 0..39, t the affine coordinate of [7/10, 6]. All matrix entries are exact rationals; the
#   six lowest levels are roots of the exact characteristic polynomial, cut to width 2^-50 E_h
#   (exact_ladder.py).
# - R_e is a rational cut of U'(R); k, U''' are exact polynomial derivatives there.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy.polys.domains import QQ
from exact_inputs import MEAS, fl, rational_cut
from exact_ladder import toS, toQ, chebyshev_nodes, interp, pval, pder, ritz_matrices, levels as ritz_levels

LMAX = 40
Ls = list(range(0, LMAX, 2))
MRAD = 16


def eta2_diag(l):
    return QQ(2*l*l + 2*l - 1, (2*l - 1)*(2*l + 3))


def eta2_off_sq(l):   # <P_l|eta^2|P_{l+2}>^2, orthonormal Legendre
    return QQ((l + 1)**2*(l + 2)**2, (2*l + 1)*(2*l + 3)**2*(2*l + 5))


def ang_count(p2, lam):
    """Number of angular eigenvalues below lam (Sturm sequence of the tridiagonal matrix)."""
    n, q = 0, None
    for i, l in enumerate(Ls):
        d = l*(l + 1) - p2*eta2_diag(l) - lam
        q = d if i == 0 else d - p2*p2*eta2_off_sq(Ls[i - 1])/q
        if q == 0:
            q = QQ(1, 10**60)
        if q < 0:
            n += 1
    return n


def inertia(M):
    """Number of negative pivots of the LDL^T factorisation of the symmetric rational M (or None)."""
    M = [row[:] for row in M]; n = len(M); neg = 0
    for k in range(n):
        piv = M[k][k]
        if piv == 0:
            return None
        if piv < 0:
            neg += 1
        for i in range(k + 1, n):
            f = M[i][k]/piv
            if f != 0:
                for j in range(k + 1, i + 1):
                    M[i][j] -= f*M[j][k]
    return neg


def count_below(H, S, lam):
    """Number of eigenvalues of the pencil (H, S), S > 0, below lam."""
    n = len(H)
    while True:
        c = inertia([[H[i][j] - lam*S[i][j] for j in range(n)] for i in range(n)])
        if c is not None:
            return c
        lam += QQ(1, 2**200)


def A_list(a, nmax):
    """e^{a} int_1^oo xi^n e^{-a xi} dxi, n = 0..nmax (exact rationals for rational a)."""
    out = [1/a]
    for n in range(1, nmax + 1):
        out.append((1 + n*out[-1])/a)
    return out


def radial(p, R):
    A = A_list(2*p, 2*MRAD + 2)
    S = [[A[i + j] for j in range(MRAD)] for i in range(MRAD)]
    H = [[None]*MRAD for _ in range(MRAD)]
    for i in range(MRAD):
        for j in range(MRAD):
            t = QQ(0)
            for c, n in ((i*j, i + j - 2), (-p*(i + j), i + j - 1), (p*p, i + j)):
                if c != 0:
                    t += c*(A[n + 2] - A[n])
            H[i][j] = t + p*p*A[i + j + 2] - 2*R*A[i + j + 1]
    return H, S


def match_sign(p, R):
    """Sign of mu(p) + A(p) (lowest radial + lowest angular eigenvalue), decided exactly."""
    p2 = p*p
    lo, hi = -p2, -p2/3 + 1          # A lies in [-p^2, <P_0|.|P_0>]
    H, S = radial(p, R)
    for width in (80, 120, 200):
        while hi - lo > QQ(1, 2**width):
            mid = (lo + hi)/2
            if ang_count(p2, mid) >= 1:
                hi = mid
            else:
                lo = mid
        if count_below(H, S, -hi) >= 1:     # mu < -hi <= -A
            return -1
        if count_below(H, S, -lo) == 0:     # mu >= -lo >= -A
            return 1
    raise ArithmeticError("matching undecided at width 2^-200")


def E_el(R):
    """The electronic energy -2 p^2/R^2 at the rational cut of the matching condition."""
    lo, hi = rational_cut(lambda p: sp.Integer(match_sign(toQ(p), R)), toS(R/3), toS(6*R/5), 50)
    p = toQ((lo + hi)/2)
    return -2*p*p/(R*R)


# --- the curve: exact interpolating polynomial in t on [a, b] ---------------------------------
a, b = QQ(7, 10), QQ(6)
c, h = (a + b)/2, (b - a)/2
tn = chebyshev_nodes(48)
Un = [E_el(c + h*t) + 1/(c + h*t) for t in tn]
u = interp(tn, Un)
u1, u2 = pder(u), pder(pder(u))
tof = lambda R: (toQ(R) - c)/h                          # rational R -> t
Rlo, Rhi = rational_cut(lambda R: toS(pval(u1, tof(R))), sp.Rational(3, 2), sp.Rational(5, 2), 60)
te = tof((Rlo + Rhi)/2)
Re = c + h*te; Ue = pval(u, te); De = -QQ(1, 2) - Ue
print('implementation check: R_e = %.5f a0, E(R_e) = %.7f E_h, D_e = %.7f E_h (ref ~2.00, ~-0.6026, ~0.1026)'
      % (fl(toS(Re)), fl(toS(Ue)), fl(toS(De))))
k = pval(u2, te)/(h*h)

# --- nuclear Rayleigh-Ritz on (1 - t^2) t^n, n < 40 (exact_ladder) ----------------------------
mu = toQ(MEAS["mp_me"])/2
Eh = MEAS["Eh_cm"]
S, V, K1 = ritz_matrices(u, h, 40)
levels = ritz_levels(S, V, K1, mu, 6)
Q2 = toS
lv = [Q2(e - levels[0])*Eh for e in levels]
dG = lv[1]; obs = MEAS["dG12_H2plus"]
m = fl((dG - obs)/obs*100)
print('TEST Delta G_1/2(H2+) = %.3f cm^-1 vs measured %s (arXiv:2401.09194): miss %+.4f %% %s'
      % (fl(dG), format(fl(obs), '.6f'), m, 'PASS' if abs(m) < 0.1 else 'FAIL'))
print('info: levels G(v)-G(0), v=0..5 [cm^-1]:', ' '.join('%.2f' % fl(t) for t in lv))
D2 = [lv[v + 2] - 2*lv[v + 1] + lv[v] for v in range(4)]
print('info: second differences:', ' '.join('%.3f' % fl(t) for t in D2), '; S = D2(1)/D2(0) = %.4f' % fl(D2[1]/D2[0]))
kS, ReS, DeS, muS = Q2(k), Q2(Re), Q2(De), Q2(mu)
Delta = kS*ReS**2/(2*DeS); w = sp.sqrt(kS/muS)*Eh
print('info: Morse read-off Delta = k R_e^2/(2 D_e) = %.4f (omega_e x_e/B_e via Morse); omega_harm = %.2f cm^-1; x = omega/(4 D_e) = %.5f'
      % (fl(Delta), fl(w), fl((w/Eh)/(4*DeS))))
