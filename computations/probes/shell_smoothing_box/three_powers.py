"""Shell term with the three powers A, A^(2/3), A^(1/3) removed from the level sum, and no smoothing order or width.

Same well family as large_nucleus_expansion.py. At fixed depth and fixed n/A the level sum of n nucleons is
e3 A + e2 A^(2/3) + e1 A^(1/3) + remainder. With I = v R^3 + s R^2 + c R + ... at energy lam and rho = n/R^3,
the Legendre transform gives e3 = lam0 rho - v, e2 = -s, e1 = -c + s'^2/(2 v'') at v'(lam0) = rho (in powers of R).
Also measures how the remainder at fixed energy grows with R. Diagnostic only; feeds no predicted value.
"""
import json
from multiprocessing import Pool
from pathlib import Path
import numpy as np
from scipy.interpolate import CubicSpline
from scipy.optimize import brentq
import large_nucleus_expansion as L

NUCLEI = ((82, 126), (82, 110), (50, 82), (50, 70), (40, 50), (28, 34), (20, 28), (20, 20), (14, 14))


def growth(V, pool, energies=(-16., -12., -8., -4.), Rs=np.arange(20., 160., .2)):
    """Root mean square of the remainder below R^3, R^2, R in octaves of R, and its fitted power."""
    lev = pool.map(L.levels, [(R, V, 8) for R in Rs], chunksize=4); d = L.phase(V, V + 1.); out = {}
    for l in energies:
        y = np.array([D @ np.clip(l - e, 0, None) for _, e, D in lev])
        y = y - L.bulk(l, V) * Rs**3
        # the grid error of the levels is proportional to R^3 at fixed step: fit it with the smooth powers
        y = y - np.polyval(np.polyfit(Rs, y, 3), Rs)
        rms = [float(np.sqrt(np.mean(y[(Rs >= lo) & (Rs < 2 * lo)]**2))) for lo in (20, 40, 80)]
        out[str(l)] = {'rms_20_40_80_to_double': [round(x, 2) for x in rms], 'power': round(float(np.log2(rms[2] / rms[0]) / 2), 2)}
    return out


def shell3(Z, N, C):
    A = Z + N; r = L.ROW[(Z, N)]; V = L.T.e_fermi + (float(r['B_pred_MeV']) - float(r['B_shell_MeV'])) / A; R = L.nst.LAM * A**(1 / 3)
    e, g = L.T._levels(A, V, 1); o = np.argsort(e); e, g = e[o], g[o]; cum = np.cumsum(g); d = L.phase(V, V + 1.)
    u = (V - L.DEPTHS[0]) / (L.DEPTHS[1] - L.DEPTHS[0])
    v = CubicSpline(L.G, [L.bulk(l, V) for l in L.G]); s = CubicSpline(L.G, [L.surface(l, V, d) + L.spin_degeneracy(l, V) for l in L.G]); out = []
    for i in range(len(L.WIN)):
        c = np.poly1d(np.polyfit(L.G, ((1 - u) * C[0][i] + u * C[1][i])[:, 0], 5)); tot = 0
        for n in (Z, N):
            rho = n / R**3; f = lambda l: float(v(l, 1)) - rho
            if f(L.G[0]) * f(L.G[-1]) > 0: tot = float('nan'); continue
            l0 = brentq(f, L.G[0], L.G[-1])
            smooth = (l0 * rho - v(l0)) * R**3 - s(l0) * R**2 + (-c(l0) + s(l0, 1)**2 / (2 * v(l0, 2))) * R
            tot -= np.clip(n - (cum - g), 0, g) @ e - smooth
        out.append(round(float(tot), 2))
    return out


if __name__ == '__main__':
    with Pool(2) as p:
        grow = growth(30.0, p); print(grow, flush=True)
        C = [L.coefficients(V, p) for V in L.DEPTHS]
    rows = []
    for Z, N in NUCLEI:
        rows.append({'Z': Z, 'N': N, 'three_powers_MeV_by_window': shell3(Z, N, C), 'four_powers_MeV_by_window': L.shell(Z, N, C),
                     'strutinsky_4_1.2_MeV': float(L.ROW[(Z, N)]['B_shell_MeV'])}); print(rows[-1], flush=True)
    json.dump({'remainder_growth_depth_30_MeV': grow, 'rows': rows}, open(Path(__file__).with_name('three-powers.json'), 'w'), indent=1)
