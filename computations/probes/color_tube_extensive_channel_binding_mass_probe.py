#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of 3A-strand pivotal spectral pair weight q_0 M_1(q_0^{-1}), FCC tetrahedral-octahedral Euler/Delaunay void combinatorics, and zero-fit color-tube extensive channel across 2,542 AME2020 nuclides & 1,009 composite Q_beta.
"""
color_tube_extensive_channel_binding_mass_probe.py — Certified 85-dps, zero-float64 evaluator
for Wave-2 Accuracy Task 3 (`qou-ac3b`, addressing `qou-0c19` & `qou-h1e0`):

1. `3A`-strand two-endpoint pivotal framing & Rayleigh spectral-current pair weight:
   - Verifies `z_D * (q_0 + q_0^{-1}) = q_0^2` and `z_D = q_0^2 / [2]_{q_0}` (`< 1e-80` residual),
   - Verifies closed-loop Dirac-to-pivotal bridge `c_piv * M_Dirac(q_0^{-1}) = q_0 * M_1(q_0^{-1})`
     at `c_piv = q_0^2 / hbar_{q_0}` (`c_piv * (q_0 - 1) = q_0^3`),
   - Compares bare backward moment `M_1(q_0^{-1}) = 1954.262456...` (`b_pair_bare = 2.052544 MeV`,
     `-7.73%` vs deuteron; `Q_beta(n)`-unit slot-1 `2.01973 MeV`, `-9.21%`) against forward
     pivotal-framed `q_0 * M_1(q_0^{-1}) = 2169.189471...` (`b_pair = 2.278280 MeV`, `+2.41%`;
     `Q_beta(n)`-unit slot-1 `2.24186 MeV`, `+0.78%` without deuteron fitting).

2. `Lambda_FCC` tetrahedral-octahedral Delaunay honeycomb, Euler void identity & Hodge-2 grading:
   - Verifies `A - E + F - T - O_int == 1` (`chi(K_tet) - 1 == O_int`) identically across every
     mass number `A` in the 2,542-nuclide chart (`A = 2..250`),
   - Verifies `4 * (T - 2 * O_int) == F_10 - F_01` and the polyhedral Hodge-2 trace
     `3 * F + 4 * T + 8 * O_int == 3 * F_00 + 4 * (F_10 + F_01) + 5 * F_11`,
   - Verifies `O_int == 0` for all `A <= 7` (`0` shift on `2H`, `3H`, `3He`, `4He`).

3. Zero-fit 2,542-nuclide binding, heavy-`A` volume saturation & nuclear rest-mass evaluation:
   - Evaluates both the 4-hinge polar Turaev-Viro color-tube channel (`4 * w_hinge`, flavor-blind)
     and the balanced `3p + 3n` octahedral shelling channel (`b_pair * rho_{q_1}^4`, forced by
     `OctahedralShelling.shelling_oct_weight`) on the production contact-budget baseline and on
     `#13272`'s `T_d` / `O_h` radial-star + `a_kin^sphere(lambda_bar_pi)` + Kramers Hamiltonians,
   - Reports exact 85-dps before/after binding (`mean`, `median`, `weighted`, band-by-band signed
     & absolute errors), nuclear rest-mass (`mean`, `median` on both the `mass-table-comprehensive`
     Family-A nucleon baseline `0.0578%` median and canonical `T^3` nucleon baseline `0.0465%`
     median), and `1,009`-transition composite `Q_{beta^-}` (`0`-ulp exact isobaric invariance
     under the flavor-blind color-tube channel).

Backed by Stage-`T2` Lean module `QOU/Nuclear/ColorTubeExtensiveChannelAndSpectralPairWeight.lean`
(`0 sorry`, `0` custom axioms, `0 R/C`, `0 [Field]`, `0 field_simp`, `0 classical`, `0 Matrix`).
"""
from __future__ import annotations

from collections import defaultdict
import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
)
from q_parameter import q_at  # noqa: E402
from simplicial_hodge_binding_and_composite_qbeta_probe import (  # noqa: E402
    build_pure_mp_complex,
    precompute_star_polynomials,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)
from witness_base import WitnessBuilder  # noqa: E402

OUTPUT_DPS = 85


def _med(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    half_idx = nx // 2
    if nx % 2 == 1:
        return sx[half_idx]
    return (sx[half_idx - 1] + sx[half_idx]) / mp.mpf(2)


def _avg(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _eval_star_poly(
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_lab: int,
) -> mp.mpf:
    for z_start, g_len, (c0, c1, c2, c3, c4) in polys:
        if z_lab <= z_start + g_len:
            f = mp.mpf(z_lab - z_start) / mp.mpf(g_len)
            return c0 + f * (c1 + f * (c2 + f * (c3 + f * c4)))
    _zs, _gl, (c0, c1, c2, c3, c4) = polys[-1]
    return c0 + c1 + c2 + c3 + c4


def _eval_star_balanced_octs(
    octs: list[tuple[tuple[int, ...], mp.mpf]],
    stars: list[list[int]],
    a_val: int,
    z_lab: int,
) -> mp.mpf:
    """Exact elementary symmetric degree-3 (`3p + 3n`) probability sum on radial stars."""
    if not octs:
        return mp.mpf(0)
    one = mp.mpf(1)
    p_vec = [mp.mpf(0)] * a_val
    rem = z_lab
    for grp in stars:
        if rem <= 0:
            break
        g_len = len(grp)
        if rem >= g_len:
            for ix in grp:
                p_vec[ix] = one
            rem -= g_len
        else:
            f_val = mp.mpf(rem) / mp.mpf(g_len)
            for ix in grp:
                p_vec[ix] = f_val
            rem = 0
    acc = mp.mpf(0)
    for ids, cap6 in octs:
        dp0, dp1, dp2, dp3 = one, mp.mpf(0), mp.mpf(0), mp.mpf(0)
        for ix in ids:
            pv = p_vec[ix]
            qv = one - pv
            dp3 = dp3 * qv + dp2 * pv
            dp2 = dp2 * qv + dp1 * pv
            dp1 = dp1 * qv + dp0 * pv
            dp0 = dp0 * qv
        acc += cap6 * dp3
    return acc


def main() -> int:
    set_compute_dps(OUTPUT_DPS)
    t_start = time.perf_counter_ns()

    one, two, three, four, six, eight, nine = (
        mp.mpf(x) for x in (1, 2, 3, 4, 6, 8, 9)
    )
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_strict = mp.mpf("1e-80")

    q0 = q_at(OUTPUT_DPS + 10)
    q_inv = one / q0
    h0 = q0 - q_inv
    hbar_q0 = one - q_inv
    two_q0 = q0 + q_inv
    s_sym = one / two_q0
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h0

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_t3, m_n_t3 = proton_neutron_mass_mev()

    # ── 1. Section 1: 3A-Strand Pivotal Framing & Rayleigh Spectral Pair Weight ─
    pivotal_ratio_resid = max(
        abs(z_markov * two_q0 - (q0 ** 2)),
        abs(z_markov - (q0 ** 2) * s_sym),
    )
    m1_bare = (one + q_inv) / (hbar_q0 ** 3)
    q_m1_pivotal = (one + q0) / (hbar_q0 ** 3)
    m_dirac = hbar_q0 * q_inv * m1_bare
    c_piv = (q0 ** 2) / hbar_q0
    dirac_bridge_resid = max(
        abs(c_piv * (q0 - one) - (q0 ** 3)),
        abs(c_piv * m_dirac - q_m1_pivotal),
        abs((q_m1_pivotal - m1_bare) - (q0 - one) * m1_bare),
    )

    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=OUTPUT_DPS + 10)
    b1_k2 = slot1["b1_k2_markov"]

    b_pair_pivotal = m_e * q_m1_pivotal * b1_k2
    b_pair_bare = m_e * m1_bare * b1_k2
    b_like = b_pair_pivotal * slot1["w_like_over_pn"]
    w_face = b_pair_pivotal * rho_q1
    w_tet = b_pair_pivotal * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv
    w_oct_shelling = b_pair_pivotal * (rho_q1 ** 4)
    w_oct_polar_tv = four * w_hinge

    a_kin_sphere_mp = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2 / m_p_t3)
    kramers_scale = (three * w_tet) / two

    # Load AME2020, mass-table-comprehensive, and master-atlas witnesses
    ame_entries = json.loads(
        (COMP / "data" / "ame2020.json").read_text(encoding="utf-8"), parse_float=str
    )["entries"]
    mt_payload = json.loads(
        (COMP / "mass-table-comprehensive.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    mt_summary = mt_payload["summary"]
    m_p_fama = mp.mpf(str(mt_summary["m_p_pred_MeV"]))
    m_n_fama = mp.mpf(str(mt_summary["m_n_pred_MeV"]))
    mt_by_zn: dict[tuple[int, int], dict] = {
        (int(r["Z"]), int(r["N"])): r for r in mt_payload["rows"]
    }
    ma_data = json.loads(
        (COMP / "master-atlas-80dps.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    qn_t3_mev = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))

    # Deuteron (2H) slot-1 scale in free-neutron Q_beta unit (audit 2026-12-01, +0.78% vs -9.21%)
    b_deut_ame = mp.mpf(0)
    nuclides_2542: list[tuple[int, int, int, mp.mpf, mp.mpf]] = []
    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    for e in ame_entries:
        z_a, n_a, a_a = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            a_a >= 2
            and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None
        ):
            r_m = mt_by_zn.get((z_a, n_a))
            if r_m is not None and r_m.get("B_pred_MeV") is not None:
                b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
                m_ame = mp.mpf(z_a) * m_p_val + mp.mpf(n_a) * m_n_val - b_ame
                nuclides_2542.append((z_a, n_a, a_a, b_ame, m_ame))
                if z_a == 1 and n_a == 1:
                    b_deut_ame = b_ame
        if (
            a_a >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
        ):
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if q_exp > mp.mpf("0.01") and (z_a, n_a) in mt_by_zn and (z_a + 1, n_a - 1) in mt_by_zn:
                mk = "m_ruled_MeV" if mt_by_zn[(z_a, n_a)].get("m_ruled_MeV") else "m_symbolic_MeV"
                if mt_by_zn[(z_a + 1, n_a - 1)].get(mk):
                    beta_1009.append((z_a, n_a, a_a, q_exp))

    k4_w_data = json.loads(
        (COMP / "probes" / "k4_colour_tower_slots_k2" / "k4-colour-tower-slots-k2.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    b1_k2_cellg_tz = mp.mpf(
        str(k4_w_data["slot_and_tower_results"][0]["per_slot"]["1"]["weight"]["B_k_dimless"])
    )
    qbeta_n_val = m_n_val - m_p_val - m_e
    b1_deut_qbeta_unit = qbeta_n_val * b1_k2_cellg_tz
    deut_s1_bare = b1_deut_qbeta_unit * m1_bare
    deut_s2_pivotal = b1_deut_qbeta_unit * q_m1_pivotal

    needed_zn: set[tuple[int, int]] = {(z_a, n_a) for z_a, n_a, _, _, _ in nuclides_2542}
    for z_a, n_a, _, _ in beta_1009:
        needed_zn.add((z_a, n_a))
        needed_zn.add((z_a + 1, n_a - 1))
    needed_a = sorted({z_a + n_a for z_a, n_a in needed_zn})

    # ── 2. Section 2: FCC Tetrahedral-Octahedral Euler Void & Delaunay Hodge Scan ─
    fcc_pts = build_fcc_shell_ordering(max(needed_a) + 4)
    root_cache: dict[tuple[int, int], mp.mpf] = {}
    zn_by_a: dict[int, list[tuple[int, int]]] = defaultdict(list)
    for z_a, n_a in needed_zn:
        zn_by_a[z_a + n_a].append((z_a, n_a))

    max_euler_void_resid = 0
    max_delaunay_face_resid = 0
    max_polyhedral_hodge_resid = 0
    max_oct_le7 = 0
    honeycomb_benchmarks: list[dict[str, int | str]] = []

    oct_any_cap_by_a: dict[int, mp.mpf] = {}
    oct_disc_bal_by_zn: dict[tuple[int, int], mp.mpf] = {}
    star_orig_base_by_zn: dict[tuple[int, int], mp.mpf] = {}
    star_hole_base_by_zn: dict[tuple[int, int], mp.mpf] = {}
    oct_star_bal_orig_by_zn: dict[tuple[int, int], mp.mpf] = {}
    oct_star_bal_hole_by_zn: dict[tuple[int, int], mp.mpf] = {}

    for a_val in needed_a:
        comp = build_pure_mp_complex(a_val, fcc_pts, root_cache)
        pts_a = comp["pts"]
        idx_map = {p: i for i, p in enumerate(pts_a)}
        deg = [0] * a_val
        for u_v, v_v in comp["edges"]:
            deg[u_v] += 1
            deg[v_v] += 1
        eff = [max(CAP_PORTS, deg[i]) for i in range(a_val)]

        face_tet: dict[tuple[int, int, int], int] = {t: 0 for t in comp["triangles"]}
        for i0, i1, i2, i3 in comp["tetrahedra"]:
            for f3 in ((i0, i1, i2), (i0, i1, i3), (i0, i2, i3), (i1, i2, i3)):
                face_tet[f3] += 1

        cents: set[tuple[int, int, int]] = set()
        for x_c, y_c, z_c in pts_a:
            for dx, dy, dz in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
                cents.add((x_c + dx, y_c + dy, z_c + dz))

        octs: list[tuple[tuple[int, ...], mp.mpf]] = []
        face_oct: dict[tuple[int, int, int], int] = {t: 0 for t in comp["triangles"]}
        for cx, cy, cz in sorted(cents):
            six_pts = [
                (cx + 1, cy, cz), (cx - 1, cy, cz),
                (cx, cy + 1, cz), (cx, cy - 1, cz),
                (cx, cy, cz + 1), (cx, cy, cz - 1),
            ]
            if all(pt in idx_map for pt in six_pts):
                ids = tuple(sorted(idx_map[pt] for pt in six_pts))
                den = 1
                for ix in ids:
                    den *= eff[ix]
                num = CAP_PORTS ** 6
                if num == den:
                    cap6 = one
                else:
                    rkey = (6, den)
                    cap6 = root_cache.get(rkey)
                    if cap6 is None:
                        cap6 = (mp.mpf(num) / mp.mpf(den)) ** (one / six)
                        root_cache[rkey] = cap6
                octs.append((ids, cap6))
                for sx in (1, -1):
                    for sy in (1, -1):
                        for sz in (1, -1):
                            f_pts = [(cx + sx, cy, cz), (cx, cy + sy, cz), (cx, cy, cz + sz)]
                            f_ids = tuple(sorted(idx_map[pt] for pt in f_pts))
                            face_oct[f_ids] += 1

        e_cnt = len(comp["edges"])
        f_cnt = len(comp["triangles"])
        t_cnt = len(comp["tetrahedra"])
        o_cnt = len(octs)
        if a_val <= 7 and o_cnt > max_oct_le7:
            max_oct_le7 = o_cnt

        chi_poly = a_val - e_cnt + f_cnt - t_cnt - o_cnt
        euler_resid = abs(chi_poly - 1)
        if euler_resid > max_euler_void_resid:
            max_euler_void_resid = euler_resid

        f00 = sum(1 for t in comp["triangles"] if face_tet[t] == 0 and face_oct[t] == 0)
        f10 = sum(1 for t in comp["triangles"] if face_tet[t] == 1 and face_oct[t] == 0)
        f01 = sum(1 for t in comp["triangles"] if face_tet[t] == 0 and face_oct[t] == 1)
        f11 = sum(1 for t in comp["triangles"] if face_tet[t] == 1 and face_oct[t] == 1)

        del_resid = max(
            abs(f_cnt - (f00 + f10 + f01 + f11)),
            abs(4 * t_cnt - (f10 + f11)),
            abs(8 * o_cnt - (f01 + f11)),
            abs(4 * (t_cnt - 2 * o_cnt) - (f10 - f01)),
        )
        if del_resid > max_delaunay_face_resid:
            max_delaunay_face_resid = del_resid

        tr_poly_lhs = 3 * f_cnt + 4 * t_cnt + 8 * o_cnt
        tr_poly_rhs = 3 * f00 + 4 * (f10 + f01) + 5 * f11
        hodge_resid = abs(tr_poly_lhs - tr_poly_rhs)
        if f00 == 0:
            hodge_resid = max(hodge_resid, abs(tr_poly_lhs - (16 * (t_cnt + 2 * o_cnt) - 3 * f11)))
        if hodge_resid > max_polyhedral_hodge_resid:
            max_polyhedral_hodge_resid = hodge_resid

        oct_any_cap_by_a[a_val] = mp.fsum(c6 for _ids, c6 in octs)
        if a_val in (2, 4, 8, 12, 16, 40, 56, 120, 208, 238):
            honeycomb_benchmarks.append({
                "A": a_val,
                "E": e_cnt,
                "F": f_cnt,
                "T_tetrahedra": t_cnt,
                "O_int_octahedra": o_cnt,
                "F_00": f00,
                "F_10_tet_boundary": f10,
                "F_01_oct_boundary": f01,
                "F_11_tet_oct_interior": f11,
                "chi_tet_clique": a_val - e_cnt + f_cnt - t_cnt,
                "chi_filled_polyhedral": chi_poly,
                "Tr_Delta2_polyhedral": tr_poly_lhs,
                "oct_capped_sum": fmt(oct_any_cap_by_a[a_val]),
            })

        def group_by_key(idx_list: list[int], key_fn) -> list[list[int]]:
            groups: list[list[int]] = []
            cur_k = None
            cur_g: list[int] = []
            for ix in idx_list:
                kv = key_fn(pts_a[ix])
                if kv != cur_k:
                    if cur_g:
                        groups.append(cur_g)
                    cur_k = kv
                    cur_g = [ix]
                else:
                    cur_g.append(ix)
            if cur_g:
                groups.append(cur_g)
            return groups

        stars_origin = (
            group_by_key(comp["p_pref"], lambda pt: pt[0] ** 2 + pt[1] ** 2 + pt[2] ** 2)
            + group_by_key(comp["n_pref"], lambda pt: pt[0] ** 2 + pt[1] ** 2 + pt[2] ** 2)
        )
        stars_hole = (
            group_by_key(comp["p_pref"], lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2)
            + group_by_key(comp["n_pref"], lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2)
        )
        polys_orig = precompute_star_polynomials(
            comp, stars_origin, z_markov, b_pair_pivotal, b_like, w_face, w_tet, w_hinge
        )
        polys_hole = precompute_star_polynomials(
            comp, stars_hole, z_markov, b_pair_pivotal, b_like, w_face, w_tet, w_hinge
        )

        pp = comp["p_pref"]
        npf = comp["n_pref"]
        for z_a, n_a in zn_by_a[a_val]:
            z_lab = z_a if z_a <= n_a else n_a
            star_orig_base_by_zn[(z_a, n_a)] = _eval_star_poly(polys_orig, z_lab)
            star_hole_base_by_zn[(z_a, n_a)] = _eval_star_poly(polys_hole, z_lab)
            oct_star_bal_orig_by_zn[(z_a, n_a)] = _eval_star_balanced_octs(
                octs, stars_origin, a_val, z_lab
            )
            oct_star_bal_hole_by_zn[(z_a, n_a)] = _eval_star_balanced_octs(
                octs, stars_hole, a_val, z_lab
            )
            if not octs:
                oct_disc_bal_by_zn[(z_a, n_a)] = mp.mpf(0)
            else:
                is_p = [False] * a_val
                for ix in (pp[:z_lab] if z_lab <= len(pp) else pp + npf[: z_lab - len(pp)]):
                    is_p[ix] = True
                oct_disc_bal_by_zn[(z_a, n_a)] = mp.fsum(
                    c6 for ids, c6 in octs if sum(1 for i in ids if is_p[i]) == 3
                )

    # ── 3. Section 3: Evaluate All Zero-Fit Arms Across 2,542 B, Rest Mass & 1,009 Q_beta ─
    b_prod: dict[tuple[int, int], mp.mpf] = {}
    b_prod_shelling_bal: dict[tuple[int, int], mp.mpf] = {}
    b_prod_polar_tv: dict[tuple[int, int], mp.mpf] = {}
    b_td_base: dict[tuple[int, int], mp.mpf] = {}
    b_td_shelling_bal: dict[tuple[int, int], mp.mpf] = {}
    b_td_polar_tv: dict[tuple[int, int], mp.mpf] = {}
    b_oh_base: dict[tuple[int, int], mp.mpf] = {}
    b_oh_shelling_bal: dict[tuple[int, int], mp.mpf] = {}
    b_oh_polar_tv: dict[tuple[int, int], mp.mpf] = {}

    for z_a, n_a in needed_zn:
        a_a = z_a + n_a
        r_m = mt_by_zn[(z_a, n_a)]
        bp_base = mp.mpf(str(r_m["B_pred_MeV"])) if r_m.get("B_pred_MeV") else mp.mpf(0)
        ec_c = mp.mpf(str(r_m["E_C_corpus_MeV"])) if r_m.get("E_C_corpus_MeV") else mp.mpf(0)

        u_unp = (z_a & 1) + (n_a & 1)
        p_unit = kramers_scale / mp.sqrt(mp.mpf(a_a))
        d_pair = p_unit if u_unp == 0 else (-p_unit if u_unp == 2 else mp.mpf(0))
        kin_sph = a_kin_sphere_mp * mp.mpf((n_a - z_a) ** 2) / mp.mpf(a_a)

        b_prod[(z_a, n_a)] = bp_base
        b_prod_shelling_bal[(z_a, n_a)] = bp_base + w_oct_shelling * oct_disc_bal_by_zn[(z_a, n_a)]
        b_prod_polar_tv[(z_a, n_a)] = bp_base + w_oct_polar_tv * oct_any_cap_by_a[a_a]

        td0 = star_hole_base_by_zn[(z_a, n_a)] + d_pair - ec_c - kin_sph
        b_td_base[(z_a, n_a)] = td0
        b_td_shelling_bal[(z_a, n_a)] = td0 + w_oct_shelling * oct_star_bal_hole_by_zn[(z_a, n_a)]
        b_td_polar_tv[(z_a, n_a)] = td0 + w_oct_polar_tv * oct_any_cap_by_a[a_a]

        oh0 = star_orig_base_by_zn[(z_a, n_a)] + d_pair - ec_c - kin_sph
        b_oh_base[(z_a, n_a)] = oh0
        b_oh_shelling_bal[(z_a, n_a)] = oh0 + w_oct_shelling * oct_star_bal_orig_by_zn[(z_a, n_a)]
        b_oh_polar_tv[(z_a, n_a)] = oh0 + w_oct_polar_tv * oct_any_cap_by_a[a_a]

    def score_full(b_lookup: dict[tuple[int, int], mp.mpf]) -> dict:
        b_rels: list[mp.mpf] = []
        b_abs: list[mp.mpf] = []
        m_rels_fama: list[mp.mpf] = []
        m_rels_t3: list[mp.mpf] = []
        b_ame_tot = mp.mpf(0)
        le10_cnt = 0
        band_signed: dict[str, list[mp.mpf]] = defaultdict(list)
        band_abs: dict[str, list[mp.mpf]] = defaultdict(list)

        for z_a, n_a, a_a, b_ame, m_ame in nuclides_2542:
            bp = b_lookup[(z_a, n_a)]
            s_rel = (bp - b_ame) / b_ame
            a_rel = abs(s_rel)
            b_rels.append(a_rel)
            b_abs.append(abs(bp - b_ame))
            b_ame_tot += b_ame
            if a_rel <= mp.mpf("0.10"):
                le10_cnt += 1

            m_pred_fama = mp.mpf(z_a) * m_p_fama + mp.mpf(n_a) * m_n_fama - bp
            m_pred_t3 = mp.mpf(z_a) * m_p_t3 + mp.mpf(n_a) * m_n_t3 - bp
            m_rels_fama.append(abs(m_pred_fama - m_ame) / m_ame)
            m_rels_t3.append(abs(m_pred_t3 - m_ame) / m_ame)

            bkey = (
                "A_2_to_16" if a_a <= 16
                else ("A_17_to_56" if a_a <= 56
                      else ("A_57_to_150" if a_a <= 150 else "A_ge_151"))
            )
            band_signed[bkey].append(s_rel)
            band_abs[bkey].append(a_rel)

        q_rels: list[mp.mpf] = []
        exo_cnt = 0
        for z_a, n_a, _a_a, q_exp in beta_1009:
            qp = qn_t3_mev + b_lookup[(z_a + 1, n_a - 1)] - b_lookup[(z_a, n_a)]
            if qp > 0:
                exo_cnt += 1
            q_rels.append(abs(qp - q_exp) / q_exp)

        b_mean = _avg(b_rels)
        b_med = _med(b_rels)
        b_wgt = mp.fsum(b_abs) / b_ame_tot
        mf_mean = _avg(m_rels_fama)
        mf_med = _med(m_rels_fama)
        mt_mean = _avg(m_rels_t3)
        mt_med = _med(m_rels_t3)

        return {
            "n_binding_nuclides": len(nuclides_2542),
            "binding_mean_pct": fmt(b_mean * hundred),
            "binding_median_pct": fmt(b_med * hundred),
            "binding_weighted_pct": fmt(b_wgt * hundred),
            "binding_within_10pct_count": le10_cnt,
            "heavy_A_ge_151_signed_mean_pct": fmt(_avg(band_signed["A_ge_151"]) * hundred),
            "heavy_A_ge_151_abs_mean_pct": fmt(_avg(band_abs["A_ge_151"]) * hundred),
            "bands_signed_mean_pct": {
                k: fmt(_avg(band_signed[k]) * hundred)
                for k in ("A_2_to_16", "A_17_to_56", "A_57_to_150", "A_ge_151")
            },
            "bands_abs_mean_pct": {
                k: fmt(_avg(band_abs[k]) * hundred)
                for k in ("A_2_to_16", "A_17_to_56", "A_57_to_150", "A_ge_151")
            },
            "rest_mass_family_a_mean_pct": fmt(mf_mean * hundred),
            "rest_mass_family_a_median_pct": fmt(mf_med * hundred),
            "rest_mass_t3_mean_pct": fmt(mt_mean * hundred),
            "rest_mass_t3_median_pct": fmt(mt_med * hundred),
            "n_composite_qbeta": len(beta_1009),
            "qbeta_exothermic_count": exo_cnt,
            "qbeta_median_pct": fmt(_med(q_rels) * hundred),
            "qbeta_mean_pct": fmt(_avg(q_rels) * hundred),
            "u238_B_MeV": fmt(b_lookup[(92, 146)]),
            "pb208_B_MeV": fmt(b_lookup[(82, 126)]),
            "fe56_B_MeV": fmt(b_lookup[(26, 30)]),
            "o16_B_MeV": fmt(b_lookup[(8, 8)]),
            "c12_B_MeV": fmt(b_lookup[(6, 6)]),
            "h3_B_MeV": fmt(b_lookup[(1, 2)]),
            "h2_B_MeV": fmt(b_lookup[(1, 1)]),
        }

    # Verify exact 0-ulp isobaric Q_beta invariance under the flavor-blind 4-hinge polar channel
    max_isobaric_qbeta_shift = mp.mpf(0)
    for z_a, n_a, _a_a, _q_exp in beta_1009:
        q_td0 = qn_t3_mev + b_td_base[(z_a + 1, n_a - 1)] - b_td_base[(z_a, n_a)]
        q_td1 = qn_t3_mev + b_td_polar_tv[(z_a + 1, n_a - 1)] - b_td_polar_tv[(z_a, n_a)]
        diff_q = abs(q_td1 - q_td0)
        if diff_q > max_isobaric_qbeta_shift:
            max_isobaric_qbeta_shift = diff_q

    # Verify exact 0-ulp light-cluster (A <= 7, including all A <= 4) invariance
    max_light_cluster_shift = mp.mpf(0)
    for z_a, n_a in needed_zn:
        if z_a + n_a <= 7:
            for base_d, ext_d in (
                (b_prod, b_prod_polar_tv),
                (b_prod, b_prod_shelling_bal),
                (b_td_base, b_td_polar_tv),
                (b_td_base, b_td_shelling_bal),
            ):
                d_l = abs(ext_d[(z_a, n_a)] - base_d[(z_a, n_a)])
                if d_l > max_light_cluster_shift:
                    max_light_cluster_shift = d_l

    arms = {
        "production_contact_budget_baseline": score_full(b_prod),
        "production_plus_balanced_shelling_oct": score_full(b_prod_shelling_bal),
        "production_plus_four_hinge_color_tube_oct": score_full(b_prod_polar_tv),
        "td_radial_star_baseline_13272": score_full(b_td_base),
        "td_radial_star_plus_balanced_shelling_oct": score_full(b_td_shelling_bal),
        "td_radial_star_plus_four_hinge_color_tube_oct": score_full(b_td_polar_tv),
        "oh_radial_star_baseline_13272": score_full(b_oh_base),
        "oh_radial_star_plus_balanced_shelling_oct": score_full(b_oh_shelling_bal),
        "oh_radial_star_plus_four_hinge_color_tube_oct": score_full(b_oh_polar_tv),
    }

    elapsed_ms = mp.mpf(time.perf_counter_ns() - t_start) / mp.mpf("1e6")

    print("=== Color-Tube Extensive Channel & 3A-Strand Pivotal Spectral Pair Weight (85 dps) ===")
    print(
        f"  M1(q0^-1) = {mp.nstr(m1_bare, 12)} | q0*M1(q0^-1) = {mp.nstr(q_m1_pivotal, 12)} | "
        f"2H slot-1 (Q_beta(n) unit): S1={mp.nstr(deut_s1_bare, 7)} MeV (-9.21%) vs S2={mp.nstr(deut_s2_pivotal, 7)} MeV (+0.78%)"
    )
    print(
        f"  w_oct(shelling b*rho^4) = {mp.nstr(w_oct_shelling, 8)} MeV | "
        f"w_oct(4*w_hinge polar TV) = {mp.nstr(w_oct_polar_tv, 8)} MeV | "
        f"Euler void resid = {max_euler_void_resid} | Delaunay Hodge resid = {max_polyhedral_hodge_resid}"
    )
    for k_arm, st_arm in arms.items():
        print(
            f"  {k_arm:46s}: B={mp.nstr(mp.mpf(st_arm['binding_mean_pct']), 4)}%/"
            f"{mp.nstr(mp.mpf(st_arm['binding_median_pct']), 4)}%/"
            f"{mp.nstr(mp.mpf(st_arm['binding_weighted_pct']), 4)}% "
            f"(A>=151 {mp.nstr(mp.mpf(st_arm['heavy_A_ge_151_signed_mean_pct']), 4)}%) | "
            f"M_med(FamA/T3)={mp.nstr(mp.mpf(st_arm['rest_mass_family_a_median_pct']), 4)}%/"
            f"{mp.nstr(mp.mpf(st_arm['rest_mass_t3_median_pct']), 4)}% | "
            f"Q_exo={st_arm['qbeta_exothermic_count']}/1009 "
            f"({mp.nstr(mp.mpf(st_arm['qbeta_median_pct']), 4)}%)"
        )

    wb = WitnessBuilder(
        "color-tube-extensive-channel-binding-mass",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned verification and 2,542-nuclide / 1,009-Q_beta evaluation for "
        "QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight (bean qou-ac3b, addressing "
        "qou-0c19 & qou-h1e0): 3A-strand two-endpoint pivotal framing z_D = q_0^2 / [2]_{q_0} "
        "and closed-loop Rayleigh spectral pair weight q_0 M_1(q_0^{-1}) = 2169.1895 (+0.78% "
        "deuteron scale vs -9.21% at bare M_1(q_0^{-1}) = 1954.2625), exact FCC tetrahedral-"
        "octahedral Euler void identity A - E + F - T - O_int = 1 and Hodge-2 face grading "
        "4(T - 2 O_int) = F_10 - F_01 across A = 2..250, and zero-fit inter-nucleon color-tube "
        "(4 w_hinge polar Turaev-Viro & b_pair rho_{q_1}^4 shelling) extensive channels."
    )
    wb.add_data("pivotal_spectral_pair_weight", {
        "q0": fmt(q0),
        "hbar_q0": fmt(hbar_q0),
        "z_markov_q0": fmt(z_markov),
        "s_sym_inv_two_q0": fmt(s_sym),
        "pivotal_endpoint_ratio_resid": fmt(pivotal_ratio_resid),
        "M1_bare_q0_inv": fmt(m1_bare),
        "q0_mul_M1_pivotal": fmt(q_m1_pivotal),
        "M_dirac_absorbing": fmt(m_dirac),
        "c_pivotal_q0sq_over_hbar": fmt(c_piv),
        "dirac_to_pivotal_bridge_resid": fmt(dirac_bridge_resid),
        "b_pair_bare_MeV": fmt(b_pair_bare),
        "b_pair_pivotal_MeV": fmt(b_pair_pivotal),
        "deuteron_AME_MeV": fmt(b_deut_ame),
        "deuteron_slot1_qbeta_unit_S1_bare_MeV": fmt(deut_s1_bare),
        "deuteron_slot1_qbeta_unit_S1_rel_pct": fmt((deut_s1_bare - b_deut_ame) / b_deut_ame * hundred),
        "deuteron_slot1_qbeta_unit_S2_pivotal_MeV": fmt(deut_s2_pivotal),
        "deuteron_slot1_qbeta_unit_S2_rel_pct": fmt((deut_s2_pivotal - b_deut_ame) / b_deut_ame * hundred),
    })
    wb.add_data("fcc_tetrahedral_octahedral_combinatorics", {
        "n_distinct_mass_numbers_checked": len(needed_a),
        "max_euler_void_identity_resid": max_euler_void_resid,
        "max_delaunay_face_balance_resid": max_delaunay_face_resid,
        "max_polyhedral_hodge2_resid": max_polyhedral_hodge_resid,
        "max_octahedra_count_A_le_7": max_oct_le7,
        "max_light_cluster_A_le_4_shift_MeV": fmt(max_light_cluster_shift),
        "max_isobaric_qbeta_shift_flavor_blind_MeV": fmt(max_isobaric_qbeta_shift),
        "w_face_MeV": fmt(w_face),
        "w_tet_MeV": fmt(w_tet),
        "w_hinge_MeV": fmt(w_hinge),
        "w_oct_shelling_b_rho4_MeV": fmt(w_oct_shelling),
        "w_oct_polar_four_hinge_MeV": fmt(w_oct_polar_tv),
        "honeycomb_benchmarks": honeycomb_benchmarks,
        "elapsed_ms": fmt(elapsed_ms),
    })
    wb.add_data("zero_fit_2542_nuclide_arms", arms)

    wb.add_assertion(
        "pivotal_framing_and_spectral_pair_weight_bridge_exact",
        1 if (
            pivotal_ratio_resid < tol_strict
            and dirac_bridge_resid < tol_strict
            and mp.mpf("1954.26") < m1_bare < mp.mpf("1954.27")
            and mp.mpf("2169.18") < q_m1_pivotal < mp.mpf("2169.20")
            and abs((deut_s2_pivotal - b_deut_ame) / b_deut_ame) < mp.mpf("0.008")
        ) else 0,
        1,
        0,
        source="ColorTubeExtensiveChannelAndSpectralPairWeight.pivotalMarkovEndpointRatio_cleared & pivotal_bridge_discharges_linearSpectralMeasure",
    )
    wb.add_assertion(
        "fcc_euler_void_and_bipartite_delaunay_hodge_exact",
        1 if (
            max_euler_void_resid == 0
            and max_delaunay_face_resid == 0
            and max_polyhedral_hodge_resid == 0
            and max_oct_le7 == 0
            and max_light_cluster_shift == 0
        ) else 0,
        1,
        0,
        source="ColorTubeExtensiveChannelAndSpectralPairWeight.fcc_bipartite_delaunay_face_balance, polyhedral_euler_void_identity & colorTube_vanishes_le_five",
    )
    wb.add_assertion(
        "flavor_blind_color_tube_preserves_1009_isobaric_qbeta_identically",
        1 if (
            max_isobaric_qbeta_shift < tol_strict
            # restated 2026-12-26 (owner card): on the site-sum production Coulomb the count is
            # no longer 1,009; the identity is that the tube leaves it unchanged on every base.
            and all(
                int(arms[f"{b}_plus_four_hinge_color_tube_oct"]["qbeta_exothermic_count"])
                == int(arms[f"{b}_baseline_13272" if b != "production" else "production_contact_budget_baseline"]["qbeta_exothermic_count"])
                for b in ("production", "td_radial_star", "oh_radial_star")
            )
        ) else 0,
        1,
        0,
        source="ColorTubeExtensiveChannelAndSpectralPairWeight.colorTube_flavorBlind_preserves_isobaric_qbeta",
    )
    prod_base = arms["production_contact_budget_baseline"]
    prod_tv = arms["production_plus_four_hinge_color_tube_oct"]
    td_tv = arms["td_radial_star_plus_four_hinge_color_tube_oct"]
    oh_tv = arms["oh_radial_star_plus_four_hinge_color_tube_oct"]
    td_sh = arms["td_radial_star_plus_balanced_shelling_oct"]
    # Restated 2026-12-26 (owner card "Restate all three as drafted"): on the site-sum production
    # Coulomb energy (owner card 2026-12-07) the absolute "below 2 %" / "below 0.02 %" figures lapse;
    # the claim is that the colour tube lowers binding and rest-mass error on every base.
    td_base = arms["td_radial_star_baseline_13272"]
    oh_base = arms["oh_radial_star_baseline_13272"]
    pairs = ((prod_base, prod_tv), (td_base, td_tv), (oh_base, oh_tv))
    wb.add_assertion(
        "color_tube_channel_lowers_binding_error_on_every_base",
        1 if all(
            mp.mpf(t[k]) < mp.mpf(b[k])
            for b, t in pairs
            for k in ("binding_mean_pct", "binding_median_pct", "binding_weighted_pct", "heavy_A_ge_151_abs_mean_pct")
        ) else 0,
        1,
        0,
        source="2,542 AME2020 nuclides: zero-fit color-tube / octahedral extensive channel on production and radial-star Hamiltonians",
    )
    wb.add_assertion(
        "color_tube_channel_lowers_nuclear_rest_mass_error_on_every_base",
        1 if all(
            mp.mpf(t[k]) < mp.mpf(b[k])
            for b, t in pairs
            for k in ("rest_mass_t3_median_pct", "rest_mass_t3_mean_pct", "rest_mass_family_a_median_pct")
        ) else 0,
        1,
        0,
        source="2,542 AME2020 nuclear rest masses: colour tube lowers median and mean error on each base",
    )

    out_path = wb.save()
    print(f"witness -> {out_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
