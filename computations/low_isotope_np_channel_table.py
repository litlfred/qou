#!/usr/bin/env python3
"""Per-channel neutron-proton normal-form differences (bean qou-rmn7, table3).

Witnesses ``observations/recomputed-low-isotope-mass-table-table3-data``.
The parent remark (rem:recomputed-low-isotope-mass-table) fixes every input:

  Delta = (h^2/2) gamma - (h/2) sigma_0 - (h/2) sigma_1,   h = q0 - 1/q0,
  Markov trace: gamma -> 1, sigma_i -> z,  z = q0^3/(q0^2+1)  (convention D),
  E0 = m_e / (q0 (q0 - 1))  ("the order-zero scale E0", as the remark says),
  Form A column: the same Delta_i at z = 1.

The block now shows Delta split by H_3 character (partition rows), so both
splits are witnessed and must agree on the total. Characters on a generator:
chi_(3) = q, chi_(2,1) = q - 1/q (trace in the 2-dim rep), chi_(1,1,1) = -1/q.
Convention-D Markov weights: y_(3) = (q^4+1)/(q^2+1)^2,
y_(2,1) = q^2/(q^2+1)^2, y_(1,1,1) = 0.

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

from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()  # package default (70)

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

    # Partition (character) split of the same Delta.
    gen_char = {"(3)": q, "(2,1)": h, "(1,1,1)": -1 / q}
    dims = {"(3)": 1, "(2,1)": 2, "(1,1,1)": 1}
    y = {"(3)": (q ** 4 + 1) / (q ** 2 + 1) ** 2,
         "(2,1)": q ** 2 / (q ** 2 + 1) ** 2,
         "(1,1,1)": mp.mpf(0)}
    part_rows = []
    part_total = mp.mpf(0)
    chi = {}
    for lam in ("(3)", "(2,1)", "(1,1,1)"):
        chi[lam] = dims[lam] * d_gamma + 2 * d_sigma * gen_char[lam]
        part_total += y[lam] * chi[lam]
        part_rows.append({
            "lambda": lam, "y_lambda_zD": S(y[lam]),
            "chi_lambda_Delta": S(chi[lam]), "y_chi": S(y[lam] * chi[lam]),
            "y_chi_times_E0_MeV": S(y[lam] * chi[lam] * E0),
        })
    y_norm = sum(y[lam] * dims[lam] for lam in y)
    y_sigma = sum(y[lam] * gen_char[lam] for lam in y)

    wb = WitnessBuilder("low-isotope-np-channel-table", output_dir=_HERE)
    wb.set_description(
        "n-p normal-form difference Delta split two ways (basis channels and H_3 characters), the Markov "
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
    wb.add_data("partition_rows", part_rows)
    wb.add_data("partition_total", {"y_chi": S(part_total),
                                    "times_E0_MeV": S(part_total * E0)})
    wb.add_assertion("partition_total_equals_net",
                     S(part_total - net_tr), "0", "1e-50")
    wb.add_assertion("markov_weights_normalised", S(y_norm - 1), "0", "1e-50")
    wb.add_assertion("markov_trace_of_generator_is_zD",
                     S(y_sigma - z), "0", "1e-50")
    wb.add_assertion("chi_21_of_Delta_vanishes", S(chi["(2,1)"]), "0", "1e-50")
    for r in part_rows:
        print(r)
    out = wb.save({"q0Anchor": "proton"})
    for r in rows:
        print(r)
    print("net", net)
    print("witness ->", out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
