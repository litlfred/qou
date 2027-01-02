"""P7 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P7).

Charged-lepton correction to a TBM neutrino matrix: sin theta13 ~ theta12^e / sqrt(2)
(King 2005; Antusch-King 2005; Masina 2005). Two arms, all model inputs:
 (a) GJ: theta12^e = s_C/3 with the model Cabibbo |V_us|_pred (Cayley weight witness).
 (b) lepton masses: theta12^e = sqrt(m_e/m_mu), m_mu/m_e = Vol(4_1)/hbar_q^2 (CAL-2), hbar_q = 1 - 1/q.
Also the exact small-angle-free form: |U_e3| = sin(theta12^e)/sqrt(2). mpmath 50 dps, proton q0.
"""
import json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)
WIT = _ROOT / "computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json"


def run():
    q0 = q_at(DPS)
    d = json.loads(WIT.read_text())
    d = d.get("data", d)["axial_and_cabibbo_couplings"]
    s_c = mp.mpf(d["V_us_pred"])
    vol41 = 2 * mp.clsin(2, mp.pi / 3)
    hbar = 1 - 1 / q0
    arms = {}
    th_a = mp.asin(s_c) / 3
    arms["a_gj"] = {"theta12e": th_a, "sin2_theta13": mp.sin(th_a) ** 2 / 2}
    th_b = mp.asin(mp.sqrt(hbar ** 2 / vol41))
    arms["b_lepton_mass"] = {"theta12e": th_b, "sin2_theta13": mp.sin(th_b) ** 2 / 2,
                             "closed_form_small_angle": hbar ** 2 / (2 * vol41)}
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P7",
           "q0": mp.nstr(q0, 30), "inputs": {"s_C_model": mp.nstr(s_c, 20), "Vol41": mp.nstr(vol41, 20),
                                              "hbar_q": mp.nstr(hbar, 20), "s_C_source": str(WIT.relative_to(_ROOT))},
           "arms": {k: {kk: mp.nstr(vv, 15) for kk, vv in v.items()} for k, v in arms.items()}}
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    with open(_HERE / "pmns-theta13-charged-lepton-correction.witness.json", "w") as f:
        json.dump(_payload, f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    run()
