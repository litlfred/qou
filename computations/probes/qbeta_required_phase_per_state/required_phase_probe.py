"""Required N=1 phase of the Q_beta ladder on the per-state scored base (see PREREGISTRATION.md). mpmath only."""
from qou_substrate.witness import _mpf_strict_json_default
import sys, os, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
for p in (COMP, os.path.join(COMP, "qbeta"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")):
    sys.path.insert(0, p)
import _path_bridge  # noqa: F401
from mpmath import mp, mpf
set_compute_dps(40)
from qou_substrate.constants import q_at
from substrate import codata_constants as C
from qbeta_utils import substrate_ladder_quantities
import master_atlas_jacobian_80dps as M

q = q_at(40); me = mpf(C.M_E_MEV); QCOD = mpf(C.Q_BETA_MEV)
s = substrate_ladder_quantities(q, convention="D"); h, u = s["h"], s["u"]
base = M._qbeta_base_mev_at(me, q)
cap = 1 - u ** 2
F_req = QCOD / base
out = {"q0": mp.nstr(q, 20), "base_MeV": mp.nstr(base, 10), "Q_codata_MeV": mp.nstr(QCOD, 10), "u": mp.nstr(u, 8),
       "F_required": mp.nstr(F_req, 10), "cap_1_minus_u2": mp.nstr(cap, 10)}
out["P1_cap_lifted"] = bool(F_req < cap)
c = F_req / cap
a_req = u / 2 - mp.acos(c)
out["alpha_req_rad"] = mp.nstr(a_req, 8)
zD = q ** 3 / (q ** 2 + 1)
cands = {"z_D": (zD - 1) * h / 2, "z=q": (q - 1) * h / 2, "z=1": mpf(0)}
out["candidates_rad"] = {k: mp.nstr(v, 6) for k, v in cands.items()}
out["max_candidate_abs"] = mp.nstr(max(abs(v) for v in cands.values()), 6)
out["P2_ratio_req_over_max_candidate"] = mp.nstr(abs(a_req) / max(abs(v) for v in cands.values()), 6)
out["P2_holds"] = bool(mpf("0.4") <= abs(a_req) <= mpf("0.8") and abs(a_req) > 10 * max(abs(v) for v in cands.values()))
need = abs(F_req - 1)
out["P3_c2_needed"] = mp.nstr(need / u ** 2, 6); out["P3_c3_needed"] = mp.nstr(need / u ** 3, 6)
out["P3_holds"] = bool(need / u ** 2 >= 2000 and need / u ** 3 >= 3e5)
out["scope"] = "scope (a), about this ladder with this phase ansatz; nothing wired"
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(q0_stamped(out, 'proton'), open(os.path.join(HERE, "required-phase.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
