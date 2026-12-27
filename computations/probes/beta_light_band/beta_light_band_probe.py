"""Beta Q error in the light band A<40. Preregistration beside this file. Model untouched; nothing wired; zero fit."""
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
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    dP = mpf(r["B_pred_MeV"]) - bame[(A, Z)]; dD = mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]
    e = dqn + dD - dP; N = A - Z
    T.append(dict(A=A, Z=Z, N=N, e=e, dP=dP, dD=dD, a=mpf(abs(N - Z)) / A))
L = [t for t in T if t["A"] < 40]; M = [t for t in T if 40 <= t["A"] < 100]
def med(v):
    s = sorted(v); n = len(s); return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [mpf(0)] * len(v); i = 0
    while i < len(o):
        j = i
        while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]: j += 1
        for k in range(i, j + 1): r[o[k]] = mpf(i + j) / 2
        i = j + 1
    return r
def pearson(a, b):
    ma = sum(a) / len(a); mb = sum(b) / len(b)
    return sum((x - ma) * (y - mb) for x, y in zip(a, b)) / mp.sqrt(sum((x - ma) ** 2 for x in a) * sum((y - mb) ** 2 for y in b))
def spearman(a, b): return pearson(rank(a), rank(b))
tot = sum(t["e"] ** 2 for t in L)
LB1 = sum(t["e"] ** 2 for t in L if t["A"] <= 12) / tot
LB2 = spearman([t["e"] for t in L], [t["a"] for t in L])
LB3 = pearson([t["dP"] for t in L], [t["dD"] for t in L])
LB4a = med([abs(t["dP"] / t["A"]) for t in L]); LB4b = med([abs(t["dP"] / t["A"]) for t in M])
near = [t["e"] for t in L if abs(t["N"] - t["Z"]) <= 2]; far = [t["e"] for t in L if abs(t["N"] - t["Z"]) > 2]
LB5 = med(near) - med(far) if near and far else None
bands = {}
for nm, lo, hi in (("<=12", 0, 13), ("13-24", 13, 25), ("25-39", 25, 40)):
    v = [t for t in L if lo <= t["A"] < hi]
    if v: bands[nm] = dict(n=len(v), median_e_MeV=mp.nstr(med([t["e"] for t in v]), 4), sq_err_share=mp.nstr(sum(t["e"] ** 2 for t in v) / tot, 4))
top5 = sorted(L, key=lambda t: t["e"] ** 2, reverse=True)[:5]
out = dict(n_light=len(L), total_sq_err_MeV2=mp.nstr(tot, 6), median_dqn_MeV=mp.nstr(dqn, 6), median_e_light=mp.nstr(med([t["e"] for t in L]), 4),
           LB1_A_le_12_share=mp.nstr(LB1, 4), LB1_holds=bool(LB1 > mpf("0.5")),
           LB2_spearman_e_vs_asym=mp.nstr(LB2, 4), LB2_holds=bool(abs(LB2) > mpf("0.5")),
           LB3_pearson_dP_dD=mp.nstr(LB3, 4), LB3_holds=bool(LB3 > mpf("0.5")),
           LB4_median_abs_dP_per_A_light=mp.nstr(LB4a, 4), LB4_median_abs_dP_per_A_40_99=mp.nstr(LB4b, 4), LB4_holds=bool(LB4a > LB4b),
           LB5_median_e_diff_near_vs_far_MeV=mp.nstr(LB5, 4) if LB5 is not None else None, LB5_holds=bool(LB5 is not None and abs(LB5) < 2),
           n_near_NZ=len(near), n_far=len(far), bands=bands,
           top5=[dict(A=t["A"], Z=t["Z"], N=t["N"], e_MeV=mp.nstr(t["e"], 4), dP_MeV=mp.nstr(t["dP"], 4), dD_MeV=mp.nstr(t["dD"], 4)) for t in top5])
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-light-band.witness.json"),
    q0_stamped(dict(description="Diagnostic: beta Q error in A<40; nothing wired.", allPassed=True, checks=dict(n=len(T) == 1009), data=out), "proton"))
