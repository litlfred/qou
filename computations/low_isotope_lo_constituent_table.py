#!/usr/bin/env python3
"""Leading-order constituent table for p, n, D, T, 3He, 4He (bean qou-rmn7).

Witnesses the numbers in the content block
``observations/recomputed-low-isotope-mass-table-table2-data``. That table
had no producer: its literals were typed. They were CODATA 2018 values,
except the alpha-particle mass (3727.379378 MeV), which matches no CODATA
edition (2018 gives 3727.3794066, 2022 gives 3727.3794118).

What the table computes. The "LO" column is the plain constituent sum
Z * m_p + N * m_n of the CODATA nucleon masses. The "CODATA" column is the
CODATA nuclear mass. Delta is their difference, which is the binding energy
of the nucleus; rel err is Delta over the CODATA mass. No framework input
(q0, a braid word, a trace) enters, so nothing here is a prediction: the
p and n rows are the two anchors and the other rows are arithmetic on
measured values. The table's own caption already says so.

All inputs are read from the committed NIST CODATA 2022 table through
``qou_substrate.codata``; nothing is typed. Arithmetic is mpmath at the
package compute precision.

Usage:
    python3 computations/low_isotope_lo_constituent_table.py

Output:
    computations/low-isotope-lo-constituent-table.witness.json
"""
from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))

from mpmath import mp  # noqa: E402

from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()  # package default (70)

# (row label, Z, N, CODATA quantity name, or None for the two anchors)
ROWS = [
    ("p", 1, 0, None),
    ("n", 0, 1, None),
    ("D", 1, 1, "deuteron mass energy equivalent in MeV"),
    ("T", 1, 2, "triton mass energy equivalent in MeV"),
    ("3He", 2, 1, "helion mass energy equivalent in MeV"),
    ("4He", 2, 2, "alpha particle mass energy equivalent in MeV"),
]


def main() -> int:
    m_p = codata("proton mass energy equivalent in MeV").value
    m_n = codata("neutron mass energy equivalent in MeV").value

    wb = WitnessBuilder("low-isotope-lo-constituent-table", output_dir=_HERE)
    wb.set_description(
        "Leading-order constituent sums Z*m_p + N*m_n against CODATA 2022 "
        "nuclear masses for p, n, D, T, 3He, 4He; Delta = binding energy. "
        "Witnesses table tbl:recomputed-low-isotope-mass-table-table2-data "
        "(bean qou-rmn7)."
    )
    wb.set_content_block("tbl:recomputed-low-isotope-mass-table-table2-data")
    wb.add_parameter("codata_edition", "CODATA 2022 (NIST allascii.txt)")

    rows = []
    for label, Z, N, qty in ROWS:
        m_lo = Z * m_p + N * m_n
        m_ref = m_lo if qty is None else codata(qty).value
        delta = m_lo - m_ref
        rel_pct = 100 * delta / m_ref
        rows.append({
            "atom": label,
            "Z": Z,
            "N": N,
            "codata_quantity": qty or ("proton" if Z else "neutron")
            + " mass energy equivalent in MeV (anchor)",
            "m_lo_MeV": mp.nstr(m_lo, 15),
            "m_codata_MeV": mp.nstr(m_ref, 15),
            "delta_MeV": mp.nstr(delta, 15),
            "rel_err_pct": mp.nstr(rel_pct, 15),
        })
        # Delta is the binding energy by construction; check the sign and
        # that the anchors are exact.
        if qty is None:
            wb.add_assertion(f"{label}_anchor_delta_zero", mp.nstr(delta, 15), "0", "0")
        else:
            wb.add_assertion(f"{label}_binding_positive", "1" if delta > 0 else "0", "1", "0")

    wb.add_data("rows", rows)
    out = wb.save({
        "q0Anchor": "independent",
        "q0AnchorReason": "no q0 enters: constituent sums and CODATA masses only (qou-rmn7)",
    })
    for r in rows:
        print(r["atom"], r["m_lo_MeV"], r["m_codata_MeV"], r["delta_MeV"], r["rel_err_pct"])
    print("witness ->", out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
