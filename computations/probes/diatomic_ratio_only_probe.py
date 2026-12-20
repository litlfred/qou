"""Ratio-only test of the one-sided step rule (issue 13844). Prereg: docs/audits/diatomic/2026-12-12-ratio-only-preregistration.md."""
import json, mpmath as mp
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
C = lambda p: (q**(p+1)-1)/(q**2-1)
per = dict(H=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
mass = {k: mp.mpf(v) for k, v in dict(H="1.00782503", C="12.0", N="14.003074", O="15.994915", F="18.998403", Cl="34.968853", Br="78.918338", I="126.904473").items()}
S = {"H2": ("h2","H","H"), "HCl": ("hydrogen-chloride","H","Cl"), "HBr": ("hydrogen-bromide","H","Br"), "HI": ("hydrogen-iodide","H","I"),
     "N2": ("nitrogen","N","N"), "CO": ("carbon-monoxide","C","O"), "O2": ("oxygen","O","O"), "NO": ("nitric-oxide","N","O"),
     "F2": ("fluorine","F","F"), "Cl2": ("chlorine","Cl","Cl"), "Br2": ("bromine","Br","Br"), "I2": ("iodine","I","I"), "ICl": ("iodine-monochloride","I","Cl")}
d = {}
for m, (k, A, B) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = dict(p=mp.mpf(per[A]+per[B])/2, r=mp.mpf(str(c["r_e"])), B=(mp.mpf(str(c["B_e"])) if "B_e" in c else None), mu=mass[A]*mass[B]/(mass[A]+mass[B]))
pr = lambda m: C(d[m]["p"])
res = {}
print("R1 r_e / r_e(H2)")
for m in d:
    if m == "H2": continue
    e = (pr(m)/pr("H2")) / (d[m]["r"]/d["H2"]["r"]) - 1; res["R1_"+m] = e*100; print(" ", m, mp.nstr(e*100, 3))
print("R2 series ratios")
for a, b in [("HBr","HCl"),("HI","HCl"),("HI","HBr"),("Cl2","F2"),("Br2","Cl2"),("I2","Cl2"),("I2","Br2")]:
    e = (pr(a)/pr(b)) / (d[a]["r"]/d[b]["r"]) - 1; res[f"R2_{a}/{b}"] = e*100; print(" ", a, "/", b, mp.nstr(e*100, 3))
print("R3 B_e / B_e(H2)")
for m in d:
    if m == "H2" or d[m]["B"] is None: continue
    pred = (d["H2"]["mu"]/d[m]["mu"]) * (pr("H2")/pr(m))**2
    e = pred/(d[m]["B"]/d["H2"]["B"]) - 1; res["R3_"+m] = e*100; print(" ", m, mp.nstr(e*100, 3))
for k in ("R1", "R2", "R3"):
    v = [x for n, x in res.items() if n.startswith(k)]
    print(k, "pass15:", sum(abs(x) <= 15 for x in v), "/", len(v))
json.dump({k: mp.nstr(v, 8) for k, v in res.items()}, open("docs/audits/diatomic/2026-12-12-ratio-only-output.json", "w"), indent=1, default=_mpf_strict_json_default)
