"""Prereg 21 held-out: A-shape of the odd-even filter; band ratios only. AME2020 comparison only."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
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


import math
nb = 8; lo0, hi0 = 17, 400
edges = [lo0*(hi0/lo0)**(i/nb) for i in range(nb+1)]
fb = []
for i in range(nb):
    sel = [(a, d) for a, d in pts if edges[i] <= a < edges[i+1]]
    if len(sel) >= 15:
        fb.append({"lo": edges[i], "hi": edges[i+1], "n": len(sel), "A": med([a for a, d in sel]), "D": med([d for a, d in sel])})
    else: fb.append({"lo": edges[i], "hi": edges[i+1], "n": len(sel), "A": None, "D": None})
sc = [b for b in fb if b["A"] is not None]
def omega_s(a):
    t = mp.mpf(a)/2
    lo, hi = mp.mpf(0), mp.mpf(1)
    while hi*(hi+1)*(hi+2)/3 < t:
        hi *= 2
    for _ in range(120):
        mid = (lo + hi)/2
        if mid*(mid+1)*(mid+2)/3 < t:
            lo = mid
        else:
            hi = mid
    k = (lo + hi)/2
    return (k+1)*(k+2)/2
n_ = lambda k: (q**k - q**-k)/(q-1/q)
dq27 = n_(3)**2*n_(6)/n_(2)
F = {"step": lambda a: mp.mpf(omega(int(a)))/a, "smooth": lambda a: omega_s(a)/a, "A^-1/2": lambda a: mp.mpf(a)**mp.mpf(-0.5),
     "A^-1/3": lambda a: mp.mpf(a)**(-mp.mpf(1)/3), "flat": lambda a: mp.mpf(1)}
res = {"bins": [{k: (mp.nstr(v,5) if v is not None else None) for k, v in b.items()} for b in fb], "trials": {}}
H1 = []
for b in sc:
    pred = dq27*eps*omega(int(b["A"]))/(2*b["A"]); H1.append(pred/b["D"])
res["trials"]["H1_absolute_ratio_pred_over_obs"] = {"ratios": [mp.nstr(x,4) for x in H1], "passes": bool(all(abs(x-1) <= 0.25 for x in H1))}
cv = {}
for k, f in F.items():
    r = [b["D"]/f(b["A"]) for b in sc]; m = med(r); rr = [x/m for x in r]
    mean = sum(rr)/len(rr); sd = mp.sqrt(sum((x-mean)**2 for x in rr)/len(rr))
    cv[k] = sd/mean; res["trials"]["CV_"+k] = {"CV": mp.nstr(sd/mean,4), "obs_over_pred_normalised": [mp.nstr(x,4) for x in rr]}
ctrl = min(cv["A^-1/2"], cv["A^-1/3"], cv["flat"])
res["trials"]["H2_step"] = {"passes": bool(cv["step"] <= 0.15 and cv["step"] < ctrl)}
res["trials"]["H3_smooth"] = {"passes": bool(cv["smooth"] <= 0.15 and cv["smooth"] < ctrl)}
closed = [2*k*(k+1)*(k+2)//3 for k in range(2, 9)]
h5 = {}
for a0, a1 in zip(closed, closed[1:]):
    sel = [(a, d) for a, d in pts if a0 <= a < a1 and d > 0]  # deviation from prereg: d<=0 points cannot be logged
    if len(sel) < 15: h5[f"{a0}-{a1}"] = {"n": len(sel), "slope": None, "passes": None}; continue
    xs = [mp.log(a) for a, d in sel]; ys = [mp.log(d) for a, d in sel]
    mx = sum(xs)/len(xs); my = sum(ys)/len(ys)
    sl = sum((x-mx)*(y-my) for x, y in zip(xs, ys))/sum((x-mx)**2 for x in xs)
    h5[f"{a0}-{a1}"] = {"n": len(sel), "slope": mp.nstr(sl,4), "passes": bool(abs(sl+1) <= 0.5)}
res["trials"]["H5_within_shell_intervals"] = h5
def ratio_at(lo, hi, k):
    bs = [b for b in sc if lo <= b["A"] <= hi]
    m = med([b["D"]/F[k](b["A"]) for b in sc])
    return [mp.nstr(b["D"]/F[k](b["A"])/m,4) for b in bs], [b["A"] for b in bs]
for k in ("step", "smooth"):
    res["trials"]["H6_bump_"+k] = {"A100_150": ratio_at(100,150,k), "A_gt220": ratio_at(220,400,k)}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); json.dump(q0_stamped(res, "proton"), open(os.path.join(HERE, "ashape-heldout.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
