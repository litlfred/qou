#!/usr/bin/env python3
"""Single-strand Yukawa profile and r_s (bean qou-mbfv). See PREREGISTRATION.md. mpmath, closed forms (Lambert W), no root-finds."""
from qou_substrate.witness import q0_stamped
import json, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
_PR = _HERE.parent
sys.path.insert(0, str(_PR / "surface_width_from_strands"))
sys.path.insert(0, str(_PR / "coulomb_lattice_strand_sum"))
import surface_width_probe as SW  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
mp = SW.mp; P = SW.P
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731
q0 = P.q_at(dps=P.WORK_DPS)
k = 2 * mp.sqrt(3) - 3
zD = q0 ** 3 / (q0 ** 2 + 1)
Ns = {"1/2": mp.mpf(1) / 2, "1/sqrt2": 1 / mp.sqrt(2), "1/e": 1 / mp.e, "1/q0": 1 / q0, "1/[2]_q0": 1 / (q0 + 1 / q0),
      "1/q0^2": 1 / q0 ** 2, "1/(1+q0)": 1 / (1 + q0), "z_D": zD}
rows = {}
def add(label, rs):
    d = 2 * rs / k
    rows[label] = {"r_s": n(rs), "d": n(d), "vs_3_2_pct": n((d / mp.mpf("1.5") - 1) * 100, 4)}
for nm, N in Ns.items():
    add("strand e^-r = " + nm, -mp.log(N))
    add("bond e^-2r = " + nm, -mp.log(N) / 2)
    add("Yukawa e^-r/r = " + nm, mp.re(mp.lambertw(1 / N)))
add("Yukawa e^-r/r = 1", mp.re(mp.lambertw(mp.mpf(1))))
for l, r in rows.items():
    print(l, r)
within1 = [l for l, r in rows.items() if abs(mp.mpf(r["vs_3_2_pct"])) < 1]
half = rows["bond e^-2r = 1/2"]
d_half = 2 * (mp.log(2) / 2) / k
# Y3: ruled-cell consistency at d_half and at 3/2 (fold a = 1/2)
import bond_length_d_probe as BD  # noqa: E402
c_half = BD.ceff3(d_half, mp.mpf(1) / 2)
c_32 = BD.ceff3(mp.mpf(3) / 2, mp.mpf(1) / 2)
Y3 = {"c_eff3_at_d_half_over_q0sq_pct": n((c_half / q0 ** 2 - 1) * 100, 4), "c_eff3_at_3_2_over_q0sq_pct": n((c_32 / q0 ** 2 - 1) * 100, 4)}
out = {"rows": rows, "within_1pct": within1, "Y3": Y3, "d_half": n(d_half, 8),
       "checks": {"Y2_within_1pct_disclosed": abs(mp.mpf(half["vs_3_2_pct"])) < 1,
                  "Y3_within_1.5pct": abs(mp.mpf(Y3["c_eff3_at_d_half_over_q0sq_pct"])) < mp.mpf("1.5"),
                  "Y4_at_most_2_hits": len(within1) <= 2, "Y5_d_half_ne_3_2": d_half != mp.mpf(3) / 2}}
print(json.dumps({"within_1pct": within1, "Y3": Y3, "checks": out["checks"]}, indent=1))
(_HERE / "yukawa.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1) + "\n")
