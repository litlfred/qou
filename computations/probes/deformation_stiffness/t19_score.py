"""T19 scoring (Addendum 1): headline medians and regional median dB per arm."""
import csv, json, statistics as st
from pathlib import Path
H = Path(__file__).resolve().parent
CSV = H.parent / "heavy_overbinding_macroscopic" / "binding-mass-residuals.csv"
BAME = {(int(r["Z"]), int(r["N"])): float(r["B_AME_MeV"]) for r in csv.DictReader(open(CSV))}
arms = ("K0", "K2", "KS", "K2S")
raw = {a: json.loads((H / f"t19-{a}-raw.json").read_text()) for a in arms}
out = {}
for a in arms:
    bm = {tuple(map(int, k.split(","))): v for k, v in raw[a]["bmap"].items()}
    dB = {k: bm[k] - BAME[k] for k in bm if k in BAME}
    reg = lambda zl, zh, nl, nh: st.median([v for k, v in dB.items() if zl <= k[0] <= zh and nl <= k[1] <= nh])
    out[a] = {k: raw[a][k] for k in ("f", "binding_2548_median_pct", "qalpha_1051_median_pct", "qbeta_1009_canonical_median_pct")}
    out[a].update({"rare_earth_Z62_70_N90_104_median_dB_MeV": reg(62, 70, 90, 104),
                   "actinide_Z90_96_N140_150_median_dB_MeV": reg(90, 96, 140, 150),
                   "heavy_A_ge_150_median_dB_MeV": st.median([v for k, v in dB.items() if sum(k) >= 150])})
(H / "t19-bw-arms.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
