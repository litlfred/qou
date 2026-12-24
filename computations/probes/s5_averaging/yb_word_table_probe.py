"""Part L probe. mpmath only. 2-dim Hecke block of H3(q): s0=diag(q,-1/q), s1=F s0 F, F=[[a,b],[b,-a]], a=1/[2]_q, b^2=1-a^2.
Reports, per corpus word: braid-relation residual (YB: s0 s1 s0 - s1 s0 s1), eigenvalue ratio -q^2, trace of the word,
at proton q0 and at q^2 = zeta5^k (q = x^3)."""
from qou_substrate.constants import Q_MP  # noqa: E402
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from mpmath import mp, mpf, mpc, matrix, exp, pi, sqrt, nstr, norm, eye, inverse
set_compute_dps()
def rep(q):
    a = 1/(q+1/q); b = sqrt(1-a*a)
    F = matrix([[a,b],[b,-a]]); s0 = matrix([[q,0],[0,-1/q]])
    s1 = F*s0*F; return s0, s1
def words(s0, s1):
    i1 = inverse(s1); I = eye(2)
    return {"YB residual s0s1s0-s1s0s1": s0*s1*s0 - s1*s0*s1,
            "electron s0s1s0": s0*s1*s0, "trefoil s0^3": s0**3, "Hopf s0^2": s0**2,
            "photon term s0 s1^-1": s0*i1, "Borromean V3=(s0 s1^-1)^3": (s0*i1)**3}
cases = [("q0 proton", Q_MP)] + [(f"zeta5^{k}", exp(2j*pi*k/5)**3) for k in (1,2,3,4)]
for name, q in cases:
    s0, s1 = rep(q); W = words(s0, s1)
    print(f"== {name}: q^2={nstr(q*q,8)}  eigenvalue ratio -q^2={nstr(-q*q,8)}  [2]={nstr(q+1/q,8)}")
    for k, M in W.items():
        tr = M[0,0]+M[1,1]
        print(f"   {k:30s} tr={nstr(tr,10):>28s}  |M|max={nstr(max(abs(M[i,j]) for i in range(2) for j in range(2)),6)}")
