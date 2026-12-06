"""Preregistered in PREREGISTRATION_SCALES.md: eps is a unit (E1), hinge cut-off under premise W (D1), force unit (F1,F2)."""
from qou_substrate.constants import Q_MP  # noqa: E402
import sympy as sp, mpmath as mp, sys
import importlib.util, os
_p = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../tools/qou-substrate/python/qou_substrate/precision.py")
_s = importlib.util.spec_from_file_location("qprec", _p); _m = importlib.util.module_from_spec(_s); _s.loader.exec_module(_m)
_m.set_compute_dps(50)  # precision module loaded directly: package __init__ fails to import in a bare container
a, eps = sp.symbols("a eps", positive=True)
A = sp.sqrt(3)/4*a**2
r_tet = sp.sqrt(6)/12*a; r_oct = a/sp.sqrt(6)
g_to = r_tet + r_oct; g_tt = 2*r_tet
C = eps*A/g_to
# E1: tet node: four facet directions (regular tetrahedron), oct node: eight (cube diagonals); both sum to zero
tet = [sp.Matrix(v) for v in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]]
octd = [sp.Matrix(v) for v in [(sx,sy,sz) for sx in (1,-1) for sy in (1,-1) for sz in (1,-1)]]
print("E1 node force balance tet:", sum(tet, sp.zeros(3,1)).T, " oct:", sum(octd, sp.zeros(3,1)).T)
V = a**3/sp.sqrt(2)  # FCC site volume, NN distance a
nfac = 8  # tet-oct facets per FCC site (1 oct x 8 faces)
sigma = nfac*C*g_to**2/(3*V)
print("E1 eps_eff/eps =", sp.simplify(sigma/eps))
# D1
theta = mp.acos(mp.mpf(1)/3); h = mp.sqrt(3)/2
q0 = Q_MP
cands = {"1":1,"q":q0,"1/q":1/q0,"q-1":q0-1,"hbar_q":1-1/q0,"hbar_q^2":(1-1/q0)**2,"h":q0-1/q0,"1/2":mp.mpf(1)/2,
 "z_D":q0**3/(q0**2+1),"q(q-1)":q0*(q0-1),"1/(q(q-1))":1/(q0*(q0-1)),"[2]":q0+1/q0}
hits = 0; trials = 0
for name, g in (("g_tt", mp.sqrt(6)/6), ("g_to", mp.sqrt(6)/4)):
    delta = g/theta; r = delta/h; L = mp.log(theta*h/delta) - 1 + delta/(theta*h)
    print(f"D1 {name}: delta/a={mp.nstr(delta,8)} delta/h={mp.nstr(r,8)}  L(wedge)={mp.nstr(L,8)}")
    for cn, cv in cands.items():
        trials += 1
        if abs(r/cv-1) < mp.mpf("0.01"): hits += 1; print("   hit", cn)
print("D1 corpus-candidate hits/trials:", hits, "/", trials)
# F1/F2 (empirical comparison boundary: alpha, hbar c, lambda_pi, string tension are inputs)
alpha = mp.mpf(1)/mp.mpf("137.035999177"); hbarc = mp.mpf("197.3269804"); lam = hbarc/mp.mpf("139.57039")
d = mp.mpf(3)/2*lam; Aph = mp.sqrt(3)/4*d**2
Q2 = 4*mp.pi*alpha*hbarc  # eps=1 (HL), MeV fm
F = Q2/(2*Aph)
sigma_s = mp.mpf(900)  # MeV/fm
print("F1: d=",mp.nstr(d,6),"fm  F=",mp.nstr(F,6),"MeV/fm  string/F=",mp.nstr(sigma_s/F,6))
print("F2: required Q^2/(4 pi alpha hbarc) =", mp.nstr(sigma_s/F,6), " => Q/e =", mp.nstr(mp.sqrt(sigma_s/F),6))
