#!/usr/bin/env python3
"""Production zero-fit 30-subshell BCS alpha-decay preformation module (Gap #4).

Retires the hardcoded `N = 126 -> 1/20` Mayer-Jensen preformation branch and chosen
`(27/26, 33/26)` / `(7/6, 77/54)` chamber ratios by evaluating the BCS pair-condensation
preformation factor

    S_alpha^{BCS}(Z, N, A) = max_m(4 u_m^2 v_m^2)_p * max_n(4 u_n^2 v_n^2)_n

uniformly over all 30 spherical harmonic-oscillator subshells (`N_osc = 0..7`) of QOU's own
zero-fit spectrum under either:
  - QOU Kenyon-Reeb spin-orbit `C_K(q_0)` + raw Thomas `D_Thomas(q_0) = (q_0 - 1)/(4 q_0^2)`, or
  - `N43` relativistic mean-field Dirac spin-orbit `C_SO^{RMF}` (`W_SO = 796.49 MeV`,
    `M*/M_N = 0.5341`, reproducing all `7/7` magic gaps `[2, 8, 20, 28, 50, 82, 126]`).

Zero float64 entry points, 95-dps `mpmath` working precision, zero fitted parameters, and
ZERO hardcoded `1/20` special case at `N = 126`. Backed by Stage-T2 Lean 4 module
`QOU.Nuclear.AlphaSpectrumPreformation` (`#18911`).
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from bcs_alpha_preformation_probe import (  # noqa: E402
    solve_bcs_fermi_pair_amplitude,
    twice_nilsson_centroid,
)
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants  # noqa: E402

WORK_DPS = 95
SUBSHELLS_30: tuple[tuple[int, int, bool], ...] = tuple(CHAMBER_ORDERED_SUBSHELLS_30)
PAIRS_30: tuple[int, ...] = tuple((l_v + 1) if up else l_v for _, l_v, up in SUBSHELLS_30)


def build_30subshell_unit_levels(c_so: mp.mpf, d_thomas: mp.mpf) -> list[mp.mpf]:
    """Return dimensionless `(hw_a)` centroids for all 30 spherical subshells (`N_osc = 0..7`)."""
    one, two = mp.mpf(1), mp.mpf(2)
    return [twice_nilsson_centroid(one, c_so, d_thomas, s) / two for s in SUBSHELLS_30]


def default_qou_30subshell_bcs_scales(work_dps: int = WORK_DPS) -> dict[str, Any]:
    """Derive zero-fit 95-dps QOU Kenyon-Reeb (`C_K`) and `N43` RMF (`C_SO^{RMF}`) BCS scales."""
    set_compute_dps(work_dps)
    one, two, three, four, five = (mp.mpf(x) for x in (1, 2, 3, 4, 5))

    q0 = q_at(work_dps)
    q_inv = one / q0
    h_skein = q0 - q_inv
    hbar_q0 = one - q_inv
    qn = lambda k: (q0**k - q0 ** (-k)) / h_skein

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, _ = proton_neutron_mass_mev()

    h_j_s = codata("Planck constant").value
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_c_mev_fm = ((h_j_s / (two * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")

    r_pi_fm = hbar_c_mev_fm / m_pi
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * r_pi_fm
    hw_unit = (
        (five / four)
        * (hbar_c_mev_fm**2)
        / (m_p_pred * (r0_fcc_fm**2))
        * mp.cbrt(three / two)
    )

    rho_q = mp.sqrt(qn(2) * qn(3) / qn(4))
    c_kenyon = rho_q * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0**2))

    w_so_rmf = mp.mpf("796.49")
    m_star_ratio = mp.mpf("0.5341")
    m_star_mev = m_star_ratio * m_p_pred
    c_so_rmf = (
        (w_so_rmf / (mp.mpf(16) * m_p_pred * m_star_mev))
        * ((hbar_c_mev_fm / r0_fcc_fm) ** 2)
        / hw_unit
    )

    q_m1_lin = (one + q0) / (hbar_q0**3)
    slot1 = compute_k2_slot1_invariants(q0, work_dps=work_dps)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    w_tet = b_pair * (rho_q**2)
    kramers_scale = (three * w_tet) / two

    return {
        "q0": q0,
        "hw_unit": hw_unit,
        "c_kenyon": c_kenyon,
        "d_thomas": d_thomas,
        "c_so_rmf": c_so_rmf,
        "kramers_scale": kramers_scale,
        "unit_ck": build_30subshell_unit_levels(c_kenyon, d_thomas),
        "unit_rmf": build_30subshell_unit_levels(c_so_rmf, d_thomas),
    }


def compute_zero_fit_30subshell_bcs_preformation(
    z_p: int,
    n_p: int,
    a_p: int,
    delta_pair: mp.mpf,
    hw_unit: mp.mpf,
    unit_levels: list[mp.mpf],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Compute zero-fit 30-subshell BCS preformation `(S_alpha, F_p, F_n, max_cleared_resid)`.

    Evaluates the identical 30-subshell BCS number equation for ALL `(Z, N, A)`, including
    magic closures such as `N = 126` (`210Po`), with ZERO hardcoded `1/20` special case.
    """
    hw_a = hw_unit / mp.cbrt(mp.mpf(a_p))
    levels = [(e * hw_a, om) for e, om in zip(unit_levels, PAIRS_30)]
    _, fp_list, res_p = solve_bcs_fermi_pair_amplitude(levels, z_p, delta_pair)
    _, fn_list, res_n = solve_bcs_fermi_pair_amplitude(levels, n_p, delta_pair)
    fp_max = max(fp_list)
    fn_max = max(fn_list)
    return fp_max * fn_max, fp_max, fn_max, max(res_p, res_n)


def _self_test() -> int:
    """Verify exact `< 1e-84` match with certified `alpha-spectrum-preformation.witness.json`."""
    witness_path = _HERE / "alpha-spectrum-preformation.witness.json"
    witness = json.loads(witness_path.read_text(encoding="utf-8"), parse_float=str)
    emitters = witness["data"]["emitters_13"]

    scales = default_qou_30subshell_bcs_scales(WORK_DPS)
    max_err_ck = mp.mpf(0)
    max_err_rmf = mp.mpf(0)
    for nuc, row in emitters.items():
        zp, np_, ap = int(row["Z"]), int(row["N"]), int(row["A"])
        gap = scales["kramers_scale"] / mp.sqrt(mp.mpf(ap))
        s_ck, _, _, _ = compute_zero_fit_30subshell_bcs_preformation(
            zp, np_, ap, gap, scales["hw_unit"], scales["unit_ck"]
        )
        s_rmf, _, _, _ = compute_zero_fit_30subshell_bcs_preformation(
            zp, np_, ap, gap, scales["hw_unit"], scales["unit_rmf"]
        )
        max_err_ck = max(max_err_ck, abs(s_ck - mp.mpf(row["S_BCS_30sub_CK"])))
        max_err_rmf = max(max_err_rmf, abs(s_rmf - mp.mpf(row["S_BCS_30sub_RMF"])))

    tol = mp.mpf("1e-84")
    ok = (max_err_ck < tol) and (max_err_rmf < tol)
    print(
        f"alpha_bcs_30subshell self-test ({len(emitters)} emitters): "
        f"max_err_CK={mp.nstr(max_err_ck, 8)}, max_err_RMF={mp.nstr(max_err_rmf, 8)} "
        f"-> {'PASS' if ok else 'FAIL'}"
    )
    return 0 if ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Zero-fit 30-subshell BCS preformation API.")
    parser.add_argument("--self-test", action="store_true", help="Cross-check against #18911 witness.")
    args = parser.parse_args()
    if args.self_test:
        return _self_test()
    return _self_test()


if __name__ == "__main__":
    raise SystemExit(main())
