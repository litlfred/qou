#!/usr/bin/env python3
"""Sensitivity of the bond hbar omega to the mass premise (bean qou-mbfv). See PREREGISTRATION.md."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
import mpmath as mp
set_compute_dps(30)
MPI = mp.mpf("139.57039"); d = mp.mpf(3) / 2; eps = MPI / d
hw = lambda mn: mp.sqrt(4 * eps * mp.exp(-2 * d) * MPI ** 2 / (mn / 2))  # noqa: E731
base = hw(mp.mpf("938.919"))
r10 = hw(mp.mpf("938.919") * mp.mpf("1.1")) / base - 1
rt = hw(mp.mpf("938.27")) / base - 1
out = {"hw_base_MeV": mp.nstr(base, 7), "ten_pct_change": mp.nstr(r10, 5), "round_trip_vs_avg": mp.nstr(rt, 5),
       "checks": {"M2_ten_pct_gives_4p7pct": bool(abs(r10 + mp.mpf("0.0465")) < mp.mpf("0.002")),
                  "M3_roundtrip_under_0p1pct": bool(abs(rt) < mp.mpf("0.001"))}}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "independent", "plain MeV mass-premise sensitivity; never reads q0")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="independent")
(Path(__file__).resolve().parent / "mass-ratio.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default) + "\n")
