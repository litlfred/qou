"""Prereg 20: A-shape of the odd-even filter; band ratios only. AME2020 comparison only."""
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import _path_bridge  # noqa: E402, F401
import mpmath as mp
from fractions import Fraction
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
q = q_at(85)
ev = TB.TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=60)
eps_L = ev.b_pair_mev * ev.w_like_ratio; eps = eps_L / 4
# Q1 exact: symbolic check with sympy
import sympy as sp
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)
Q, z = sp.symbols("q z", positive=True); zD = Q**3/(Q**2+1)
y11 = sp.simplify((Q - zD)/(Q + 1/Q)); y2 = sp.simplify((zD + 1/Q)/(Q + 1/Q))
assert sp.simplify(y11 - Q**2/(Q**2+1)**2) == 0 and sp.simplify(y2 + y11 - 1) == 0
y11v = q**2/(q**2+1)**2; th = (q**2-q**-2)/(q**2+q**-2)
def omega(A):
    n = A/2.0; c = 0; k = 0
    while True:
        c += (k+1)*(k+2)
        if c >= n: return (k+1)*(k+2)//2
        k += 1
B = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"]))/1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
pts = []
for (Z, N), b in B.items():
    if N % 2 == 1 and (Z, N-1) in B and (Z, N+1) in B: pts.append((Z+N, (B[(Z, N-1)]-2*b+B[(Z, N+1)])/2))
    if Z % 2 == 1 and (Z-1, N) in B and (Z+1, N) in B: pts.append((Z+N, (B[(Z-1, N)]-2*b+B[(Z+1, N)])/2))
bands = [(17, 56), (57, 150), (151, 400)]
def med(v): v = sorted(v); return v[len(v)//2]
tgt = {}; Am = {}
for lo, hi in bands:
    s = [d for a, d in pts if lo <= a <= hi]; tgt[(lo, hi)] = med(s); Am[(lo, hi)] = med([a for a, d in pts if lo <= a <= hi]); 

obs = {b: tgt[b] for b in bands}; A = {b: int(Am[b]) for b in bands}
def interp_g(a):
    pts_g = [(28,700),(65,660),(120,450),(200,260)]
    la = mp.log(mp.mpf(a))
    for (a0,g0),(a1,g1) in zip(pts_g, pts_g[1:]+[(400,260)]):
        if a <= a1 or a1 == 400:
            t = (la-mp.log(mp.mpf(a0)))/(mp.log(mp.mpf(a1))-mp.log(mp.mpf(a0))); return mp.e**((1-t)*mp.log(g0)+t*mp.log(g1))
S = {"S1": lambda a: mp.mpf(a)**mp.mpf(-0.5), "S2": lambda a: mp.mpf(a)**(-mp.mpf(1)/3), "S3": lambda a: mp.mpf(1),
     "S4": lambda a: mp.mpf(omega(a))/a, "S5": interp_g}
ro = [obs[bands[1]]/obs[bands[0]], obs[bands[2]]/obs[bands[0]]]
res = {"A_band_medians": {str(b): A[b] for b in bands}, "observed_ratios": [mp.nstr(x,5) for x in ro], "trials": {}}
for k, f in S.items():
    r = [f(A[bands[1]])/f(A[bands[0]]), f(A[bands[2]])/f(A[bands[0]])]
    dev = [abs(r[i]-ro[i])/ro[i] for i in range(2)]
    res["trials"][k] = {"ratios": [mp.nstr(x,5) for x in r], "rel_dev": [mp.nstr(x,4) for x in dev], "passes": bool(max(dev) <= mp.mpf("0.10"))}
_stamped = q0_stamped(res, "proton")
_WB.stamp_staleness_metadata(_stamped, script_path=__file__, engine=None)
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); atomic_write_json(os.path.join(HERE, "ashape.witness.json"), _stamped, indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
