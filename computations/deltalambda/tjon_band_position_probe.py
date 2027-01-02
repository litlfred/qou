#!/usr/bin/env python3
"""tjon_band_position_probe.py — where the model's (B_t, B_alpha) pairs sit
against the published Tjon band.  Bean qou-hjnx.

PREREGISTRATION (written and committed before the first run, 2026-12-19)
-------------------------------------------------------------------------
Source of the band: [platter2005tjon], Fig. 2, file
library/arxiv-nucl-th-0409040v2/source (tjonalpha2.ps, Grace 5.1.7).  The
band is drawn as two straight segments.  Their page coordinates are copied
from the PostScript below and are exact decimals; the axis map is read from
the same file's tick marks (x: 0.18 -> 7.5 MeV, 0.90 -> 9.0 MeV; y: 0.50 ->
20 MeV, 1.00 -> 35 MeV).  Check of the map: the figure's red experiment cross
(centre 0.65135, 0.77665) must map to B_t = 8.48 +/- 0.01 MeV and
B_alpha = 28.3 +/- 0.05 MeV, else the probe fails.

Rule fixed in advance: a model pair (B_t, B_alpha) is INSIDE if
lower(B_t) <= B_alpha <= upper(B_t), with lower/upper the two lines
extended linearly; OUT-OF-RANGE if B_t lies outside the plotted 7.5..9.0 MeV
window (reported, not scored); else BELOW or ABOVE.  The pairs scored are
every arm of computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json
that carries both a 3H and a 4He B_pred_FM_MeV, plus the shared unspliced
pair B_unspliced_3d_MeV.  Nothing is fitted; the outcome changes no weight
and wires nothing.  Measured values appear only here, at the comparison
boundary.

Expectation stated before running: the Selected FM arm (8.652, 28.316) is
INSIDE; the unspliced pair (9.132, 27.063) is OUT-OF-RANGE in B_t but lies
below the extended lower line.

Scope (a): a position inside the band is consistent with the LO-EFT
correlation; it is not evidence the model derives it.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

ROOT = Path(__file__).resolve().parents[2]
WIT = ROOT / "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json"
OUT = ROOT / "computations/deltalambda/tjon-band-position.witness.json"

# Page coordinates from tjonalpha2.ps (lines 437-441 and 455-457).
LOWER = ((F("0.1799"), F("0.6023")), (F("0.9001"), F("0.7932")))  # (a_s, B_d) input
UPPER = ((F("0.1799"), F("0.6834")), (F("0.9001"), F("0.8815")))  # (a_s, a_t) input
CROSS = (F("0.65135"), F("0.77665"))


def bt(x):  # page x -> B_t [MeV]
    return F(15, 2) + (x - F("0.18")) / F("0.72") * F(3, 2)


def ba(y):  # page y -> B_alpha [MeV]
    return 20 + (y - F("0.5")) / F("0.5") * 15


def line(seg):
    (x0, y0), (x1, y1) = seg
    p0, p1 = (bt(x0), ba(y0)), (bt(x1), ba(y1))
    slope = (p1[1] - p0[1]) / (p1[0] - p0[0])
    return lambda t: p0[1] + slope * (t - p0[0]), slope


from decimal import Decimal as _Dec

def _df(x):
    return _Dec(x.numerator) / _Dec(x.denominator)


def main() -> int:
    lo, s_lo = line(LOWER)
    hi, s_hi = line(UPPER)
    cx, cy = bt(CROSS[0]), ba(CROSS[1])
    ok_map = abs(cx - F("8.48")) <= F("0.01") and abs(cy - F("28.3")) <= F("0.05")
    print(f"axis check: cross -> B_t={_df(cx):.4f}, B_a={_df(cy):.4f}  {'PASS' if ok_map else 'FAIL'}")
    print(f"lower slope {_df(s_lo):.4f}, upper slope {_df(s_hi):.4f}")
    if not ok_map:
        return 1

    data = json.loads(WIT.read_text())["data"]["zero_fit_fujita_miyazawa_and_bbn_arms"]
    pairs = {}
    for arm, rec in data.items():
        nuc = rec.get("nuclides", {}) if isinstance(rec, dict) else {}
        if "3H" in nuc and "4He" in nuc:
            pairs[arm] = (F(nuc["3H"]["B_pred_FM_MeV"]), F(nuc["4He"]["B_pred_FM_MeV"]))
            un = (F(nuc["3H"]["B_unspliced_3d_MeV"]), F(nuc["4He"]["B_unspliced_3d_MeV"]))
    pairs["unspliced_3d"] = un

    rows = []
    for name, (t, a) in pairs.items():
        l, u = lo(t), hi(t)
        if not (F(15, 2) <= t <= 9):
            verdict = "OUT-OF-RANGE"
        elif l <= a <= u:
            verdict = "INSIDE"
        else:
            verdict = "BELOW" if a < l else "ABOVE"
        side = "below" if a < l else ("above" if a > u else "between")
        rows.append({"arm": name, "B_t_MeV": f"{_df(t):.6f}", "B_alpha_MeV": f"{_df(a):.6f}",
                     "lower_MeV": f"{_df(l):.4f}", "upper_MeV": f"{_df(u):.4f}",
                     "verdict": verdict, "position_vs_extended_lines": side})
        print(f"{name:45s} B_t={_df(t):7.4f} B_a={_df(a):8.4f} "
              f"band=[{_df(l):.3f},{_df(u):.3f}] {verdict} ({side})")

    OUT.write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({
        "producer": "computations/deltalambda/tjon_band_position_probe.py",
        "bean": "qou-hjnx",
        "source": "platter2005tjon Fig. 2 (tjonalpha2.ps), digitised from PostScript coordinates",
        "axis_check": {"B_t": f"{_df(cx):.4f}", "B_alpha": f"{_df(cy):.4f}", "pass": ok_map},
        "rows": rows,
        "scope": "a: consistency with the LO-EFT correlation; nothing fitted or wired",
    }, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
