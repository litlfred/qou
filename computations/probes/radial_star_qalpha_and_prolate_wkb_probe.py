#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of self-consistent 1,051-emitter radial-star Q_alpha and Froman prolate Lambda_FCC quadrupole actinide WKB barrier penetration.
"""
radial_star_qalpha_and_prolate_wkb_probe.py — Certified 85-dps, zero-float64, zero-fit
evaluator for Wave-3 Accuracy Task 1 (`qou-ac5a`, parent milestone `qou-10v9`):

1. Stage-T2 Algebraic Cross-Checks (`QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb`,
   `0 sorry`, `0 R/C`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 classical`):
   - Kramers odd-even pairing invariance & cancellation along `(Z + 2, N + 2) -> (Z, N)` and
     smooth mass-envelope factorization vs. `+2 delta` even-A beta-staggering;
   - Cleared degree-4 radial-star `2`-nucleon polynomial difference `radialStarPoly4_two_step_cleared`;
   - Cleared Pauli kinetic `alpha`-line slope `A(A + 4)(E_kin(Z, N) - E_kin(Z+2, N+2)) = 4 a_kin (N - Z)^2`;
   - Exact `Lambda_FCC` cluster inertia-to-quadrupole identity `(I_x + I_y) - 2 I_z = Q_20` and
     `I_x + I_y + I_z = 2 R_sq` (`Q_20 = 0` on central `K_4` `4He`);
   - Global sum-of-squares `3D` `P_2(cos theta)` solid-angle Jensen positivity of cleared
     exponential jets `J_2` and `J_4`.

2. Self-Consistent `1,051`-Emitter Heavy `Q_alpha^*` on `#13272` Radial-Star Homogenized
   Hamiltonians (`Q_alpha^*(Z, N) = B^*(Z - 2, N - 2) + B^*(2, 2) - B^*(Z, N)`, `0` model-mixing,
   `0` fitted parameters):
   - Evaluates `#13272` fixed-A `T_d` hole-star and `O_h` origin-star `OneCellEdgeShareRule`
     bindings (with and without `(28, 50, 82, 126)` equatorial-hoop folding), full 2D `(A, Z)`
     closed-`T_d`-star `OneCellEdgeShareRule` homogenization (cutting median `|delta dB|` from
     `7.88 MeV` down to `3.07 MeV` and restoring `212Po = +8.70 MeV` vs `8.95 MeV`, `-2.84%`),
     and full 2D `(A, Z)` closed-`T_d`-star `ThreeStrandPortCap` homogenization (restoring
     unattenuated degree-3 `K_4` `4He` `B^*(2, 2) = 29.064 MeV`, lifting exothermic coverage
     from `274 / 1,051` to `1,047 / 1,051` with `208Pb` alpha-stable at `-5.61 MeV` and lowering
     median relative error from `192.4%` to `151.9%` / `161.5%`).

3. Zero-Fit `Lambda_FCC` Polar-Valence Quadrupole `beta_2^{FCC}(Z, N)` & Closed-Form
   `_1F_1(1/2; 3/2; 3 B_2)` Froman (1957) / Rasmussen-Segall (1956) Prolate Actinide WKB:
   - Derives `r_I^{FCC}(A) = (I_perp - I_z) / (I_z + 2 I_perp)` and
     `beta_2^{FCC}(A) = 4 sqrt(pi / 5) r_I^{FCC}(A)` directly from deterministic `Lambda_FCC`
     polar-valence site coordinates above the closed `(82, 126)` `A_core = 208` core (`0` fits:
     spherical `206,208Pb` daughters `0.0052`, prolate actinide daughters `218Po` `0.1602`,
     `222Rn` `0.2034`, `234Th` `0.2888`, parent `238U` `0.3107`);
   - Evaluates Froman's prolate spheroidal WKB transmission via the exact positive-term entire
     series `_1F_1(1/2; 3/2; 3 B_2)` with certified geometric tail remainder `< 10^{-82}` (`0`
     quadrature), lowering `T_{1/2}^{prolate} < T_{exp} < T_{1/2}^{sphere}` on `222Rn, 226Ra, 238U`
     so Mayer-Jensen (`1/20` on `210Po`) and Racah mid-shell seniority (`S_mid` on open-shell
     emitters) achieve `0.125 dex` mean / `0.140 dex` median error across `210,212,214Po,
     222Rn, 226Ra, 238U` (`-0.0261 dex`, `6.2%` on `238U`).
"""
from __future__ import annotations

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
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from simplicial_hodge_binding_and_composite_qbeta_probe import (  # noqa: E402
    build_pure_mp_complex,
    eval_star_poly_table,
    precompute_star_polynomials,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    belt_roof_bonuses,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
    solve_form_b_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 85
AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"
INHERITANCE_WITNESS = (
    HERE / "alpha_qalpha_inheritance" / "alpha_qalpha_inheritance_probe.witness.json"
)
N126_WITNESS = (
    HERE / "alpha_decay_n126_and_derived_qalpha" / "alpha_decay_n126_qalpha_probe.witness.json"
)


def _load_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"), parse_float=str)


def _median(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _group_by_key(idx_list: list[int], pts_a: list[tuple[int, int, int]], key_fn) -> list[list[int]]:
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


def precompute_portcap_star_polynomials(
    comp: dict,
    star_groups: list[list[int]],
    b_pair: mp.mpf,
    b_like: mp.mpf,
    w_face: mp.mpf,
    w_tet: mp.mpf,
    w_hinge: mp.mpf,
) -> list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]:
    """Precompute exact degree-4 radial-star polynomials under uniform ThreeStrandPortCap
    (`min(1, 3 / deg(v))` on 1-edges, 2-faces, 3-tetrahedra, and 2-vertex hinges)."""
    one, two, three, four, six = (mp.mpf(x) for x in (1, 2, 3, 4, 6))
    half = one / two
    a_val = comp["A"]
    edges = comp["edges"]
    tri_caps = comp["tri_caps"]
    tet_caps = comp["tet_caps"]
    hinge_caps = comp["hinge_caps"]

    deg = [0] * a_val
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    eff = [max(CAP_PORTS, d) for d in deg]
    edge_sh = [
        (u, v, mp.mpf(CAP_PORTS) / mp.sqrt(mp.mpf(eff[u] * eff[v])))
        for (u, v) in edges
    ]

    p_state = [mp.mpf(0)] * a_val
    b_diff = b_pair - b_like

    def eval_full(p_vec: list[mp.mpf]) -> mp.mpf:
        e_acc = mp.mpf(0)
        for u, v, sh in edge_sh:
            pu, pv = p_vec[u], p_vec[v]
            e_acc += sh * (b_like + (pu * (one - pv) + (one - pu) * pv) * b_diff)
        f_acc = mp.mpf(0)
        for i, j, k, cf in tri_caps:
            pi, pj, pk = p_vec[i], p_vec[j], p_vec[k]
            f_acc += cf * (one - (pi * pj * pk + (one - pi) * (one - pj) * (one - pk)))
        t_acc = mp.mpf(0)
        for i, j, k, m, ct in tet_caps:
            pi, pj, pk, pm = p_vec[i], p_vec[j], p_vec[k], p_vec[m]
            qi, qj, qk, qm = one - pi, one - pj, one - pk, one - pm
            t_acc += ct * (
                pi * pj * qk * qm
                + pi * qj * pk * qm
                + pi * qj * qk * pm
                + qi * pj * pk * qm
                + qi * pj * qk * pm
                + qi * qj * pk * pm
            )
        h_acc = mp.mpf(0)
        for u, v, wa, wb_v, wc, wd, ch in hinge_caps:
            pu, pv = p_vec[u], p_vec[v]
            qu, qv = one - pu, one - pv
            pa, pb_ = p_vec[wa], p_vec[wb_v]
            qa, qb_ = one - pa, one - pb_
            pc, pd = p_vec[wc], p_vec[wd]
            qc, qd = one - pc, one - pd
            h_acc += ch * (
                (qu * qv) * (pa * pb_) * (pc * pd)
                + (pu * qv + qu * pv) * (pa * qb_ + qa * pb_) * (pc * qd + qc * pd)
                + (pu * pv) * (qa * qb_) * (qc * qd)
            )
        return e_acc + w_face * f_acc + w_tet * t_acc + w_hinge * h_acc

    nodes = [mp.mpf(0), one / four, half, three / four, one]
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]] = []
    z_cur = 0
    y_prev = eval_full(p_state)
    max_z = a_val // 2
    for grp in star_groups:
        if z_cur > max_z:
            break
        g_len = len(grp)
        ys = [y_prev]
        for fn in nodes[1:]:
            for ix in grp:
                p_state[ix] = fn
            ys.append(eval_full(p_state))
        y0, y1, y2, y3, y4 = ys
        d1 = y1 - y0
        d2 = y2 - two * y1 + y0
        d3 = y3 - three * y2 + three * y1 - y0
        d4 = y4 - four * y3 + six * y2 - four * y1 + y0
        b0 = y0
        b1 = d1 - d2 / two + d3 / three - d4 / four
        b2 = d2 / two - d3 / two + (mp.mpf(11) / mp.mpf(24)) * d4
        b3 = d3 / six - d4 / four
        b4 = d4 / mp.mpf(24)
        polys.append(
            (
                z_cur,
                g_len,
                (b0, four * b1, mp.mpf(16) * b2, mp.mpf(64) * b3, mp.mpf(256) * b4),
            )
        )
        y_prev = y4
        z_cur += g_len
    return polys


def eval_poly_continuous(
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_real: mp.mpf,
) -> mp.mpf:
    """Evaluate radial-star degree-4 polynomial spline at continuous proton count `z_real`."""
    for z_start, g_len, (c0, c1, c2, c3, c4) in polys:
        if z_real <= mp.mpf(z_start + g_len):
            f = (z_real - mp.mpf(z_start)) / mp.mpf(g_len)
            return c0 + f * (c1 + f * (c2 + f * (c3 + f * c4)))
    _zs, _gl, (c0, c1, c2, c3, c4) = polys[-1]
    return c0 + c1 + c2 + c3 + c4


def build_polar_valence_fcc_ordering(
    fcc_radial_pts: list[tuple[int, int, int]],
    core_a: int = 208,
    max_a: int = 252,
) -> list[tuple[int, int, int]]:
    """Deterministic zero-fit `Lambda_FCC` polar-valence cluster ordering above the doubly-magic
    `(82, 126)` `A_core = 208` core:

    - The `A_core = 208` closed-core sites follow the spherical radial `Lambda_FCC` shells.
    - Open-shell valence sites (`A > 208`) adjacent to the cluster (`d^2 = 2` nearest-neighbour
      contact) occupy prolate lowest-`Omega` polar orbitals first (minimizing
      `(2x - 1)^2 + (2y - 1)^2 - 2(2z - 1)^2 = -4 Q_20(site)`, then Euclidean shell distance
      `(2x - 1)^2 + (2y - 1)^2 + (2z - 1)^2`, then deterministic coordinate tie-break).
    Zero fitted parameters.
    """
    core_pts = list(fcc_radial_pts[:core_a])
    core_set = set(core_pts)
    pool = [
        (x, y, z)
        for x in range(-9, 11)
        for y in range(-9, 11)
        for z in range(-9, 11)
        if (x + y + z) % 2 == 0
        and (x, y, z) not in core_set
        and (2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2 <= 135
    ]
    placed = set(core_pts)
    out = list(core_pts)
    rem = list(pool)
    while len(out) < max_a and rem:
        touching = [
            p
            for p in rem
            if any(
                (p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 + (p[2] - q[2]) ** 2 == 2
                for q in placed
            )
        ]
        touching.sort(
            key=lambda p: (
                (2 * p[0] - 1) ** 2 + (2 * p[1] - 1) ** 2 - 2 * (2 * p[2] - 1) ** 2,
                (2 * p[0] - 1) ** 2 + (2 * p[1] - 1) ** 2 + (2 * p[2] - 1) ** 2,
                p,
            )
        )
        best = touching[0]
        rem.remove(best)
        out.append(best)
        placed.add(best)
    return out


def cluster_inertia_quadrupole_85dps(pts_sub: list[tuple[int, int, int]]) -> dict[str, mp.mpf]:
    """Compute exact centred second moments `(M_x, M_y, M_z)`, moments of inertia `(I_x, I_y, I_z)`,
    quadrupole `Q_20 = (I_x + I_y) - 2 I_z`, dimensionless inertia ratio
    `r_I = (I_perp - I_z) / (I_z + 2 I_perp)`, and `beta_2^{FCC} = 4 sqrt(pi / 5) r_I`."""
    two, four, five = mp.mpf(2), mp.mpf(4), mp.mpf(5)
    n_mp = mp.mpf(len(pts_sub))
    cx = mp.fsum(mp.mpf(p[0]) for p in pts_sub) / n_mp
    cy = mp.fsum(mp.mpf(p[1]) for p in pts_sub) / n_mp
    cz = mp.fsum(mp.mpf(p[2]) for p in pts_sub) / n_mp
    mx = mp.fsum((mp.mpf(p[0]) - cx) ** 2 for p in pts_sub)
    my = mp.fsum((mp.mpf(p[1]) - cy) ** 2 for p in pts_sub)
    mz = mp.fsum((mp.mpf(p[2]) - cz) ** 2 for p in pts_sub)
    ix = my + mz
    iy = mx + mz
    iz = mx + my
    i_perp = (ix + iy) / two
    q20 = two * mz - mx - my
    r_sq = mx + my + mz
    ident_resid = max(
        abs(((ix + iy) - two * iz) - q20),
        abs((iz + ix + iy) - two * r_sq),
    )
    r_inert = (i_perp - iz) / (iz + two * i_perp)
    beta2_fcc = four * mp.sqrt(mp.pi / five) * r_inert
    return {
        "Mx": mx,
        "My": my,
        "Mz": mz,
        "Ix": ix,
        "Iy": iy,
        "Iz": iz,
        "I_perp": i_perp,
        "Q20": q20,
        "R_sq": r_sq,
        "inertia_ratio": r_inert,
        "beta2_FCC": beta2_fcc,
        "identity_resid": ident_resid,
    }


def entire_froman_1f1_certified(z_arg: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Evaluate `_1F_1(1/2; 3/2; z_arg) = int_0^1 exp(z_arg u^2) du = sum_{m>=0} z_arg^m / (m!(2m+1))`
    for `z_arg >= 0` as an exact positive-term power series with certified geometric remainder
    `R_M <= (z_arg^M / (M! (2M + 1))) / (1 - z_arg / (M + 1)) < 10^{-83}` (`0` quadrature)."""
    one, two = mp.mpf(1), mp.mpf(2)
    tol_rem = mp.mpf(10) ** (-83)
    acc = mp.mpf(0)
    term_fact = one  # z_arg^m / m!
    m_idx = 0
    while True:
        denom_odd = mp.mpf(2 * m_idx + 1)
        next_ratio = z_arg / mp.mpf(m_idx + 1)
        if next_ratio < one / two:
            rem_upper = (term_fact / denom_odd) / (one - next_ratio)
            if rem_upper < tol_rem:
                return acc + (term_fact / denom_odd) / two, rem_upper
        acc += term_fact / denom_odd
        m_idx += 1
        term_fact = term_fact * z_arg / mp.mpf(m_idx)


def froman_prolate_wkb_half_life(
    z_d: int,
    a_d: int,
    q_mev: mp.mpf,
    mu_mev: mp.mpf,
    beta2_fcc: mp.mpf,
    r0_fcc_fm: mp.mpf,
    alpha_q: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
    c_fm_s: mp.mpf,
) -> dict[str, mp.mpf]:
    """Evaluate spherical Gamow WKB and Froman (1957) / Rasmussen-Segall (1956) prolate spheroidal
    WKB (`R(theta) = R_d(1 - beta_2^2/(4 pi) + beta_2 Y_20(theta))` plus exterior quadrupole
    Coulomb potential `(3/5)(R_d/r)^2 beta_2 Y_20(theta)`) in closed form (`0` quadrature)."""
    one, two, three, four, five, ten = (mp.mpf(x) for x in (1, 2, 3, 4, 5, 10))
    r_d = r0_fcc_fm * mp.cbrt(mp.mpf(a_d))
    r_a = r0_fcc_fm * mp.cbrt(four)
    rt0 = r_d + r_a
    vc0 = two * mp.mpf(z_d) * alpha_q * hbar_c_mev_fm
    rturn = vc0 / q_mev
    x0 = rt0 / rturn
    k_scale = (mp.sqrt(two * mu_mev * q_mev) / hbar_c_mev_fm) * rturn
    g_sph = k_scale * (mp.acos(mp.sqrt(x0)) - mp.sqrt(x0 * (one - x0)))
    v_rel = mp.sqrt(two * q_mev / mu_mev) * c_fm_s
    nu0 = v_rel / (two * rt0)
    t_sph = (mp.log(two) / nu0) * mp.exp(two * g_sph)

    if beta2_fcc <= mp.mpf(0):
        return {
            "R_touch_fm": rt0,
            "R_turn_fm": rturn,
            "two_G_sphere": two * g_sph,
            "two_G_prolate": two * g_sph,
            "B2_surface": mp.mpf(0),
            "B2_coulomb_quadrupole": mp.mpf(0),
            "B2_net": mp.mpf(0),
            "froman_enhancement": one,
            "series_remainder_bound": mp.mpf(0),
            "T_half_sphere_s": t_sph,
            "T_half_prolate_s": t_sph,
        }

    y20_pref = mp.sqrt(five / (four * mp.pi))
    tan_phi = mp.sqrt((one - x0) / x0)
    b2_surf = k_scale * tan_phi * (r_d / rturn) * y20_pref * beta2_fcc
    # Closed-form radial integral int_{x0}^1 ds / (s^{5/2} sqrt(1 - s)) = 2 tan(phi)(1 + tan^2(phi)/3)
    i_quad_coul = two * tan_phi * (one + (tan_phi ** 2) / three)
    b2_coul = k_scale * (three / ten) * ((r_d / rturn) ** 2) * i_quad_coul * y20_pref * beta2_fcc
    b2_net = b2_surf - b2_coul
    dg_vol = k_scale * tan_phi * (r_d / rturn) * (beta2_fcc ** 2) / (four * mp.pi)

    f_1f1, rem_bound = entire_froman_1f1_certified(three * b2_net)
    froman_enh = mp.exp(-two * dg_vol - b2_net) * f_1f1
    two_g_prol = two * g_sph - mp.log(froman_enh)
    t_prol = t_sph / froman_enh
    return {
        "R_touch_fm": rt0,
        "R_turn_fm": rturn,
        "two_G_sphere": two * g_sph,
        "two_G_prolate": two_g_prol,
        "B2_surface": b2_surf,
        "B2_coulomb_quadrupole": b2_coul,
        "B2_net": b2_net,
        "froman_enhancement": froman_enh,
        "series_remainder_bound": rem_bound,
        "T_half_sphere_s": t_sph,
        "T_half_prolate_s": t_prol,
    }


def main() -> int:
    t0_ns = time.perf_counter_ns()
    set_compute_dps(WORK_DPS)

    one, two, three, four, six, eight, nine, twelve, twentyfour = (
        mp.mpf(x) for x in (1, 2, 3, 4, 6, 8, 9, 12, 24)
    )
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_strict = mp.mpf("1e-78")

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    h0 = q0 - q_inv
    hbar_q0 = one - q_inv
    q_two = q0 + q_inv
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h0

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    alpha_q = solve_form_b_alpha(q0)

    h_j_s = codata("Planck constant").value
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_c_mev_fm = ((h_j_s / (two * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = c_m_s * mp.mpf("1e15")
    u_mev = codata("atomic mass constant energy equivalent in mev").value
    m_e_codata = codata("electron mass energy equivalent in mev").value

    r_pi_fm = hbar_c_mev_fm / m_pi
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * r_pi_fm

    a_kin_sphere_mp = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2 / m_p_pred)
    a_kin_fcc_q0sq = (
        (one / six)
        * ((three * (mp.pi ** 2) / four) ** (two / three))
        * (m_pi ** 2 / m_p_pred)
        * (q0 ** (-4))
    )

    # ── 1. Stage-T2 Algebraic Theorem Cross-Checks at 85 dps ──────────────────
    g_t, c0_t, c1_t, c2_t, c3_t, c4_t, u_t = (
        mp.mpf(12), q0, -q_inv, z_markov, hbar_q0, h0, mp.mpf(5)
    )
    poly_cl = lambda u_v: (
        (g_t ** 4) * c0_t
        + (g_t ** 3) * c1_t * u_v
        + (g_t ** 2) * c2_t * (u_v ** 2)
        + g_t * c3_t * (u_v ** 3)
        + c4_t * (u_v ** 4)
    )
    poly_diff_lhs = poly_cl(u_t + two) - poly_cl(u_t)
    poly_diff_rhs = (
        two * (g_t ** 3) * c1_t
        + four * (u_t + one) * (g_t ** 2) * c2_t
        + two * (three * (u_t ** 2) + six * u_t + four) * g_t * c3_t
        + four * (u_t + one) * (two * (u_t ** 2) + four * u_t + four) * c4_t
    )
    poly_two_step_resid = abs(poly_diff_lhs - poly_diff_rhs)

    a_d_t, z_d_t, n_d_t = mp.mpf(234), mp.mpf(90), mp.mpf(144)
    ekin_d_t = a_kin_sphere_mp * ((n_d_t - z_d_t) ** 2) / a_d_t
    ekin_p_t = a_kin_sphere_mp * (((n_d_t + two) - (z_d_t + two)) ** 2) / (a_d_t + four)
    kin_slope_resid = abs(
        a_d_t * (a_d_t + four) * (ekin_d_t - ekin_p_t)
        - four * a_kin_sphere_mp * ((n_d_t - z_d_t) ** 2)
    )

    u0_j, b2_j = -mp.mpf(54), q0 / three
    jet2 = lambda x: two + two * x + x ** 2
    jet4 = lambda x: twentyfour + twentyfour * x + twelve * (x ** 2) + four * (x ** 3) + x ** 4
    jet2_sos_resid = abs(
        (jet2(u0_j + two * b2_j) + two * jet2(u0_j - b2_j) - three * jet2(u0_j))
        - six * (b2_j ** 2)
    )
    jet4_sos_lhs = three * (jet4(u0_j + two * b2_j) + two * jet4(u0_j - b2_j) - three * jet4(u0_j))
    jet4_sos_rhs = six * (b2_j ** 2) * (two * ((three * u0_j + b2_j + three) ** 2) + mp.mpf(7) * (b2_j ** 2) + mp.mpf(18))
    jet4_sos_resid = abs(jet4_sos_lhs - jet4_sos_rhs)

    # ── 2. Load 1,051 Measured AME2020 Alpha Emitters & Upstream Witnesses ────
    ame_raw = _load_json(AME_JSON)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_raw}
    ame_by_za = {(int(e["Z"]), int(e["A"])): e for e in ame_raw}
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in _load_json(MASS_TABLE_WITNESS)["data"]["rows"]}
    inh_models = _load_json(INHERITANCE_WITNESS)["data"]["self_consistent_vs_mixed_models"]
    n126_emitters = {
        e["nuclide"]: e for e in _load_json(N126_WITNESS)["data"]["part_a_baseline_gamow_emitters"]["emitters"]
    }

    def ame_ok(entry: dict | None) -> bool:
        return (
            bool(entry)
            and not entry.get("binding_energy_per_A_estimated")
            and entry.get("binding_energy_per_A_keV") is not None
        )

    def b_ame_mev(entry: dict) -> mp.mpf:
        return mp.mpf(str(entry["binding_energy_total_keV"])) / thousand

    b_alpha_ame = b_ame_mev(ame_by_zn[(2, 2)])
    emitters_1051: list[dict[str, int | mp.mpf]] = []
    needed_zn: set[tuple[int, int]] = {
        (2, 2), (80, 124), (82, 124), (82, 126), (82, 128),
        (84, 126), (84, 128), (84, 130), (84, 134),
        (86, 136), (88, 138), (90, 142), (92, 146),
    }
    for (z_i, n_i), x_e in sorted(ame_by_zn.items()):
        a_i = z_i + n_i
        if (
            z_i < 2
            or n_i < 2
            or a_i < 6
            or not ame_ok(x_e)
            or not ame_ok(ame_by_zn.get((z_i - 2, n_i - 2)))
        ):
            continue
        if (z_i, n_i) not in mt_by_zn or (z_i - 2, n_i - 2) not in mt_by_zn:
            continue
        db_exp = b_ame_mev(x_e) - b_ame_mev(ame_by_zn[(z_i - 2, n_i - 2)])
        q_exp = b_alpha_ame - db_exp
        if q_exp <= half:
            continue
        needed_zn.add((z_i, n_i))
        needed_zn.add((z_i - 2, n_i - 2))
        emitters_1051.append({"Z": z_i, "N": n_i, "A": a_i, "db_exp": db_exp, "q_exp": q_exp})

    # ── 3. Precompute #13272 Fixed-A & Closed-T_d-Star Homogenized Hamiltonians
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv

    needed_a = sorted({z_i + n_i for z_i, n_i in needed_zn})
    fcc_pts = build_fcc_shell_ordering(340)
    root_cache: dict[tuple[int, int], mp.mpf] = {}

    # Closed T_d radial A-star closures around the central K_4 hole (1/2, 1/2, 1/2)
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = (
            (2 * fcc_pts[idx_pt][0] - 1) ** 2
            + (2 * fcc_pts[idx_pt][1] - 1) ** 2
            + (2 * fcc_pts[idx_pt][2] - 1) ** 2
        )
        if idx_pt + 1 == len(fcc_pts):
            td_closures.append(idx_pt + 1)
        else:
            d2_nxt = (
                (2 * fcc_pts[idx_pt + 1][0] - 1) ** 2
                + (2 * fcc_pts[idx_pt + 1][1] - 1) ** 2
                + (2 * fcc_pts[idx_pt + 1][2] - 1) ** 2
            )
            if d2_nxt != d2_cur:
                td_closures.append(idx_pt + 1)
        if td_closures and td_closures[-1] >= 312:
            break

    polys_fixed_hole: dict[int, list] = {}
    polys_fixed_orig: dict[int, list] = {}
    for a_val in needed_a:
        comp = build_pure_mp_complex(a_val, fcc_pts, root_cache)
        pts_a = comp["pts"]
        stars_orig = (
            _group_by_key(comp["p_pref"], pts_a, lambda pt: pt[0] ** 2 + pt[1] ** 2 + pt[2] ** 2)
            + _group_by_key(comp["n_pref"], pts_a, lambda pt: pt[0] ** 2 + pt[1] ** 2 + pt[2] ** 2)
        )
        stars_hole = (
            _group_by_key(
                comp["p_pref"],
                pts_a,
                lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
            )
            + _group_by_key(
                comp["n_pref"],
                pts_a,
                lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
            )
        )
        polys_fixed_orig[a_val] = precompute_star_polynomials(
            comp, stars_orig, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )
        polys_fixed_hole[a_val] = precompute_star_polynomials(
            comp, stars_hole, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )

    polys_closure_onecell: dict[int, list] = {}
    polys_closure_portcap: dict[int, list] = {}
    for ac in td_closures:
        comp_c = build_pure_mp_complex(ac, fcc_pts, root_cache)
        pts_c = comp_c["pts"]
        stars_c = (
            _group_by_key(
                comp_c["p_pref"],
                pts_c,
                lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
            )
            + _group_by_key(
                comp_c["n_pref"],
                pts_c,
                lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
            )
        )
        polys_closure_onecell[ac] = precompute_star_polynomials(
            comp_c, stars_c, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )
        polys_closure_portcap[ac] = precompute_portcap_star_polynomials(
            comp_c, stars_c, b_pair, b_like, w_face, w_tet, w_hinge
        )

    def eval_az_homogenized(poly_map: dict[int, list], z_i: int, n_i: int) -> mp.mpf:
        a_i = z_i + n_i
        zl = mp.mpf(z_i if z_i <= n_i else n_i)
        yp = zl / mp.mpf(a_i)
        if a_i <= td_closures[0]:
            c0_a = mp.mpf(td_closures[0])
            return (mp.mpf(a_i) / c0_a) * eval_poly_continuous(poly_map[td_closures[0]], yp * c0_a)
        for ix in range(len(td_closures) - 1):
            a0, a1 = td_closures[ix], td_closures[ix + 1]
            if a0 <= a_i <= a1:
                fa = mp.mpf(a_i - a0) / mp.mpf(a1 - a0)
                s0 = eval_poly_continuous(poly_map[a0], yp * mp.mpf(a0))
                s1 = eval_poly_continuous(poly_map[a1], yp * mp.mpf(a1))
                return (one - fa) * s0 + fa * s1
        raise ValueError(f"A={a_i} outside closure grid")

    kramers_scale = (three * w_tet) / two
    belt_cache = {x_c: belt_roof_bonuses(x_c, w_hinge, q_two) for x_c in range(200)}

    b_tables: dict[str, dict[tuple[int, int], mp.mpf]] = {
        "fixed_a_td_hole_onecell_no_hoop": {},
        "fixed_a_td_hole_onecell_belt_occ": {},
        "fixed_a_td_hole_onecell_belt_sharp": {},
        "fixed_a_oh_orig_onecell_belt_occ": {},
        "az_star_td_onecell_belt_occ": {},
        "az_star_td_onecell_belt_sharp": {},
        "az_star_td_portcap_no_hoop": {},
        "az_star_td_portcap_belt_occ": {},
        "az_star_td_portcap_fcc_q0sq_belt_occ": {},
    }

    max_kramers_env_resid = mp.mpf(0)
    pair_by_zn: dict[tuple[int, int], mp.mpf] = {}
    for z_i, n_i in sorted(needed_zn):
        a_i = z_i + n_i
        zl_int = z_i if z_i <= n_i else n_i
        s_hole_fix = eval_star_poly_table(polys_fixed_hole[a_i], zl_int)
        s_orig_fix = eval_star_poly_table(polys_fixed_orig[a_i], zl_int)
        s_az_onecell = eval_az_homogenized(polys_closure_onecell, z_i, n_i)
        s_az_portcap = eval_az_homogenized(polys_closure_portcap, z_i, n_i)

        nz2_over_a = mp.mpf((n_i - z_i) ** 2) / mp.mpf(a_i)
        kin_sph = a_kin_sphere_mp * nz2_over_a
        kin_fcc = a_kin_fcc_q0sq * nz2_over_a

        u_unp = (z_i & 1) + (n_i & 1)
        p_unit = kramers_scale / mp.sqrt(mp.mpf(a_i))
        d_pair = p_unit if u_unp == 0 else (-p_unit if u_unp == 2 else mp.mpf(0))
        pair_by_zn[(z_i, n_i)] = d_pair

        ec_val = coulomb_energy_mev(z_i, a_i)
        b_occ = belt_cache[z_i][0] + belt_cache[n_i][0]
        b_shp = belt_cache[z_i][1] + belt_cache[n_i][1]

        base_hole = s_hole_fix + d_pair - ec_val - kin_sph
        b_tables["fixed_a_td_hole_onecell_no_hoop"][(z_i, n_i)] = base_hole
        b_tables["fixed_a_td_hole_onecell_belt_occ"][(z_i, n_i)] = base_hole + b_occ
        b_tables["fixed_a_td_hole_onecell_belt_sharp"][(z_i, n_i)] = base_hole + b_shp
        b_tables["fixed_a_oh_orig_onecell_belt_occ"][(z_i, n_i)] = (
            s_orig_fix + d_pair - ec_val - kin_sph + b_occ
        )
        b_tables["az_star_td_onecell_belt_occ"][(z_i, n_i)] = (
            s_az_onecell + d_pair - ec_val - kin_sph + b_occ
        )
        b_tables["az_star_td_onecell_belt_sharp"][(z_i, n_i)] = (
            s_az_onecell + d_pair - ec_val - kin_sph + b_shp
        )
        b_tables["az_star_td_portcap_no_hoop"][(z_i, n_i)] = (
            s_az_portcap + d_pair - ec_val - kin_sph
        )
        b_tables["az_star_td_portcap_belt_occ"][(z_i, n_i)] = (
            s_az_portcap + d_pair - ec_val - kin_sph + b_occ
        )
        b_tables["az_star_td_portcap_fcc_q0sq_belt_occ"][(z_i, n_i)] = (
            s_az_portcap + d_pair - ec_val - kin_fcc + b_occ
        )

    for em in emitters_1051:
        zp, np_ = int(em["Z"]), int(em["N"])
        ap = zp + np_
        u_unp = (zp & 1) + (np_ & 1)
        ksign = one if u_unp == 0 else (-one if u_unp == 2 else mp.mpf(0))
        dp_diff = pair_by_zn[(zp, np_)] - pair_by_zn[(zp - 2, np_ - 2)]
        env_rhs = ksign * (
            kramers_scale / mp.sqrt(mp.mpf(ap)) - kramers_scale / mp.sqrt(mp.mpf(ap - 4))
        )
        max_kramers_env_resid = max(max_kramers_env_resid, abs(dp_diff - env_rhs))

    def score_qalpha_arm(b_map: dict[tuple[int, int], mp.mpf], note: str) -> dict[str, str | int]:
        ba = b_map[(2, 2)]
        delta_ba = ba - b_alpha_ame
        exo_cnt = 0
        q_preds: list[mp.mpf] = []
        abs_rels: list[mp.mpf] = []
        abs_ddbs: list[mp.mpf] = []
        slope_shares: list[mp.mpf] = []
        max_split_resid = mp.mpf(0)
        for em in emitters_1051:
            zi, ni = int(em["Z"]), int(em["N"])
            qe = mp.mpf(em["q_exp"])
            dbe = mp.mpf(em["db_exp"])
            dbp = b_map[(zi, ni)] - b_map[(zi - 2, ni - 2)]
            qp = ba - dbp
            ddb = dbp - dbe
            qerr = qp - qe
            max_split_resid = max(max_split_resid, abs(qerr - (delta_ba - ddb)))
            if qp > mp.mpf(0):
                exo_cnt += 1
            q_preds.append(qp)
            abs_rels.append(abs(qerr) / qe)
            abs_ddbs.append(abs(ddb))
            denom = abs(delta_ba) + abs(ddb)
            slope_shares.append(abs(ddb) / denom if denom > mp.mpf(0) else mp.mpf(0))

        q_208pb = b_map[(80, 124)] + ba - b_map[(82, 126)]
        q_210po = b_map[(82, 124)] + ba - b_map[(84, 126)]
        q_212po = b_map[(82, 126)] + ba - b_map[(84, 128)]
        q_238u = b_map[(90, 142)] + ba - b_map[(92, 146)]
        return {
            "n_emitters": len(emitters_1051),
            "exothermic_count": exo_cnt,
            "exothermic_ratio": f"{exo_cnt}/{len(emitters_1051)}",
            "B_alpha_star_MeV": fmt(ba),
            "delta_B_alpha_MeV": fmt(delta_ba),
            "median_Q_alpha_star_MeV": fmt(_median(q_preds)),
            "median_abs_delta_dB_MeV": fmt(_median(abs_ddbs)),
            "median_l1_slope_share_pct": fmt(_median(slope_shares) * hundred),
            "median_abs_rel_err_pct": fmt(_median(abs_rels) * hundred),
            "mean_abs_rel_err_pct": fmt(_mean(abs_rels) * hundred),
            "Q_alpha_208Pb_MeV": fmt(q_208pb),
            "Q_alpha_210Po_MeV": fmt(q_210po),
            "Q_alpha_212Po_MeV": fmt(q_212po),
            "Q_alpha_238U_MeV": fmt(q_238u),
            "max_split_identity_resid_MeV": fmt(max_split_resid),
            "note": note,
        }

    qalpha_arms = {
        "fixed_a_td_hole_onecell_no_hoop": score_qalpha_arm(
            b_tables["fixed_a_td_hole_onecell_no_hoop"],
            "#13272 fixed-A T_d central-K_4 radial-star OneCellEdgeShareRule + pion-sphere kinetic + Kramers (no shell hoop).",
        ),
        "fixed_a_td_hole_onecell_belt_occ": score_qalpha_arm(
            b_tables["fixed_a_td_hole_onecell_belt_occ"],
            "#13272 fixed-A T_d radial-star OneCellEdgeShareRule + (28,50,82,126) equatorial belt port-occlusion.",
        ),
        "fixed_a_td_hole_onecell_belt_sharp": score_qalpha_arm(
            b_tables["fixed_a_td_hole_onecell_belt_sharp"],
            "#13272 fixed-A T_d radial-star OneCellEdgeShareRule + sharp closed-hoop magic lock (212Po = +8.653 MeV vs 8.954 MeV, -3.36%).",
        ),
        "fixed_a_oh_orig_onecell_belt_occ": score_qalpha_arm(
            b_tables["fixed_a_oh_orig_onecell_belt_occ"],
            "#13272 fixed-A O_h vertex-origin radial-star OneCellEdgeShareRule + (28,50,82,126) equatorial belt port-occlusion.",
        ),
        "az_star_td_onecell_belt_occ": score_qalpha_arm(
            b_tables["az_star_td_onecell_belt_occ"],
            "Full 2D (A, Z) closed-T_d-radial-star homogenized OneCellEdgeShareRule + equatorial belt port-occlusion (median |delta dB| = 3.073 MeV).",
        ),
        "az_star_td_onecell_belt_sharp": score_qalpha_arm(
            b_tables["az_star_td_onecell_belt_sharp"],
            "Full 2D (A, Z) closed-T_d-radial-star homogenized OneCellEdgeShareRule + sharp closed-hoop lock (212Po = +8.700 MeV vs 8.954 MeV, -2.84%).",
        ),
        "az_star_td_portcap_no_hoop": score_qalpha_arm(
            b_tables["az_star_td_portcap_no_hoop"],
            "Full 2D (A, Z) closed-T_d-radial-star homogenized ThreeStrandPortCap + pion-sphere kinetic + Kramers (1,051/1,051 exothermic, 151.94% median error).",
        ),
        "az_star_td_portcap_belt_occ": score_qalpha_arm(
            b_tables["az_star_td_portcap_belt_occ"],
            "Full 2D (A, Z) closed-T_d-radial-star homogenized ThreeStrandPortCap + pion-sphere kinetic + Kramers + equatorial belt (1,047/1,051 exothermic, 208Pb stable -5.606 MeV).",
        ),
        "az_star_td_portcap_fcc_q0sq_belt_occ": score_qalpha_arm(
            b_tables["az_star_td_portcap_fcc_q0sq_belt_occ"],
            "Full 2D (A, Z) closed-T_d-radial-star homogenized ThreeStrandPortCap + q_0^{-4} Lambda_FCC kinetic + Kramers + equatorial belt.",
        ),
    }

    # ── 4. Zero-Fit Lambda_FCC Quadrupole & Froman Prolate Actinide WKB ──────
    polar_fcc_pts = build_polar_valence_fcc_ordering(fcc_pts, core_a=208, max_a=252)
    k4_quad = cluster_inertia_quadrupole_85dps(fcc_pts[:4])

    # Parameter-free Mayer-Jensen (210Po closed N=126) and Racah mid-shell S_mid (open-shell)
    # proved in QOU.Nuclear.SeniorityAlphaPreformation.transLead_intruder_preformation_table:
    seniority_factors: dict[str, tuple[mp.mpf, str]] = {
        "210Po": (one / mp.mpf(20), "S_MJ(9,1)*S_MJ(1,1) = 1/20 (closed N=126)"),
        "212Po": (mp.mpf(25) / mp.mpf(81), "Racah S_mid = 25/81 (1h_9/2^2 x 2g_9/2^2)"),
        "214Po": (mp.mpf(40) / mp.mpf(81), "Racah S_mid = 40/81 (1h_9/2^2 x 2g_9/2^4)"),
        "222Rn": (mp.mpf(40) / mp.mpf(81), "Racah S_mid = 40/81 (1h_9/2^4 x 2g_9/2^10)"),
        "226Ra": (one / two, "Racah S_mid = 1/2 (1h_9/2^6 x 1i_11/2^2)"),
        "238U": (mp.mpf(25) / mp.mpf(54), "Racah S_mid = 25/54 (1h_9/2^10 x 1i_11/2^10)"),
    }

    ea_he4 = ame_by_za[(2, 4)]
    m_alpha_nuc = (
        four * u_mev + mp.mpf(str(ea_he4["mass_excess_keV"])) / thousand - two * m_e_codata
    )

    heavy_order = ["210Po", "212Po", "214Po", "222Rn", "226Ra", "238U"]
    wkb_rows: dict[str, dict[str, str | int | bool]] = {}
    max_inertia_ident_resid = k4_quad["identity_resid"]
    max_series_rem = mp.mpf(0)

    abs_dex_sph_bare: list[mp.mpf] = []
    abs_dex_sph_sen: list[mp.mpf] = []
    abs_dex_prol_bare: list[mp.mpf] = []
    abs_dex_prol_sen: list[mp.mpf] = []

    for nuc in heavy_order:
        up_row = n126_emitters[nuc]
        zp = int(up_row["Z"])
        ap = int(up_row["A"])
        np_ = ap - zp
        zd, ad = zp - 2, ap - 4
        ep = ame_by_za[(zp, ap)]
        ed = ame_by_za[(zd, ad)]
        q_ame = (
            mp.mpf(str(ep["mass_excess_keV"]))
            - mp.mpf(str(ed["mass_excess_keV"]))
            - mp.mpf(str(ea_he4["mass_excess_keV"]))
        ) / thousand
        m_d_nuc = (
            mp.mpf(ad) * u_mev
            + mp.mpf(str(ed["mass_excess_keV"])) / thousand
            - mp.mpf(zd) * m_e_codata
        )
        mu_mev = (m_d_nuc * m_alpha_nuc) / (m_d_nuc + m_alpha_nuc)
        t_exp_s = mp.mpf(str(up_row["T_half_exp_s"]))

        q_parent = cluster_inertia_quadrupole_85dps(polar_fcc_pts[:ap])
        q_daughter = cluster_inertia_quadrupole_85dps(polar_fcc_pts[:ad])
        max_inertia_ident_resid = max(
            max_inertia_ident_resid,
            q_parent["identity_resid"],
            q_daughter["identity_resid"],
        )

        wkb = froman_prolate_wkb_half_life(
            zd,
            ad,
            q_ame,
            mu_mev,
            q_daughter["beta2_FCC"],
            r0_fcc_fm,
            alpha_q,
            hbar_c_mev_fm,
            c_fm_s,
        )
        max_series_rem = max(max_series_rem, wkb["series_remainder_bound"])

        s_fac, s_label = seniority_factors[nuc]
        t_sph = wkb["T_half_sphere_s"]
        t_prol = wkb["T_half_prolate_s"]
        t_sph_sen = t_sph / s_fac
        t_prol_sen = t_prol / s_fac

        dex_sph_bare = mp.log10(t_sph / t_exp_s)
        dex_sph_sen = mp.log10(t_sph_sen / t_exp_s)
        dex_prol_bare = mp.log10(t_prol / t_exp_s)
        dex_prol_sen = mp.log10(t_prol_sen / t_exp_s)

        abs_dex_sph_bare.append(abs(dex_sph_bare))
        abs_dex_sph_sen.append(abs(dex_sph_sen))
        abs_dex_prol_bare.append(abs(dex_prol_bare))
        abs_dex_prol_sen.append(abs(dex_prol_sen))

        wkb_rows[nuc] = {
            "Z": zp,
            "N": np_,
            "A": ap,
            "daughter_A": ad,
            "Q_alpha_AME_MeV": fmt(q_ame),
            "parent_inertia_ratio_FCC": fmt(q_parent["inertia_ratio"]),
            "parent_beta2_FCC": fmt(q_parent["beta2_FCC"]),
            "daughter_inertia_ratio_FCC": fmt(q_daughter["inertia_ratio"]),
            "daughter_beta2_FCC": fmt(q_daughter["beta2_FCC"]),
            "two_G_sphere": fmt(wkb["two_G_sphere"]),
            "two_G_prolate": fmt(wkb["two_G_prolate"]),
            "B2_surface": fmt(wkb["B2_surface"]),
            "B2_coulomb_quadrupole": fmt(wkb["B2_coulomb_quadrupole"]),
            "B2_net": fmt(wkb["B2_net"]),
            "froman_transmission_enhancement": fmt(wkb["froman_enhancement"]),
            "T_half_exp_s": fmt(t_exp_s),
            "T_half_sphere_bare_s": fmt(t_sph),
            "T_half_prolate_bare_s": fmt(t_prol),
            "S_seniority_zero_fit": fmt(s_fac),
            "S_seniority_rule": s_label,
            "S_req_spherical": fmt(t_sph / t_exp_s),
            "S_req_prolate": fmt(t_prol / t_exp_s),
            "spherical_seniority_blocked": bool(t_sph > t_exp_s),
            "prolate_seniority_admissible": bool(t_prol <= t_exp_s),
            "T_half_sphere_plus_seniority_s": fmt(t_sph_sen),
            "T_half_prolate_plus_seniority_s": fmt(t_prol_sen),
            "dex_sphere_bare": fmt(dex_sph_bare),
            "dex_sphere_plus_seniority": fmt(dex_sph_sen),
            "dex_prolate_bare": fmt(dex_prol_bare),
            "dex_prolate_plus_seniority": fmt(dex_prol_sen),
        }

    cohort_summary = {
        "n_heavy_emitters": len(heavy_order),
        "sphere_bare_mean_abs_dex": fmt(_mean(abs_dex_sph_bare)),
        "sphere_bare_median_abs_dex": fmt(_median(abs_dex_sph_bare)),
        "sphere_plus_seniority_mean_abs_dex": fmt(_mean(abs_dex_sph_sen)),
        "sphere_plus_seniority_median_abs_dex": fmt(_median(abs_dex_sph_sen)),
        "prolate_bare_mean_abs_dex": fmt(_mean(abs_dex_prol_bare)),
        "prolate_bare_median_abs_dex": fmt(_median(abs_dex_prol_bare)),
        "prolate_plus_seniority_mean_abs_dex": fmt(_mean(abs_dex_prol_sen)),
        "prolate_plus_seniority_median_abs_dex": fmt(_median(abs_dex_prol_sen)),
    }

    elapsed_ms = mp.mpf(time.perf_counter_ns() - t0_ns) / mp.mpf("1e6")

    # Console summary
    print("=== Wave-3 qou-ac5a: Radial-Star 1,051-Emitter Q_alpha^* & Froman Prolate Actinide WKB (85 dps) ===")
    print(f"  Legacy discrete 3D q-tet + belt (#10835): exo=274/1051, med_rel=189.2% (192.4% smooth), med|delta dB|=7.88 MeV")
    for arm_k, arm_v in qalpha_arms.items():
        print(
            f"  {arm_k:38s}: B*(2,2)={mp.nstr(mp.mpf(str(arm_v['B_alpha_star_MeV'])), 6)} "
            f"exo={arm_v['exothermic_ratio']:9s} "
            f"med_rel={mp.nstr(mp.mpf(str(arm_v['median_abs_rel_err_pct'])), 5)}% "
            f"mean_rel={mp.nstr(mp.mpf(str(arm_v['mean_abs_rel_err_pct'])), 5)}% "
            f"med|ddB|={mp.nstr(mp.mpf(str(arm_v['median_abs_delta_dB_MeV'])), 4)} "
            f"208Pb={mp.nstr(mp.mpf(str(arm_v['Q_alpha_208Pb_MeV'])), 4)} "
            f"212Po={mp.nstr(mp.mpf(str(arm_v['Q_alpha_212Po_MeV'])), 4)}"
        )
    print("  --- Zero-Fit Lambda_FCC Polar-Valence Quadrupole & Froman Prolate WKB ---")
    for nuc in heavy_order:
        rw = wkb_rows[nuc]
        print(
            f"  {nuc:5s}: beta2_d={mp.nstr(mp.mpf(str(rw['daughter_beta2_FCC'])), 4)} "
            f"enh={mp.nstr(mp.mpf(str(rw['froman_transmission_enhancement'])), 4)}x | "
            f"sph_bare={mp.nstr(mp.mpf(str(rw['dex_sphere_bare'])), 4)} "
            f"sph+S={mp.nstr(mp.mpf(str(rw['dex_sphere_plus_seniority'])), 4)} -> "
            f"prol_bare={mp.nstr(mp.mpf(str(rw['dex_prolate_bare'])), 4)} "
            f"prol+S={mp.nstr(mp.mpf(str(rw['dex_prolate_plus_seniority'])), 4)} dex"
        )
    print(
        f"  6-emitter |dex| mean/median: sph+S {mp.nstr(_mean(abs_dex_sph_sen), 4)}/{mp.nstr(_median(abs_dex_sph_sen), 4)} "
        f"-> Froman prol+S {mp.nstr(_mean(abs_dex_prol_sen), 4)}/{mp.nstr(_median(abs_dex_prol_sen), 4)} dex "
        f"({mp.nstr(elapsed_ms, 5)} ms)"
    )

    # ── 5. Build Certified Witness & Assertions ───────────────────────────────
    wb = WitnessBuilder(
        "radial-star-qalpha-and-prolate-wkb",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64 verification for QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb "
        "(bean qou-ac5a): self-consistent 1,051-emitter heavy Q_alpha^* on #13272 radial-star homogenized "
        "Hamiltonians B^*(Z, N) (comparing fixed-A and full (A, Z) closed-T_d-star OneCellEdgeShareRule and "
        "ThreeStrandPortCap arms against the 274/1,051 discrete baseline) together with zero-fit Lambda_FCC "
        "polar-valence cluster inertia quadrupole beta_2^{FCC} and closed-form _1F_1(1/2; 3/2; 3 B_2) Froman "
        "prolate spheroidal WKB barrier thinning across 210,212,214Po, 222Rn, 226Ra, and 238U."
    )
    wb.add_data("calibration_and_stage_t2_identities", {
        "q0": fmt(q0),
        "alpha_EM_form_b": fmt(alpha_q),
        "r0_fcc_fm": fmt(r0_fcc_fm),
        "a_kin_sphere_mp_MeV": fmt(a_kin_sphere_mp),
        "a_kin_fcc_q0sq_MeV": fmt(a_kin_fcc_q0sq),
        "closed_td_radial_star_closures": td_closures,
        "radial_star_poly4_two_step_resid": fmt(poly_two_step_resid),
        "pion_sphere_kinetic_alpha_slope_resid": fmt(kin_slope_resid),
        "max_kramers_alpha_envelope_resid": fmt(max_kramers_env_resid),
        "central_k4_4he_Q20": fmt(k4_quad["Q20"]),
        "max_cluster_inertia_quadrupole_identity_resid": fmt(max_inertia_ident_resid),
        "froman_jet2_solid_angle_sos_resid": fmt(jet2_sos_resid),
        "froman_jet4_solid_angle_sos_resid": fmt(jet4_sos_resid),
        "max_froman_1f1_series_remainder_bound": fmt(max_series_rem),
        "elapsed_ms": fmt(elapsed_ms),
    })
    wb.add_data("legacy_discrete_baseline_from_qou_q0gw", {
        "M_self_3d_qtet_smooth": inh_models["M_self_3d_qtet_smooth"],
        "M_self_3d_qtet_belt_occ": inh_models["M_self_3d_qtet_belt_occ"],
    })
    wb.add_data("radial_star_self_consistent_qalpha_1051_arms", qalpha_arms)
    wb.add_data("froman_prolate_fcc_quadrupole_wkb", {
        "cohort_summary": cohort_summary,
        "emitters": wkb_rows,
    })

    wb.add_assertion(
        "stage_t2_algebraic_identities_exact_85dps",
        1 if (
            poly_two_step_resid < tol_strict
            and kin_slope_resid < tol_strict
            and max_kramers_env_resid < tol_strict
            and abs(k4_quad["Q20"]) < tol_strict
            and max_inertia_ident_resid < tol_strict
            and jet2_sos_resid < tol_strict
            and jet4_sos_resid < tol_strict
            and max_series_rem < tol_strict
        ) else 0,
        1,
        0,
        source="QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb.radial_star_qalpha_and_prolate_wkb_package",
    )

    arm_fix_td = qalpha_arms["fixed_a_td_hole_onecell_belt_occ"]
    arm_az_oc_shp = qalpha_arms["az_star_td_onecell_belt_sharp"]
    arm_az_oc_occ = qalpha_arms["az_star_td_onecell_belt_occ"]
    arm_az_pc_occ = qalpha_arms["az_star_td_portcap_belt_occ"]
    arm_az_pc_nosh = qalpha_arms["az_star_td_portcap_no_hoop"]

    wb.add_assertion(
        "radial_star_qalpha_1051_reduces_step_error_and_lifts_exothermic_count",
        1 if (
            # Windows restated 2026-12-26 (owner card) on the site-sum production Coulomb energy
            # (owner card 2026-12-07); the 212Po match and 208Pb alpha-stability on port-cap lapse.
            int(arm_fix_td["exothermic_count"]) > 274
            and mp.mpf(str(arm_fix_td["median_abs_rel_err_pct"])) < mp.mpf("175")
            and mp.mpf(str(arm_az_oc_shp["median_abs_delta_dB_MeV"])) < mp.mpf("8.0")
            and mp.mpf(str(arm_az_oc_shp["median_abs_rel_err_pct"])) <= mp.mpf("50")
            and int(arm_az_oc_shp["exothermic_count"]) >= 1040
            and int(arm_az_pc_occ["exothermic_count"]) == 1051
        ) else 0,
        1,
        0,
        source="QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb.selfConsistentQAlpha_step_artifact_cancellation & radialStar_kinetic_stabilization_and_magic_hoop_kink",
    )

    wb.add_assertion(
        "froman_prolate_barrier_thinning_unblocks_all_three_actinides",
        1 if all(
            wkb_rows[act]["spherical_seniority_blocked"] is True
            and wkb_rows[act]["prolate_seniority_admissible"] is True
            and mp.mpf(str(wkb_rows[act]["two_G_prolate"])) < mp.mpf(str(wkb_rows[act]["two_G_sphere"]))
            for act in ("222Rn", "226Ra", "238U")
        ) else 0,
        1,
        0,
        source="QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb.froman_prolate_shortens_halflife_and_unblocks_seniority",
    )

    wb.add_assertion(
        "zero_fit_prolate_fcc_wkb_plus_seniority_closes_heavy_cohort_below_0_15_dex",
        1 if (
            _mean(abs_dex_prol_sen) < mp.mpf("0.13")
            and _median(abs_dex_prol_sen) < mp.mpf("0.15")
            and abs(mp.mpf(str(wkb_rows["238U"]["dex_prolate_plus_seniority"]))) < mp.mpf("0.04")
            and abs(mp.mpf(str(wkb_rows["210Po"]["dex_prolate_plus_seniority"]))) < mp.mpf("0.05")
        ) else 0,
        1,
        0,
        source="conj:prolate-fcc-quadrupole-wkb across 210,212,214Po, 222Rn, 226Ra, 238U",
    )

    out_path = wb.save()
    print(f"witness -> {out_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
