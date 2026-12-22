"""Neutrino seesaw exponent sensitivity (S7, bean qou-qydm).

Preregistration: docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md
Scope-(a) diagnostic. Measured values appear only as COMPARISON columns.
Exact (owner 2026-12-18, "exact where possible"): every input is the exact rational its
decimal string prints; m_nu3 = q0 m_tau^2 / M_R is rational (sqrt(q0) enters squared); the
two measured square roots are bracketed by certified rational cuts and only printed from
them; the window tests are decided on exact squares. No float, no fixed working precision.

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

from fractions import Fraction  # noqa: E402

from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json, file_content_hash, q0_stamped  # noqa: E402

sys.path.insert(0, str(Path(__file__).resolve().parent))
from exact_cuts import frac, nstr, sqrt_cut  # noqa: E402
SRC = ROOT / "computations" / "standard_model" / "seesaw-pmns-weinberg-lock.witness.json"
OUT = Path(__file__).with_name("neutrino-seesaw-exponent-sensitivity.witness.json")


def main() -> dict:
    src = json.loads(SRC.read_text())
    cal = src["data"]["calibration_and_weinberg_locked_scales"]
    cmp_ = src["data"]["comparison_boundary_inputs"]
    q0 = frac(Q_50_DIGIT_STR)
    h0 = q0 - 1 / q0
    mz = frac(cal["MZ_qou_GeV_85dps"])
    m_tau = frac(cal["m_tau_qou_koide_MeV_85dps"]) / 1000
    dm31 = frac(cmp_["nufit60_dm31_sq_no_ev2"])          # eV^2
    dm21 = frac(cmp_["nufit60_dm21_sq_ev2"])             # eV^2
    ratio_sq_21_31 = dm21 / dm31                          # (sqrt(dm21/dm31))^2, exact
    m_d_sq = q0 * m_tau ** 2                              # (sqrt(q0) m_tau)^2, exact

    def over_sqrt_str(x: Fraction, sq: Fraction, n: int) -> str:
        """x / sqrt(sq), x > 0, printed from a certified cut of sqrt(sq) (output only)."""
        lo, _ = sqrt_cut(sq, n + 40)
        return nstr(x / lo, n)

    rows_k, near_k = [], []
    for k in range(6, 21, 2):
        mr = mz / (q0 ** 2 - 1) ** k
        mnu3 = m_d_sq / mr                                # GeV
        mnu3_ev = mnu3 * 10 ** 9
        r_sq = mnu3_ev ** 2 / dm31                        # (m_nu3 / sqrt(dm31))^2, exact
        rows_k.append({"k": k, "M_R_GeV": nstr(mr, 8),
                       "m_nu3_eV": nstr(mnu3_ev, 6),
                       "ratio_to_measured": over_sqrt_str(mnu3_ev, dm31, 6)})
        if Fraction(1, 9) <= r_sq <= 9:                   # 1/3 <= ratio <= 3
            near_k.append(k)
    rows_c, near_c = [], []
    for c in range(1, 9):
        r = c * h0 ** 2
        rel_sq = r ** 2 / ratio_sq_21_31                  # (r / sqrt(dm21/dm31))^2, exact
        lo, _ = sqrt_cut(ratio_sq_21_31, 46)
        rows_c.append({"c": c, "c_h0_sq": nstr(r, 8),
                       "rel_to_measured": nstr(r / lo - 1, 6)})
        if Fraction(95, 100) ** 2 < rel_sq < Fraction(105, 100) ** 2:   # |r/ratio - 1| < 0.05
            near_c.append(c)
    out = {
        "description": "Neutrino seesaw exponent sensitivity: how much of the conditional seesaw scale "
                       "rides on the discrete hop exponent k and the integer c in c*h0^2 (scope-(a)).",
        "preregistration": "docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md",
        "scriptFile": "computations/probes/sm_closure/neutrino_seesaw_exponent_sensitivity_probe.py",
        "scriptHash": file_content_hash(Path(__file__)),
        "inputs": {"seesaw-pmns-weinberg-lock.witness.json": file_content_hash(SRC)},
        "h0": nstr(h0, 12),
        "adjacent_even_k_factor": nstr(1 / (q0 ** 2 - 1) ** 2, 8),
        "k_within_factor_3": near_k, "c_within_5pct": near_c,
        "P1_holds": len(near_k) <= 1, "P2_holds": len(near_c) <= 1,
        "rows_k": rows_k, "rows_c": rows_c,
        "note": "comparison columns only; scope-(a); nothing wired",
    }
    atomic_write_json(OUT, q0_stamped(out, "proton"), indent=1)
    return out


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
