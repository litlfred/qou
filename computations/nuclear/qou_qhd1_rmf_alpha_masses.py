#!/usr/bin/env python3
# polynomial_q_not_applicable: Shared zero-fit 110-dps QOU QHD-I RMF + deformed PN3 Strutinsky nuclear binding, bare nuclear mass M_nuc^QOU(Z,N), reduced mass mu_QOU, and derived Q_alpha^QOU evaluator for alpha-decay probes (drains F30 AME2020/CODATA mass inputs).
"""
STATUS (owner card 2027-01-01 16:46:30Z, "Move them to comparisons"; follows the cards of
15:48:48Z, "Keep, label as not derived", and 16:29:01Z, "Do both"):
  Not derived from QOU. Comparison only. This module builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither, so every number that passes
  through that table carries 2 selected parameters. Under the owner ruling of 2026-12-15
  ("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
  derivation unless QOU itself drives it") no derivation may cite this module or its
  witness. Its users (bcs_alpha_preformation, alpha_spectrum_preformation and nuclear_wave12_alpha_decay_wkb_gamow) take reduced masses and the "QOU Q_alpha" arm from it. Any "zero fit" or "selected = none" wording below does not hold
  for numbers that pass through that table. No value changed with this label.

qou_qhd1_rmf_alpha_masses.py — Zero-fit QOU QHD-I RMF + closed-Td FCC + deformed
PN3 Strutinsky nuclear mass and derived Q_alpha^QOU evaluator (110-dps working,
zero float64, zero external AME2020/CODATA mass inputs).

Evaluates strictly from QOU's three physical calibrations (Cal_e, Cal_q, Cal_pi)
using the exact same QHD-I RMF functional certified in
`she_alpha_chains_and_separation_probe.py` (`arm5_qhd1_rmf`) and
`canted_isovector_rmf_2548_binding_collapse_probe.py`.
"""
from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _build_hermite4_strutinsky_95dps,
    _build_pn3_deformed_tables_flint,
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402


def compute_qou_qhd1_alpha_masses(
    emitters_zn: list[tuple[int, int]],
    work_dps: int = 110,
    flint_dps: int = 110,
) -> dict[str, Any]:
    """Compute pure-QOU nuclear binding energies, bare nuclear masses M_nuc^QOU(Z,N),
    derived Q_alpha^QOU(Z,N), and reduced masses mu_QOU(Z,N) for each emitter (Z,N)
    and its daughter (Z-2,N-2), plus 4He (2,2), using zero external AME/CODATA mass inputs.
    """
    with mp.workdps(work_dps):
        zero, one, two, three, four, five, six, eight = (
            mp.mpf(x) for x in (0, 1, 2, 3, 4, 5, 6, 8)
        )
        half = one / two

        q0 = q_at(work_dps)
        qi0 = one / q0
        h0 = q0 - qi0
        q_half_inv = one / mp.sqrt(q0)
        z_m = (q0 ** 3) / (q0 ** 2 + one)

        def qint(n: int) -> mp.mpf:
            return (q0 ** n - q0 ** (-n)) / h0

        n2, n3, n4 = qint(2), qint(3), qint(4)
        rho = mp.sqrt(n2 * n3 / n4)
        eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)

        mu_minus = (q0 - z_m) / n2
        mu_plus = (z_m + qi0) / n2
        f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
        m_e = mp.mpf(str(M_E_MEV))
        u_n21 = m_e / f_n21

        def tower_f(x: mp.mpf) -> mp.mpf:
            return -li_2_q(-x, q0)

        f1 = tower_f(one)
        b_pn = u_n21 * (f1 - tower_f(mu_minus))
        b_like = u_n21 * (f1 - tower_f(mu_plus))
        w_face = b_pn * rho
        w_tet = b_pn * (rho ** 2)
        w_hinge = w_tet * eta_tv
        w_oct = b_pn * (rho ** 4)

        e2_mev_fm = alpha_em_hbar_c_mev_fm()
        lbar_pi = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c = m_pi * lbar_pi
        d_nn_fm = (three / two) * lbar_pi
        coul_unit = e2_mev_fm / d_nn_fm
        r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn_fm

        with mp.workdps(work_dps):
            m_p_pred, m_n_pred = proton_neutron_mass_mev()
        m_n_avg = half * (m_p_pred + m_n_pred)

        rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
        kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
        kf_mev = kf_fm * hbar_c
        a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
        kappa_weyl = ((mp.mpf(9) * mp.pi / eight) ** (two / three)) / three
        hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)
        d_thomas = (q0 - one) / (four * (q0 ** 2))

        s4 = one / n2
        a_vol_armc_inf = (
            six * s4 * b_like
            + four * s4 * (b_pn - b_like)
            + two * w_face
            + half * w_tet
            + (three / two) * w_hinge
            + (one / six) * w_oct
        )

        m_star_rmf, _, _, _, w_so_rmf, _ = _solve_walecka_qhd1_95dps(
            m_n_avg, kf_mev, a_vol_armc_inf
        )
        c_so_qhd1 = (w_so_rmf / (two * (m_star_rmf ** 2))) * hw_bm_pref

        fcc_pts = build_fcc_shell_ordering(340, layers=False)
        td_closures: list[int] = []
        for idx_pt in range(len(fcc_pts)):
            d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
            if (
                idx_pt + 1 == len(fcc_pts)
                or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
            ):
                td_closures.append(idx_pt + 1)
        heavy_td_shells = [ac for ac in td_closures if ac >= 68]

        edge_share_mp: dict[int, mp.mpf] = {-1: one}
        for kc in range(5):
            edge_share_mp[kc] = z_m * (q_half_inv ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit)
            for ac in heavy_td_shells
        }
        us_td = [mp.mpf(ac) ** (-one / three) for ac in heavy_td_shells]
        u2s_td = [u * u for u in us_td]
        chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj_ch = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td_shells])
            for ic, cn in enumerate(chan_names)
        }
        ys_coul = [
            td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
            for ac in heavy_td_shells
        ]
        coul_c0, coul_c2 = _project_two_term_95dps(u2s_td, ys_coul)

        needed_zn: set[tuple[int, int]] = {(2, 2)}
        for zp, np_ in emitters_zn:
            needed_zn.add((zp, np_))
            needed_zn.add((zp - 2, np_ - 2))

        max_occ = max(max(z, n) for z, n in needed_zn)
        gamma_strut = six / five
        # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
        db_sph, _ = _build_hermite4_strutinsky_95dps(
            c_so_qhd1, d_thomas, gamma_strut, max_m=max_occ
        )
        tabs, e0_tab, _ = _build_pn3_deformed_tables_flint(
            c_so_qhd1, d_thomas, max_occ=max_occ
        )

        flint.ctx.dps = flint_dps
        zero_a = flint.arb(0)
        half_a = flint.arb(1) / flint.arb(2)
        three_a = flint.arb(3)
        tw7_a = flint.arb(27)
        def_cache: dict[tuple[int, int], mp.mpf] = {}
        pairs = {(z, n) if z <= n else (n, z) for z, n in needed_zn if z + n >= 2}
        for z_lo, n_hi in pairs:
            best = zero_a
            e0_zn = e0_tab[z_lo] + e0_tab[n_hi]
            for tab in tabs:
                ep, qp, lap = tab[z_lo]
                en, qn_, lan = tab[n_hi]
                c_g = -(ep + en - e0_zn)
                q_tot = qp + qn_
                la_tot = lap + lan
                prod_v = (la_tot + q_tot) * ((la_tot - half_a * q_tot) ** 2)
                vol_g = (
                    la_tot - three_a * (prod_v / tw7_a).root(3) if prod_v > zero_a else la_tot
                )
                val = c_g + vol_g
                if val > best:
                    best = val
            def_cache[(z_lo, n_hi)] = mp.mpf(best.mid().str(work_dps, radius=False))

        b_he4_qou = (four * b_pn + two * b_like + four * w_face + w_tet) - coul_unit
        b_qou: dict[tuple[int, int], mp.mpf] = {(2, 2): b_he4_qou}
        for z, n in sorted(needed_zn):
            if (z, n) == (2, 2):
                continue
            a = z + n
            am = mp.mpf(a)
            u_a = am ** (-one / three)
            inv_sqrt_a = one / mp.sqrt(am)
            ch_vals = [am * (proj_ch[cn][0] - proj_ch[cn][1] * u_a) for cn in chan_names]
            coul_pref = (coul_c0 - coul_c2 * (u_a ** 2)) * u_a
            hw_a = hw_bm_pref * u_a
            ec = zero if z < 2 else mp.mpf(z * (z - 1)) * coul_pref
            d_mp = mp.mpf(abs(n - z))
            y_cas = (d_mp * (d_mp + two)) / (am * am)
            u_y = one - y_cas if y_cas < one else zero
            bs = (
                ch_vals[0] * b_like
                + ch_vals[1] * u_y * (b_pn - b_like)
                + ch_vals[2] * w_face * u_y
                + ch_vals[3] * w_tet * (u_y ** 2)
                + ch_vals[4] * w_hinge * (u_y ** 4)
                + ch_vals[5] * w_oct * (two / three) * u_y
            )
            kin = -a_kin_k1 * (d_mp * d_mp) / (am * (one + kappa_weyl * u_a))
            z_lo, n_hi = (z, n) if z <= n else (n, z)
            sh_e = (db_sph[z] + db_sph[n] + def_cache[(z_lo, n_hi)]) * hw_a
            p_sgn = (1 if z % 2 == 0 else -1) + (1 if n % 2 == 0 else -1)
            pr_e = half * mp.mpf(p_sgn) * (three * w_tet) * inv_sqrt_a
            b_qou[(z, n)] = bs + kin + pr_e - ec + sh_e

        m_nuc_qou: dict[tuple[int, int], mp.mpf] = {
            (z, n): mp.mpf(z) * m_p_pred + mp.mpf(n) * m_n_pred - b_val
            for (z, n), b_val in b_qou.items()
        }
        m_alpha_qou = m_nuc_qou[(2, 2)]
        q_alpha_qou: dict[tuple[int, int], mp.mpf] = {}
        mu_qou: dict[tuple[int, int], mp.mpf] = {}
        for zp, np_ in emitters_zn:
            zd, nd = zp - 2, np_ - 2
            q_alpha_qou[(zp, np_)] = b_he4_qou + b_qou[(zd, nd)] - b_qou[(zp, np_)]
            m_d = m_nuc_qou[(zd, nd)]
            mu_qou[(zp, np_)] = (m_d * m_alpha_qou) / (m_d + m_alpha_qou)

        return {
            "m_p_qou": m_p_pred,
            "m_n_qou": m_n_pred,
            "b_he4_qou": b_he4_qou,
            "m_alpha_qou": m_alpha_qou,
            "b_qou": b_qou,
            "m_nuc_qou": m_nuc_qou,
            "q_alpha_qou": q_alpha_qou,
            "mu_qou": mu_qou,
        }
