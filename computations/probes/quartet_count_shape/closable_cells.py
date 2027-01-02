"""PREREGISTRATION-closable-cells.md: n_cl(Z,N) by exact integer 4-set packing; rows CL (spin x mod 2) and CL' (y mod 2)."""
from decimal import Decimal
import json, os, sys
import mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, "..", ".."))
import tetrahedral_3d_simplicial_binding as T
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)


def _median(xs):
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    return s[mid] if n % 2 else (s[mid - 1] + s[mid]) / 2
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
def _exact_max_pack(good):
    """Exact integer branch-and-bound for maximum vertex-disjoint 4-set packing."""
    if not good: return 0
    m = len(good)
    by_v = {}
    for idx, t in enumerate(good):
        for v in t: by_v.setdefault(v, []).append(idx)
    conf = [0] * m
    for idxs in by_v.values():
        mask = 0
        for i in idxs: mask |= 1 << i
        for i in idxs: conf[i] |= mask
    seen = 0; total = 0
    for start in range(m):
        if (seen >> start) & 1: continue
        comp = []; q = [start]; seen |= 1 << start
        while q:
            u = q.pop(); comp.append(u)
            nb = conf[u] & ~seen
            while nb:
                lsb = nb & -nb; v = lsb.bit_length() - 1; seen |= lsb; q.append(v); nb ^= lsb
        k = len(comp); idx_map = {u: i for i, u in enumerate(comp)}; cconf = [0] * k
        for i, u in enumerate(comp):
            nb = conf[u]; cm = 0
            while nb:
                lsb = nb & -nb; v = lsb.bit_length() - 1; cm |= 1 << idx_map[v]; nb ^= lsb
            cconf[i] = cm
        best = 0
        def ub_cc(avail):
            rem = avail; cnt = 0
            while rem:
                lsb = rem & -rem; u = lsb.bit_length() - 1
                clique = lsb; cand = rem & cconf[u] & ~lsb
                while cand:
                    c_lsb = cand & -cand; v = c_lsb.bit_length() - 1
                    clique |= c_lsb; cand &= cconf[v]
                rem &= ~clique; cnt += 1
            return cnt
        def dfs(avail, cur):
            nonlocal best
            if cur > best: best = cur
            if not avail or cur + ub_cc(avail) <= best: return
            best_u = -1; best_deg = -1; rem = avail
            while rem:
                lsb = rem & -rem; u = lsb.bit_length() - 1
                d = (cconf[u] & avail).bit_count()
                if d <= 1:
                    best_u = u; best_deg = d; break
                if d > best_deg:
                    best_deg = d; best_u = u
                rem ^= lsb
            dfs(avail & ~cconf[best_u], cur + 1)
            if best_deg > 1:
                dfs(avail & ~(1 << best_u), cur)
        dfs((1 << k) - 1, 0)
        total += best
    return total
def n_closable(z, n, spin_axis):
    a = z + n; P = pts[:a]
    pp = [i for i, p in enumerate(P) if (p[0] % 2, p[1] % 2, p[2] % 2) in ((0, 0, 0), (1, 1, 0))]
    npf = [i for i in range(a) if i not in set(pp)]
    zl = min(z, n); is_p = [False] * a
    for i in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]): is_p[i] = True
    lab = [(is_p[i], P[i][spin_axis] % 2) for i in range(a)]
    good = [t for t in tets(a) if len({lab[x] for x in t}) == 4]
    return _exact_max_pack(good)
def _both(zn):
    return [zn[0], zn[1], n_closable(zn[0], zn[1], 0), n_closable(zn[0], zn[1], 1)]
def main():
    with mp.workdps(30):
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
        viol = []; counts = []
        CK = os.path.join(H, "closable-cells-counts.json")
        if os.path.exists(CK):
            cnt = {(a, b): (x, y) for a, b, x, y in json.load(open(CK))}
        else:
            from multiprocessing import Pool
            todo = sorted({(r["Z"], r["N"]) for r in c["rows"]}, key=lambda t: -(t[0] + t[1]))
            with Pool(int(os.environ.get("NPROC", "4"))) as pool:
                res = pool.map(_both, todo, chunksize=4)
            atomic_write_json(CK, res, indent=None, ensure_ascii=True, default=_mpf_strict_json_default)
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
                    for a, Bv in vals.items(): E[g][a].append(100 * (Bv - Ba) / Ba)
        out = {g: {a: {"n": len(v), "mean_abs_pct": sum(abs(x) for x in v) / len(v), "median_signed_pct": _median(v)} for a, v in E[g].items()} for g in groups}
        out["pred1_violations"] = viol
        out["pred1"] = not viol
        out["pred2"] = out["light A<=20"]["CL"]["mean_abs_pct"] < mp.mpf("13.99")
        out["pred3"] = out["light |N-Z|>=5"]["CL"]["median_signed_pct"] > 10
        out["pred4"] = abs(out["all"]["CL"]["mean_abs_pct"] - mp.mpf("2.008")) <= 1
        out["counts"] = counts
        from qou_substrate.constants import q_at as _q_at_stamp
        out["q0Anchor"] = "proton"
        out["q0Value"] = str(_q_at_stamp(50))
        def _str_f64(o):
            if isinstance(o, bool): return o
            if isinstance(o, float): return str(o)
            if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
            if isinstance(o, list): return [_str_f64(v) for v in o]
            return o
        atomic_write_json(os.path.join(H, "closable-cells.witness.json"), _str_f64(out), indent=0, ensure_ascii=True, default=_mpf_strict_json_default)
        for g in groups: print(g, {a: (mp.nstr(v["mean_abs_pct"], 4), mp.nstr(v["median_signed_pct"], 4)) for a, v in out[g].items()})
        print({k: out[k] for k in ("pred1", "pred2", "pred3", "pred4")}, "viol", viol[:5])
        short = [x for x in counts if x[3] < x[2]]
        print("nuclides with n_cl < n_q (x):", len(short), short[:15])
if __name__ == "__main__":
    main()
