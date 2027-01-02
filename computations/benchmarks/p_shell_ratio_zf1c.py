#!/usr/bin/env python3
"""O and C p2/p4 term ratios and the particle-hole test (bean qou-zf1c, milestone qou-zfm0). NOT blind (see preregistration).
Route fixed in computations/benchmarks/PREREGISTRATION_p_shell_ratio_zf1c.md (committed before this script).
Exact arithmetic: route Z closed forms are rational combinations of integer square roots, bracketed by sqrt_cut.
Comparison targets: NIST Atomic Spectra Database (SRD 78) levels (cm^-1), accessed 2026-12-19, cited, comparison only:
  C I  2s2 2p2: 3P0 0, 3P1 16.4167130, 3P2 43.4134567, 1D2 10192.657, 1S0 21648.030
  O I  2s2 2p4: 3P2 0, 3P1 158.265, 3P0 226.977, 1D2 15867.862, 1S0 33792.583
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import dec, div, sqrt_cut  # noqa: E402


def sq(n: int):
    return sqrt_cut((F(n), F(n)))


s1, s2, s3 = sq(221876564389), sq(62733275266), sq(89111336179)
D = 2 * 3 ** 11
RZ_C = (F(3, 2) + (5 * s1[0] - 10 * s2[1]) / D, F(3, 2) + (5 * s1[1] - 10 * s2[0]) / D)
RZ_O = ((1696168 - 5 * s3[1]) / F(3 ** 11), (1696168 - 5 * s3[0]) / F(3 ** 11))
ROUTES = {"one_configuration": ((F(3, 2),) * 2, (F(3, 2),) * 2),
          "route_Z": (RZ_C, RZ_O),
          "route_Q_reported": ((F("1.554399"),) * 2, (F("1.554399"),) * 2)}

LV = {"C": dict(P={0: F(0), 1: F("16.4167130"), 2: F("43.4134567")}, D=F("10192.657"), S=F("21648.030")),
      "O": dict(P={2: F(0), 1: F("158.265"), 0: F("226.977")}, D=F("15867.862"), S=F("33792.583"))}


def R_obs(a):
    lv = LV[a]
    cen = sum((2 * j + 1) * e for j, e in lv["P"].items()) / sum(2 * j + 1 for j in lv["P"])
    return (lv["S"] - lv["D"]) / (lv["D"] - cen)


obs = {a: R_obs(a) for a in "CO"}
ratio_obs = obs["C"] / obs["O"]
rows = []
for name, (rc, ro) in ROUTES.items():
    scored = name != "route_Q_reported"
    for a, p in (("C", rc), ("O", ro)):
        r = (p[0] / obs[a] - 1, p[1] / obs[a] - 1)
        rows.append(dict(route=name, obs=f"O1_R({a})", pred=dec(p, 8), target=dec((obs[a],) * 2, 8), rel=dec(r, 4),
                         passed=(-F(5, 100) <= r[0] and r[1] <= F(5, 100)) if scored else None))
    p = div(rc, ro)
    rows.append(dict(route=name, obs="O2_R(C)/R(O)", pred=dec(p, 8), target=dec((ratio_obs,) * 2, 8),
                     abs_dev_from_obs=dec((p[0] - ratio_obs, p[1] - ratio_obs), 4),
                     passed=(abs(p[0] / ratio_obs - 1) <= F(2, 100) and abs(p[1] / ratio_obs - 1) <= F(2, 100)) if scored else None))
o3 = dict(C="normal (3P0 lowest)" if min(LV["C"]["P"], key=LV["C"]["P"].get) == 0 else "inverted",
          O="inverted (3P2 lowest)" if min(LV["O"]["P"], key=LV["O"]["P"].get) == 2 else "normal", route="none (unscored)")
out = dict(bean="qou-zf1c", preregistration="computations/benchmarks/PREREGISTRATION_p_shell_ratio_zf1c.md", blind=False,
           rows=rows, O3=o3)
(HERE / "p-shell-ratio-zf1c.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: route-Z closed forms in integer square roots"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
for r in rows: print(r)
print(o3)
