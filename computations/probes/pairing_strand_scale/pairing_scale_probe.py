"""Pairing scale trials, fixed in PREREGISTRATION.md. Diagnostic; AME2020 only as comparison. mpmath."""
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
T = {"T1": lambda A: eps*omega(A)/(2*A), "T2": lambda A: y11v*eps*omega(A)/(2*A),
     "T3": lambda A: th*eps*omega(A)/(2*A), "T4": lambda A: eps, "T5": lambda A: y11v*eps}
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
res = {"eps_L": mp.nstr(eps_L, 6), "eps": mp.nstr(eps, 6), "y11": mp.nstr(y11v, 5), "tanh2lnq": mp.nstr(th, 5),
       "n_points": len(pts), "target_Delta3_median": {f"{k}": mp.nstr(v, 5) for k, v in tgt.items()}, "trials": {}}
for name, f in T.items():
    ratios = {}; vals = []
    for b in bands:
        A = int(Am[b]); v = f(A); vals.append((A, v)); ratios[str(b)] = mp.nstr(v/tgt[b], 4)
    slope = mp.log(vals[2][1]/vals[0][1])/mp.log(mp.mpf(vals[2][0])/vals[0][0])
    ok = all(mp.mpf("0.5") <= mp.mpf(r) <= 2 for r in ratios.values()) and mp.mpf("-0.40") <= slope <= mp.mpf("-0.15")
    res["trials"][name] = {"ratio_to_AME_Delta3": ratios, "slope": mp.nstr(slope, 6), "passes": ok}
# needed G (diagnostic): G_needed = 2*Delta/Omega vs eps/A
res["G_needed_over_eps_per_A"] = {str(b): mp.nstr(2*tgt[b]/omega(int(Am[b]))/(eps/int(Am[b])), 4) for b in bands}
res["Atarget_slope"] = mp.nstr(mp.log(tgt[bands[2]]/tgt[bands[0]])/mp.log(mp.mpf(Am[bands[2]])/Am[bands[0]]), 6)
_stamped = q0_stamped(res, "proton")
_WB.stamp_staleness_metadata(_stamped, script_path=__file__, engine=None)
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); json.dump(_stamped, open(os.path.join(HERE, "pairing-scale.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
