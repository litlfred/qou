"""Part 13 (A-band table, level anatomy), same inputs as part 12: PR 13722's screened replacement R7 (per-nuclide dB_R7) combined with the part-7 level constant. Diagnostics only; nothing wired.
The level constant is the labelled one-parameter fit of part 7 and is not part of any scored column."""
import sys, os, json, subprocess
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import _path_bridge  # noqa: F401,E402  (puts computations/substrate on the path; qou-pa02)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import atomic_write_json, q0_stamped, _mpf_strict_json_default
import composite_beta_error_split_probe as P
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
r7 = json.load(open(os.path.join(HERE, "..", "su4_casimir_cusp_replacement", "su4-casimir-cusp-replacement.witness.json")))["data"]["per_nuclide_R7"]
dB = {(r["A"], r["Z"]): mpf(r["dB_R7_MeV"]) for r in r7["rows"]}
trans = [(A, Z) for (A, Z) in rows if rows.get((A, Z + 1)) is not None and (A, Z) in meas and (A, Z) in bame and (A, Z + 1) in bame]
assert len(trans) == 1009 and all((k in dB) and ((k[0], k[1] + 1) in dB) for k in trans)
Bp = lambda k: mpf(rows[k]["B_pred_MeV"])

BANDS = [(0, 40), (40, 91), (91, 151), (151, 221), (221, 10**6)]
def col(use_r7): return {k: Bp(k) + (dB[k] if use_r7 else 0) - bame[k] for k in trans}
cols = {"committed": col(0), "R7": col(1)}
cc = {n: sum(v / k[0] for k, v in c.items()) / len(c) for n, c in cols.items()}
out = {"level_constant": {n: mp.nstr(x, 6) for n, x in cc.items()}}
shift = sum(dB[k] / k[0] for k in trans) / len(trans)
out["identity_R7_const_minus_committed_const"] = mp.nstr(cc["R7"] - cc["committed"], 8); out["identity_mean_dB_over_A"] = mp.nstr(shift, 8)
out["identity_holds"] = abs((cc["R7"] - cc["committed"]) - shift) < mpf("1e-20")
tab = []
for lo, hi in BANDS:
    ks = [k for k in trans if lo <= k[0] < hi]
    row = dict(band=f"{lo}-{hi - 1}" if hi < 10**6 else f">{lo - 1}", n=len(ks))
    for n, c in cols.items():
        row[n + "_err"] = mp.nstr(sum(abs(c[k]) / bame[k] for k in ks) / len(ks), 4)
        row[n + "_+const_err"] = mp.nstr(sum(abs(c[k] - cc[n] * k[0]) / bame[k] for k in ks) / len(ks), 4)
        row[n + "_signed_per_nucleon"] = mp.nstr(sum(c[k] / k[0] for k in ks) / len(ks), 4)
    tab.append(row)
out["bands"] = tab
def ols(xs, ys):
    n = len(xs); mx = sum(xs) / n; my = sum(ys) / n
    b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs); return my - b * mx, b
xs = [mpf(k[0]) ** (-mpf(1) / 3) for k in trans]
dec = {}
for n, c in cols.items():
    ys = [c[k] / k[0] for k in trans]; a, b = ols(xs, ys)
    e = sum(abs(c[k] - (a + b * x) * k[0]) / bame[k] for k, x in zip(trans, xs)) / len(trans)
    dec[n] = dict(alpha_MeV_per_nucleon=mp.nstr(a, 5), beta_MeV_per_nucleon_x_A13=mp.nstr(b, 5), parent_err_two_term=mp.nstr(e, 5))
out["diagnostic_two_term"] = dec
sg = [mpf(r["R7_signed_per_nucleon"]) for r in tab]
out["P52_R7_band_spread_MeV"] = mp.nstr(max(sg) - min(sg), 4); out["P52"] = (max(sg) - min(sg)) > mpf("0.3")
out["P53"] = all(mpf(r["R7_+const_err"]) > mpf(r["committed_+const_err"]) for r in tab if r["band"] in ("151-220", ">220"))
out["P54"] = mpf(dec["R7"]["beta_MeV_per_nucleon_x_A13"]) > 0
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-level-anatomy.witness.json"), q0_stamped(dict(description="Diagnostic: A-band table of the part-12 columns and the level anatomy; nothing wired.", allPassed=bool(out["identity_holds"]), checks=dict(identity=bool(out["identity_holds"])), data=out), "proton"))
