#!/usr/bin/env python3
"""Comparison only (never an input to a proof or to bethe.py): the witness against literature.

Literature values are labelled inputs of this comparison and appear nowhere else in the probe.
v1 section: PREREGISTRATION.md; v2 section (key "v2"): PREREGISTRATION-v2.md.
Check 1 (gate) uses the hydrogenic value; prediction 4 is evaluated only if the helium run
exists, which happens only after checks 1-3 pass.
"""
import json
import os

import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

def main():
    with mp.workdps(50):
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

        # --- v2 (PREREGISTRATION-v2.md): checks 1-3 and predictions 4-5 ---------------------------
        v2p = os.path.join(HERE, "helium-bethe-log-v2.witness.json")
        if os.path.exists(v2p):
            w2 = json.load(open(v2p))
            v2 = {"check1": []}
            for r in w2.get("check1_v2_one_electron", []):
                gap = mp.mpf(r["ln_k0_Ry"]) - ref1
                v2["check1"].append({"rule": r["rule"], "n_basis": r["n_basis"],
                                     "ln_k0_Ry": r["ln_k0_Ry"][:14], "gap": mp.nstr(gap, 6),
                                     "certified": r["exact_certificates"]["all_certified"],
                                     "pass": bool(abs(gap) < TOL_CHECK1)})
            if "helium" in w2:
                # QOU-internal input of check 2 (not literature): <delta(r1)> of PR #14834, omega = 8
                bp = json.load(open(os.path.join(HERE, "..", "helium_breit_pauli",
                                                 "helium-breit-pauli.witness.json")))
                d1 = mp.mpf([x for x in bp["results"] if x["omega"] == 8][0]["delta_r1"])
                target2 = 2 * mp.pi * Z * 2 * d1
                rows = {r["rule"]: r for r in w2["helium"]}
                v2["check2_target_2piZ_sum_delta"] = mp.nstr(target2, 12)
                v2["helium"] = {}
                for name, r in rows.items():
                    den = mp.mpf(r["denominator_vector"])
                    fs = mp.mpf(r["oscillator_strength_sum"])
                    v2["helium"][name] = {
                        "n_basis": r["n_basis"], "ln_k0_Ry": r["ln_k0_Ry"][:16],
                        "numerator_z": r["numerator_z"][:20], "denominator_z": r["denominator_z"][:20],
                        "all_certified": r["exact_certificates"]["all_certified"],
                        "precision_check": r["precision_check"]["pass"],
                        "check2_rel_dev": mp.nstr(den / target2 - 1, 6),
                        "check2_pass": bool(abs(den / target2 - 1) < mp.mpf("0.01")),
                        "check3_f_sum": mp.nstr(fs, 12),
                        "check3_pass": bool(abs(fs / 2 - 1) < mp.mpf("0.01"))}
                ok = all(h["check2_pass"] and h["check3_pass"] for h in v2["helium"].values())
                v2["checks_2_3_pass"] = ok
                if ok and "main" in rows and "comparison" in rows:
                    lm, lc = mp.mpf(rows["main"]["ln_k0_Ry"]), mp.mpf(rows["comparison"]["ln_k0_Ry"])
                    v2["prediction4"] = {"ln_k0_main": mp.nstr(lm, 10), "gap": mp.nstr(lm - LNK0_HE, 6),
                                         "pass": bool(abs(lm - LNK0_HE) < TOL_PRED4)}
                    v2["prediction5"] = {"change_comparison_to_main": mp.nstr(lm - lc, 6),
                                         "pass": bool(abs(lm - lc) < TOL_PRED5)}
                else:
                    v2["prediction4"] = v2["prediction5"] = "not evaluated: check 2 or 3 failed"
            out["v2"] = v2

        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
        json.dump(out, open(os.path.join(HERE, "comparison.json"), "w"), indent=1, default=_mpf_strict_json_default)


if __name__ == "__main__":
    main()
