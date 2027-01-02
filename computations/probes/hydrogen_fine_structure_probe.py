"""zf1b O1: hydrogen np fine-structure splitting, Dirac vs NIST ASD. Scope (a). Preregistered in docs/audits/diatomic/2026-12-19-hydrogen-fine-structure-preregistration.md."""
import csv, json, sys, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
from mpmath import mp, mpf, sqrt
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
alpha = 1/mpf(value_str("inverse fine-structure constant"))
rinf = mpf(value_str("Rydberg constant"))/100          # cm^-1
mc2 = 2*rinf/alpha**2                                   # mc^2/hc in cm^-1
red = 1/(1 + 1/mpf(value_str("proton-electron mass ratio")))
def E(n, j):
    d = j + mpf(1)/2 - sqrt((j + mpf(1)/2)**2 - alpha**2)
    return mc2*red*((1 + (alpha/(n - d))**2)**(-mpf(1)/2) - 1)
lev = {}
with open("computations/data/nist-asd-h1/h1-lines.tsv") as f:
    for r in csv.reader(f, delimiter="\t"):
        r = [c.strip('"').strip("[]") for c in r]
        if len(r) > 12 and r[7] == "1s" and r[10].endswith("p") and r[10][:-1].isdigit():
            lev[(int(r[10][:-1]), r[12])] = mpf(r[6])
rows = []
for n in range(2, 13):
    o = lev[(n, "3/2")] - lev[(n, "1/2")]
    p = E(n, mpf(3)/2) - E(n, mpf(1)/2)
    rows.append(dict(n=n, nist=mp.nstr(o, 8), dirac=mp.nstr(p, 8), rel_err_pct=(p-o)/o*100))
p1 = all(abs(r["rel_err_pct"]) < mpf("0.5") for r in rows if r["n"] <= 6)
def flat(key):
    v = [mpf(r[key])*r["n"]**3 for r in rows if 3 <= r["n"] <= 9]
    return (max(v)-min(v))/min(v)*100
fn, fd = flat("nist"), flat("dirac")
p2 = fn < 2 and fd < 2
out = dict(rows=rows, P1=p1, P2=p2, n3S_spread_pct_nist=fn, n3S_spread_pct_dirac=fd)
atomic_write_json("computations/probes/hydrogen_fine_structure.out.json", out, indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
for r in rows: print(r)
print({k: v for k, v in out.items() if k != "rows"})
