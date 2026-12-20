"""Corpus chiral-OPE tensor symmetry stiffness on top of readout + Pauli ladder (PREREGISTRATION.md Addendum 13).

B13 = B9 - a_T (N - Z)^2 / A, with B9 from pauli-ladder-readout (Addendum 9) and a_T read from
computations/probes/bulk_coefficients_derived/tensor.json (chiral_ope_derived, reading U primary, D diagnostic).

    python3 -u tensor_stiffness_readout_probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import mp, fmt, set_compute_dps  # noqa: E402
from isobar_coulomb_probe import ols3  # noqa: E402
from pauli_ladder_readout_probe import BANDS, ladder_coeff, fr  # noqa: E402


def mid(s: str):
    s = s.strip()
    if s.startswith("["):
        s = s[1:].split("+/-")[0]
    return mp.mpf(s)


def main():
    set_compute_dps(base.COMPUTE_DPS)
    t = json.loads((HERE.parent / "bulk_coefficients_derived/tensor.json").read_text())["chiral_ope_derived"]
    a_t = {"U": mp.mpf(t["a_T_chiral_ope_U_R40_midpoint_85dps"]), "D": mid(t["a_T_chiral_ope_reading_D_MeV"])}
    pl = json.loads((HERE / "pauli-ladder-readout.witness.json").read_text())
    eps_f = mp.mpf(pl["eps_F_MeV"])
    iso = json.loads((HERE / "isobar-coulomb.witness.json").read_text())
    rows = [{k: (mp.mpf(v) if k.endswith("_MeV") else v) for k, v in r.items()} for r in iso["rows"]]
    for r in rows:
        r["A"] = r["Z"] + r["N"]
        r["L"] = eps_f * fr(ladder_coeff(r["N"], r["Z"]))
        r["x"] = mp.mpf((r["N"] - r["Z"]) ** 2) / r["A"]
    isobars = sorted({r["A"] for r in rows})
    result = {}
    for reading, at in a_t.items():
        isobar = {}
        for arm in ("P", "G"):
            out = {}
            for tag, sub in (("B9", 0), ("B13", 1)):
                asy, kap = [], []
                for a in isobars:
                    sel = [r for r in rows if r["A"] == a]
                    y = [r["B_AME_MeV"] - (r["B_" + arm + "_MeV"] - r["L"] - sub * at * r["x"]) for r in sel]
                    _c0, k, ka = ols3(y, [r["E_C_MeV"] for r in sel], [r["x"] for r in sel])
                    asy.append(ka)
                    kap.append(k)
                out[tag] = {"mean_asym_coeff_MeV": fmt(mp.fsum(asy) / len(asy), 6),
                            "mean_kappa": fmt(mp.fsum(kap) / len(kap), 6)}
            shift = mp.mpf(out["B13"]["mean_asym_coeff_MeV"]) - mp.mpf(out["B9"]["mean_asym_coeff_MeV"])
            c13 = mp.mpf(out["B13"]["mean_asym_coeff_MeV"])
            out["P1_shift_MeV"] = fmt(shift, 6)
            out["P1_pass"] = bool(abs(shift - at) <= mp.mpf("0.5"))
            out["verdict"] = "CLOSES" if abs(c13) <= 2 else "PARTLY CLOSES" if abs(c13) <= 6 else "DOES NOT CLOSE"
            isobar[arm] = out
        resc = json.loads((HERE / "ground-state-exact-maximum-rescore.witness.json").read_text())["rows"]
        bands = {}
        for r in resc:
            z, n = r["Z"], r["N"]
            a = z + n
            b, be = mp.mpf(r["B_best_MeV"]), mp.mpf(r["B_AME_MeV"])
            b9 = b - eps_f * fr(ladder_coeff(n, z))
            b13 = b9 - at * mp.mpf((n - z) ** 2) / a
            for name, lo, hi in BANDS:
                if lo <= a <= hi:
                    bands.setdefault(name, []).append(((b9 - be) / be, (b13 - be) / be))
        bo = {}
        for name, v in bands.items():
            k = len(v)
            bo[name] = {"count": k,
                        "B9_mean_abs_pct": fmt(100 * mp.fsum(abs(x[0]) for x in v) / k, 6),
                        "B13_mean_abs_pct": fmt(100 * mp.fsum(abs(x[1]) for x in v) / k, 6),
                        "B9_signed_pct": fmt(100 * mp.fsum(x[0] for x in v) / k, 6),
                        "B13_signed_pct": fmt(100 * mp.fsum(x[1] for x in v) / k, 6)}
        result[reading] = {"a_T_MeV": fmt(at, 30), "isobar": isobar, "bands": bo,
                           "role": "primary" if reading == "U" else "diagnostic (not scored)"}
        print(reading, json.dumps(result[reading], indent=1), flush=True)
    out = {"schema": "tensor-stiffness-readout-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 13)",
           "source_term": "computations/probes/bulk_coefficients_derived/tensor.json chiral_ope_derived; "
                          "Lean QOU ChiralOpeFccTensorSymmetryStiffness (sorry-free)",
           "q0Anchor": iso["q0Anchor"], "q0Value": iso["q0Value"], "readings": result}
    (HERE / "tensor-stiffness-readout.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
