"""T6 of PREREGISTRATION.md (Addendum 3): Pb Q_alpha slope correction and the Z = 82 isotonic spike.

Inputs (error map, production arm_4 at main 8e94c409b): binding-mass-residuals.csv, qalpha-residuals.csv.
kappa_C, kappa_S from T4 (t4-isobar.json). Diagnostic only; AME2020 is the comparison side.
"""
import csv, json, statistics as st
from pathlib import Path
H = Path(__file__).resolve().parent
t4 = json.loads((H / "t4-isobar.json").read_text())
kC, kS = t4["kappa_C"], t4["kappa_S"]
B = {(int(r["Z"]), int(r["N"])): r for r in csv.DictReader(open(H / "binding-mass-residuals.csv")) if r["term_coul"]}
EC = lambda k: -float(B[k]["term_coul"])
ES = lambda k: -float(B[k]["term_sym"])
dBp = lambda k: float(B[k]["dB_MeV"]) - kC * EC(k) - kS * ES(k)
rows = []
for r in csv.DictReader(open(H / "qalpha-residuals.csv")):
    z, n, a = int(r["Z"]), int(r["N"]), int(r["A"])
    p, d = (z, n), (z - 2, n - 2)
    if a < 100 or p not in B or d not in B:
        continue
    dq = float(r["dQ_MeV"])
    dqp = dq - kC * (EC(d) - EC(p)) - kS * (ES(d) - ES(p))
    rows.append((r["parent"], z, n, dq, dqp))
med = lambda v: st.median(v)
pb = [x for x in rows if x[1] == 82 and 108 <= x[2] <= 122]
spike = {}
for n in range(104, 125, 2):
    if all((z, n) in B for z in (80, 82, 84)):
        spike[n] = dBp((82, n)) - 0.5 * (dBp((80, n)) + dBp((84, n)))
out = {
    "kappa_C": kC, "kappa_S": kS,
    "T6a_all_A_ge_100": {"n": len(rows), "median_dQ": med([x[3] for x in rows]), "median_dQ_corr": med([x[4] for x in rows]),
                         "median_abs_dQ": med([abs(x[3]) for x in rows]), "median_abs_dQ_corr": med([abs(x[4]) for x in rows])},
    "T6a_Pb_N108_122": {"n": len(pb), "median_dQ": med([x[3] for x in pb]), "median_dQ_corr": med([x[4] for x in pb]),
                        "rows": [{"parent": x[0], "dQ": round(x[3], 3), "dQ_corr": round(x[4], 3)} for x in pb]},
    "T6b_spike_S_by_N": {str(k): round(v, 3) for k, v in spike.items()},
    "T6b_median_S": med(list(spike.values())) if spike else None,
}
(H / "t6-pb-shell.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
