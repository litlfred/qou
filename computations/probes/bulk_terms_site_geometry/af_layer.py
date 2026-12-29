#!/usr/bin/env python3
"""Arm AF (addendum 6): opposite-spin attraction between in-layer nearest neighbours, two readings. mpmath.

AF-M: magnetic dipole-dipole, antiparallel moments perpendicular to the layer, U = -alpha_q hbar c (lambdabar_p^2/4) g_a g_b / d^3,
      Dirac moments (g_p = 1, g_n = 0) as the model; measured moments only as a comparison bound.
AF-S: spin reading of the bond letter, w(S=0)/w(S=1) as the like-bond weight relative to the pn bond, against production's
      b_like/b_pair; per in-layer bond the difference times b_pair times the bulk edge share z_D q^-2.
Bulk: 2 in-layer bonds per nucleon (N = Z), all like-isospin and antiparallel. Usage: af_layer.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(HERE.parent / "coulomb_fcc_site_radii"), str(COMP)]
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (qou-rlqb)
from _precision import set_compute_dps  # noqa: E402

# Every quantity below is a closed form in q0 and the k=2 slot invariants; the repo working precision only evaluates it.
set_compute_dps()
C = S.constants()
d = mp.mpf(3) / 2 * C["lam"]
pref = C["aq"] * C["hbar_c"] * C["lam_p"] ** 2 / 4 / d ** 3      # MeV per unit g_a g_b
# Dirac: only pp in-layer bonds bind; per nucleon at N = Z: half the nucleons are protons, 2 bonds each, each bond shared.
afm_dirac = pref * 1 * 1 * mp.mpf(1)                               # (1/2 protons) * 2 bonds = 1 pp bond per nucleon
g_p, g_n = mp.mpf(_codata_value("proton mag. mom. to nuclear magneton ratio")), mp.mpf(_codata_value("neutron mag. mom. to nuclear magneton ratio"))          # comparison bound only
afm_measured = pref * (g_p * g_p + g_n * g_n) / 2 * 1              # 1 like bond per nucleon, half pp half nn
q0 = C["q0"]
slot = compute_k2_slot1_invariants(q0, work_dps=mp.mp.dps)
q_m1_lin = (1 + q0) / (1 - 1 / q0) ** 3
b_pair = mp.mpf(str(M_E_MEV)) * q_m1_lin * slot["b1_k2_markov"]
like_prod = slot["w_like_over_pn"]
like_spin = mp.mpf("0.0034676") / mp.mpf("0.0079585")              # 2026-12-03 spin reading (published digits)
share = (q0 ** 3 / (q0 ** 2 + 1)) / q0 ** 2                        # tfcg_shares[4] = z_D q^-2, bulk edge (2 tets + 2 octs)
afs = 2 * share * b_pair * (like_spin - like_prod)
out = {"d_fm": d, "AF_M_dirac_MeV_per_nucleon": afm_dirac, "AF_M_measured_moments_bound_MeV_per_nucleon": afm_measured,
       "b_pair_MeV": b_pair, "b_like_over_b_pair_production": like_prod, "w_S0_over_w_S1_spin_reading": like_spin,
       "bulk_edge_share": share, "AF_S_MeV_per_nucleon": afs, "target_MeV_per_nucleon_on_O1": "0.30"}
(HERE / "af-layer.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 10)) + "\n")
print(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 6)))
