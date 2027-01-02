#!/usr/bin/env python3
"""q0_proton_pin_50_digit — the proton pin of q0, recorded as one witness field.

Owner card 2026-12-27 15:07Z (bean qou-a28x): a bare q_0 in the paper means the
proton pin, and the muon pin is written q_0^(mu). Blocks quote shared constants
by Liquid reference to one defining witness field
(folio/values/constant-sources.json). The muon pin already has one,
q-pinning-50-digit.derived_50_digit.q. This producer gives the proton pin one.

It reads the package constant `qou_substrate.constants.q_at()`, the proton-pinned
root that all compute uses by default (owner rulings 2026-08-07 and 2026-08-15 R2).
It does not solve anything itself, and it does not touch the anchor-defining
muon witness. Run from the repo root:

    PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python \
        python3 computations/q0_proton_pin_50_digit.py
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))

import mpmath as mp  # noqa: E402
from qou_substrate import constants as C  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

set_compute_dps()


def main() -> int:
    q = C.q_at()
    q_str = mp.nstr(q, 50, strip_zeros=False)
    hbar = (q - 1) / q
    agrees = q_str[:40] == C.Q_50_DIGIT_STR[:40]

    wb = WitnessBuilder("q0-proton-pin-50-digit", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Proton pin of the substrate parameter q0 to 50 digits, read from "
        "qou_substrate.constants.q_at(). Defining field for a bare q_0 in the paper "
        "(owner card 2026-12-27 15:07Z, bean qou-a28x). The muon pin q_0^(mu) is "
        "q-pinning-50-digit.derived_50_digit.q.")
    wb.add_data("q", q_str)
    wb.add_data("q_inv", mp.nstr(1 / q, 50, strip_zeros=False))
    wb.add_data("hbar_q", mp.nstr(hbar, 50, strip_zeros=False))
    wb.add_data("source", "qou_substrate.constants.q_at (proton pin, m_p/m_e)")
    wb.add_assertion("q_matches_package_Q_50_DIGIT_STR_to_40_digits",
                     1 if agrees else 0, 1, 0, source="qou_substrate.constants.Q_50_DIGIT_STR")
    print("q0 (proton) =", q_str)
    wb.save(extra={"q0Anchor": "proton",
                   "q0AnchorReason": "reads qou_substrate.constants.q_at, the proton pin"})
    return 0 if agrees else 1


if __name__ == "__main__":
    raise SystemExit(main())
