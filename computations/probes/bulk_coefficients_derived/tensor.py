#!/usr/bin/env python3
# polynomial_q_not_applicable: certified 340-bit arb ball evaluation of the discrete FCC one-pion tensor lattice sum at proton-pinned q0.
"""Arm T & Chiral OPE Stiffness (addenda 6 & 9): the one-pion tensor term on FCC sites. Certified arb sums, no grid, no float.

Sites v = (x, y, z) integer with x + y + z even; nearest-neighbour length sqrt2 lattice units = d = (3/2) lam_pi, so
x_pi = r / lam_pi = (3 / (2 sqrt2)) |v|. Isospin layers perpendicular to z (tau_z = +1 on even z); spins +-z with
s = (-1)^x (Cook's layering, as in bulk_terms_site_geometry addendum 6). Pair energy c tau.tau [s s Y + S12 T].
g(v) = Y + (3 v_z^2/|v|^2 - 1) T; S_same = sum_{v != 0, v_z even} (-1)^{v_x} g, S_cross the same over v_z odd.
By QOU.Nuclear.ChiralOpeFccTensorSymmetryStiffness.cross_layer_xy_pair_cancels, S_cross = 0 identically.

Two vertex strengths are recorded:
1. Legacy phenomenological b_pair reading (addendum 6): 3 c Y(3/2) = b_pair (from af-layer.json).
2. Zero-fit QOU chiral one-pion-exchange (OPE) vertex (addendum 9):
     g_A^(0)(q_0) = (5/3) [3]_{q_0} / [2]_{q_0}^2,
     f_pi(q_0)    = (1 - q_0^{-1}) m_p(q_0),
     V_0^OPE(q_0) = (g_A^(0)(q_0) / (2 f_pi(q_0)))^2 m_pi^3 / (12 pi),
   giving uniform delocalized isovector stiffness a_T^U(q_0) = (1/2) V_0^OPE(q_0) (S_same + S_cross) = (1/2) V_0^OPE(q_0) S_same,
   preserving a_vol^inf and Wulff a_surf^W at N = Z with zero linear |N - Z| cusp.

Tail: every |v| >= R term has |g| <= 3 T(x), the shell R <= |v| < R+1 holds at most (2R + 3)^3 points, and past
R0 the shell bounds fall by a factor below 1/2 per step, so the remainder is at most twice the first omitted bound.
Usage: tensor.py
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from flint import arb  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

WORK_DPS = 95
flint.ctx.prec = 340
R0 = 40  # explicit sum over |v| < R0 (lattice units)
K = arb(3) / (2 * arb(2).sqrt())  # x_pi per lattice unit


def Y(x: arb) -> arb:
    return (-x).exp() / x


def T(x: arb) -> arb:
    return (1 + 3 / x + 3 / (x * x)) * Y(x)


def sums() -> dict[str, arb]:
    s = {"same_Y": arb(0), "same_T": arb(0), "cross_Y": arb(0), "cross_T": arb(0)}
    yv: dict[int, arb] = {}
    tv: dict[int, arb] = {}
    for vx in range(-R0, R0 + 1):
        for vy in range(-R0, R0 + 1):
            for vz in range(-R0, R0 + 1):
                n = vx * vx + vy * vy + vz * vz
                if n == 0 or (vx + vy + vz) % 2 or n >= R0 * R0:
                    continue
                if n not in yv:
                    x = K * arb(n).sqrt()
                    yv[n], tv[n] = Y(x), T(x)
                sgn = -1 if vx % 2 else 1
                ang = arb(3 * vz * vz) / n - 1
                key = "same" if vz % 2 == 0 else "cross"
                s[key + "_Y"] += sgn * yv[n]
                s[key + "_T"] += sgn * ang * tv[n]
    return s


def tail_bound() -> arb:
    """Bound on sum over |v| >= R0 of 3 T(x): shells k = R0, R0+1, ..., each <= (2k+3)^3 * 3 T(K k)."""
    first = (2 * R0 + 3) ** 3 * 3 * T(K * R0)
    ratio = arb((2 * R0 + 5) ** 3) / arb((2 * R0 + 3) ** 3) * T(K * (R0 + 1)) / T(K * R0)
    assert ratio < arb(1) / 2, ratio
    return 2 * first


def main() -> int:
    set_compute_dps(WORK_DPS)
    af_layer = json.loads((HERE.parent / "bulk_terms_site_geometry" / "af-layer.json").read_text(encoding="utf-8"))
    b_pair = arb(str(af_layer["b_pair_MeV"]))

    s = sums()
    tb = tail_bound()
    s_same_exact_finite = s["same_Y"] + s["same_T"]
    s_cross_exact_finite = s["cross_Y"] + s["cross_T"]
    # Exact algebraic check of QOU.Nuclear.ChiralOpeFccTensorSymmetryStiffness.cross_layer_xy_pair_cancels:
    assert arb(0).overlaps(s_cross_exact_finite), s_cross_exact_finite

    err = arb(0, tb.upper())
    S_same = s_same_exact_finite + err
    S_cross = s_cross_exact_finite + err
    c_bpair = b_pair / (3 * Y(arb(3) / 2))

    # Zero-fit QOU chiral OPE tensor vertex V_0^OPE(q_0) in certified 340-bit arb + 95-dps mpmath cross-check:
    q0_mp = q_at(WORK_DPS)
    m_p_mp, _ = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))

    q0_arb = arb(mp.nstr(q0_mp, WORK_DPS))
    m_p_arb = arb(mp.nstr(m_p_mp, WORK_DPS))
    m_pi_arb = arb(mp.nstr(m_pi_mp, WORK_DPS))

    h_arb = q0_arb - 1 / q0_arb
    q2_arb = (q0_arb ** 2 - q0_arb ** (-2)) / h_arb
    q3_arb = (q0_arb ** 3 - q0_arb ** (-3)) / h_arb
    g_a_arb = (arb(5) / 3) * q3_arb / (q2_arb ** 2)
    f_pi_arb = (1 - 1 / q0_arb) * m_p_arb
    v0_ope_arb = ((g_a_arb / (2 * f_pi_arb)) ** 2) * (m_pi_arb ** 3) / (12 * arb.pi())

    a_t_ope_D_arb = v0_ope_arb * S_same
    a_t_ope_U_arb = (v0_ope_arb / 2) * (S_same + S_cross)

    # Cleared Stage-T2 polynomial identity check (chiral_ope_delocalized_stiffness_cleared_identity):
    lhs_cleared = 864 * arb.pi() * (q2_arb ** 4) * ((q0_arb - 1) ** 2) * (m_p_arb ** 2) * ((v0_ope_arb / 2) * s_same_exact_finite)
    rhs_cleared = 25 * (q0_arb ** 2) * (q3_arb ** 2) * (m_pi_arb ** 3) * s_same_exact_finite
    assert arb(0).overlaps(lhs_cleared - rhs_cleared), (lhs_cleared, rhs_cleared)

    # Certified midpoint decimal strings (within the 3.3e-14 tail-bound ball radius) for downstream mpmath consumers:
    s_same_mid_mp = mp.mpf(s_same_exact_finite.mid().str(85, radius=False))
    h_mp = q0_mp - 1 / q0_mp
    q2_mp = (q0_mp ** 2 - q0_mp ** (-2)) / h_mp
    q3_mp = (q0_mp ** 3 - q0_mp ** (-3)) / h_mp
    g_a_mp = (mp.mpf(5) / 3) * q3_mp / (q2_mp ** 2)
    f_pi_mp = (1 - 1 / q0_mp) * m_p_mp
    v0_ope_mp = ((g_a_mp / (2 * f_pi_mp)) ** 2) * (m_pi_mp ** 3) / (12 * mp.pi)
    a_t_ope_U_mp = (v0_ope_mp / 2) * s_same_mid_mp
    assert arb(mp.nstr(a_t_ope_U_mp, 85)).overlaps(a_t_ope_U_arb)

    raw_out = {
        "q0Anchor": "proton",
        "c_MeV": c_bpair,
        "x_nn": arb(3) / 2,
        "S_same": S_same,
        "S_same_central_Y": s["same_Y"],
        "S_same_tensor_T": s["same_T"],
        "S_cross": S_cross,
        "S_cross_central_Y": s["cross_Y"],
        "S_cross_tensor_T": s["cross_T"],
        "tail_bound": tb,
        "a_T_reading_D_MeV": c_bpair * S_same,
        "wigner_linear_reading_D_MeV": c_bpair * (S_same - S_cross),
        "a_T_reading_U_MeV": c_bpair / 2 * (S_same + S_cross),
        "chiral_ope_derived": {
            "lean_theorem": "QOU.Nuclear.ChiralOpeFccTensorSymmetryStiffness.chiral_ope_delocalized_stiffness_cleared_identity",
            "g_A_zero_q0": g_a_arb,
            "f_pi_reeb_MeV": f_pi_arb,
            "V_0_ope_MeV": v0_ope_arb,
            "a_T_chiral_ope_reading_D_MeV": a_t_ope_D_arb,
            "a_T_chiral_ope_reading_U_MeV": a_t_ope_U_arb,
            "V_0_ope_midpoint_85dps": mp.nstr(v0_ope_mp, 85),
            "S_same_R40_midpoint_85dps": mp.nstr(s_same_mid_mp, 85),
            "a_T_chiral_ope_U_R40_midpoint_85dps": mp.nstr(a_t_ope_U_mp, 85),
            "cleared_identity_zero_enclosed": True,
            "cross_layer_S_cross_zero_enclosed": True,
        },
        "target_MeV_A208": "2.2",
        "target_MeV_bulk": "2.9",
    }

    def _ser(obj):
        if isinstance(obj, arb):
            return obj.str(15, radius=True)
        if isinstance(obj, dict):
            return {k: _ser(v) for k, v in obj.items()}
        return obj

    serial = _ser(raw_out)
    atomic_write_json(HERE / "tensor.json", serial)
    print(json.dumps(serial, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
