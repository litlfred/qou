#!/usr/bin/env python3
"""D18: odd-even signature carried by the production binding's smooth curvature (qou-r6r0).

S(x) = mean Delta3(even centre) - mean Delta3(odd centre),
Delta3(x) = (-1)^x [2B(x) - B(x-1) - B(x+1)] / 2, along N (fixed Z) and along Z (fixed N).
Applied to production B_pred (strong part B_pred + C and Coulomb part -C separately) from
computations/mass-table-comprehensive.witness.json. D17's eps/2 is read from its witness.
AME2020 is the comparison boundary only. No fit, no pairing term. All arithmetic mpmath.
Preregistration: PREREGISTRATION.md (P29-P32), committed before this script ran.
"""
from __future__ import annotations
import json
from pathlib import Path
import sys
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(50)
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

BANDS = ((17, 56), (57, 150), (151, 300))
W = json.loads((ROOT / "computations" / "mass-table-comprehensive.witness.json").read_text(), parse_float=str)
D17 = json.loads((ROOT / "computations" / "probes" / "shell_coulomb_attribution" /
                  "shell-coulomb-attribution-oes-level-spacing.witness.json").read_text())["data"]
AME = json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]

ame = {(int(e["Z"]), int(e["A"]) - int(e["Z"])): mpf(str(e["binding_energy_total_keV"])) / 1000
       for e in AME if not e.get("binding_energy_per_A_estimated")
       and e.get("binding_energy_total_keV") is not None}
strong, coul = {}, {}
for r in W["data"]["rows"]:
    if not r.get("B_pred_MeV") or r.get("E_C_corpus_MeV") is None:
        continue
    c = mpf(str(r["E_C_corpus_MeV"]))
    strong[(r["Z"], r["N"])] = mpf(str(r["B_pred_MeV"])) + c
    coul[(r["Z"], r["N"])] = -c


def delta3(B, Z, N, along):
    k = [(Z, N + d) if along == "N" else (Z + d, N) for d in (-1, 0, 1)]
    if not all(x in B for x in k):
        return None
    x = N if along == "N" else Z
    return (-1) ** x * (2 * B[k[1]] - B[k[0]] - B[k[2]]) / 2


def mean(v):
    return sum(v) / len(v)


def signature(B, lo, hi, along, centres):
    ev, od = [], []
    for (Z, N) in centres:
        if not lo <= Z + N <= hi:
            continue
        d = delta3(B, Z, N, along)
        if d is None:
            continue
        x = N if along == "N" else Z
        (ev if x % 2 == 0 else od).append(d)
    return mean(ev) - mean(od), len(ev) + len(od)


def main():
    # Model arms use only centres where all three AME neighbours exist too, so the model and
    # AME signatures are measured on one set of nuclides.
    both = {k for k in ame if k in strong}
    pred = {k: strong[k] + coul[k] for k in both}
    out, checks = {}, {}
    for lo, hi in BANDS:
        row = {}
        for along in ("N", "Z"):
            sa, n = signature({k: ame[k] for k in both}, lo, hi, along, both)
            ss, _ = signature({k: strong[k] for k in both}, lo, hi, along, both)
            sc, _ = signature({k: coul[k] for k in both}, lo, hi, along, both)
            sm, _ = signature(pred, lo, hi, along, both)
            row.update({f"ame_{along}": sa, f"strong_{along}": ss, f"coulomb_{along}": sc,
                        f"model_{along}": sm, f"n_{along}": n})
        eps = mpf(D17[f"A{lo}-{hi}"]["model_half_gap_mean_MeV"])
        row["eps_half_D17"] = eps
        row["model_mean"] = (row["model_N"] + row["model_Z"]) / 2
        row["ame_mean"] = (row["ame_N"] + row["ame_Z"]) / 2
        row["sum_eps_model"] = eps + row["model_mean"]
        row["sum_over_ame"] = row["sum_eps_model"] / row["ame_mean"]
        row["sum_N_over_ame_N"] = (eps + row["model_N"]) / row["ame_N"]
        row["sum_Z_over_ame_Z"] = (eps + row["model_Z"]) / row["ame_Z"]
        row["model_ZminusN"] = row["model_Z"] - row["model_N"]
        row["ame_ZminusN"] = row["ame_Z"] - row["ame_N"]
        out[f"A{lo}-{hi}"] = row
        print(lo, hi, {k: (mp.nstr(v, 5) if not isinstance(v, int) else v) for k, v in row.items()})
    a = out["A17-56"]
    checks["P29"] = mpf("0.40") <= a["model_mean"] <= mpf("0.90")
    checks["P30"] = abs(a["sum_over_ame"] - 1) <= mpf("0.20")
    checks["P31"] = a["coulomb_Z"] > 0 and abs(a["model_ZminusN"] / a["ame_ZminusN"] - 1) <= mpf("0.40")
    checks["P32"] = all(abs(out[b]["sum_over_ame"] - 1) <= mpf("0.30") for b in ("A57-150", "A151-300"))
    print("predictions", checks)
    w = WitnessBuilder("light-band-oes-smooth-curvature", engine="mpmath")
    w.set_description("D18: odd-even signature of the production binding's smooth curvature "
                      "(bond symmetry part + corpus Coulomb) added to D17 eps/2, against AME2020; "
                      "nothing wired.")
    for b, row in out.items():
        w.add_data(b, {k: (v if isinstance(v, int) else fmt(v, 12)) for k, v in row.items()})
    for k, v in checks.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md")
    w.save({"q0Anchor": "independent", "q0AnchorReason": "exact/symbolic computation; reads no q0 anchor"})


if __name__ == "__main__":
    main()
