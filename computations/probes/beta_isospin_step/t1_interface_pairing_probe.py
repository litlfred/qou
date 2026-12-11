"""Pair bonus from the T = 1 interface scalar, P = -U1 * ln mu_plus. See T1_INTERFACE_PREREGISTRATION.md."""
import json
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402

q = q_at(30)
me = mp.mpf(str(M_E_MEV))
z = q**3 / (q**2 + 1)
mu_p = (z + 1 / q) / (q + 1 / q)
mu_m = (q - z) / (q + 1 / q)
f = q**2 * (q**2 - 1) / (q**4 + 1)
u1 = me / f
P = -u1 * mp.log(mu_p)
tau_e = q**3 * (q**4 + 1) / (q**2 + 1) ** 2
res = {"mu_plus": mp.nstr(mu_p, 15), "mu_minus": mp.nstr(mu_m, 15), "U1_MeV": mp.nstr(u1, 12),
       "P_pred_MeV": mp.nstr(P, 10),
       "not_candidates": {"8G_me": mp.nstr(-8 * mp.catalan * me * mp.log(mu_p), 8),
                          "Lambda_e": mp.nstr(-me / (-mp.log(tau_e)) * mp.log(mu_p), 8)},
       "target_window_A_gt_56": [0.84, 1.56]}
print(json.dumps(res, indent=1, default=_mpf_json_default))
(HERE / "t1_interface_pairing_result.json").write_text(json.dumps(res, indent=1, default=_mpf_json_default) + "\n")
