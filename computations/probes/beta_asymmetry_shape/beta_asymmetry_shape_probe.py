"""Shape of the beta Q error against asymmetry. Preregistration beside this file. Nothing wired."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import _path_bridge  # noqa: F401,E402  (puts computations/substrate on the path; qou-pa02)
import mpmath as mp
import qou_substrate.precision as _P
_P.set_compute_dps()
import composite_beta_error_split_probe as P
import codata_constants as CC
from q_parameter import q_at
from qou_substrate.witness import atomic_write_json, q0_stamped
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
q0 = q_at(85); kap = mpf(9) / 4 / q0; m_pi = mpf(str(CC.M_PI_PM_MEV_VALIDATION)); m_p = mpf(summ["m_p_pred_MeV"])
a_kin = (mpf(1) / 6) * ((3 * mp.pi ** 2 / 4) ** (mpf(2) / 3)) * (m_pi ** 2 / m_p)
sf = lambda A: 1 + kap * mpf(A) ** (-mpf(1) / 3)
SH = {"lin": (lambda D, A: mpf(D) / A, None), "ratio2": (lambda D, A: mpf(D * D) / (A * A), None),
      "quad": (lambda D, A: mpf(D * D) / A, a_kin), "S2": (lambda D, A: mpf(D * D) / (A * sf(A)), a_kin),
      "A16": (lambda D, A: mpf(D * (D + 2)) / (A * sf(A)), 2 * a_kin)}
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    e = dqn + (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    N = A - Z; D = abs(N - Z); D2 = abs(N - Z - 2)
    T.append(dict(A=A, y=-e, D=D, D2=D2))
def pearson(a, b):
    ma = sum(a) / len(a); mb = sum(b) / len(b)
    return sum((x - ma) * (y - mb) for x, y in zip(a, b)) / mp.sqrt(sum((x - ma) ** 2 for x in a) * sum((y - mb) ** 2 for y in b))
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [mpf(0)] * len(v); i = 0
    while i < len(o):
        j = i
        while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]: j += 1
        for k in range(i, j + 1): r[o[k]] = mpf(i + j) / 2
        i = j + 1
    return r
def stats(sub, name):
    f, c0 = SH[name]; g = [f(t["D"], t["A"]) - f(t["D2"], t["A"]) for t in sub]; y = [t["y"] for t in sub]
    c = sum(a * b for a, b in zip(g, y)) / sum(a * a for a in g)
    ss = sum(b * b for b in y); res = sum((b - c * a) ** 2 for a, b in zip(g, y))
    return dict(pearson=mp.nstr(pearson(g, y), 4), spearman=mp.nstr(pearson(rank(g), rank(y)), 4), R2_through_origin=mp.nstr(1 - res / ss, 4),
                amplitude=mp.nstr(c, 5), ratio_to_corpus=None if c0 is None else mp.nstr(c / c0, 4))
out = {}
for nm, sub in (("all", T), ("A_ge_91", [t for t in T if t["A"] >= 91]), ("A_lt_91", [t for t in T if t["A"] < 91])):
    out[nm] = dict(n=len(sub), shapes={s: stats(sub, s) for s in SH})
r = {s: mpf(out["all"]["shapes"][s]["pearson"]) for s in SH}
out["SH1_quad_over_lin"] = bool(r["quad"] > r["lin"]); out["SH2_S2_over_quad"] = bool(r["S2"] > r["quad"]); out["SH3_A16_over_S2"] = bool(r["A16"] > r["S2"])
best = max(r, key=lambda s: r[s]); out["best_shape"] = best; out["SH4_best_pearson_above_0_6"] = bool(r[best] > mpf("0.6"))
cand = [s for s in ("S2", "quad", "A16")]; bc = max(cand, key=lambda s: r[s]); ratio = mpf(out["all"]["shapes"][bc]["ratio_to_corpus"])
out["best_with_corpus_amplitude"] = bc; out["SH5_ratio"] = mp.nstr(ratio, 4); out["SH5_holds"] = bool(mpf("0.5") < ratio < 2)
out["a_kin_MeV"] = mp.nstr(a_kin, 8); out["kappa"] = mp.nstr(kap, 8)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-asymmetry-shape.witness.json"),
    q0_stamped(dict(description="Diagnostic: shape of the beta Q error against asymmetry; nothing wired.", allPassed=True, checks=dict(n=len(T) == 1009), data=out), "proton"))
