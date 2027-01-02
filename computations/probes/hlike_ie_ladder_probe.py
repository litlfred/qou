"""zf2a: H-like ionization energies, Z=1..20, Dirac+reduced mass vs NIST. Scope (a)."""
import csv, json, sys, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
from mpmath import mp, mpf, sqrt
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)
# Read from the table, not pasted (bean qou-q5pf); the digits are the same.
AINV = mpf(_codata_value("inverse fine-structure constant")); EH = mpf(_codata_value("Hartree energy in eV"))
ME_U = mpf(_codata_value("electron mass in u"))
A = [1,4,7,9,11,12,14,16,19,20,23,24,27,28,31,32,35,40,39,40]
alpha = 1/AINV
nist = {}
with open("computations/data/nist-ground-levels/neutral-ground-levels.tsv") as f:
    for r in csv.reader(f, delimiter="\t"):
        r = [c.strip('"') for c in r]
        if len(r) > 10 and r[4] == "H" and r[0].isdigit():
            nist[int(r[0])] = mpf(r[10])
rows = []
for Z in range(1, 21):
    mu = 1/(1 + ME_U/A[Z-1])
    nr = mpf(Z)**2/2*mu*EH
    dr = (1 - sqrt(1 - (Z*alpha)**2))/alpha**2*mu*EH
    o = nist[Z]
    rows.append(dict(Z=Z, A=A[Z-1], nist_eV=str(o), nr_eV=mp.nstr(nr, 12), dirac_eV=mp.nstr(dr, 12),
                     nr_err_pct=(nr-o)/o*100, dirac_err_pct=(dr-o)/o*100))
p1 = all(abs(r["dirac_err_pct"]) < mpf("0.05") for r in rows)
p2a = all(abs(r["nr_err_pct"]) > mpf("0.1") for r in rows if r["Z"] >= 10)
ratio = rows[19]["nr_err_pct"]/rows[9]["nr_err_pct"]
p2 = p2a and mpf("3.6") <= ratio <= mpf("4.4")
out = dict(rows=rows, P1=p1, P2_all_gt_0p1=p2a, P2_ratio_Z20_Z10=ratio, P2=p2,
           max_abs_dirac_err_pct=max(abs(r["dirac_err_pct"]) for r in rows))
atomic_write_json("computations/probes/hlike_ie_ladder.out.json", out, indent=1, ensure_ascii=True, default=_mpf_strict_json_default)
for r in rows: print(r["Z"], r["nist_eV"], r["nr_err_pct"], r["dirac_err_pct"])
print({k: v for k, v in out.items() if k != "rows"})
