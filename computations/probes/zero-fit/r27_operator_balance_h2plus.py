# R27: H2+ BO curve from the operator balance (prolate spheroidal separation); see preregistration-R27-operator-balance-h2plus.md
import numpy as np
from numpy.polynomial.legendre import leggauss, legval
from scipy.sparse import diags
from scipy.sparse.linalg import eigsh
from scipy.optimize import brentq
from scipy.interpolate import CubicSpline
from scipy.linalg import eigh_tridiagonal
LMAX = 40
xg, wg = leggauss(200)
Ls = list(range(0, LMAX, 2))
P = np.array([legval(xg, [0]*l + [1]) for l in Ls])
def A_ang(p):
    # -[(1-eta^2)Y']' - p^2 eta^2 Y = A Y (sign fixed after implementation check) in even Legendre basis (orthonormalised)
    nrm = np.sqrt(np.array([2/(2*l+1) for l in Ls]))
    Pn = P/nrm[:, None]
    M = np.diag([l*(l+1) for l in Ls]).astype(float) - p*p*(Pn*(xg**2)*wg) @ Pn.T
    return np.linalg.eigvalsh(M)[0]
def mu_rad(p, R, N):
    # vertex-centred finite elements on s = xi - 1 in [0, S], nodes s_i = i h (i = 0..N-1), X(S) = 0; node 0 has half cell
    S = 40.0/p; h = S/N
    s = np.arange(N)*h; xi = 1 + s
    sh = (np.arange(N)+0.5)*h; a = (1+sh)**2 - 1          # flux coefficient at s_{i+1/2}
    aL = np.concatenate([[0.0], a[:-1]])                  # at s_{i-1/2}; zero at the left end (xi^2-1 = 0)
    w = np.full(N, h); w[0] = h/2
    main = (aL + a)/h/w + (p*p*xi**2 - 2*R*xi)
    off = -a[:-1]/h/np.sqrt(w[:-1]*w[1:])
    return eigh_tridiagonal(main, off, select='i', select_range=(0, 0), eigvals_only=True)[0]
def E_el(R, N):
    f = lambda p: mu_rad(p, R, N) + A_ang(p)
    p = brentq(f, 0.35*R, 1.2*R, xtol=1e-13)
    return -2*p*p/R**2
def U(R, N=6000):
    e1, e2 = E_el(R, N), E_el(R, 2*N)
    return (4*e2 - e1)/3 + 1/R   # Richardson (O(h^2))
if __name__ == '__main__':
    Rg = np.concatenate([np.linspace(0.8, 4.0, 65), np.linspace(4.2, 12.0, 40)])
    Ug = np.array([U(R) for R in Rg])
    cs = CubicSpline(Rg, Ug)
    Rf = np.linspace(1.0, 4.0, 30001); i = np.argmin(cs(Rf)); Re = Rf[i]
    from scipy.optimize import minimize_scalar
    Re = minimize_scalar(cs, bracket=(Re-0.05, Re, Re+0.05)).x
    Ue = float(cs(Re)); De = -0.5 - Ue
    print('implementation check: R_e = %.5f a0, E(R_e) = %.7f E_h, D_e = %.7f E_h (ref ~2.00, ~-0.6026, ~0.1026)' % (Re, Ue, De))
    k = float(cs(Re, 2)); d3 = float(cs(Re, 3))
    mu = 1836.15267343/2; Eh = 219474.6313632
    Rn = np.linspace(0.9, 11.5, 12001); hh = Rn[1]-Rn[0]
    Vn = cs(Rn)
    d = 1/(mu*hh*hh) + Vn; e = -np.ones(len(Rn)-1)/(2*mu*hh*hh)
    ev = eigh_tridiagonal(d, e, select='i', select_range=(0, 5), eigvals_only=True)
    lv = (ev - ev[0])*Eh
    dG = lv[1]
    m = (dG - 2191.126614)/2191.126614*100
    print('TEST Delta G_1/2(H2+) = %.3f cm^-1 vs measured 2191.126614 (arXiv:2401.09194): miss %+.4f %% %s' % (dG, m, 'PASS' if abs(m) < 0.1 else 'FAIL'))
    print('info: levels G(v)-G(0), v=0..5 [cm^-1]:', ' '.join('%.2f' % t for t in lv))
    D2 = [lv[v+2]-2*lv[v+1]+lv[v] for v in range(4)]
    print('info: second differences:', ' '.join('%.3f' % t for t in D2), '; S = D2(1)/D2(0) = %.4f' % (D2[1]/D2[0]))
    Delta = k*Re**2/(2*De); w = np.sqrt(k/mu)*Eh
    print('info: Morse read-off Delta = k R_e^2/(2 D_e) = %.4f (omega_e x_e/B_e via Morse); omega_harm = %.2f cm^-1; x = omega/(4 D_e) = %.5f' % (Delta, w, (w/Eh)/(4*De)))
