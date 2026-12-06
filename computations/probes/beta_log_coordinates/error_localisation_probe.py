"""Localise the parent-daughter binding-difference error R = dB_pred - dB_AME to model terms.
Exact least squares in mpmath (no float64). Shapes are diagnostic, not model inputs; scope (a)."""
import json, os
from fractions import Fraction as F
from mpmath import mp, mpf, matrix, lu_solve, nstr
mp.dps = 40
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
rows = {(r["Z"], r["N"]): r for r in json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))["data"]["rows"]
        if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}
ame = json.load(open(os.path.join(ROOT, "qou-mass/src/qou_mass/data/ame2020.json")))["entries"]
idx = {(x["Z"], x["N"]): x for x in ame}
rec = []
for e in ame:
    if e.get("beta_decay_type") != "B-" or e.get("beta_decay_energy_estimated") or e["beta_decay_energy_keV"] is None: continue
    if e["mass_excess_estimated"] or e["A"] < 2 or F(str(e["beta_decay_energy_keV"])) <= 10: continue
    Z, N = e["Z"], e["N"]; p, d = rows.get((Z, N)), rows.get((Z+1, N-1))
    if not (p and d): continue
    m = lambda r, k: mpf(r[k])
    A = Z + N
    dau = idx[(Z+1, N-1)]
    if dau["binding_energy_total_keV"] is None: continue
    bam = lambda x: mpf(str(x["binding_energy_total_keV"])) / 1000     # measured AME binding, MeV
    R = (m(p, "B_pred_MeV") - m(d, "B_pred_MeV")) - (bam(e) - bam(dau))
    dEC = m(p, "E_C_corpus_MeV") - m(d, "E_C_corpus_MeV")      # model Coulomb change
    def asym(Z, N): return mpf((N - Z) ** 2) / (Z + N)
    def pair(Z, N):
        s = 0 if (Z + N) % 2 else (1 if Z % 2 == 0 else -1)
        return mpf(s) / mp.sqrt(Z + N)
    def coul(Z, N): return mpf(Z * (Z - 1)) / mpf(Z + N) ** (mpf(1) / 3)
    def magic(Z, N):                      # distance of N and Z to the nearest magic number, summed (shell proxy)
        mg = [2, 8, 20, 28, 50, 82, 126]
        return mpf(min(abs(N - x) for x in mg) + min(abs(Z - x) for x in mg)) / mp.sqrt(Z + N)
    sh = lambda f: f(Z, N) - f(Z+1, N-1)
    rec.append(dict(R=R, dEC=dEC, asym=sh(asym), pair=sh(pair), coul=sh(coul), magic=sh(magic)))
n = len(rec)
def sse(cols):
    X = matrix(n, len(cols) + 1)
    for i, t in enumerate(rec):
        X[i, 0] = 1
        for j, c in enumerate(cols): X[i, j+1] = t[c]
    y = matrix([t["R"] for t in rec])
    beta = lu_solve(X.T * X, X.T * y); res = y - X * beta
    return sum(v * v for v in res), beta
mean = sum(t["R"] for t in rec) / n
tot = sum((t["R"] - mean) ** 2 for t in rec)
raw = sum(t["R"] ** 2 for t in rec)
out = dict(n=n, rms_R_MeV=nstr(mp.sqrt(raw / n), 6), mean_R_MeV=nstr(mean, 6), var_share_mean=nstr(1 - tot / raw, 6))
prev = sse([])[0]; seq = {}
cols = []
for c in ("asym", "pair", "coul", "magic"):
    cols.append(c); s, b = sse(cols); seq[c] = nstr((prev - s) / tot, 5); prev = s
out["sequential_R2_share_of_centered_variance"] = seq
out["unexplained_per_nuclide_scatter"] = nstr(prev / tot, 5)
out["final_coeffs_MeV"] = {k: nstr(v, 5) for k, v in zip(["const"] + cols, sse(cols)[1])}
# order independence: each shape alone
out["alone"] = {c: nstr((tot - sse([c])[0]) / tot, 5) for c in ("asym", "pair", "coul", "magic")}
# model Coulomb: share of variance of R carried by the model's own Coulomb change error? (dEC enters R with minus sign)
out["corr_R_with_dEC_model"] = nstr(sum((t["R"] - mean) * (t["dEC"] - sum(u["dEC"] for u in rec) / n) for t in rec) /
    mp.sqrt(tot * sum((t["dEC"] - sum(u["dEC"] for u in rec) / n) ** 2 for t in rec)), 5)
print(json.dumps(out, indent=1))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "error-localisation.out.json"), "w"), indent=1)
