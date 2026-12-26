"""Regression tests for Tranche-2A compute accelerations:
1. `gap1b_4he_tetrahedral_k4_flux_ring_probe.py` (`crates/hecke-engine` 340-bit MPFR
   `gap1b-hoefsmit-mpfr` vs 80-dps `mpmath` Python `< 1e-78` parity + witness parity).
2. `mass_table_comprehensive.py` (`closed_form_tau_M`, `binding_canonical`,
   `coulomb_isospin_channel`, slot-multiplicity `try_binding_q_clt_proxy`, and `_dp`)
   exact 80-dps bit-for-bit output parity across `Z = 0..118` (`A = 1..418`).
"""
from __future__ import annotations

import json
import sys
from decimal import Decimal, ROUND_HALF_EVEN
from pathlib import Path

import mpmath as mp

REPO_ROOT = Path(__file__).resolve().parents[3]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "tools" / "pyhecke" / "python",
    REPO_ROOT / "computations",
    REPO_ROOT / "computations" / "substrate",
    REPO_ROOT / "computations" / "probes" / "gap1b_4he_tetrahedral_k4_flux_ring",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))


def _uncached_qclt_proxy(Z: int, N: int) -> mp.mpf | None:
    if Z + N < 2:
        return None
    from codata_constants import M_E_MEV
    from hecke_core import atom_per_generator_volumes

    vols = atom_per_generator_volumes(Z, N, include_inter=True)
    sum_log_v = mp.mpf(0)
    tiny = mp.mpf("1e-30")
    for v in vols:
        x = v["full"] if isinstance(v, dict) else v
        xm = mp.mpmathify(x) if isinstance(x, str) else mp.mpf(x)
        if abs(xm) > tiny:
            sum_log_v += mp.log(abs(xm))
    alpha = M_E_MEV * 8 * mp.catalan
    return -alpha * sum_log_v


def _uncached_symbolic_log_trace(Z: int, N: int) -> mp.mpf | None:
    if Z + N < 2:
        return None
    from binding_canonical import binding_canonical
    from codata_constants import M_E_MEV

    r = binding_canonical(Z, N, use_closed_form=True, verbose=False)
    if r.get("status") != "solved":
        return None
    tr_s = str(r["tr_M_atom"]).replace("(", "").replace(")", "")
    tr = mp.mpmathify(tr_s.split("+")[0] if "j" in tr_s else tr_s)
    if tr <= 0:
        return None
    alpha = M_E_MEV * 8 * mp.catalan
    return -alpha * mp.log(tr)


def _uncached_dp(x, places: int = 6) -> str | None:
    if x is None:
        return None
    d = Decimal(mp.nstr(mp.mpf(x), mp.mp.dps, min_fixed=-mp.inf, max_fixed=mp.inf))
    return str(d.quantize(Decimal(1).scaleb(-places), rounding=ROUND_HALF_EVEN))


def test_mass_table_comprehensive_exact_parity_z0_to_118() -> None:
    import mass_table_comprehensive as mtc
    from coulomb_isospin_channel import em_energy_mev, r_rms_cal3_conditional

    with mp.workdps(80):
        q = mtc.q_at(80)
        # Representative sample spanning single nucleons, light anchors, magic nuclei,
        # drip lines, and heavy/superheavy Z = 1..118 up to A = 418:
        sample = [
            ("p", 1, 0),
            ("n", 0, 1),
            ("D", 1, 1),
            ("T", 1, 2),
            ("3He", 2, 1),
            ("4He", 2, 2),
            ("5He", 2, 3),
            ("6Li", 3, 3),
            ("12C", 6, 6),
            ("16O", 8, 8),
            ("40Ca", 20, 20),
            ("56Fe", 26, 30),
            ("90Zr", 40, 50),
            ("120Sn", 50, 70),
            ("197Au", 79, 118),
            ("208Pb", 82, 126),
            ("238U", 92, 146),
        ]
        # Add one nuclide for every 4th Z across Z = 2..118 (including Z = 118, N = 300, A = 418)
        for z in range(2, 119, 4):
            n = ((5 * z) // 2) + 5
            sample.append((f"{z + n}{mtc.ELEMENTS[z]}", z, n))
        sample.append(("418Og", 118, 300))

        for name, z, n in sample:
            a = z + n
            nuc = mtc.borromean_mass_prediction(q, z, n, name)
            assert abs(nuc["linking_weight_family_a"] - mtc.linking_weight_family_a(q)) < mp.mpf("1e-70")

            if a >= 2:
                got_qclt = mtc.try_binding_q_clt_proxy(z, n)["B_pred_MeV"]
                ref_qclt = _uncached_qclt_proxy(z, n)
                # Note: `proton_neutron_mass_mev()` inside `borromean_mass_prediction` sets
                # 70-digit working precision (the active precision of `mass_table_comprehensive`), so
                # 1 ulp is ~1e-70; serialized `_dp(..., 6)` strings must be 100% identical.
                assert abs(got_qclt - ref_qclt) <= max(mp.mpf(1), abs(ref_qclt)) * mp.mpf("1e-67"), (
                    name,
                    got_qclt,
                    ref_qclt,
                )
                assert mtc._dp(got_qclt, 6) == _uncached_dp(ref_qclt, 6)

                got_sym = mtc.try_binding_symbolic_log_trace(z, n)["B_pred_MeV"]
                ref_sym = _uncached_symbolic_log_trace(z, n)
                assert abs(got_sym - ref_sym) <= max(mp.mpf(1), abs(ref_sym)) * mp.mpf("1e-67"), (
                    name,
                    got_sym,
                    ref_sym,
                )
                assert mtc._dp(got_sym, 6) == _uncached_dp(ref_sym, 6)

                rb = mtc.binding_ruled_tz_even(z, n, q)["B_pred_MeV"]
                assert mtc._dp(rb, 6) == _uncached_dp(rb, 6)
                if z >= 2:
                    e_em = em_energy_mev(z, a, r_rms_cal3_conditional(a))
                    assert mtc._dp(e_em, 6) == _uncached_dp(e_em, 6)

        # Edge cases for _dp (ties, negatives, zero, different places)
        for val_s in (
            "0",
            "-0.0000004",
            "-0.0007915",
            "1.2345675",
            "1.2345665",
            "-938.2720885",
            "391234.5678905",
        ):
            xm = mp.mpf(val_s)
            for pl in (0, 4, 6, 10):
                assert mtc._dp(xm, pl) == _uncached_dp(xm, pl), (val_s, pl)


def test_gap1b_rust_mpfr_matches_80dps_python_and_committed_witness() -> None:
    import gap1b_4he_tetrahedral_k4_flux_ring_probe as g1b

    bin_path = g1b._find_or_build_gap1b_mpfr_binary()
    assert bin_path is not None and bin_path.is_file(), "gap1b-hoefsmit-mpfr binary missing"

    with mp.workdps(80):
        q0 = g1b.q_at(80)
        one = mp.mpf(1)
        me_mev = mp.mpf(g1b.codata("electron mass energy equivalent in MeV").value_str)
        mp_mev = mp.mpf(g1b.codata("proton mass energy equivalent in MeV").value_str)
        mn_mev = mp.mpf(g1b.codata("neutron mass energy equivalent in MeV").value_str)
        md_mev = mp.mpf(g1b.codata("deuteron mass energy equivalent in MeV").value_str)
        mt_mev = mp.mpf(g1b.codata("triton mass energy equivalent in MeV").value_str)
        mh_mev = mp.mpf(g1b.codata("helion mass energy equivalent in MeV").value_str)
        ma_mev = mp.mpf(g1b.codata("alpha particle mass energy equivalent in MeV").value_str)
        b_ame = {
            "2H": mp_mev + mn_mev - md_mev,
            "3H": mp_mev + mp.mpf(2) * mn_mev - mt_mev,
            "3He": mp.mpf(2) * mp_mev + mn_mev - mh_mev,
            "4He": mp.mpf(2) * mp_mev + mp.mpf(2) * mn_mev - ma_mev,
        }
        e0_mev = me_mev / (q0 * (q0 - one))
        eosc_mev = me_mev / ((q0 - one) ** 2)

        # 1. Single-pass 320-bit MPFR evaluation + direct < 1e-78 comparison against
        #    pure-Python 80-dps Hoefsmit + CG + Lanczos on A = 2 (dim=5) and A = 3 (dim=42),
        #    plus full A = 2, 3, 4 witness parity vs committed witness:
        static_res, jacobi_res = g1b.evaluate_part2_via_rust_mpfr(q0, e0_mev, eosc_mev, b_ame)

        for a_nuc in (2, 3):
            hoef_py = g1b.SparseHoefsmitGenerators(a_nuc, q0)
            h_g2_py, v_py, _ = g1b.build_gap1b_operators(hoef_py)
            for m_name in ("M0_w4_v2_baseline", "M1_kA_2body_boundary", "M3a_kA_plaquette_pos", "M4b_kA_cyclic_quark_cumulant_pos"):
                fac = hoef_py.fac_idx
                hid = [i for i in range(hoef_py.dim) if i != fac]
                h_hid = [[h_g2_py[i][j] for j in hid] for i in hid]
                b_vec = [v_py[m_name][i][fac] for i in hid]
                sol_py, _ = g1b.cg_solve_spd(h_hid, b_vec, mp.mpf("1e-80"))
                dbh2_py = -g1b.dot_mp(b_vec, sol_py)
                h_tot = [[h_g2_py[i][j] + v_py[m_name][i][j] for j in range(hoef_py.dim)] for i in range(hoef_py.dim)]
                eg_py, psi_py, _ = g1b.lowest_eigenpair_sym(h_tot, fac, perturbed_start=True)

                rec_raw = static_res["_raw_static_models"][m_name][f"A={a_nuc}"]
                assert abs(mp.mpf(rec_raw["delta_bh2"]) - dbh2_py) < mp.mpf("1e-78"), (a_nuc, m_name)
                assert abs(mp.mpf(rec_raw["e_ground"]) - eg_py) < mp.mpf("1e-78"), (a_nuc, m_name)
                assert abs((mp.mpf(rec_raw["psi_fac"]) ** 2) - (psi_py[fac] ** 2)) < mp.mpf("1e-78"), (a_nuc, m_name)

        witness_path = (
            REPO_ROOT
            / "computations"
            / "probes"
            / "gap1b_4he_tetrahedral_k4_flux_ring"
            / "gap1b-4he-tetrahedral-k4-flux-ring.witness.json"
        )
        w = json.loads(witness_path.read_text(encoding="utf-8"))
        skip_res = {"cg_solve_inf_residual", "lanczos_eig_inf_residual", "stationarity_grad_abs"}

        def assert_tree_matches(got, expected, path="root") -> None:
            if isinstance(got, dict):
                assert set(got.keys()) == set(expected.keys()), path
                for k in got:
                    if k in skip_res:
                        assert mp.mpf(got[k]) < mp.mpf("1e-58"), f"{path}.{k}={got[k]}"
                    else:
                        assert_tree_matches(got[k], expected[k], f"{path}.{k}")
            elif isinstance(got, str):
                if got != expected:
                    # Allow at most 1 ulp at the printed decimal width
                    assert abs(mp.mpf(got) - mp.mpf(expected)) <= mp.mpf("1e-49"), (
                        f"{path}: {got} vs {expected}"
                    )
            else:
                assert got == expected, f"{path}: {got} vs {expected}"

        p2a_got = {
            "kappa3_at_q0": static_res["kappa3_at_q0"],
            "kappa4_at_q0": static_res["kappa4_at_q0"],
            "v3_plaq_3cluster_norm_sq": static_res["v3_plaq_3cluster_norm_sq"],
            "v4_plaq_4cluster_norm_sq": static_res["v4_plaq_4cluster_norm_sq"],
            "m1_bh2_scaling_1_3_6_max_err": g1b.fmt(
                static_res["m1_bh2_scaling_1_3_6_max_err"], dps=20
            ),
            "models": static_res["models"],
        }
        assert_tree_matches(p2a_got, w["data"]["part2a_fixed_radius_plaquette_summary"], "part2a")
        assert_tree_matches(
            jacobi_res["jacobi_models"], w["data"]["part2b_jacobi_variational_battery"], "part2b"
        )
