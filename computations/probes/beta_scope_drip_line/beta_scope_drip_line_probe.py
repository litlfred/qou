"""Neutron drip-line / AME-flag scope test for the beta table. Preregistration beside this file. Nothing wired; zero fit."""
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
ame = json.load(open(os.path.join(COMPD, "data/ame2020.json")), parse_float=str)
E = {(int(e["A"]), int(e["Z"])): e for e in ame["entries"]}
est = lambda e: bool(e.get("mass_excess_estimated")) or bool(e.get("binding_energy_per_A_estimated"))
def unc(e):
    u = e.get("mass_excess_unc_keV"); return mpf(str(u)) if u is not None else mpf(0)
def Sn(A, Z):
    a, b = E.get((A, Z)), E.get((A - 1, Z))
    if a is None or b is None or a.get("binding_energy_total_keV") is None or b.get("binding_energy_total_keV") is None: return None
    return (mpf(str(a["binding_energy_total_keV"])) - mpf(str(b["binding_energy_total_keV"]))) / 1000
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)]); e = dqn + ddb
    ep, ed = E[(A, Z)], E[(A, Z + 1)]
    sn = Sn(A, Z)
    F1 = est(ep) or est(ed); F2 = unc(ep) > 100 or unc(ed) > 100
    F3 = sn is None or sn < 2; F4 = sn is not None and sn <= 0
    T.append(dict(A=A, Z=Z, N=A - Z, e=e, qe=meas[(A, Z)], a=mpf(abs(A - 2 * Z)) / A, sn=sn, F1=F1, F2=F2, F3=F3, F4=F4, U=F1 or F2 or F3))
n = len(T); tot = sum(t["e"] ** 2 for t in T)
def med(v):
    s = sorted(v); m = len(s); return s[m // 2] if m % 2 else (s[m // 2 - 1] + s[m // 2]) / 2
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
def sp(v): return pearson(rank([t["e"] for t in v]), rank([t["a"] for t in v]))
U = [t for t in T if t["U"]]; R = [t for t in T if not t["U"]]
named = {(20, 5): "20B", (29, 9): "29F", (28, 9): "28F", (15, 4): "15Be", (13, 4): "13Be"}
nm = {}
for k, name in named.items():
    t = next((x for x in T if (x["A"], x["Z"]) == k), None)
    nm[name] = None if t is None else dict(in_U=t["U"], F1=t["F1"], F2=t["F2"], F3=t["F3"], F4=t["F4"], S_n_MeV=None if t["sn"] is None else mp.nstr(t["sn"], 4), e_MeV=mp.nstr(t["e"], 4))
usq = sum(t["e"] ** 2 for t in U) / tot; ucs = mpf(len(U)) / n
def grp(v, f):
    g = [t for t in v if f(t)]
    return (sum(t["e"] ** 2 for t in g) / sum(t["e"] ** 2 for t in v)) / (mpf(len(g)) / len(v)) if g else None
relmed = lambda v: med([abs(t["e"]) / t["qe"] for t in v])
c4 = grp(R, lambda t: t["a"] >= mpf("0.3"))
out = dict(n=n, counts=dict(U=len(U), F1=sum(t["F1"] for t in T), F2=sum(t["F2"] for t in T), F3=sum(t["F3"] for t in T), F4=sum(t["F4"] for t in T), rest=len(R)),
           named=nm, C1_holds=all(v is not None and v["in_U"] for v in nm.values()),
           U_sq_err_share=mp.nstr(usq, 4), U_count_share=mp.nstr(ucs, 4), U_enrichment=mp.nstr(usq / ucs, 4), C2_holds=bool(ucs >= mpf("0.05") and usq / ucs > mpf("1.5")),
           median_signed_e_all=mp.nstr(med([t["e"] for t in T]), 4), median_signed_e_rest=mp.nstr(med([t["e"] for t in R]), 4), median_signed_e_U=mp.nstr(med([t["e"] for t in U]), 4),
           spearman_e_asym_all=mp.nstr(sp(T), 4), spearman_e_asym_rest=mp.nstr(sp(R), 4), spearman_e_asym_U=mp.nstr(sp(U), 4) if len(U) > 3 else None,
           composite_beta_median_rel_all=mp.nstr(relmed(T), 5), composite_beta_median_rel_rest=mp.nstr(relmed(R), 5), composite_beta_median_rel_U=mp.nstr(relmed(U), 5),
           asym_ge_0_3_enrichment_rest=mp.nstr(c4, 4) if c4 is not None else None, n_asym_ge_0_3_rest=sum(1 for t in R if t["a"] >= mpf("0.3")))
out["C3_holds"] = bool(abs(mpf(out["median_signed_e_rest"])) < abs(mpf(out["median_signed_e_all"])) - 2 and abs(mpf(out["spearman_e_asym_rest"])) < abs(mpf(out["spearman_e_asym_all"])))
out["C4_holds"] = bool(c4 is not None and c4 < mpf("1.3")) if c4 is not None else None
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-scope-drip-line.witness.json"),
    q0_stamped(dict(description="Diagnostic: AME-flag and drip-line scope sets for the beta table; nothing wired.", allPassed=True, checks=dict(n=n == 1009), data=out), "proton"))
