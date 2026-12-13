"""Neutrino seesaw exponent sensitivity (S7, bean qou-qydm).

Preregistration: docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md
Scope-(a) diagnostic. Measured values appear only as COMPARISON columns.
All arithmetic in mpmath (no float64 computation).

Inputs are read from the committed witness of the Weinberg-locked seesaw probe
(`computations/standard_model/seesaw-pmns-weinberg-lock.witness.json`): M_Z(q0),
the Koide-derived m_tau(q0) (conditional, as the paper uses it), and that witness's own
recorded comparison boundary (NuFIT 6.0). Deviation from the preregistration: the
preregistration named the measured m_tau; the paper's arm uses m_tau(q0), so this probe
does too. The two differ by 0.002 percent and no prediction depends on it.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402
from mpmath import mpf  # noqa: E402

from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json, file_content_hash, q0_stamped  # noqa: E402

mp.mp.dps = 60
SRC = ROOT / "computations" / "standard_model" / "seesaw-pmns-weinberg-lock.witness.json"
OUT = Path(__file__).with_name("neutrino-seesaw-exponent-sensitivity.witness.json")


def main() -> dict:
    src = json.loads(SRC.read_text())
    cal = src["data"]["calibration_and_weinberg_locked_scales"]
    cmp_ = src["data"]["comparison_boundary_inputs"]
    q0 = mpf(Q_50_DIGIT_STR)
    h0 = q0 - 1 / q0
    mz = mpf(cal["MZ_qou_GeV_85dps"])
    m_tau = mpf(cal["m_tau_qou_koide_MeV_85dps"]) / 1000
    sqrt_dm31 = mp.sqrt(mpf(cmp_["nufit60_dm31_sq_no_ev2"])) / mpf(10) ** 9
    ratio_21_31 = mp.sqrt(mpf(cmp_["nufit60_dm21_sq_ev2"]) / mpf(cmp_["nufit60_dm31_sq_no_ev2"]))
    m_d = mp.sqrt(q0) * m_tau

    rows_k = []
    for k in range(6, 21, 2):
        mr = mz * (q0 ** 2 - 1) ** (-k)
        mnu3 = m_d ** 2 / mr
        rows_k.append({"k": k, "M_R_GeV": mp.nstr(mr, 8),
                       "m_nu3_eV": mp.nstr(mnu3 * mpf(10) ** 9, 6),
                       "ratio_to_measured": mp.nstr(mnu3 / sqrt_dm31, 6)})
    rows_c = []
    for c in range(1, 9):
        r = c * h0 ** 2
        rows_c.append({"c": c, "c_h0_sq": mp.nstr(r, 8),
                       "rel_to_measured": mp.nstr(r / ratio_21_31 - 1, 6)})
    near_k = [r["k"] for r in rows_k if mpf(1) / 3 <= mpf(r["ratio_to_measured"]) <= 3]
    near_c = [r["c"] for r in rows_c if abs(mpf(r["rel_to_measured"])) < mpf("0.05")]
    out = {
        "description": "Neutrino seesaw exponent sensitivity: how much of the conditional seesaw scale "
                       "rides on the discrete hop exponent k and the integer c in c*h0^2 (scope-(a)).",
        "preregistration": "docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md",
        "scriptFile": "computations/probes/sm_closure/neutrino_seesaw_exponent_sensitivity_probe.py",
        "scriptHash": file_content_hash(Path(__file__)),
        "inputs": {"seesaw-pmns-weinberg-lock.witness.json": file_content_hash(SRC)},
        "h0": mp.nstr(h0, 12),
        "adjacent_even_k_factor": mp.nstr((q0 ** 2 - 1) ** -2, 8),
        "k_within_factor_3": near_k, "c_within_5pct": near_c,
        "P1_holds": len(near_k) <= 1, "P2_holds": len(near_c) <= 1,
        "rows_k": rows_k, "rows_c": rows_c,
        "note": "comparison columns only; scope-(a); nothing wired",
    }
    atomic_write_json(OUT, q0_stamped(out, "proton"), indent=1)
    return out


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
