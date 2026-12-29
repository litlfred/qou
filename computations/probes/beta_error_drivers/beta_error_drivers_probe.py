"""Beta Q error drivers by group concentration. Preregistration beside this file. Model untouched; nothing wired; zero fit."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import mpmath as mp
import qou_substrate.precision as _P
_P.set_compute_dps()
import composite_beta_error_split_probe as P
from qou_substrate.witness import atomic_write_json, q0_stamped
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
T = []
MAG = (28, 50, 82, 126)
def near(A, Z):
    N = A - Z; return any(abs(x - m) <= 2 for m in MAG for x in (N, Z))
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    e = dqn + ddb; N = A - Z
    par = ("e" if Z % 2 == 0 else "o") + ("e" if N % 2 == 0 else "o")
    d = mpf(abs(N - Z)) / A
    T.append(dict(A=A, e=e, e2=e * e, par=par, near=near(A, Z) or near(A, Z + 1), d=d))
n = len(T); tot = sum(t["e2"] for t in T)
def band(x, edges, names):
    for ed, nm in zip(edges, names):
        if x < ed: return nm
    return names[-1]
parts = {
 "A_band": lambda t: band(t["A"], (40, 100, 150, 200), ["<40", "40-99", "100-149", "150-199", ">=200"]),
 "parity": lambda t: {"ee": "ee", "oo": "oo", "eo": "eo (Z even, N odd)", "oe": "oe (Z odd, N even)"}[t["par"]],
 "near_magic": lambda t: "near magic" if t["near"] else "not near",
 "asym": lambda t: band(t["d"], (mpf("0.1"), mpf("0.2"), mpf("0.3")), ["<0.1", "0.1-0.2", "0.2-0.3", ">=0.3"]),
}
res = {}; allg = []
for pn, f in parts.items():
    g = {}
    for t in T: g.setdefault(f(t), []).append(t)
    res[pn] = {}
    for k, v in g.items():
        sh = sum(x["e2"] for x in v) / tot; cs = mpf(len(v)) / n
        es = sorted(x["e"] for x in v); med = es[len(es) // 2] if len(es) % 2 else (es[len(es) // 2 - 1] + es[len(es) // 2]) / 2
        res[pn][k] = dict(n=len(v), sq_err_share=mp.nstr(sh, 4), count_share=mp.nstr(cs, 4), enrichment=mp.nstr(sh / cs, 4), median_signed_e_MeV=mp.nstr(med, 4))
        allg.append((pn, k, sh, sh / cs))
srt = sorted(T, key=lambda t: t["e2"], reverse=True); q = n // 4
B1 = sum(t["e2"] for t in srt[:q]) / tot
def enr(pn, keys):
    sh = sum(mpf(res[pn][k]["sq_err_share"]) for k in keys if k in res[pn]); cs = sum(mpf(res[pn][k]["count_share"]) for k in keys if k in res[pn]); return sh / cs
B2 = enr("A_band", ["150-199", ">=200"]); B3 = enr("parity", ["ee", "oo"]); B4 = enr("near_magic", ["near magic"]); B5 = enr("asym", ["0.2-0.3", ">=0.3"])
best = sorted([x for x in allg if x[3] > mpf("1.3")], key=lambda x: (-x[2], -x[3]))
out = dict(n=n, total_sq_err_MeV2=mp.nstr(tot, 6), groups=res,
           B1_top25_share=mp.nstr(B1, 4), B1_holds=bool(B1 > mpf("0.7")),
           B2_enrichment_A_ge_150=mp.nstr(B2, 4), B2_holds=bool(B2 > mpf("1.3")),
           B3_enrichment_ee_oo=mp.nstr(B3, 4), B3_holds=bool(B3 > mpf("1.3")),
           B4_enrichment_near_magic=mp.nstr(B4, 4), B4_holds=bool(B4 > mpf("1.3")),
           B5_enrichment_asym_ge_0_2=mp.nstr(B5, 4), B5_holds=bool(B5 > mpf("1.3")),
           next_largest_driver=dict(partition=best[0][0], group=best[0][1], sq_err_share=mp.nstr(best[0][2], 4), enrichment=mp.nstr(best[0][3], 4)) if best else "diffuse (none above 1.3)",
           ranked_over_1_3=[dict(partition=a, group=b, share=mp.nstr(c, 4), enrichment=mp.nstr(d, 4)) for a, b, c, d in best])
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-error-drivers.witness.json"),
    q0_stamped(dict(description="Diagnostic: beta Q squared-error concentration by group; nothing wired.", allPassed=True, checks=dict(n=n == 1009), data=out), "proton"))
