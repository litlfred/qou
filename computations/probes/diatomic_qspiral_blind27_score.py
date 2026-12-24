"""Score the preregistered blind set (docs/audits/diatomic/2026-12-12-qspiral-catalogue-preregistration.md).
r_e is read by diatomic_qspiral_blind27_parse.py from pdftotext of the NIST X row and cross-checked by the
B_e-r_e relation (r = sqrt(16.85763/(mu B))); predictions from the committed predictions json. Pass = 15%."""
import json, os, subprocess, sys
from fractions import Fraction as Fr
# Exact: JSON decimals are read as exact Fractions (parse_float), errors and the
# P3 mean are exact rationals; floats appear only when a row is serialised.
def fix(x, k, plus=False):
    """exact x rounded to k decimals (half-even), as text (formatting only)"""
    n = round(Fr(x) * 10**k); sg = "-" if n < 0 else ("+" if plus else ""); s = str(abs(n)).rjust(k + 1, "0")
    return f"{sg}{s[:-k]}.{s[-k:]}"
num = lambda x: None if x is None else float(x)   # serialisation only
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.join(here, "..", "..")
pred = json.load(open(os.path.join(root, "docs/audits/diatomic/2026-12-12-qspiral-catalogue-predictions.json")), parse_float=Fr)
parsed = json.load(open(os.path.join(root, "docs/audits/diatomic/2026-12-12-qspiral-blind27-parsed.json")), parse_float=Fr)
rows = []; 
for m, p in pred.items():
    d = parsed.get(m)
    if not d or d["status"] != "ok":
        rows.append(dict(mol=m, stratum=p["stratum"], pbar=num(p["pbar"]), pred=num(p["pred_A"]), obs=None, err=None, outcome="UNTESTED")); continue
    obs_x = d["pairs"][0][0]; obs = num(obs_x); e = (p["pred_A"]-obs_x)/obs_x*100
    rows.append(dict(mol=m, stratum=p["stratum"], pbar=num(p["pbar"]), pred=num(round(p["pred_A"],4)), obs=obs, err=num(round(e,1)), outcome="PASS" if abs(e) <= 15 else "FAIL", _obs=obs_x))
for s in "AB":
    R = [r for r in rows if r["stratum"] == s]; t = [r for r in R if r["obs"] is not None]
    print(f"stratum {s}: tested {len(t)}/{len(R)}, pass {sum(r['outcome']=='PASS' for r in t)}")
xobs = {r["mol"]: r.pop("_obs") for r in rows if "_obs" in r}   # exact observed r_e
for r in rows: print(r)
json.dump(rows, open(os.path.join(root, "docs/audits/diatomic/2026-12-12-qspiral-blind27-output.json"), "w"), indent=1)

# P3: r_e(XY) vs 1/2 (r_e(X2) + r_e(Y2)), homonuclear rows from computations/data/nist-webbook-*/constants.json or this blind set
# Measured homonuclear r_e (Angstrom), NIST Chemistry WebBook diatomic constants
# (Huber-Herzberg X state), labelled exact decimal strings.
HOMO_RE_A = {"N": "1.097685", "O": "1.20752", "F": "1.41193", "Cl": "1.9879", "Br": "2.28105", "I": "2.6663"}
homo = {"H": None, **{k: Fr(v) for k, v in HOMO_RE_A.items()}}
hj = json.load(open(os.path.join(root, "computations/data/nist-webbook-h2/constants.json")))
homo["H"] = Fr(str(hj["X_1Sigma_g_plus"]["r_e"]))
obs = {m: x for m, x in xobs.items() if x}
homo["C"] = obs.get("C2"); homo["S"] = obs.get("S2")
ATOMS = {"HF":("H","F"),"OH":("O","H"),"NH":("N","H"),"CH":("C","H"),"CS":("C","S"),"SO":("S","O"),"PN":("P","N"),"CN":("C","N"),"BrCl":("Br","Cl")}
print("P3 mean law (needs both homonuclear rows):")
for m, (a, b) in ATOMS.items():
    if m in obs and homo.get(a) and homo.get(b):
        mean = (homo[a]+homo[b])/2; e = (mean-obs[m])/obs[m]*100
        print(f"  {m}: mean {fix(mean, 4)} vs {num(obs[m])} err {fix(e, 1, True)}% {'ok' if abs(e) <= 10 else 'FAIL'}")
