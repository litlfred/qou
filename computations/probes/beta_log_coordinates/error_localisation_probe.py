"""Localise the parent-daughter binding-difference error R = dB_pred - dB_AME to model terms.

Shapes are diagnostic, not model inputs; scope (a). Inputs are exact (Fractions of recorded decimal strings). The
pairing, Coulomb and shell shapes carry the algebraic numbers sqrt(A) and A^(1/3), so the least squares runs in
certified ball arithmetic (python-flint arb at its default context): every reported digit is checked to lie inside
the certified ball, and the run fails if it does not. No working precision is set; no float64.
"""
import json, os, sys
from fractions import Fraction as F
from flint import arb, arb_mat
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from _exact_display import show

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
rows = {(r["Z"], r["N"]): r for r in json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")),
                                                parse_float=str)["data"]["rows"]
        if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}
ame = json.load(open(os.path.join(ROOT, "qou-mass/src/qou_mass/data/ame2020.json")), parse_float=str)["entries"]
idx = {(x["Z"], x["N"]): x for x in ame}


def A_(x):
    """exact rational -> arb ball"""
    x = F(x)
    return arb(x.numerator) / arb(x.denominator)


def asym(Z, N): return A_(F((N - Z) ** 2, Z + N))
def pair(Z, N):
    s = 0 if (Z + N) % 2 else (1 if Z % 2 == 0 else -1)
    return arb(s) / arb(Z + N).sqrt()
def coul(Z, N): return arb(Z * (Z - 1)) / arb(Z + N).root(3)
def magic(Z, N):                      # distance of N and Z to the nearest magic number, summed (shell proxy)
    mg = [2, 8, 20, 28, 50, 82, 126]
    return arb(min(abs(N - x) for x in mg) + min(abs(Z - x) for x in mg)) / arb(Z + N).sqrt()


rec = []
for e in ame:
    if e.get("beta_decay_type") != "B-" or e.get("beta_decay_energy_estimated") or e["beta_decay_energy_keV"] is None: continue
    if e["mass_excess_estimated"] or e["A"] < 2 or F(str(e["beta_decay_energy_keV"])) <= 10: continue
    Z, N = e["Z"], e["N"]; p, d = rows.get((Z, N)), rows.get((Z + 1, N - 1))
    if not (p and d): continue
    dau = idx[(Z + 1, N - 1)]
    if dau["binding_energy_total_keV"] is None: continue
    m = lambda r, k: F(str(r[k]))
    bam = lambda x: F(str(x["binding_energy_total_keV"])) / 1000     # measured AME binding, MeV
    R = (m(p, "B_pred_MeV") - m(d, "B_pred_MeV")) - (bam(e) - bam(dau))
    dEC = m(p, "E_C_corpus_MeV") - m(d, "E_C_corpus_MeV")      # model Coulomb change
    sh = lambda f: f(Z, N) - f(Z + 1, N - 1)
    rec.append(dict(R=R, dEC=dEC, asym=sh(asym), pair=sh(pair), coul=sh(coul), magic=sh(magic)))
n = len(rec)


def sse(cols):
    X = arb_mat(n, len(cols) + 1)
    y = arb_mat(n, 1)
    for i, t in enumerate(rec):
        X[i, 0] = 1
        for j, c in enumerate(cols): X[i, j + 1] = t[c]
        y[i, 0] = A_(t["R"])
    beta = (X.transpose() * X).solve(X.transpose() * y)
    res = y - X * beta
    return sum((res[i, 0] ** 2 for i in range(n)), arb(0)), [beta[i, 0] for i in range(beta.nrows())]


def cut(b, sig=5):
    """Display a certified ball to `sig` significant digits; fail unless both ends of the ball give the same digits."""
    lo, hi = b.lower(), b.upper()
    to_q = lambda x: F(int(x.man_exp()[0])) * F(2) ** int(x.man_exp()[1])
    lo_f, hi_f = to_q(lo), to_q(hi)
    s_lo, s_hi = show(lo_f, sig), show(hi_f, sig)
    assert s_lo == s_hi, f"ball too wide for {sig} digits: {b}"
    return s_lo


mean = sum((t["R"] for t in rec), F(0)) / n          # exact
tot = sum(((t["R"] - mean) ** 2 for t in rec), F(0))  # exact
raw = sum((t["R"] ** 2 for t in rec), F(0))           # exact
out = dict(n=n, rms_R_MeV=cut(A_(raw / n).sqrt(), 6), mean_R_MeV=show(mean, 6), var_share_mean=show(1 - tot / raw, 6))
totb = A_(tot)
prev = A_(tot); seq = {}
cols = []
for c in ("asym", "pair", "coul", "magic"):
    cols.append(c); s, b = sse(cols); seq[c] = cut((prev - s) / totb); prev = s
out["sequential_R2_share_of_centered_variance"] = seq
out["unexplained_per_nuclide_scatter"] = cut(prev / totb)
out["final_coeffs_MeV"] = {k: cut(v) for k, v in zip(["const"] + cols, sse(cols)[1])}
out["alone"] = {c: cut((totb - sse([c])[0]) / totb) for c in ("asym", "pair", "coul", "magic")}
mdec = sum((t["dEC"] for t in rec), F(0)) / n
cov = sum(((t["R"] - mean) * (t["dEC"] - mdec) for t in rec), F(0))
vdec = sum(((t["dEC"] - mdec) ** 2 for t in rec), F(0))
out["corr_R_with_dEC_model"] = cut(A_(cov) / A_(tot * vdec).sqrt())
print(json.dumps(out, indent=1))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "error-localisation.out.json"), "w"), indent=1)
