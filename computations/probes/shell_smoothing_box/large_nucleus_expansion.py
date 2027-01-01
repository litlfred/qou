"""Smooth part of the shell term as the large-nucleus expansion of the production well, with no smoothing order or width.

Family: fixed depth V and bond range, radius R = lam*A^(1/3), spin-orbit coupling KR/R (the production family).
I(lam;R) = sum over levels e < lam of degeneracy*(lam-e) = v R^3 + s R^2 + c R + d + (vanishing) + (oscillating).
v is the bulk integral, s the half-space phase shift plus the spin-orbit degeneracy correction; both are computed without
levels. c and d are fitted over R = 30..100 fm with a taper, which averages the oscillations. Kept powers: those that do
not vanish as R grows. Smooth energy of n nucleons: max over lam of (lam n - I). Diagnostic only; feeds no predicted value.
"""
import json, sys
from multiprocessing import Pool
from pathlib import Path
import numpy as np
from scipy.integrate import solve_ivp
from scipy.interpolate import CubicSpline
from scipy.linalg import eigh_tridiagonal
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import nuclear_shell_term as nst
W = json.load(open(Path(__file__).resolve().parents[2] / 'mass-table-comprehensive.witness.json'))
ROW = {(r['Z'], r['N']): r for r in W['data']['rows'] if r['B_shell_MeV']}
T = nst.ShellTerm(float(W['data']['summary']['m_p_pred_MeV']), float(W['q0Value']))
t = T.hb2m / 2; a = nst.RANGE; KR = T.c_ls * T.hbar_omega(1) * nst.LAM
G = np.arange(-22., -.3, .5); WIN = ((30, 100), (30, 85), (40, 100), (45, 90)); DEPTHS = (30.0, 31.5)
LG = np.polynomial.legendre.leggauss

def bulk(lam, V):
    x, wx = LG(60); x = (x + 1) / 2; wx = wx / 2; th, w = LG(200); th = (th + 1) * np.pi / 2; w = w * np.pi / 2 * np.sin(th)
    E = lam + V; tot = 0
    for sg in (1, -1):
        b = sg * KR * np.outer(x, np.sin(th)) / 2; k = (-b + np.sqrt(b * b + 4 * t * E)) / (2 * t)
        tot += np.sum(wx[:, None] * x[:, None]**2 * w * (E * k**3 / 3 - t * k**5 / 5 - b * k**4 / 4))
    return 8 * np.pi**2 * tot / (2 * np.pi)**3

def spin_degeneracy(lam, V):
    """R^2 part from the degeneracies 2L+1, 2L-1 and the shift -KR/(4R), L = l + 1/2."""
    x, wx = LG(80); x = (x + 1) / 2; wx = wx / 2; th, w = LG(300); th = (th + 1) * np.pi / 2; w = w * np.pi / 2
    E = lam + V; tot = 0
    for sg in (1, -1):
        b = sg * KR * np.outer(x, np.sin(th)) / 2; k = (-b + np.sqrt(b * b + 4 * t * E)) / (2 * t)
        tot += sg * np.sum(wx[:, None] * x[:, None] * w * (E * k**2 / 2 - t * k**4 / 4 - b * k**3 / 3) / 2)
    return 8 * np.pi**2 * tot / (2 * np.pi)**3 + KR / 4 * (bulk(lam + 1e-3, V) - bulk(lam - 1e-3, V)) / 2e-3

def phase(V, emax, nq=70, P=16. * a, B=24. * a):
    qs = np.linspace(.06, np.sqrt(emax / t), nq); e = t * qs**2 - V
    U = lambda x: np.where(x < 0, -V * (1 - np.exp(np.minimum(x, 0) / a) / 2), -V * np.exp(-np.maximum(x, 0) / a) / 2)
    g = lambda x, y: -(qs * np.cos(y)**2 + (e - U(x)) / (t * qs) * np.sin(y)**2)
    y = solve_ivp(g, (B, 0), np.arctan2(qs, np.sqrt(np.maximum((U(B) - e) / t, 0))), method='LSODA', rtol=1e-8, atol=1e-9).y[:, -1]
    y = solve_ivp(g, (0, -P), y, method='LSODA', rtol=1e-8, atol=1e-9).y[:, -1]
    return CubicSpline(np.r_[0, qs], np.r_[0, y - qs * P])

def surface(lam, V, d):
    E = lam + V; y, w = LG(120); tot = 0
    for sg in (1, -1):
        b = sg * KR / 2
        for z, wi in zip(y, w):
            e = E * (z + 1) / 2; km = (-b + np.sqrt(b * b + 4 * t * e)) / (2 * t); p = km * (y + 1) / 2
            q = np.sqrt(np.maximum((e - t * p * p - b * p) / t, 0)); tot += wi * E / 2 * np.sum(w * km / 2 * p * (d(q) / np.pi - .25)) / (2 * np.pi)
    return 4 * np.pi * tot

def levels(arg, margin=16):
    R, V, ng = arg; Rb = R + margin * nst.LAM; n = int(Rb * ng); h = Rb / (n + 1); r = h * np.arange(1, n + 1); k = KR / R
    f = T.fold_shape(r, R, a) / T.fold_shape(np.array([0.]), R, a)[0]; off = np.full(n - 1, -T.hb2m / (2 * h * h)); E = []; D = []
    for l in range(300):
        ev = eigh_tridiagonal(T.hb2m / h**2 - V * f + T.hb2m * l * (l + 1) / (2 * r * r), off, eigvals_only=True, select='v',
                              select_range=(-V - 9, abs(k) * (l + 1) / 2))
        if len(ev) == 0: break
        for j, ls in ((2 * l + 2, l / 2), (2 * l, -(l + 1) / 2)):
            e = ev + k * ls; e = e[e < 0]; E.append(e); D.append(np.full(len(e), float(j)))
    return h, np.concatenate(E), np.concatenate(D)

def coefficients(V, pool, Rs=np.arange(30., 100., .2)):
    L = pool.map(levels, [(R, V, ng) for R in Rs for ng in (8, 12)], chunksize=4); h = np.array([x[0] for x in L]).reshape(-1, 2)
    d = phase(V, V + 1.); C = np.zeros((len(WIN), len(G), 2))
    for k, l in enumerate(G):
        y = np.array([D @ np.clip(l - e, 0, None) for _, e, D in L]).reshape(-1, 2)
        y = (y[:, 1] * h[:, 0]**2 - y[:, 0] * h[:, 1]**2) / (h[:, 0]**2 - h[:, 1]**2)
        y = y - bulk(l, V) * Rs**3 - (surface(l, V, d) + spin_degeneracy(l, V)) * Rs**2
        for i, (lo, hi) in enumerate(WIN):
            x = (Rs - lo) / (hi - lo); m = (x > 0) & (x < 1); w = np.exp(-.25 / (x[m] * (1 - x[m])))
            C[i, k] = np.linalg.lstsq(np.c_[Rs, Rs**0][m] * w[:, None], y[m] * w, rcond=None)[0]
    return C

def shell(Z, N, C):
    A = Z + N; r = ROW[(Z, N)]; V = T.e_fermi + (float(r['B_pred_MeV']) - float(r['B_shell_MeV'])) / A; R = nst.LAM * A**(1 / 3)
    e, g = T._levels(A, V, 1); o = np.argsort(e); e, g = e[o], g[o]; cum = np.cumsum(g); d = phase(V, V + 1.); u = (V - DEPTHS[0]) / (DEPTHS[1] - DEPTHS[0])
    base = np.array([bulk(l, V) * R**3 + (surface(l, V, d) + spin_degeneracy(l, V)) * R**2 for l in G]); x = np.linspace(G[0], G[-1], 4000); out = []
    for i in range(len(WIN)):
        cd = (1 - u) * C[0][i] + u * C[1][i]; fit = [np.polyval(np.polyfit(G, cd[:, j], 5), G) for j in (0, 1)]
        F = CubicSpline(G, base + fit[0] * R + fit[1])(x); tot = 0
        for n in (Z, N):
            j = np.argmax(x * n - F)
            if j >= len(x) - 2: tot = float('nan')
            tot -= np.clip(n - (cum - g), 0, g) @ e - (x[j] * n - F[j])
        out.append(round(float(tot), 2))
    return out

if __name__ == '__main__':
    with Pool(4) as p: C = [coefficients(V, p) for V in DEPTHS]
    res = []
    for Z, N in ((82, 126), (82, 110), (50, 82), (50, 70), (40, 50), (28, 34), (20, 28), (20, 20), (14, 14)):
        o = shell(Z, N, C); res.append({'Z': Z, 'N': N, 'expansion_MeV_by_window': o, 'strutinsky_4_1.2_MeV': float(ROW[(Z, N)]['B_shell_MeV'])}); print(res[-1], flush=True)
    json.dump({'windows_fm': WIN, 'rows': res}, open(Path(__file__).with_name('large-nucleus-expansion.json'), 'w'), indent=1)
