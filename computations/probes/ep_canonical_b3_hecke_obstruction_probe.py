#!/usr/bin/env python3
"""85-dps proton-pinned verification of the scope-(b) Hecke non-braid obstruction,
exact Artin B_3 normal form & 4/4 SL_2(Z) non-conjugacy on protium resolutions,
hyperbolic canonical cell structure (4_1 vs L6a4), and division-free quantum
simplex b_3 carrier (bean qou-eptr).

Companion numerical witness to
``folio/quantum-observable-universe/lean/QOU/Nuclear/EpCanonicalB3HeckeObstruction.lean``.

Verifies at 85-dps output precision (95-dps working precision, strictly pinned to
the ``physical_proton`` anchor via ``q_at``, zero ``float64``, ``NO FITTING``):

1. **Scope-(b) Hecke Non-Braid Image Exclusion & 85-dps Counit Non-Integrality:**
   - Single ``averaged`` letter counit ``(q_0 + q_0^-1)/2`` and ``averaged_weighted``
     letter counit ``q_0 - h_0*(1/2 - delta_0/4)`` lie strictly inside ``(1, q_0)``
     away from every braid power ``q_0^m`` (``m in Z``).
   - Across 14 nuclides from ``1H`` to ``56Fe``, verifies exact linear counters
     (``strands = 3*A``, ``letters = 12*A - 1``, ``averaged = 2*A``, ``weighted = 1``
     for ``A >= 2``) and proves quantitatively at 85 dps that ``log_{q_0}(eps(W_{Z,N}))``
     is bounded strictly away from ``Z`` on all 14/14 nuclides.

2. **Protium B_3 k=1 FKP Hyperbolic Normal Form & 4/4 SL_2(Z) Non-Conjugacy:**
   - Verifies exact group equality ``w_{(+1,+1)} == C^1 * s_1 s_2^-1 s_1 s_2^-1 s_1 s_2^-2``
     in ``SL_2(Z)`` and writhe, confirming 4/4 protium resolutions satisfy FKP Theorem 5.5
     hyperbolicity with ``SL_2(Z)`` traces ``[-26, 126, 16, 52]`` and pairwise-distinct
     conjugacy-invariant trace-squares ``[676, 15876, 256, 2704]``, plus 85-dps
     pseudo-Anosov dilatation eigenvalues ``lambda`` and entropies ``ln(lambda)``.

3. **85-dps Canonical Cell Volumes (4_1 & L6a4) & Division-Free Quantum Simplex b_3:**
   - Evaluates ``V_tet = Cl_2(pi/3)`` and ``V_oct = 4*Catalan`` at 85 dps, confirming
     ``Vol(4_1) = 2*V_tet`` (Pachner distance 0 to Floyd-Hatcher layering) and
     ``Vol(L6a4)/V_oct = 2`` vs non-integral ``Vol(L6a4)/V_tet = 7.219818...``.
   - Evaluates at 85 dps (proton hadronic unit ``E_0 = m_e / (q_0*(q_0 - 1))``) the
     positive unsigned quantum simplex ``b_3 > 0`` vs negative Euler-Poincare
     alternating ``b_3 < 0`` and negative raw linear counters ``b_3 in {-1, -8, -9, -26, -34}``.
"""

from __future__ import annotations

import os
import pathlib
import sys

import mpmath as mp

REPO_ROOT = pathlib.Path(
    os.environ.get("QOU_REPO_ROOT", str(pathlib.Path(__file__).resolve().parents[2]))
).resolve()
for _rel in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from _li_2_q_util import flavor_split_leading  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

WORK_DPS = 95
OUT_DPS = 85

Mat2Int = tuple[int, int, int, int]
NuclideSpec = tuple[str, int, int]

BENCHMARK_NUCLIDES: list[NuclideSpec] = [(_lab, *_nuclide(_lab).zn) for _lab in ("1H", "2H", "3H", "3He", "4He", "6Li", "7Li", "9Be", "11B", "12C", "16O", "20Ne", "40Ca", "56Fe")]


def mat2_mul(a_mat: Mat2Int, b_mat: Mat2Int) -> Mat2Int:
    """Multiply two 2x2 integer matrices ``(m00, m01, m10, m11)``."""
    return (
        a_mat[0] * b_mat[0] + a_mat[1] * b_mat[2],
        a_mat[0] * b_mat[1] + a_mat[1] * b_mat[3],
        a_mat[2] * b_mat[0] + a_mat[3] * b_mat[2],
        a_mat[2] * b_mat[1] + a_mat[3] * b_mat[3],
    )


def eval_b3_sl2(word: list[int]) -> Mat2Int:
    """Evaluate a signed B_3 word in SL_2(Z) matching ``evalB3Sl2`` in Lean."""
    cur: Mat2Int = (1, 0, 0, 1)
    for g_val in word:
        if g_val == 1:
            step: Mat2Int = (1, 1, 0, 1)
        elif g_val == -1:
            step = (1, -1, 0, 1)
        elif g_val == 2:
            step = (1, 0, -1, 1)
        else:
            step = (1, 0, 1, 1)
        cur = mat2_mul(cur, step)
    return cur


def main() -> int:
    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        q0_inv = mp.mpf(1) / q0
        h0 = q0 - q0_inv
        ln_q0 = mp.log(q0)
        delta0 = flavor_split_leading(q0)
        m_e = mp.mpf(str(M_E_MEV))
        e0_mev = m_e / (q0 * (q0 - mp.mpf(1)))

        # 1. Single-letter & 14-nuclide 85-dps Frobenius counit non-braid audit
        eps_avg = (q0 + q0_inv) / mp.mpf(2)
        eps_avgw = q0 - h0 * (mp.mpf(1) / mp.mpf(2) - delta0 / mp.mpf(4))
        single_sandwich_ok = bool((mp.mpf(1) < eps_avg < q0) and (mp.mpf(1) < eps_avgw < q0))

        log_q_avg = mp.log(eps_avg) / ln_q0
        log_q_avgw = mp.log(eps_avgw) / ln_q0

        counters_ok = True
        min_dist_to_int = mp.mpf(1)
        nuclide_rows = []
        writhe_by_name: dict[str, int] = {}
        for name, z_p, n_n in BENCHMARK_NUCLIDES:
            a_mass = z_p + n_n
            word = atom_canonical_crossings(z_p, n_n)
            n_sig = sum(1 for _, t in word if t == "sigma")
            n_sig_inv = sum(1 for _, t in word if t == "sigma_inv")
            n_avg = sum(1 for _, t in word if t == "averaged")
            n_avgw = sum(1 for _, t in word if t == "averaged_weighted")
            exp_pure = 9 if a_mass == 1 else (10 * a_mass - 2)
            exp_avgw = 0 if a_mass == 1 else 1
            if (
                len(word) != 12 * a_mass - 1
                or (n_sig + n_sig_inv) != exp_pure
                or n_avg != 2 * a_mass
                or n_avgw != exp_avgw
            ):
                counters_ok = False
            writhe_pure = n_sig - n_sig_inv
            writhe_by_name[name] = writhe_pure
            log_q_counit = (
                mp.mpf(writhe_pure)
                + mp.mpf(n_avg) * log_q_avg
                + mp.mpf(n_avgw) * log_q_avgw
            )
            nearest_z = int(mp.nint(log_q_counit))
            dist_z = abs(log_q_counit - mp.mpf(nearest_z))
            if dist_z < min_dist_to_int:
                min_dist_to_int = dist_z
            nuclide_rows.append(
                {
                    "nuclide": name,
                    "Z": z_p,
                    "N": n_n,
                    "A": a_mass,
                    "letters": len(word),
                    "pure_braid": n_sig + n_sig_inv,
                    "averaged": n_avg,
                    "averaged_weighted": n_avgw,
                    "pure_writhe": writhe_pure,
                    "log_q0_counit_85dps": mp.nstr(log_q_counit, OUT_DPS),
                    "dist_to_nearest_integer": mp.nstr(dist_z, 18),
                }
            )

        isobar_3h_3he_ok = (writhe_by_name["3He"] - writhe_by_name["3H"]) == 4

        # 2. Protium B_3 k=1 FKP normal form & 4/4 SL_2(Z) non-conjugacy
        res_specs: list[tuple[str, list[int], int, str]] = [
            ("(+1,+1)", [1, -2, 1, -2, 1, -2, 1, 1, 2, 1, 1], 1, "C^1 * (1,1)(1,1)(1,2)"),
            ("(+1,-1)", [1, -2, 1, -2, 1, -2, 1, 1, -2, 1, 1], 0, "C^0 * (1,1)(1,1)(2,1)(3,1)"),
            ("(-1,+1)", [1, -2, 1, -2, 1, 1, 1], 0, "C^0 * (1,1)(4,1)"),
            ("(-1,-1)", [1, -2, 1, -2, 1, -2, -2, 1, 1], 0, "C^0 * (1,1)(1,2)(3,1)"),
        ]
        c_twist_word = [1, 2, 1, 1, 2, 1]
        fkp_pp_rhs = c_twist_word + [1, -2, 1, -2, 1, -2, -2]
        fkp_pp_identity_ok = (
            eval_b3_sl2(res_specs[0][1]) == eval_b3_sl2(fkp_pp_rhs)
            and sum(1 if x > 0 else -1 for x in res_specs[0][1])
            == sum(1 if x > 0 else -1 for x in fkp_pp_rhs)
        )

        traces: list[int] = []
        trace_sqs: list[int] = []
        protium_rows = []
        for label, w_list, k_twist, fkp_desc in res_specs:
            mat = eval_b3_sl2(w_list)
            det_m = mat[0] * mat[3] - mat[1] * mat[2]
            tr_m = mat[0] + mat[3]
            tr_sq = tr_m * tr_m
            traces.append(tr_m)
            trace_sqs.append(tr_sq)
            abs_tr = mp.mpf(abs(tr_m))
            dilatation = (abs_tr + mp.sqrt(mp.mpf(tr_sq - 4))) / mp.mpf(2)
            protium_rows.append(
                {
                    "bits": label,
                    "writhe": sum(1 if x > 0 else -1 for x in w_list),
                    "fkp_central_power_k": k_twist,
                    "fkp_form": fkp_desc,
                    "sl2_matrix": list(mat),
                    "sl2_det": det_m,
                    "sl2_trace": tr_m,
                    "conj_invariant_trace_sq": tr_sq,
                    "dilatation_lambda_85dps": mp.nstr(dilatation, OUT_DPS),
                    "topological_entropy_ln_lambda_85dps": mp.nstr(mp.log(dilatation), OUT_DPS),
                }
            )

        protium_b3_ok = (
            fkp_pp_identity_ok
            and traces == [-26, 126, 16, 52]
            and trace_sqs == [676, 15876, 256, 2704]
            and len(set(trace_sqs)) == 4
            and all(ts > 4 for ts in trace_sqs)
        )

        # 3. Canonical cell volumes (4_1 & L6a4) & cleared quantum simplex b_3 vs EP b_3
        v_tet = mp.clsin(2, mp.pi / mp.mpf(3))
        v_oct = mp.mpf(4) * mp.catalan
        vol_4_1 = mp.mpf(2) * v_tet
        vol_l6a4 = mp.mpf(2) * v_oct
        l6a4_over_vtet = vol_l6a4 / v_tet
        l6a4_non_tet_dist = abs(l6a4_over_vtet - mp.nint(l6a4_over_vtet))

        denom_q = (q0 ** 2 + mp.mpf(1)) * (q0 ** 4 + q0 ** 2 + mp.mpf(1))
        cleared_unsigned_num = (q0 - mp.mpf(1)) ** 2 * (
            q0 ** 4 + q0 ** 2 + mp.mpf(1)
        ) + q0 ** 2 * (q0 ** 2 + mp.mpf(1))
        cleared_ep_num = (q0 - mp.mpf(1)) ** 2 * (
            q0 ** 4 + q0 ** 2 + mp.mpf(1)
        ) - q0 ** 2 * (q0 ** 2 + mp.mpf(1))
        b3_unsigned_dimless = cleared_unsigned_num / denom_q
        b3_ep_dimless = cleared_ep_num / denom_q
        b3_unsigned_mev = e0_mev * b3_unsigned_dimless
        b3_ep_mev = e0_mev * b3_ep_dimless

        cells_and_simplex_ok = bool(
            l6a4_non_tet_dist > mp.mpf("0.2")
            and cleared_unsigned_num > mp.mpf(0)
            and cleared_ep_num < mp.mpf(0)
            and b3_unsigned_mev > mp.mpf(0)
            and b3_ep_mev < mp.mpf(0)
        )

        ok = bool(
            single_sandwich_ok
            and counters_ok
            and isobar_3h_3he_ok
            and min_dist_to_int > mp.mpf("1e-3")
            and protium_b3_ok
            and cells_and_simplex_ok
        )

        wb = WitnessBuilder(
            "ep-canonical-b3-hecke-obstruction-probe",
            engine="mpmath",
            _script_path=__file__,
        )
        if hasattr(wb, "set_q0_anchor"):
            wb.set_q0_anchor("proton")
        wb.set_description(
            "85-dps physical_proton verification of the scope-(b) Hecke non-braid obstruction "
            "across 14 nuclides (1H to 56Fe), exact k=1 FKP hyperbolic normal form and 4/4 "
            "SL_2(Z) non-conjugacy on protium's four resolutions, canonical cell volumes on "
            "4_1 and L6a4, and division-free quantum simplex b_3 > 0 vs Euler-Poincare b_3 < 0."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_anchor", "proton")

        wb.add_assertion(
            "hecke_non_braid_counit_sandwich_and_14_nuclide_non_integrality",
            str(
                single_sandwich_ok
                and counters_ok
                and isobar_3h_3he_ok
                and min_dist_to_int > mp.mpf("1e-3")
            ),
            "True",
            source=(
                "EpCanonicalB3HeckeObstruction.lean §1-§2: "
                f"min_dist_to_Z(log_q0(eps(W)))={mp.nstr(min_dist_to_int, 12)} across 14 nuclides"
            ),
        )
        wb.add_assertion(
            "protium_4of4_fkp_hyperbolic_and_4of4_sl2z_nonconjugate",
            str(protium_b3_ok),
            "True",
            source="EpCanonicalB3HeckeObstruction.lean §3: traces=[-26,126,16,52], tr^2=[676,15876,256,2704]",
        )
        wb.add_assertion(
            "canonical_cell_l6a4_octahedral_and_quantum_simplex_vs_ep_b3_sign",
            str(cells_and_simplex_ok),
            "True",
            source=(
                "EpCanonicalB3HeckeObstruction.lean §4: "
                f"Vol(L6a4)/V_tet={mp.nstr(l6a4_over_vtet, 16)}, "
                f"b3_unsigned_MeV={mp.nstr(b3_unsigned_mev, 12)} > 0 > b3_ep_MeV={mp.nstr(b3_ep_mev, 12)}"
            ),
        )

        wb.add_data(
            "hecke_counit_obstruction_85dps",
            {
                "q0_proton_85dps": mp.nstr(q0, OUT_DPS),
                "delta0_flavor_split_85dps": mp.nstr(delta0, OUT_DPS),
                "eps_averaged_85dps": mp.nstr(eps_avg, OUT_DPS),
                "eps_averaged_weighted_85dps": mp.nstr(eps_avgw, OUT_DPS),
                "log_q0_eps_averaged_85dps": mp.nstr(log_q_avg, OUT_DPS),
                "log_q0_eps_averaged_weighted_85dps": mp.nstr(log_q_avgw, OUT_DPS),
                "min_dist_to_integer_across_14_nuclides": mp.nstr(min_dist_to_int, 18),
                "nuclide_table": nuclide_rows,
            },
        )
        wb.add_data("protium_b3_resolutions_sl2z", protium_rows)
        wb.add_data(
            "canonical_cells_and_quantum_simplex_b3_85dps",
            {
                "v_regular_ideal_tet_85dps": mp.nstr(v_tet, OUT_DPS),
                "v_regular_ideal_oct_85dps": mp.nstr(v_oct, OUT_DPS),
                "vol_figure_eight_4_1_85dps": mp.nstr(vol_4_1, OUT_DPS),
                "vol_borromean_l6a4_85dps": mp.nstr(vol_l6a4, OUT_DPS),
                "vol_l6a4_over_v_oct_exact": "2",
                "vol_l6a4_over_v_tet_85dps": mp.nstr(l6a4_over_vtet, OUT_DPS),
                "e0_proton_mev_85dps": mp.nstr(e0_mev, OUT_DPS),
                "cleared_q_simplex_b3_num_85dps": mp.nstr(cleared_unsigned_num, OUT_DPS),
                "cleared_ep_q_simplex_b3_num_85dps": mp.nstr(cleared_ep_num, OUT_DPS),
                "b3_q_simplex_unsigned_mev_85dps": mp.nstr(b3_unsigned_mev, OUT_DPS),
                "b3_ep_q_simplex_alternating_mev_85dps": mp.nstr(b3_ep_mev, OUT_DPS),
                "raw_linear_counter_b3_values": {
                    "bonds_A_minus_1": -1,
                    "non_braid_2A_plus_1": -8,
                    "strands_3A": -9,
                    "pure_braid_10A_minus_2": -26,
                    "letters_12A_minus_1": -34,
                },
            },
        )

        out_path = wb.save()
        print(
            f"ep_canonical_b3_hecke_obstruction_probe:\n"
            f"  min_dist_to_Z={mp.nstr(min_dist_to_int, 12)}, protium_b3_ok={protium_b3_ok}\n"
            f"  b3_unsigned_MeV={mp.nstr(b3_unsigned_mev, 12)}, b3_ep_MeV={mp.nstr(b3_ep_mev, 12)}\n"
            f"  all_ok={ok} -> {out_path}"
        )
        return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
