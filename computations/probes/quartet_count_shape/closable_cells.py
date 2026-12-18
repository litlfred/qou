"""PREREGISTRATION-closable-cells.md: n_cl(Z,N) by exact integer program; rows CL (spin x mod 2) and CL' (y mod 2)."""
import json, os, sys
from statistics import median
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix
import mpmath as mp
mp.mp.dps = 30
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, "..", ".."))
import tetrahedral_3d_simplicial_binding as T
from qou_substrate.constants import q_at
pts = T.build_fcc_shell_ordering(310)
tets_cache = {}
def tets(a):
    if a in tets_cache: return tets_cache[a]
    P = pts[:a]; adj = [set() for _ in range(a)]
    for i in range(a):
        for j in range(i + 1, a):
            if sum((P[i][k] - P[j][k]) ** 2 for k in range(3)) == 2: adj[i].add(j); adj[j].add(i)
    out = []
    for i in range(a):
        for j in adj[i]:
            if j <= i: continue
            for k in adj[i] & adj[j]:
                if k <= j: continue
                for m in adj[i] & adj[j] & adj[k]:
                    if m > k: out.append((i, j, k, m))
    tets_cache[a] = out; return out
def n_closable(z, n, spin_axis):
    a = z + n; P = pts[:a]
    pp = [i for i, p in enumerate(P) if (p[0] % 2, p[1] % 2, p[2] % 2) in ((0, 0, 0), (1, 1, 0))]
    npf = [i for i in range(a) if i not in set(pp)]
    zl = min(z, n); is_p = [False] * a
    for i in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]): is_p[i] = True
    lab = [(is_p[i], P[i][spin_axis] % 2) for i in range(a)]
    good = [t for t in tets(a) if len({lab[x] for x in t}) == 4]
    if not good: return 0
    A = lil_matrix((a, len(good)))
    for c, t in enumerate(good):
        for x in t: A[x, c] = 1
    r = milp(c=-np.ones(len(good)), constraints=LinearConstraint(A.tocsr(), -np.inf, 1), integrality=np.ones(len(good)), bounds=Bounds(0, 1))
    return int(round(-r.fun))
q0 = q_at(30); qs = q0 ** 2; two = (q0 ** 2 + 1) / q0; ub = 2 / two ** 2; D = 2 / two - ub
cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
cL = lambda A: cf + (qs - cf) * mp.mpf(A) ** (-mp.mpf(1) / 3)
b = mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
wl = mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
cell = D * (4 + 2 * wl) * b
c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
groups = {"all": lambda A, d: True, "light A<=20": lambda A, d: A <= 20, "light |N-Z|>=5": lambda A, d: A <= 20 and d >= 5,
          "21-40": lambda A, d: 21 <= A <= 40, "41-100": lambda A, d: 41 <= A <= 100, "101-150": lambda A, d: 101 <= A <= 150, "151-300": lambda A, d: A >= 151}
E = {g: {a: [] for a in ("QL-L2", "CL", "CL'")} for g in groups}
viol = []; ratio = []; counts = []
CK = os.path.join(H, "closable-cells-counts.json")
def _both(zn):
    return [zn[0], zn[1], n_closable(zn[0], zn[1], 0), n_closable(zn[0], zn[1], 1)]
if os.path.exists(CK):
    cnt = {(a, b): (x, y) for a, b, x, y in json.load(open(CK))}
else:
    from multiprocessing import Pool
    todo = sorted({(r["Z"], r["N"]) for r in c["rows"]}, key=lambda t: -(t[0] + t[1]))
    with Pool(int(os.environ.get("NPROC", "4"))) as pool:
        res = pool.map(_both, todo, chunksize=4)
    json.dump(res, open(CK, "w"))
    cnt = {(a, b): (x, y) for a, b, x, y in res}
for r in c["rows"]:
    Z, N = r["Z"], r["N"]; A = Z + N; d = abs(N - Z); nq = min(Z // 2, N // 2)
    e, f, t, h, C, sh, Ba = (mp.mpf(r[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
    base = e * ub + f + t + h - C * qs / cL(A) + sh
    ncx, ncy = cnt[(Z, N)]
    counts.append([Z, N, nq, ncx, ncy])
    if ncx > nq or ncy > nq: viol.append([Z, N, nq, ncx, ncy])
    vals = {"QL-L2": base + nq * cell, "CL": base + ncx * cell, "CL'": base + ncy * cell}
    for g, fn in groups.items():
        if fn(A, d):
            for a, Bv in vals.items(): E[g][a].append(float(100 * (Bv - Ba) / Ba))
out = {g: {a: {"n": len(v), "mean_abs_pct": sum(abs(x) for x in v) / len(v), "median_signed_pct": median(v)} for a, v in E[g].items()} for g in groups}
out["pred1_violations"] = viol
out["pred1"] = not viol
out["pred2"] = out["light A<=20"]["CL"]["mean_abs_pct"] < 13.99
out["pred3"] = out["light |N-Z|>=5"]["CL"]["median_signed_pct"] > 10
out["pred4"] = abs(out["all"]["CL"]["mean_abs_pct"] - 2.008) <= 1
out["counts"] = counts
json.dump(out, open(os.path.join(H, "closable-cells.witness.json"), "w"), indent=0)
for g in groups: print(g, {a: (round(v["mean_abs_pct"], 2), round(v["median_signed_pct"], 2)) for a, v in out[g].items()})
print({k: out[k] for k in ("pred1", "pred2", "pred3", "pred4")}, "viol", viol[:5])
short = [x for x in counts if x[3] < x[2]]
print("nuclides with n_cl < n_q (x):", len(short), short[:15])
