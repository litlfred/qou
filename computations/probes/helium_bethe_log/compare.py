#!/usr/bin/env python3
"""Comparison only (never an input to a proof or to bethe.py): the witness against literature.

Literature values are labelled inputs of this comparison and appear nowhere else in the probe.
Check 1 (gate) uses the hydrogenic value; prediction 4 is evaluated only if the helium run
exists, which happens only after checks 1-3 pass.
"""
import json
import os

import mpmath as mp

mp.mp.dps = 50
HERE = os.path.dirname(os.path.abspath(__file__))

# --- labelled literature inputs (comparison only) ---
LNK0_H1S = mp.mpf("2.984128556")      # hydrogen 1s, units Z^2 Ry (Drake & Swainson 1990)
LNK0_HE = mp.mpf("4.370160")          # helium 1^1S (Drake & Goldman 1999; Korobov 2019)
Z = 2
TOL_CHECK1 = mp.mpf("1e-3")
TOL_PRED4 = mp.mpf("0.02")
TOL_PRED5 = mp.mpf("0.05")

wit = json.load(open(os.path.join(HERE, "helium-bethe-log.witness.json")))
ref1 = LNK0_H1S + mp.log(Z * Z)
out = {"comparison_only": True,
       "inputs": {"ln_k0_hydrogen_1s": str(LNK0_H1S), "ln_k0_helium": str(LNK0_HE)},
       "check1_reference_Z2": mp.nstr(ref1, 12), "check1": []}
for r in wit["check1_one_electron_preregistered_sets"]:
    gap = mp.mpf(r["ln_k0_Ry"]) - ref1
    out["check1"].append({"K_sets": r["K_sets"], "ln_k0_Ry": r["ln_k0_Ry"][:14],
                          "gap": mp.nstr(gap, 6), "pass": bool(abs(gap) < TOL_CHECK1)})
largest = max(out["check1"], key=lambda x: x["K_sets"])
out["check1_pass_at_largest_basis"] = largest["pass"]
out["diagnostic_beyond_preregistered_K"] = [
    {"K_sets": r["K_sets"], "omega_p": r["omega_p"],
     "gap": mp.nstr(mp.mpf(r["ln_k0_Ry"]) - ref1, 6)}
    for r in wit["diagnostic_beyond_preregistered_K"]["rows"]]

hel = os.path.join(HERE, "helium-bethe-log.helium.json")
if os.path.exists(hel):
    rows = json.load(open(hel))["helium"]
    rows.sort(key=lambda x: x["K_sets"])
    lnk = [mp.mpf(x["ln_k0_Ry"]) for x in rows]
    out["prediction4"] = {"ln_k0": mp.nstr(lnk[-1], 10), "gap": mp.nstr(lnk[-1] - LNK0_HE, 6),
                          "pass": bool(abs(lnk[-1] - LNK0_HE) < TOL_PRED4)}
    out["prediction5"] = {"change": mp.nstr(lnk[-1] - lnk[-2], 6),
                          "pass": bool(abs(lnk[-1] - lnk[-2]) < TOL_PRED5)}
else:
    out["prediction4"] = out["prediction5"] = "not evaluated: helium run not made (check 1 failed)"

print(json.dumps(out, indent=1))
json.dump(out, open(os.path.join(HERE, "comparison.json"), "w"), indent=1)
