#!/usr/bin/env python3
"""Bond energy unit (bean qou-mbfv). See PREREGISTRATION.md. mpmath, proton pin q0."""
from qou_substrate.constants import M_E_MEV_STR  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
import json, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "surface_width_from_strands"))
import surface_width_probe as SW  # noqa: E402
mp = SW.mp; P = SW.P
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731
q0 = P.q_at(dps=P.WORK_DPS)
MPI = P.ALPHA.M_PI_CHARGED_MEV
ME = mp.mpf(M_E_MEV_STR)  # CAL-1 unit (MeV)
MN = mp.mpf("938.919")     # premise B3, comparison
d = mp.mpf(3) / 2
units = {"U-a m_pi": MPI, "U-b hbar c/d": MPI / d, "U-c hbar c/a": 2 * MPI, "U-d E0=m_e/(q0(q0-1))": ME / (q0 * (q0 - 1))}
mu = MN / 2
rows = {}
for k, e in units.items():
    D = e * mp.exp(-2 * d) / 2
    hw = mp.sqrt(4 * e * mp.exp(-2 * d) * MPI ** 2 / mu)
    rows[k] = {"eps_MeV": n(e), "D_MeV": n(D), "D_over_2.22": n(D / mp.mpf("2.22")), "hbar_omega_MeV": n(hw)}
    print(k, rows[k])
Ds = [mp.mpf(r["D_MeV"]) for r in rows.values()]
chk = {"E1_D_m_pi_is_3p47": bool(abs(mp.mpf(rows["U-a m_pi"]["D_MeV"]) - mp.mpf("3.47")) < mp.mpf("0.01")),
       "E2_span_gt_30": bool(max(Ds) / min(Ds) > 30),
       "E3_ab_within_3x_deuteron": all(mp.mpf(1) / 3 < mp.mpf(rows[k]["D_over_2.22"]) < 3 for k in ("U-a m_pi", "U-b hbar c/d"))}
print(json.dumps(chk, indent=1), "span", n(max(Ds) / min(Ds)))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"rows": rows, "checks": chk}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(_HERE / "bond-energy-unit.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
