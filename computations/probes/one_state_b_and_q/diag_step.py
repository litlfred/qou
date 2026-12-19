#!/usr/bin/env python3
"""Post-hoc diagnostic (NOT preregistered, no bar): where the beta- step error of each state comes from.
Mean over the scored transitions of each additive piece of Delta B = B(Z+1,N-1) - B(Z,N), and the same
step with the production (corpus) Coulomb in place of the site-sum Coulomb. Scope (a)."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import score as SC  # noqa: E402
mp, F, KEYS, AME, SHELL, OD = SC.mp, SC.F, SC.KEYS, SC.AME, SC.SHELL, SC.OD
EC = {(int(r["A"]), int(r["Z"])): mp.mpf(r["E_C_corpus_MeV"] or 0) for r in SC.MT["rows"] if r.get("B_pred_MeV") is not None}
S = {n: {x: mp.mpf(SC.SS[f"{x[0]},{x[1]}"][n]) for x in KEYS} for n in ("G", "E", "H")}
if SC.TH: S["T"] = {x: mp.mpf(SC.TH[f"{x[0]},{x[1]}"]["T"]) for x in KEYS}
out = {}
for n, Sx in S.items():
    pc = {}
    for x in KEYS:
        d = F[x]; Z, N = x[1], x[0] - x[1]
        pre = d["rest"] + d["oct"] + Sx[x] - d["ecv"]; sh = SHELL.delta_b(Z, N, pre); SC.set_compute_dps(OD.WORK_DPS)
        pre_c = pre + d["ecv"] - EC[x]; sh_c = SHELL.delta_b(Z, N, pre_c); SC.set_compute_dps(OD.WORK_DPS)
        pc[x] = {"strong": Sx[x], "coul_site": -d["ecv"], "shell": sh, "ladder": -d["lad"], "rest_oct": d["rest"] + d["oct"],
                 "B_corpusC": pre_c + sh_c - d["lad"]}
    steps = {k: [] for k in ("strong", "coul_site", "shell", "ladder", "rest_oct", "AME")}
    errc = []
    for t in SC.TR:
        p, q = (t["A"], t["Z"]), (t["A"], t["Z"] + 1)
        for k in ("strong", "coul_site", "shell", "ladder", "rest_oct"): steps[k].append(pc[q][k] - pc[p][k])
        steps["AME"].append(AME[q] - AME[p])
        errc.append(abs((pc[q]["B_corpusC"] - pc[p]["B_corpusC"]) - (AME[q] - AME[p])) / mp.mpf(t["Q_AME"]))
    out[n] = {"mean_step_MeV": {k: mp.nstr(SC.mean(v), 5) for k, v in steps.items()},
              "Qb_median_rel_pct_with_corpus_Coulomb": mp.nstr(100 * SC.med(errc), 5)}
    print(n, json.dumps(out[n]), flush=True)
(HERE / "diag-step.json").write_text(json.dumps(out, indent=1) + "\n")
