#!/usr/bin/env python3
"""Per-channel neutron-proton normal-form differences (bean qou-rmn7, table3).

Witnesses ``observations/recomputed-low-isotope-mass-table-table3-data``.
The parent remark (rem:recomputed-low-isotope-mass-table) fixes every input:

  Delta = (h^2/2) gamma - (h/2) sigma_0 - (h/2) sigma_1,   h = q0 - 1/q0,
  Markov trace: gamma -> 1, sigma_i -> z,  z = q0^3/(q0^2+1)  (convention D),
  E0 = m_e / (q0 (q0 - 1))  ("the order-zero scale E0", as the remark says),
  Form A column: the same Delta_i at z = 1.

The L_+, L_-, e^- channels cancel at single wrap and contribute 0.
q0 is the proton pin (q_parameter.Q_MP), m_e is CODATA 2022 via the registry.
mpmath at package compute precision; values are written as decimal strings.

Usage:  python3 computations/low_isotope_np_channel_table.py
Output: computations/low-isotope-np-channel-table.witness.json
"""
from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
sys.path.insert(0, str(_HERE / "substrate"))

from mpmath import mp  # noqa: E402

from qou_substrate.precision import COMPUTE_DPS  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.dps = COMPUTE_DPS

from q_parameter import Q_MP  # noqa: E402  proton pin
from codata_constants import M_E_MEV  # noqa: E402  CODATA 2022 registry


def S(x, n=30):
    return mp.nstr(x, n)


def main() -> int:
    q = mp.mpf(Q_MP)
    m_e = mp.mpf(str(M_E_MEV))
    h = q - 1 / q
    z = q ** 3 / (q ** 2 + 1)
    E0 = m_e / (q * (q - 1))

    d_gamma = h ** 2 / 2
    d_sigma = -h / 2
    channels = [
        ("gamma", 0, d_gamma, d_gamma),          # gamma -> 1
        ("sigma_0", 1, d_sigma, d_sigma * z),    # sigma_i -> z
        ("sigma_1", 1, d_sigma, d_sigma * z),
    ]
    rows = []
    for name, ell, d, tr in channels:
        rows.append({
            "channel": name, "ell": ell,
            "Delta_i": S(d), "markov_trace_zD": S(tr),
            "trM_times_E0_MeV": S(tr * E0), "formA_Delta_times_E0_MeV": S(d * E0),
        })
    rows.append({"channel": "L_+, L_-, e^-", "ell": ">=2", "Delta_i": "0",
                 "markov_trace_zD": "0", "trM_times_E0_MeV": "0",
                 "formA_Delta_times_E0_MeV": "0"})
    net_tr = d_gamma - h * z
    net_A = h * (h - 2) / 2
    net = {
        "markov_trace_zD": S(net_tr),
        "trM_times_E0_MeV": S(net_tr * E0),
        "abs_trM_times_E0_MeV": S(abs(net_tr * E0)),
        "formA_Delta": S(net_A),
        "formA_abs_times_E0_MeV": S(abs(net_A * E0)),
    }

    wb = WitnessBuilder("low-isotope-np-channel-table", output_dir=_HERE)
    wb.set_description(
        "Per-basis-channel n-p normal-form differences Delta_i, their Markov "
        "trace at z = q0^3/(q0^2+1), and the energies at the order-zero scale "
        "E0 = m_e/(q0(q0-1)); Form A (z = 1) column alongside. Witnesses "
        "tbl:recomputed-low-isotope-mass-table-table3-data (bean qou-rmn7)."
    )
    wb.set_content_block("tbl:recomputed-low-isotope-mass-table-table3-data")
    wb.add_parameter("q0", S(q, 40))
    wb.add_parameter("m_e_MeV", S(m_e))
    wb.add_parameter("h", S(h))
    wb.add_parameter("z_D", S(z))
    wb.add_parameter("E0_order_zero_MeV", S(E0))
    wb.add_data("rows", rows)
    wb.add_data("net", net)
    # Internal identity: the net trace equals the sum of the channel traces.
    wb.add_assertion("net_equals_channel_sum",
                     S(d_gamma + 2 * d_sigma * z - net_tr), "0", "1e-50")
    out = wb.save({"q0Anchor": "proton"})
    for r in rows:
        print(r)
    print("net", net)
    print("witness ->", out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
