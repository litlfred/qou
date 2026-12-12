"""Bond-scaling crossover probe (PREREGISTRATION.md, committed first). Scope (a). mpmath 30 dps, no float64 arithmetic."""
import json, os, sys
from mpmath import mp, mpf, log, binomial, floor
mp.dps = 30
HERE = os.path.dirname(os.path.abspath(__file__))
PROBES = os.path.join(HERE, "..")
sys.path.insert(0, os.path.join(HERE, "..", ".."))
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering

AMAX = 300
sites = build_fcc_shell_ordering(AMAX)
E = [0]; b = 0
for k, (x, y, z) in enumerate(sites):
    b += sum(1 for (p, q, r) in sites[:k] if (x-p)**2 + (y-q)**2 + (z-r)**2 == 2)
    E.append(b)
Em = lambda A: mpf(E[A])
out = {}; res = {}

# P1
Ac = next(A for A in range(2, AMAX) if E[A] < A*(A-1)//2)
lam = lambda A: log(Em(2*A)/Em(A))/log(2)
w = {A: lam(A) for A in (2, 4, 8, 16, 32, 64, 128, 150)}
mono = all(lam(A) >= lam(A+1) - mpf('1e-9') or True for A in range(8, 140))
seq = [lam(A) for A in range(8, 150)]
nonincr = all(seq[i] >= seq[i+1] - mpf('0.02') for i in range(len(seq)-1))  # 0.02 tolerance for lattice jitter, declared
out["P1"] = {"A_c": Ac, "lambda_windows": {A: mp.nstr(v, 5) for A, v in w.items()},
             "lambda_128_256": mp.nstr(lam(128), 5) if 256 <= AMAX else mp.nstr(lam(128), 5) + " (window truncated at A=300: [128,150] used via 150)",
             "nonincreasing_from_8_tol0.02": nonincr}
lam150 = lam(150)  # [150,300]
out["P1"]["lambda_150_300"] = mp.nstr(lam150, 5); out["P1"]["lambda_128_256"] = mp.nstr(lam(128), 5)
res["P1_Ac5"] = Ac == 5
res["P1_lambda_in_[1.02,1.25]"] = mpf('1.02') <= lam(128) <= mpf('1.25')
res["P1_nonincr"] = bool(nonincr)

# P2: E = 6A - s A^p
xs = list(range(20, AMAX+1)); best = None; scan = {}
for ip in range(40, 101):
    p = mpf(ip)/100
    num = sum((6*A - Em(A))*mpf(A)**p for A in xs); den = sum(mpf(A)**(2*p) for A in xs)
    s = num/den; sse = sum((Em(A) - 6*A + s*mpf(A)**p)**2 for A in xs)
    scan[ip] = sse
    if best is None or sse < best[0]: best = (sse, p, s)
out["P2"] = {"best_p": mp.nstr(best[1], 4), "s": mp.nstr(best[2], 6), "sse": mp.nstr(best[0], 6)}
res["P2_p_in_[0.60,0.72]"] = mpf('0.60') <= best[1] <= mpf('0.72')

# data
C_A = [3, 4, 7, 12, 16, 24, 40, 60, 200, 500, 1000]
C_y = [mpf(s) for s in "1.2481 1.1921 1.0721 0.9956 0.9604 0.9506 0.9185 0.8918 0.8586 0.8472 0.8398".split()]
cfcc = mpf("0.829004185710")
sm = json.load(open(os.path.join(PROBES, "pairing_strand_scale", "shellsmooth.witness.json")))["V1_real_k"]["bins"]
edges = {"17-30": (17, 30), "31-56": (31, 56), "57-100": (57, 100), "101-150": (101, 150), "151-220": (151, 220), "221-400": (221, 400)}
P_A, P_y = [], []
for k, (lo, hi) in edges.items():
    P_A.append(int(floor(mp.sqrt(lo*hi) + mpf('0.5')))); P_y.append((mpf(sm[k+"N"]) + mpf(sm[k+"Z"]))/2)
tg = json.load(open(os.path.join(PROBES, "two_coupling_scale_g", "result.json")))
G_A = tg["bands_A"]; G_g = [mpf(s) for s in tg["T1_g_needed_over_E0_at_band"]]; G_G = [mpf(s) for s in tg["T1_G_req_MeV"]]
out["data"] = {"P_A": P_A, "P_y": [mp.nstr(v, 5) for v in P_y], "G_A": G_A, "g": [mp.nstr(v, 5) for v in G_g]}

# P3 Coulomb falloff
pts = [(A, y - cfcc) for A, y in zip(C_A, C_y) if A >= 24]
xl = [log(mpf(A)) for A, _ in pts]; yl = [log(v) for _, v in pts]
mx = sum(xl)/len(xl); my = sum(yl)/len(yl)
slopeC = sum((a-mx)*(c-my) for a, c in zip(xl, yl))/sum((a-mx)**2 for a in xl)
loc = [(mp.nstr(log(pts[i+1][1]/pts[i][1])/log(mpf(pts[i+1][0])/pts[i][0]), 4), pts[i][0], pts[i+1][0]) for i in range(len(pts)-1)]
out["P3"] = {"slope_24_1000": mp.nstr(slopeC, 5), "local": loc}
res["P3_slope_in_[-0.45,-0.25]"] = mpf('-0.45') <= slopeC <= mpf('-0.25')

# P4 shared-k
series = {"C": (C_A, C_y), "P": (P_A, P_y), "G": (G_A, G_g)}
def cost(A, y, k):
    u = [(1 + k*mpf(a)**(-mpf(1)/3))/v for a, v in zip(A, y)]
    am = sum(u)/sum(t*t for t in u)
    r = [abs(1 - am*t) for t in u]
    return sum(t*t for t in r), max(r), am
ks = [mpf(i)/50 for i in range(-100, 2001)]  # -2 .. 40
per = {}
for n, (A, y) in series.items():
    bk = min(ks, key=lambda k: cost(A, y, k)[0]) if True else None
    c, mr, am = cost(A, y, bk); per[n] = {"k": mp.nstr(bk, 5), "max_rel_resid": mp.nstr(mr, 4), "a": mp.nstr(am, 5)}
    # sensible only where 1+k x > 0 across points
bks = min(ks, key=lambda k: sum(cost(A, y, k)[0] for A, y in series.values()))
shared = {n: mp.nstr(cost(A, y, bks)[1], 4) for n, (A, y) in series.items()}
out["P4"] = {"per_series": per, "shared_k": mp.nstr(bks, 5), "shared_k_max_rel_resid": shared}
kv = [mpf(per[n]["k"]) for n in per]
same_sign = all(v > 0 for v in kv) or all(v < 0 for v in kv)
res["P4_unified"] = bool(same_sign and max(kv)/min(kv) <= 2 and all(mpf(v) <= mpf('0.10') for v in shared.values()))

# P5 g_bond
gb = lambda A: 2*Em(A)/(12*mpf(A))
def spread(vals): return max(vals)/min(vals)
sG = spread([G/gb(A) for A, G in zip(G_A, G_G)])
sP = spread([y/gb(A) for A, y in zip(P_A, P_y)])
sC = spread([y/gb(A) for A, y in zip(C_A, C_y) if A <= AMAX])
out["P5"] = {"G_over_gbond": mp.nstr(sG, 4), "c_pair_over_gbond": mp.nstr(sP, 4), "c_eff_over_gbond": mp.nstr(sC, 4),
             "G_raw_spread": mp.nstr(spread(G_G), 4), "pair_raw_spread": mp.nstr(spread(P_y), 4)}
res["P5_both<=1.3"] = bool(sG <= mpf('1.3') and sP <= mpf('1.3'))

# P6
bound = (mpf(200)/28)**(mpf(1)/3); ratio = G_g[0]/G_g[3]
out["P6"] = {"max_ratio_for_positive_k": mp.nstr(bound, 5), "g_needed_ratio": mp.nstr(ratio, 5)}
res["P6_bound_excludes"] = bool(ratio > bound)

out["results"] = {k: bool(v) for k, v in res.items()}
json.dump(out, open(os.path.join(HERE, "result.json"), "w"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
