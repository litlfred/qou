#!/usr/bin/env python3
"""Comparison only (never an input to a proof): helium ionisation energy from the witness,
against NIST. Measured/CODATA values are labelled inputs of this comparison."""
import json
import mpmath as mp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

mp.mp.dps = 30
# --- labelled measured inputs (comparison only) ---
ALPHA = 1 / mp.mpf(_codata_value("inverse fine-structure constant"))  # CODATA 2022
HARTREE_CM = mp.mpf(_codata_value("hartree-inverse meter relationship")) / 100  # 2 R_inf, CODATA 2022, cm^-1
EPS = 1 / mp.mpf(_codata_value("alpha particle-electron mass ratio"))  # m_e / m_alpha, CODATA 2022
IE_MEAS_CM = mp.mpf("198310.66637")          # 4He 1^1S ionisation energy, NIST ASD (Kandula et al. 2010)
Z = 2

wit = json.load(open("helium-breit-pauli.witness.json"))
rows = []
for r in wit["results"]:
    g = {k: mp.mpf(v) for k, v in r.items() if k not in ("omega", "zeta")}
    mu = EPS / (1 + EPS)
    E_inf = g["E"]
    E_mass = (E_inf + mu * g["p1p2"]) / (1 + EPS)
    E_ion_mass = -mp.mpf(Z * Z) / 2 / (1 + EPS)
    coul = -mp.mpf(1) / 4 * g["P4_1"] + mp.pi * Z * g["delta_r1"] - mp.pi * g["delta_r12"]
    breit = 2 * mp.pi * g["delta_r12"] - g["orbit_orbit_kernel"] / 2
    ion_rel = -mp.mpf(Z) ** 4 / 8
    ie = {}
    ie["nonrel_inf"] = (-mp.mpf(Z * Z) / 2 - E_inf)
    ie["+mass"] = (E_ion_mass - E_mass)
    ie["+mass+coulomb_a2"] = ie["+mass"] + ALPHA ** 2 * (ion_rel - coul)
    ie["+mass+coulomb_a2+breit"] = ie["+mass+coulomb_a2"] - ALPHA ** 2 * breit
    row = {"omega": r["omega"], "alpha2_coulomb_part": mp.nstr(coul, 12),
           "alpha2_breit_part": mp.nstr(breit, 12), "alpha2_total": mp.nstr(coul + breit, 12)}
    for k, v in ie.items():
        row["IE_cm_" + k] = mp.nstr(v * HARTREE_CM, 12)
        row["gap_cm_" + k] = mp.nstr(v * HARTREE_CM - IE_MEAS_CM, 6)
    rows.append(row)
    print(json.dumps(row, indent=1, default=_mpf_strict_json_default))
json.dump({"comparison_only": True, "inputs": {"alpha": "CODATA 2022", "hartree_cm": "CODATA 2022",
           "me_over_malpha": "CODATA 2022", "IE_measured_cm": str(IE_MEAS_CM)}, "rows": rows},
          open("comparison.json", "w"), indent=1, default=_mpf_strict_json_default)
