"""
missing_volume_cell_probe.py — which single kind of cell could supply both the bulk and the alpha-particle deficit.

Preregistered in PREREGISTRATION.md (same directory). Exploration only; exact rational counts, q at q₀ only for [2].
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
sys.path.insert(0, str(HERE.parent.parent / "substrate"))

import mpmath as mp

from _precision import set_compute_dps, fmt
from _li_2_q_util import load_q_50dps
from witness_base import WitnessBuilder

set_compute_dps(60)


def main() -> int:
    q, q_inv, _ = load_q_50dps()
    two_q = q + q_inv
    # deficits (diagnosis from the combined run): MeV per nucleon
    bulk_lo, bulk_hi = mp.mpf("0.32"), mp.mpf("0.36")
    alpha = (mp.mpf("28.30") - mp.mpf("26.65")) / 4
    # (bulk count per nucleon, bulk factor, alpha count per nucleon, alpha factor)
    cells = {
        "site": (Fr(1), 1, Fr(4, 4), 1),
        "edge": (Fr(6), 1 / two_q, Fr(6, 4), 1),
        "triangle": (Fr(8), mp.mpf(1) / 4, Fr(4, 4), 1),
        "tetrahedron": (Fr(2), mp.mpf(1) / 4, Fr(1, 4), 1),
        "hinge": (Fr(6), mp.mpf(1) / 4, Fr(0), 1),
        "octahedron": (Fr(1), mp.mpf(1) / 4, Fr(0), 1),
        "second_neighbour": (Fr(3), 1, Fr(0), 1),
    }
    wb = WitnessBuilder("missing-volume-cell-probe")
    wb.set_description("Weight a single kind of cell would need to supply the bulk deficit (0.32-0.36 MeV per nucleon) "
                       "and the alpha-particle deficit (1.65 MeV); preregistered, exploration only.")
    out = {}
    print(f"{'cell':<18}{'w bulk (MeV)':>22}{'w alpha (MeV)':>16}{'alpha/bulk':>12}")
    for name, (nb, fb, na, fa) in cells.items():
        mb = mp.mpf(nb.numerator) / nb.denominator * fb
        ma = mp.mpf(na.numerator) / na.denominator * fa
        wb_lo, wb_hi = bulk_lo / mb, bulk_hi / mb
        wa = alpha / ma if ma != 0 else None
        ratio = (wa / ((wb_lo + wb_hi) / 2)) if wa is not None else None
        out[name] = {"w_bulk_MeV": [fmt(wb_lo), fmt(wb_hi)], "w_alpha_MeV": fmt(wa) if wa is not None else "absent",
                     "alpha_over_bulk": fmt(ratio) if ratio is not None else "absent"}
        print(f"{name:<18}{float(wb_lo):>10.3f} – {float(wb_hi):<9.3f}"
              f"{(f'{float(wa):.3f}' if wa is not None else 'absent'):>16}"
              f"{(f'{float(ratio):.2f}' if ratio is not None else '—'):>12}")
    ratios = {k: (mp.mpf(v["alpha_over_bulk"]) if v["alpha_over_bulk"] != "absent" else None) for k, v in out.items()}
    absent = [k for k, r in ratios.items() if r is None]
    wb.add_assertion("P1: hinge, octahedron and second neighbour are absent from the alpha particle",
                     computed=int(set(absent) == {"hinge", "octahedron", "second_neighbour"}), expected=1, tolerance=0,
                     source="PREREGISTRATION.md prediction 1")
    wb.add_assertion("P2: edge, triangle and tetrahedron need an alpha weight over twice the bulk weight",
                     computed=int(all(ratios[k] > 2 for k in ("edge", "triangle", "tetrahedron"))), expected=1,
                     tolerance=0, source="PREREGISTRATION.md prediction 2")
    wb.add_assertion("P3: only a one-site term has weights within 25 percent",
                     computed=int(abs(ratios["site"] - 1) < mp.mpf("0.25")
                                  and all(abs(r - 1) >= mp.mpf("0.25") for k, r in ratios.items()
                                          if r is not None and k != "site")),
                     expected=1, tolerance=0, source="PREREGISTRATION.md prediction 3")
    wb.add_data("cells", out)
    wb.add_parameter("q0", fmt(q))
    wb.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
