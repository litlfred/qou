# R28 driver: H2 BO curve with a fixed ECG basis (centres scale with R) and ladders; see preregistration-R28-operator-balance-h2.md
import sys, pickle, numpy as np
sys.path.insert(0, __import__('os').path.dirname(__file__))
from r28_ecg import matrices, energy
from scipy.interpolate import CubicSpline
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import minimize_scalar
basis = pickle.load(open(sys.argv[1], 'rb'))
Rg = np.arange(0.70, 3.61, 0.05)
Ug = np.array([energy(*matrices(basis, R)) + 1/R for R in Rg])
cs = CubicSpline(Rg, Ug)
E14 = float(cs(1.4))
print('implementation check: E(1.4) = %.7f vs BO -1.1744757: diff %.2e %s' % (E14, E14 + 1.1744757, 'OK' if abs(E14 + 1.1744757) < 2e-5 else 'NOT OK'))
Re = minimize_scalar(cs, bracket=(1.3, 1.4, 1.5)).x; Ue = float(cs(Re)); De = -1 - Ue
print('R_e = %.4f a0, E(R_e) = %.7f, D_e = %.7f E_h' % (Re, Ue, De))
Eh = 219474.6313632; me_mp = 1836.15267343; md_mp = 2.013553212745/1.007276466621
mus = {'H2': me_mp/2, 'D2': me_mp*md_mp/2}
obs = {'H2': [36118.0696, 31956.9034, 28031.0670], 'D2': [36748.3634, 33754.7463, 30880.2430]}
def rep(tag, p, o, band):
    m = (p-o)/o*100; print('  %s: pred %.3f obs %.3f miss %+.3f %% %s' % (tag, p, o, m, 'PASS' if abs(m) < band else 'FAIL'))
nu = {}
Rn = np.linspace(0.75, 3.55, 8001); hh = Rn[1]-Rn[0]; Vn = cs(Rn)
for m, mu in mus.items():
    d = 1/(mu*hh*hh) + Vn; e = -np.ones(len(Rn)-1)/(2*mu*hh*hh)
    ev = eigh_tridiagonal(d, e, select='i', select_range=(0, 3), eigvals_only=True)
    G = (ev - ev[0])*Eh; E = [obs[m][0]-t for t in obs[m]]
    nu[m] = (G[1], E[1]-E[0])
    print(m)
    rep('(T1) nu1', G[1], E[1]-E[0], 0.5)
    rep('(T2) omega x = -D2(0)/2', -(G[2]-2*G[1]+G[0])/2, -(E[2]-2*E[1]+E[0])/2, 5)
    rep('(T4) D0', (-1 - ev[0])*Eh, obs[m][0], 0.5)
    print('  info: S = D2(1)/D2(0) = %.4f' % ((G[3]-2*G[2]+G[1])/(G[2]-2*G[1]+G[0])))
rep('(T3) nu1(D2)/nu1(H2)', nu['D2'][0]/nu['H2'][0], nu['D2'][1]/nu['H2'][1], 0.5)
k = float(cs(Re, 2)); Delta = k*Re**2/(2*De)
print('info: Morse read-off Delta = k R_e^2/(2 D_e) = %.4f (vs omega_e x_e/B_e 1.994)' % Delta)
