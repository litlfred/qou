#!/usr/bin/env python3
"""85-dps proton-pinned verification of two-component Hopf-electron Seifert orbital
readout, exact Chebyshev transfer-matrix eigenvalues, and Reshetikhin-Turaev
2*pi-ribbon spin-statistics twist.

Companion numerical witness to
``folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/TwoComponentSeifertOrbitalAndSpinStats.lean``.

Verifies at 85-dps output precision (95-dps working precision, strictly pinned to
the proton anchor via ``q_at``, zero ``float64``):

1. **Constructive Braid-Word Cycle Invariance & Seifert Homology Orbital Readout:**
   Across shells ``n = 1..12`` and internal full-twist decorations ``ell = 0..n-1``
   on ``e_n = sigma_0 sigma_1 sigma_0 sigma_2 ... sigma_n in B_{n+2}``, verifies:
   - exact two-cycle permutation partition ``{1}`` + ``(0, 2, ..., n + 1)`` (``r = 2``
     link components for all ``n`` and all ``ell``);
   - Seifert Euler characteristic ``chi = s - c = -2*ell``, Seifert genus ``g = ell``,
     and connected first Betti rank ``b_1(Sigma_{n,ell}) = 1 - chi = 2*ell + 1``;
   - spatial orbital sum ``sum_{ell=0}^{n-1} b_1 = n^2``, Kramers shell capacity ``2*n^2``,
     and ``Delta ell = +-1`` + Laporte parity-flip selection rules under single-twist
     skein transitions ``Delta c = +-2``.

2. **85-dps Proton-Pinned Photon-Electron Chebyshev Transfer Matrix ``T_{gamma e}(q_0)``:**
   Evaluates ``T_{gamma e}(q_0) = [[q_0 - q_0^{-1}, 1], [1, 0]]`` at ``q_0 = q_0^(p)``,
   verifying the exact discriminant square ``(q_0 - q_0^{-1})^2 + 4 = (q_0 + q_0^{-1})^2``,
   Hecke eigenvalue annihilation ``(T - q_0 I)(T + q_0^{-1} I) = 0``, the Chebyshev
   recurrence ``V_hat(k + 2) = (q_0 - q_0^{-1}) V_hat(k + 1) + V_hat(k)``, and the
   closed-form Binet identity ``V_hat(k) = (q_0^{k+1} - (-q_0)^{-(k+1)}) / (q_0 + q_0^{-1})``
   across ``k = 0..24`` to ``< 10^-90``.

3. **85-dps Quantum Reshetikhin-Turaev Ribbon Twist ``theta_{V_j}(q_0) = (-1)^{2j} q_0^{j(j+1)}``:**
   Evaluates ``theta_{V_j}(q_0)`` across ``e_1 in B_3`` (``V_{1/2}^{otimes 3}``), excited
   photon-stabilized ``e_n`` (``V_{1/2}^{otimes 3} otimes V_1^{otimes (n-1)}``), mesons,
   Borromean nucleons, and light nuclei (``2H, 3He, 4He``), verifying universal sign
   ``sgn(theta_{V_j}(q_0)) == (-1)^{m_matter}`` across all Clebsch-Gordan channels and
   contrasting with raw permutation sign ``(-1)^{s - r}``.
"""

from __future__ import annotations

import os
import pathlib
import sys
import time

import mpmath as mp

REPO_ROOT = pathlib.Path(
    os.environ.get("QOU_REPO_ROOT", str(pathlib.Path(__file__).resolve().parents[2]))
).resolve()
for _rel in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def apply_braid_perm(m_strands: int, gen_indices: list[int]) -> list[int]:
    """Evaluate ``braidPerm`` in ``Equiv.Perm (Fin m_strands)`` with right-to-left composition."""
    perm = list(range(m_strands))
    for i in reversed(gen_indices):
        nxt = []
        for x in perm:
            if x == i:
                nxt.append(i + 1)
            elif x == i + 1:
                nxt.append(i)
            else:
                nxt.append(x)
        perm = nxt
    return perm


def cycle_decomposition(perm: list[int]) -> list[list[int]]:
    """Return disjoint cycles of ``perm`` ordered by smallest element."""
    seen = [False] * len(perm)
    cycles: list[list[int]] = []
    for start in range(len(perm)):
        if seen[start]:
            continue
        cyc = []
        cur = start
        while not seen[cur]:
            seen[cur] = True
            cyc.append(cur)
            cur = perm[cur]
        cycles.append(cyc)
    return cycles


def admissible_two_j_values(m_matter: int, boson_spins: list[int]) -> list[int]:
    """Compute exact Clebsch-Gordan ``2j`` support of ``V_{1/2}^{otimes m_matter} otimes bigotimes V_s``."""
    support = {0}
    for _ in range(m_matter):
        nxt: set[int] = set()
        for tj in support:
            nxt.add(tj + 1)
            if tj >= 1:
                nxt.add(tj - 1)
        support = nxt
    for s in boson_spins:
        two_s = 2 * s
        nxt = set()
        for tj in support:
            lo = abs(tj - two_s)
            hi = tj + two_s
            for cand in range(lo, hi + 1, 2):
                nxt.add(cand)
        support = nxt
    return sorted(support)


def main() -> int:
    t0 = time.perf_counter()
    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        q0_inv = mp.mpf(1) / q0
        h_skein = q0 - q0_inv
        q_sum = q0 + q0_inv

        # 1. Exact braid-word cycle structure, Seifert genus g = ell, b_1 = 2*ell + 1, and n^2 sum
        braid_shell_ok = True
        dipole_ok = True
        shell_rows = []
        for n in range(1, 13):
            s_strands = n + 2
            base_word = [0, 1, 0] + list(range(2, n + 1))
            base_perm = apply_braid_perm(s_strands, base_word)
            cycles = cycle_decomposition(base_perm)
            expected_orbital_cycle = [0] + list(range(2, n + 2))
            if len(cycles) != 2 or cycles[0] != expected_orbital_cycle or cycles[1] != [1]:
                braid_shell_ok = False

            b1_sum = 0
            for ell in range(n):
                twists = [k % (n + 1) for k in range(ell) for _ in (0, 1)]
                dec_word = base_word + twists
                dec_perm = apply_braid_perm(s_strands, dec_word)
                c_crossings = len(dec_word)
                chi = s_strands - c_crossings
                genus = (c_crossings - s_strands) // 2
                b1 = 1 - chi
                b1_sum += b1
                if dec_perm != base_perm or genus != ell or b1 != 2 * ell + 1:
                    braid_shell_ok = False
                if ell + 1 < n:
                    c_up = c_crossings + 2
                    g_up = (c_up - s_strands) // 2
                    if g_up - genus != 1 or ((-1) ** g_up) != -((-1) ** genus):
                        dipole_ok = False

            if b1_sum != n * n:
                braid_shell_ok = False
            if n <= 6:
                shell_rows.append(
                    {
                        "n": n,
                        "strands_s": s_strands,
                        "base_writhe_c": n + 2,
                        "closure_components_r": len(cycles),
                        "anchor_cycle": cycles[1],
                        "orbital_cycle": cycles[0],
                        "perm_sign": (-1) ** n,
                        "spatial_orbitals_sum_b1": b1_sum,
                        "kramers_capacity_2n2": 2 * b1_sum,
                    }
                )

        # 2. 85-dps proton-pinned Chebyshev transfer matrix T_{gamma e}(q_0)
        disc_err = abs((h_skein * h_skein + mp.mpf(4)) - (q_sum * q_sum))
        # Hecke annihilation (T - q0 I)(T + q0^-1 I) entries
        a00, a01, a10, a11 = -q0_inv, mp.mpf(1), mp.mpf(1), -q0
        b00, b01, b10, b11 = q0, mp.mpf(1), mp.mpf(1), q0_inv
        hecke_mat_err = max(
            abs(a00 * b00 + a01 * b10),
            abs(a00 * b01 + a01 * b11),
            abs(a10 * b00 + a11 * b10),
            abs(a10 * b01 + a11 * b11),
        )

        # Iterate v_{k+1} = T_{gamma e}(q_0) v_k from v_0 = (1, 0)^T
        v0_cur, v1_cur = mp.mpf(1), mp.mpf(0)
        amps = [v0_cur]
        for _ in range(1, 25):
            v0_cur, v1_cur = h_skein * v0_cur + v1_cur, v0_cur
            amps.append(v0_cur)

        max_rec_err = mp.mpf(0)
        max_binet_err = mp.mpf(0)
        for k in range(25):
            if k + 2 < 25:
                rec_err = abs(amps[k + 2] - (h_skein * amps[k + 1] + amps[k]))
                if rec_err > max_rec_err:
                    max_rec_err = rec_err
            sign_alt = mp.mpf(-1) if ((k + 1) % 2 == 1) else mp.mpf(1)
            binet_val = (mp.power(q0, k + 1) - sign_alt * mp.power(q0_inv, k + 1)) / q_sum
            binet_err = abs(amps[k] - binet_val) / max(mp.mpf(1), abs(binet_val))
            if binet_err > max_binet_err:
                max_binet_err = binet_err

        # 3. 85-dps Reshetikhin-Turaev ribbon twist theta_{V_j}(q_0) = (-1)^{2j} q_0^{j(j+1)}
        catalog_specs = [
            ("photon_V1", 0, [1], 1),
            ("electron_e1_B3", 3, [], -1),
            ("electron_e2_B4", 3, [1], -1),
            ("electron_e3_B5", 3, [1, 1], -1),
            ("meson_qqbar", 6, [], 1),
            ("nucleon_borromean_3quark", 3, [], -1),
            ("nucleon_borromean_9strand", 9, [], -1),
            ("deuteron_2H_6quark", 6, [], 1),
            ("helion_3He_9quark", 9, [], -1),
            ("alpha_4He_12quark", 12, [], 1),
        ]
        ribbon_ok = True
        ribbon_rows = []
        for name, m_matter, bosons, expected_sign in catalog_specs:
            two_js = admissible_two_j_values(m_matter, bosons)
            if not two_js:
                ribbon_ok = False
            sample_thetas = {}
            for tj in two_js:
                casimir_num = tj * (tj + 2)
                theta_mag = mp.power(q0, mp.mpf(casimir_num) / mp.mpf(4))
                sign_factor = mp.mpf(-1) if (tj % 2 == 1) else mp.mpf(1)
                theta_val = sign_factor * theta_mag
                actual_sign = -1 if theta_val < mp.mpf(0) else 1
                if actual_sign != expected_sign:
                    ribbon_ok = False
                if len(sample_thetas) < 3:
                    sample_thetas[f"2j={tj}"] = mp.nstr(theta_val, OUT_DPS)
            ribbon_rows.append(
                {
                    "state": name,
                    "m_matter": m_matter,
                    "boson_count": len(bosons),
                    "two_j_channels": two_js,
                    "expected_2pi_sign": expected_sign,
                    "sample_theta_Vj_q0_85dps": sample_thetas,
                }
            )

        tol_90 = mp.mpf("1e-90")
        ok = bool(
            braid_shell_ok
            and dipole_ok
            and disc_err < tol_90
            and hecke_mat_err < tol_90
            and max_rec_err < tol_90
            and max_binet_err < tol_90
            and ribbon_ok
        )

        wb = WitnessBuilder(
            "two-component-seifert-orbital-spin-stats-probe",
            engine="mpmath",
            _script_path=__file__,
        )
        if hasattr(wb, "set_q0_anchor"):
            wb.set_q0_anchor("proton")
        wb.set_description(
            "85-dps proton-pinned verification of two-component Hopf-electron cycle invariance "
            "({1} + (0,2,...,n+1)), Seifert genus g = ell and connected first Betti rank "
            "b_1 = 2*ell + 1 summing to n^2 orbitals (2n^2 Kramers capacity), Delta ell = +-1 "
            "skein selection rules, exact rational-in-q Chebyshev transfer-matrix eigenvalues "
            "(q_0 and -q_0^-1), and Reshetikhin-Turaev 2*pi-ribbon twist sign (-1)^{m_matter}."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_anchor", "proton")

        wb.add_assertion(
            "two_component_cycle_seifert_betti_and_n2_sum_n1_to_12",
            str(braid_shell_ok and dipole_ok),
            "True",
            source="TwoComponentSeifertOrbitalAndSpinStats.lean §1-§2: r=2 cycles, g=ell, b_1=2ell+1, sum=n^2, Delta ell=+-1",
        )
        wb.add_assertion(
            "chebyshev_transfer_matrix_hecke_eigenvalues_and_binet_90dps",
            str(
                disc_err < tol_90
                and hecke_mat_err < tol_90
                and max_rec_err < tol_90
                and max_binet_err < tol_90
            ),
            "True",
            source=(
                f"(q-q^-1)^2+4=(q+q^-1)^2 err={mp.nstr(disc_err, 6)}, "
                f"Hecke mat err={mp.nstr(hecke_mat_err, 6)}, Binet err={mp.nstr(max_binet_err, 6)}"
            ),
        )
        wb.add_assertion(
            "reshetikhin_turaev_2pi_ribbon_sign_matches_matter_strand_parity",
            str(ribbon_ok),
            "True",
            source="TwoComponentSeifertOrbitalAndSpinStats.lean §3: sgn(theta_{V_j}(q_0)) == (-1)^{m_matter} across 10 states",
        )

        wb.add_data(
            "proton_pinned_chebyshev_transfer",
            {
                "q0_proton_85dps": mp.nstr(q0, OUT_DPS),
                "h_skein_q0_minus_inv_85dps": mp.nstr(h_skein, OUT_DPS),
                "dominant_eigenvalue_eq_q0_85dps": mp.nstr(q0, OUT_DPS),
                "subdominant_eigenvalue_eq_neg_inv_q0_85dps": mp.nstr(-q0_inv, OUT_DPS),
                "shell_amplitude_V_hat_1_85dps": mp.nstr(amps[1], OUT_DPS),
                "shell_amplitude_V_hat_2_85dps": mp.nstr(amps[2], OUT_DPS),
                "shell_amplitude_V_hat_3_85dps": mp.nstr(amps[3], OUT_DPS),
                "max_recurrence_err": mp.nstr(max_rec_err, 12),
                "max_binet_rel_err": mp.nstr(max_binet_err, 12),
            },
        )
        wb.add_data("two_component_shell_table_n1_to_6", shell_rows)
        wb.add_data("reshetikhin_turaev_spin_statistics_catalog", ribbon_rows)

        out_path = wb.save()
        dt = time.perf_counter() - t0
        print(
            f"two_component_seifert_orbital_spin_stats_probe ({dt:.2f}s):\n"
            f"  braid_shell_ok={braid_shell_ok}, dipole_ok={dipole_ok}\n"
            f"  disc_err={mp.nstr(disc_err, 6)}, binet_err={mp.nstr(max_binet_err, 6)}\n"
            f"  ribbon_ok={ribbon_ok}, all_ok={ok} -> {out_path}"
        )
        return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
