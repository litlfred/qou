"""T18 scoring: T13 metrics with the shell term at beta_min (arm_4 stiffness)."""
import csv, json, statistics as st
from pathlib import Path
H = Path(__file__).resolve().parent.parent / "heavy_overbinding_macroscopic"
t4 = json.loads((H / "t4-isobar.json").read_text()); kC, kS = t4["kappa_C"], t4["kappa_S"]
B = {(int(r["Z"]), int(r["N"])): r for r in csv.DictReader(open(H / "binding-mass-residuals.csv")) if r["term_coul"]}
Qa = [r for r in csv.DictReader(open(H / "qalpha-residuals.csv"))]
raw = {a: json.loads(((H.parent / "deformation_stiffness") if a != "D0" else H).joinpath(f"t13-{a}-raw.json").read_text()) for a in ("D0", "Rm", "Fm")}
bm = {a: {tuple(map(int, k.split(","))): v for k, v in raw[a]["bmap"].items()} for a in raw}
out = {}
for a in raw:
    dlt = lambda k: bm[a][k] - bm["D0"][k]
    dB = lambda k: float(B[k]["dB_MeV"]) + dlt(k)
    dBp = lambda k: dB(k) + kC * float(B[k]["term_coul"]) + kS * float(B[k]["term_sym"])
    pb = []
    for r in Qa:
        z, n = int(r["Z"]), int(r["N"])
        if z == 82 and 108 <= n <= 122 and (z, n) in bm[a] and (z - 2, n - 2) in bm[a]:
            pb.append(float(r["dQ_MeV"]) + dlt((z - 2, n - 2)) + dlt((2, 2)) - dlt((z, n)))
    S = [dBp((82, n)) - 0.5 * (dBp((80, n)) + dBp((84, n))) for n in range(104, 125, 2) if all((z, n) in B for z in (80, 82, 84))]
    reg = lambda zl, zh, nl, nh: st.median([dB(k) for k in B if zl <= k[0] <= zh and nl <= k[1] <= nh])
    out[a] = {k: raw[a][k] for k in ("binding_2548_median_pct", "qalpha_1051_median_pct", "qbeta_1009_canonical_median_pct")}
    out[a].update({"Pb_N108_122_median_dQ_MeV": st.median(pb), "spike_S_median_MeV": st.median(S),
                   "rare_earth_Z62_70_N90_104_median_dB": reg(62, 70, 90, 104), "actinide_Z90_96_N140_150_median_dB": reg(90, 96, 140, 150)})
(H / "../deformation_stiffness/t18-at-beta-min.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
