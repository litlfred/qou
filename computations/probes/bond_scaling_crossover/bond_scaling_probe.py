"""Bond-scaling crossover probe (PREREGISTRATION.md, committed first). Scope (a).

Exact arithmetic throughout: bond counts are integers, every series value is an exact rational
(decimal strings -> sympy Rational), and the irrational pieces (logs, rational powers A^p,
A^(-1/3)) stay exact sympy objects. sp.N(x, 60) is used only to order and to print.
The P2 p-scan and the P4 k-scan are the preregistered grid fits (scored on that grid, as declared);
each grid point is evaluated exactly.
"""
import json, os, sys
from math import isqrt
import sympy as sp
from mpmath import mp
HERE = os.path.dirname(os.path.abspath(__file__))
PROBES = os.path.join(HERE, "..")
sys.path.insert(0, os.path.join(HERE, "..", ".."))
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering

R = sp.Rational
def N60(x): return sp.N(x, 60)
def nstr(x, k): return mp.nstr(mp.mpf(str(N60(x))), k)
def le(a, b): return bool(N60(b - a) >= 0)

# Comparison data (not measured; corpus tables), exact decimal strings:
#   C_y, c_fcc: Coulomb effective-radius constants c_eff(A), point-charge arm P, and its FCC limit,
#               docs/audits/2026-12-05-bond-length-cell-from-fixed-d.md table.
DATA = {
    "C_A": [3, 4, 7, 12, 16, 24, 40, 60, 200, 500, 1000],
    "C_y": "1.2481 1.1921 1.0721 0.9956 0.9604 0.9506 0.9185 0.8918 0.8586 0.8472 0.8398",
    "c_fcc": "0.829004185710",
}

AMAX = 300
sites = build_fcc_shell_ordering(AMAX)
E = [0]; b = 0
for k, (x, y, z) in enumerate(sites):
    b += sum(1 for (p, q, r) in sites[:k] if (x-p)**2 + (y-q)**2 + (z-r)**2 == 2)
    E.append(b)
out = {}; res = {}

# P1
Ac = next(A for A in range(2, AMAX) if E[A] < A*(A-1)//2)
lam = lambda A: sp.log(R(E[2*A], E[A]))/sp.log(2)
w = {A: lam(A) for A in (2, 4, 8, 16, 32, 64, 128, 150)}
seq = [N60(lam(A)) for A in range(8, 150)]
TOL = R(1, 50)  # 0.02 tolerance for lattice jitter, declared
nonincr = all(seq[i] >= seq[i+1] - TOL for i in range(len(seq)-1))
out["P1"] = {"A_c": Ac, "lambda_windows": {A: nstr(v, 5) for A, v in w.items()},
             "lambda_128_256": nstr(lam(128), 5) if 256 <= AMAX else nstr(lam(128), 5) + " (window truncated at A=300: [128,150] used via 150)",
             "nonincreasing_from_8_tol0.02": nonincr}
lam150 = lam(150)  # [150,300]
out["P1"]["lambda_150_300"] = nstr(lam150, 5); out["P1"]["lambda_128_256"] = nstr(lam(128), 5)
res["P1_Ac5"] = Ac == 5
res["P1_lambda_in_[1.02,1.25]"] = le(R("1.02"), lam(128)) and le(lam(128), R("1.25"))
res["P1_nonincr"] = bool(nonincr)

# P2: E = 6A - s A^p, s by exact least squares: s = num/den, sse = sum r^2 - num^2/den (r = 6A - E)
xs = list(range(20, AMAX+1)); best = None
rr = sum((6*A - E[A])**2 for A in xs)
for ip in range(40, 101):
    p = R(ip, 100)
    num = sp.Add(*[(6*A - E[A])*sp.Integer(A)**p for A in xs]); den = sp.Add(*[sp.Integer(A)**(2*p) for A in xs])
    s = num/den; sse = rr - num**2/den
    v = N60(sse)
    if best is None or v < best[3]: best = (sse, p, s, v)
out["P2"] = {"best_p": nstr(best[1], 4), "s": nstr(best[2], 6), "sse": nstr(best[0], 6)}
res["P2_p_in_[0.60,0.72]"] = R("0.60") <= best[1] <= R("0.72")

# data
C_A = DATA["C_A"]
C_y = [R(s) for s in DATA["C_y"].split()]
cfcc = R(DATA["c_fcc"])
sm = json.load(open(os.path.join(PROBES, "pairing_strand_scale", "shellsmooth.witness.json")))["V1_real_k"]["bins"]
edges = {"17-30": (17, 30), "31-56": (31, 56), "57-100": (57, 100), "101-150": (101, 150), "151-220": (151, 220), "221-400": (221, 400)}
def round_sqrt(n):  # floor(sqrt(n) + 1/2), exactly
    m = isqrt(n); return m + 1 if 4*n >= (2*m + 1)**2 else m
P_A, P_y = [], []
for k, (lo, hi) in edges.items():
    P_A.append(round_sqrt(lo*hi)); P_y.append((R(sm[k+"N"]) + R(sm[k+"Z"]))/2)
tg = json.load(open(os.path.join(PROBES, "two_coupling_scale_g", "result.json")))
G_A = tg["bands_A"]; G_g = [R(s) for s in tg["T1_g_needed_over_E0_at_band"]]; G_G = [R(s) for s in tg["T1_G_req_MeV"]]
out["data"] = {"P_A": P_A, "P_y": [nstr(v, 5) for v in P_y], "G_A": G_A, "g": [nstr(v, 5) for v in G_g]}

# P3 Coulomb falloff
pts = [(A, y - cfcc) for A, y in zip(C_A, C_y) if A >= 24]
xl = [sp.log(A) for A, _ in pts]; yl = [sp.log(v) for _, v in pts]
mx = sp.Add(*xl)/len(xl); my = sp.Add(*yl)/len(yl)
slopeC = sp.Add(*[(a-mx)*(c-my) for a, c in zip(xl, yl)])/sp.Add(*[(a-mx)**2 for a in xl])
loc = [(nstr(sp.log(pts[i+1][1]/pts[i][1])/sp.log(R(pts[i+1][0], pts[i][0])), 4), pts[i][0], pts[i+1][0]) for i in range(len(pts)-1)]
out["P3"] = {"slope_24_1000": nstr(slopeC, 5), "local": loc}
res["P3_slope_in_[-0.45,-0.25]"] = le(R("-0.45"), slopeC) and le(slopeC, R("-0.25"))

# P4 shared-k. With u_i = (1 + k A_i^(-1/3))/y_i and the optimal a = sum u/sum u^2, the residual
# sum of squares is n - (sum u)^2/sum u^2 = n - (al + k be)^2/(ga + 2 k de + k^2 ep), exactly.
series = {"C": (C_A, C_y), "P": (P_A, P_y), "G": (G_A, G_g)}
def moments(A, y):
    c = [sp.Integer(a)**R(-1, 3) for a in A]
    al = sp.Add(*[1/v for v in y]); be = sp.Add(*[ci/v for ci, v in zip(c, y)])
    ga = sp.Add(*[1/v**2 for v in y]); de = sp.Add(*[ci/v**2 for ci, v in zip(c, y)])
    ep = sp.Add(*[ci**2/v**2 for ci, v in zip(c, y)])
    return len(A), al, be, ga, de, ep
MOM = {n: moments(A, y) for n, (A, y) in series.items()}
def sse(n, k):
    m, al, be, ga, de, ep = MOM[n]
    return m - (al + k*be)**2/(ga + 2*k*de + k**2*ep)
def cost(A, y, k):
    u = [(1 + k*sp.Integer(a)**R(-1, 3))/v for a, v in zip(A, y)]
    am = sp.Add(*u)/sp.Add(*[t*t for t in u])
    r = [sp.Abs(1 - am*t) for t in u]
    return sp.Add(*[t*t for t in r]), max(r, key=N60), am
ks = [R(i, 50) for i in range(-100, 2001)]  # -2 .. 40
per = {}
for n, (A, y) in series.items():
    bk = min(ks, key=lambda k: N60(sse(n, k)))
    c, mr, am = cost(A, y, bk); per[n] = {"k": nstr(bk, 5), "max_rel_resid": nstr(mr, 4), "a": nstr(am, 5)}
    # sensible only where 1+k x > 0 across points
bks = min(ks, key=lambda k: N60(sp.Add(*[sse(n, k) for n in series])))
shared = {n: nstr(cost(A, y, bks)[1], 4) for n, (A, y) in series.items()}
out["P4"] = {"per_series": per, "shared_k": nstr(bks, 5), "shared_k_max_rel_resid": shared}
kv = [R(per[n]["k"]) for n in per]
same_sign = all(v > 0 for v in kv) or all(v < 0 for v in kv)
res["P4_unified"] = bool(same_sign and max(kv)/min(kv) <= 2 and all(R(v) <= R("0.10") for v in shared.values()))

# P5 g_bond
gb = lambda A: R(2*E[A], 12*A)
def spread(vals): return max(vals)/min(vals)
sG = spread([G/gb(A) for A, G in zip(G_A, G_G)])
sP = spread([y/gb(A) for A, y in zip(P_A, P_y)])
sC = spread([y/gb(A) for A, y in zip(C_A, C_y) if A <= AMAX])
out["P5"] = {"G_over_gbond": nstr(sG, 4), "c_pair_over_gbond": nstr(sP, 4), "c_eff_over_gbond": nstr(sC, 4),
             "G_raw_spread": nstr(spread(G_G), 4), "pair_raw_spread": nstr(spread(P_y), 4)}
res["P5_both<=1.3"] = bool(sG <= R("1.3") and sP <= R("1.3"))

# P6
bound = R(200, 28)**R(1, 3); ratio = G_g[0]/G_g[3]
out["P6"] = {"max_ratio_for_positive_k": nstr(bound, 5), "g_needed_ratio": nstr(ratio, 5)}
res["P6_bound_excludes"] = bool(N60(ratio - bound) > 0)

out["results"] = {k: bool(v) for k, v in res.items()}
from qou_substrate.witness import q0_stamped
out = q0_stamped(out, "independent", "FCC shell geometry and bond counts only; no q is read (qou-po7i)")
json.dump(out, open(os.path.join(HERE, "result.json"), "w"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
