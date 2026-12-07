import sys, os, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
import numpy as np
from scipy.special import eval_genlaguerre, gammaln
from scipy.integrate import quad
HERE = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP); sys.path.insert(0, os.path.join(COMP, "substrate")); sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp
set_compute_dps(85)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json"))); s = mt["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=430)
b_like = float(ev.b_pair_mev*ev.w_like_ratio)
HC, MN, MPI = 197.3269804, 938.919, 139.57
rng = HC/(2*MPI); V0 = b_like*(4*np.pi/3)*rng**3
print('b_like MeV', b_like, 'range fm', rng, 'V0 MeV fm^3', V0)
def F(n, l, b):
    # R_nl(r) = N r^l e^{-r^2/2b^2} L_n^{l+1/2}(r^2/b^2); normalised int R^2 r^2 dr = 1
    def R2(r):
        x = (r/b)**2; return r**(2*l)*np.exp(-x)*eval_genlaguerre(n, l+0.5, x)**2
    Nn = quad(lambda r: R2(r)*r**2, 0, 12*b)[0]
    return quad(lambda r: (R2(r)/Nn)**2*r**2, 0, 12*b)[0]
def shell_G(N, b):
    tot = 0; w = 0
    for l in range(N, -1, -2):
        n = (N-l)//2
        for j2 in ((2*l+1, 2*l-1) if l > 0 else (1,)):
            tot += V0*(j2+1)/2*F(n, l, b)/(4*np.pi)*(j2+1); w += (j2+1)
    return tot/w
ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): float(e["binding_energy_total_keV"])/1000 for e in ame
     if not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
def d3(Z, N, kind):
    try:
        if kind == 'n': return (-1)**N*(2*B[(Z, N)]-B[(Z, N+1)]-B[(Z, N-1)])/2
        return (-1)**Z*(2*B[(Z, N)]-B[(Z+1, N)]-B[(Z-1, N)])/2
    except KeyError: return None
res = {}
for A, Ahw, N in ((56, 56/56*56, 3), (100, 56, 4), (208, 53, 5)):
    R = (HC/MPI)*A**(1/3); rem = A; acc = 0.0; k = 0
    while rem > 0:
        occ = min(rem, 2*(k+1)*(k+2)); acc += occ*(k+1.5); rem -= occ; k += 1
    b = np.sqrt(0.6*R**2/(acc/A)); hw = HC**2/(MN*b**2); G = shell_G(N, b); Om = (N+1)*(N+2)/2
    vals = [d3(Z, Nn, k) for (Z, Nn) in B for k in ('n', 'p') if 0.9*A <= Z+Nn <= 1.1*A and (Nn % 2 == 1 if k == 'n' else Z % 2 == 1)]
    vals = [v for v in (d3(Z, Nn, k) for (Z, Nn) in B for k in ('n', 'p') if 0.9*A <= Z+Nn <= 1.1*A and ((Nn % 2 == 1) if k == 'n' else (Z % 2 == 1))) if v is not None]
    dA = float(np.median(vals)); dP = G*Om/2
    res[A] = dict(hbar_omega=hw, b_fm=b, G_MeV=G, Omega=Om, Delta_pred=dP, Delta_AME_median=dA, ratio=dP/dA, n=len(vals))
    print(A, res[A])
slope = np.log(res[208]['Delta_pred']/res[56]['Delta_pred'])/np.log(208/56)
ok = all(abs(res[A]['ratio']-1) < 0.5 for A in res) and -0.40 <= slope <= -0.25
print('slope', slope, 'PASS' if ok else 'FAIL')
