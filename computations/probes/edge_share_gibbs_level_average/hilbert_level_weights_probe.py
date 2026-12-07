"""Arms P, L1, G2 and decoys of PREREGISTRATION.md. mpmath only. Reads edge_buckets_cache.json (bucket_probe.py) and binding_error_budget/rows_cache.json."""
import os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
from qou_substrate.constants import q_at
set_compute_dps(30)
F = lambda x: mp.mpf(str(x))
q = q_at(30)
cache = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(cache["zD"]); rows = cache["rows"]
assert abs(zD - q ** 3 / (q ** 2 + 1)) < mp.mpf(10) ** -20
bk = json.load(open(os.path.join(H, "edge_buckets_cache.json")))
half = mp.mpf(1) / 2
def tl3_hilbert():
    """Exact enumeration of TL_3 (planar diagrams) graded by minimal word length in e1, e2."""
    n = 3
    def compose(a, b):
        adj = {}
        for x, y in list(a) + list(b):
            adj.setdefault(x, []).append(y); adj.setdefault(y, []).append(x)
        seen = set(); res = []
        for s0 in [("t", i) for i in range(n)] + [("b", i) for i in range(n)]:
            if s0 in seen: continue
            prev = None; cur = s0; seen.add(cur)
            while True:
                nx = [x for x in adj[cur] if x != prev][0] if prev is not None else adj[cur][0]
                prev, cur = cur, nx; seen.add(cur)
                if cur[0] != "m": break
            res.append(frozenset([s0, cur]))
        return frozenset(res)
    def lift(d, top, bot):
        m = {"t": top, "b": bot}
        return [tuple((m[p[0]], p[1]) for p in tuple(x)) for x in d]
    def e(i):
        return frozenset([frozenset([("t", i), ("t", i + 1)]), frozenset([("b", i), ("b", i + 1)])] + [frozenset([("t", j), ("b", j)]) for j in range(n) if j not in (i, i + 1)])
    mul = lambda A, B: compose(lift(A, "t", "m"), lift(B, "m", "b"))
    I = frozenset(frozenset([("t", i), ("b", i)]) for i in range(n)); L = {I: 0}; fr = [I]
    while fr:
        nf = []
        for d in fr:
            for g in (e(0), e(1)):
                r = mul(d, g)
                if r not in L: L[r] = L[d] + 1; nf.append(r)
        fr = nf
    from collections import Counter
    return sorted(Counter(L.values()).items())
hil = tl3_hilbert(); assert hil == [(0, 1), (1, 2), (2, 2)], hil
w1, w2 = hil[1][1], hil[2][1]
fake1, fake2 = F(1), 2 * q * (1 + q)
bulk = {"P": half, "L1": half, "G2_tl3_hilbert": (w1 * zD + w2 * zD ** 2) / (w1 + w2),
        "V1_molien_fake_degree": (fake1 * zD + fake2 * zD ** 2) / (fake1 + fake2),
        "V2_plancherel_f2": (1 * zD + 4 * zD ** 2) / 5}
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def B(r, arm):
    d = {int(k): F(v) for k, v in bk[f"{r['Z']},{r['N']}"].items()}
    eu = F(r["edge_unc"]); assert abs(sum(d.values()) - eu) < mp.mpf(10) ** -20 * eu
    if arm == "P": e = half * eu
    else: e = zD * (d.get(0, 0) + d.get(1, 0)) + bulk[arm] * d.get(2, 0)
    return e + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
out = {"tl3_hilbert_by_length": str(hil), "bulk_values": {k: mp.nstr(v, 8) for k, v in bulk.items()}}
for arm in bulk:
    for cn, f in CL.items():
        ep = []; e = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]): continue
            Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep)
        out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4)}
    r4 = [r for r in rows if (r["Z"], r["N"]) == (2, 2)]
    if r4: out[f"{arm}|4He"] = mp.nstr(100 * (B(r4[0], arm) - F(r4[0]["Bame"])) / F(r4[0]["Bame"]), 5)
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "hilbert-level-weights.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
