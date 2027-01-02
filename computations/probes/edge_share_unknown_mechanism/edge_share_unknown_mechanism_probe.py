"""Arms L1, U_sqrt2, U_x(q), decoys and exponent scan of PREREGISTRATION.md on the 2542-nucleus table.
mpmath only, scope (a). Needs binding_error_budget/rows_cache.json. The per-nucleus split of the unshared edge sum
(edges in <=1 tetrahedron vs >=2) is computed once with the evaluator and cached in split_cache.json."""
from qou_substrate.witness import atomic_write_json, q0_stamped
import os, sys, json
from collections import defaultdict
from multiprocessing import Pool
import mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.constants import q_at, M_E_MEV
import mass_table_comprehensive as M
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
sys.path.insert(0, os.path.join(H, "..", "binding_error_budget"))
from other_side import sides  # noqa: E402 -- a nucleus takes the better-bound of its two placements (owner card 2027-01-01 20:19Z)
F = lambda x: mp.mpf(str(x))
q = q_at(30); mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
ev = T(q, F(M_E_MEV), mpp, max_a=430)
cache = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(cache["zD"]); rows = cache["rows"]
SPLIT = os.path.join(H, "split_cache.json")
_c = {}
def prep(a):
    if a not in _c: _c[a] = ev.complex_for_a(a)
    return _c[a]
def split(z, n):
    a = z + n; comp = prep(a); pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[i] = True
    nt = defaultdict(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[:4]
        for x, y in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(x, y), max(x, y))] += 1
    b_like = ev.b_pair_mev * ev.w_like_ratio
    le1 = ge2 = mp.mpf(0)
    for u, v, _c_ in comp["edge_caps"]:
        w = ev.b_pair_mev if is_p[u] != is_p[v] else b_like
        if nt[(min(u, v), max(u, v))] <= 1: le1 += w
        else: ge2 += w
    return (z, n, str(le1), str(ge2))
def _job(a): return split(*a)
def get_split():
    if os.path.exists(SPLIT):
        return {tuple(map(int, k.split(","))): (F(v[0]), F(v[1])) for k, v in json.load(open(SPLIT)).items()}
    for r in rows: prep(r["Z"] + r["N"])
    order = sorted(rows, key=lambda r: -(r["Z"] + r["N"])); sp = {}
    with Pool(4) as p:
        for z, n, a, b in p.imap_unordered(_job, list(dict.fromkeys(z_n for r in order for z_n in ((r["Z"], r["N"]), (r["N"], r["Z"])))), chunksize=4): sp[(z, n)] = (F(a), F(b))
    atomic_write_json(SPLIT, {f"{k[0]},{k[1]}": [str(v[0]), str(v[1])] for k, v in sp.items()})
    return sp
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def binding(sp, r, s1, s2):
    """The better-bound of the two placements of one nucleus."""
    def one(p):
        le1, ge2 = sp[p["place"]]
        return s1 * le1 + s2 * ge2 + F(p["face"]) + F(p["tet"]) + F(p["hinge"]) - F(p["Cc"]) + F(p["shell"])
    return max(one(p) for p in sides(r))
def score(sp, s1, s2, sel=None):
    """errors for one-cell share s1, bulk share s2."""
    out = {}
    for cn, f in CL.items():
        ep = []; e = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]): continue
            b = binding(sp, r, s1, s2)
            Ba = F(r["Bame"]); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep); s = sorted(ep)
        out[cn] = {"n": n, "mean_abs_pct": 100 * mp.fsum(abs(x) for x in ep) / n, "weighted_abs_pct": 100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), "median_signed_pct": 100 * s[n // 2]}
    for nm, zn in (("2H", (1, 1)), ("3H", (1, 2))):
        r = [r for r in rows if (r["Z"], r["N"]) == zn][0]; b = binding(sp, r, s1, s2)
        out[nm] = 100 * (b - F(r["Bame"])) / F(r["Bame"])
    return out
if __name__ == "__main__":
    sp = get_split(); half = mp.mpf(1) / 2
    xq = mp.log(half) / mp.log(zD)
    arms = {"P (1/2 everywhere)": (half, half), "L1": (zD, half), "U_sqrt2": (zD, zD ** mp.sqrt(2)), "U_x(q)": (zD, zD ** xq)}
    dec = {"1.2": F("1.2"), "1.3": F("1.3"), "4/3": F(4) / 3, "1.5": F("1.5"), "pi/2": mp.pi / 2, "1.6": F("1.6"), "phi": (1 + mp.sqrt(5)) / 2, "e/2": mp.e / 2}
    for k, y in dec.items(): arms[f"decoy y={k}"] = (zD, zD ** y)
    out = {"zD": mp.nstr(zD, 15), "x_q0": mp.nstr(xq, 12), "sqrt2": mp.nstr(mp.sqrt(2), 12), "zD_pow_sqrt2": mp.nstr(zD ** mp.sqrt(2), 12), "rel_miss_half_pct": mp.nstr(100 * (zD ** mp.sqrt(2) - half) / half, 6), "arms": {}}
    for nm, (s1, s2) in arms.items():
        r = score(sp, s1, s2); out["arms"][nm] = {k: ({a: mp.nstr(b, 5) for a, b in v.items()} if isinstance(v, dict) else mp.nstr(v, 5)) for k, v in r.items()}
        print(nm, "share bulk", mp.nstr(s2, 6), "all", out["arms"][nm]["all"], "light", out["arms"][nm]["light A<=20"]["weighted_abs_pct"], "2H", out["arms"][nm]["2H"], "3H", out["arms"][nm]["3H"])
    scan = []
    y = mp.mpf(1)
    while y <= mp.mpf("2.0001"):
        r = score(sp, zD, zD ** y); scan.append((y, r["all"]["weighted_abs_pct"], r["all"]["mean_abs_pct"], r["heavy A>=60"]["weighted_abs_pct"]))
        y += mp.mpf("0.01")
    yw = min(scan, key=lambda t: t[1]); ym = min(scan, key=lambda t: t[2]); yh = min(scan, key=lambda t: t[3])
    out["scan_argmin"] = {"weighted_all": mp.nstr(yw[0], 4), "mean_all": mp.nstr(ym[0], 4), "weighted_heavy": mp.nstr(yh[0], 4)}
    wd = [t[0] for t in scan if t[1] <= yw[1] + mp.mpf("0.05")]
    out["scan_width_0p05"] = [mp.nstr(min(wd), 4), mp.nstr(max(wd), 4)]
    out["scan"] = [[mp.nstr(a, 4), mp.nstr(b, 5), mp.nstr(c, 5), mp.nstr(d, 5)] for a, b, c, d in scan]
    print("argmin", out["scan_argmin"], "width", out["scan_width_0p05"])
    atomic_write_json(os.path.join(H, "edge-share-unknown-mechanism.witness.json"), q0_stamped(out, "proton"))
