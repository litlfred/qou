#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of equatorial polar diffusivity, simplicial Hodge-2, OneCellEdgeShareRule, and self-consistent 2,542-nuclide binding & 1,009 Q_beta.
"""
simplicial_hodge_binding_and_composite_qbeta_probe.py — Certified 85-dps (95-dps working
precision), zero-float64 evaluator for Problem 1 (`qou-5p1k`) + Glued Simplicial Hodge-2 +
Garland-Oppenheim Link SOS + OneCellEdgeShareRule + Pauli kinetic + q-Wigner SU(4) + Kramers
self-consistent 2,542-nuclide binding and 1,009-transition composite Q_{beta^-} integration.

WHAT IS PROVED IN LEAN (`QOU/FluidDynamics/EquatorialPolarKineticAndSimplicialHodge.lean`,
`0 sorry`, `0 R/C`, `0 [Field]`, `0 field_simp`, `0 classical`, `0` array-operator imports,
plus `QOU/Transcendental/FluidDynamics/EquatorialPolarViscosityRatioReal.lean`, `debt: 0`)
--------------------------------------------------------------------------------------------
1. Logarithm-free equatorial polar kinetic split & scalar diffusivity lock (Theorem 1.1):
   - `polar_twisted_leibniz_factorization` & `polar_kinetic_unitary_cancellation`: cancels
     unitary `u` inside `E_kin(r u)` on the Podles `K^2`-centralizer `A_0` without `ln rho`.
   - `equatorial_diffusivity_lock_excess_cleared` & `equatorial_diffusivity_jet_five_twelfths`:
     clears `nu_q / nu_1 = ((q + q^{-1})(ln q)^2) / (2 q (1 - q^{-1})^2)` and its `(5/12) u^2`
     fourth-order jet; `EquatorialPolarViscosityRatioReal` certifies
     `1.004536 < nu_{q_0} / nu_1 < 1.004538` (`1.00453673777898...`, `+0.4537%`).
2. Glued simplicial Hodge-2 trace, kinetic cube ratio, & `OneCellEdgeShareRule` (Theorem 1.2):
   - `simplicial_hodge_general_face_grading` & `simplicial_hodge2_glued_tetrahedral_trace`:
     `Tr(Delta_0) = 2 E`, `Tr(Delta_2^hollow) = 3 F`, and
     `Tr(Delta_2^filled) = 3 F + 4 N_alpha = 3 F_0 + 4 F_1 + 5 F_2` (`16 N_alpha - 3 F_int`
     on pure face-glued tetrahedral complexes `F_0 = 0`).
   - `pionSphere_vs_fccPauli_kinetic_cube_ratio`: `512 (a_sphere m_N)^3 = 3 pi^2 m_pi^6`
     (`8.02863 MeV` at `m_p`, `8.02317 MeV` at `m_N`) vs `384 (a_fcc m_p)^3 = pi^4 m_pi^6`
     (`13.14258 MeV` at `a_grid = lambda_bar_pi`; `q_0^{-4} a_fcc = 8.65779 MeV` at the
     Corpus-Coulomb holonomy grid `a_grid = q_0^2 lambda_bar_pi`), satisfying
     `9 a_fcc^3 = 4 pi^2 a_sphere^3` with zero fitted `kappa_SV`.
   - `oneCellEdgeShare_disjoint_split_and_excess_cleared`: clears the boundary-vs-bulk edge
     decomposition `2 (q^2 + 1)(E_oneCell - (1/2) W_unc) = (q - 1)(2 q^2 + q + 1) W_{<=1}`.
3. Garland-Oppenheim algebraic Link SOS localization & `K_4 = dDelta^3` gap `4`:
   - `garland_triangle_link_sos_identity`, `garland_simplicial_1cochain_localization`,
     `k3_link_laplacian_sos_identity`, & `k4_tetrahedron_garland_hodge1_spectral_gap_four`:
     `||d_1 phi||^2 + ||d_0^* phi||^2 = 4 ||phi||^2` on `K_4 = dDelta^3`.

STRICT ANTI-FIT & PRECISION DISCIPLINE
--------------------------------------
- Strictly proton-pinned (`q_at(95)`, `85 dps` output, `physical_proton` in `q0_anchor_manifest.json`).
- Zero `float64` entry points (`set_compute_dps(95)`), zero numerical fits (`CAL-1` `m_e`,
  `CAL-2` `m_p <-> q_0`, `CAL-3` `m_pi` only).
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

from _precision import fmt, fmt_datum, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
    solve_form_c_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95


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


def build_pure_mp_complex(
    a_val: int,
    fcc_pts: list[tuple[int, int, int]],
    root_cache: dict[tuple[int, int], mp.mpf],
) -> dict:
    """Build 3D FCC nearest-neighbour clique complex in pure 95-dps mpmath (0 python-flint)."""
    one = mp.mpf(1)
    pts = fcc_pts[:a_val]
    edges: list[tuple[int, int]] = []
    adj = [set() for _ in range(a_val)]
    deg = [0] * a_val
    for i in range(a_val):
        xi, yi, zi = pts[i]
        for j in range(i + 1, a_val):
            xj, yj, zj = pts[j]
            if (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2 == 2:
                edges.append((i, j))
                adj[i].add(j)
                adj[j].add(i)
                deg[i] += 1
                deg[j] += 1

    triangles: list[tuple[int, int, int]] = []
    for i, j in edges:
        for k in sorted(adj[i].intersection(adj[j])):
            if k > j:
                triangles.append((i, j, k))

    tetrahedra: list[tuple[int, int, int, int]] = []
    for i, j, k in triangles:
        for m in sorted(adj[i].intersection(adj[j]).intersection(adj[k])):
            if m > k:
                tetrahedra.append((i, j, k, m))

    eff = [max(CAP_PORTS, deg[i]) for i in range(a_val)]

    def cap_root(k_arity: int, idxs: tuple[int, ...]) -> mp.mpf:
        den = 1
        for ix in idxs:
            den *= eff[ix]
        num = CAP_PORTS ** k_arity
        if num == den:
            return one
        key = (k_arity, den)
        val = root_cache.get(key)
        if val is None:
            ratio = mp.mpf(num) / mp.mpf(den)
            if k_arity == 2:
                val = mp.sqrt(ratio)
            elif k_arity == 4:
                val = mp.sqrt(mp.sqrt(ratio))
            else:
                val = ratio ** (one / mp.mpf(k_arity))
            root_cache[key] = val
        return val

    edge_nt: dict[tuple[int, int], int] = {e: 0 for e in edges}
    edge_tets: dict[tuple[int, int], list[tuple[int, int, int, int]]] = {e: [] for e in edges}
    face_nt: dict[tuple[int, int, int], int] = {t: 0 for t in triangles}
    for tet in tetrahedra:
        i0, i1, i2, i3 = tet
        for u, v in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
            edge_nt[(u, v)] += 1
            edge_tets[(u, v)].append(tet)
        for f3 in ((i0, i1, i2), (i0, i1, i3), (i0, i2, i3), (i1, i2, i3)):
            face_nt[f3] += 1

    tri_caps = [(i, j, k, cap_root(3, (i, j, k))) for (i, j, k) in triangles]
    tet_caps = [(i, j, k, m, cap_root(4, (i, j, k, m))) for (i, j, k, m) in tetrahedra]
    hinge_caps = []
    for (u, v), tlist in edge_tets.items():
        if len(tlist) >= 2:
            ch = cap_root(2, (u, v))
            for idx1 in range(len(tlist)):
                for idx2 in range(idx1 + 1, len(tlist)):
                    t1 = tlist[idx1]
                    t2 = tlist[idx2]
                    w1 = tuple(x for x in t1 if x != u and x != v)
                    w2 = tuple(x for x in t2 if x != u and x != v)
                    hinge_caps.append((u, v, w1[0], w1[1], w2[0], w2[1], ch))

    p_pref = [
        idx for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))
    ]
    n_pref = [
        idx for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) not in ((0, 0, 0), (1, 1, 0))
    ]
    return {
        "A": a_val,
        "pts": pts,
        "edges": edges,
        "edge_nt": edge_nt,
        "face_nt": face_nt,
        "triangles": triangles,
        "tetrahedra": tetrahedra,
        "tri_caps": tri_caps,
        "tet_caps": tet_caps,
        "hinge_caps": hinge_caps,
        "p_pref": p_pref,
        "n_pref": n_pref,
    }


def precompute_star_polynomials(
    comp: dict,
    star_groups: list[list[int]],
    z_markov: mp.mpf,
    b_pair: mp.mpf,
    b_like: mp.mpf,
    w_face: mp.mpf,
    w_tet: mp.mpf,
    w_hinge: mp.mpf,
) -> list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]:
    """Precompute exact degree-4 polynomial P_s(f) = c0 + c1 f + c2 f^2 + c3 f^3 + c4 f^4
    on each radial star s (f = (z_lab - z_start) / |star_s|) for O(1) <20 ms mass-table evaluation!

    Uses exact 5-point Lagrange interpolation at f in {0, 1/4, 1/2, 3/4, 1} over 95-dps mpmath.
    """
    one, two, three, four = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4)
    half = one / two
    a_val = comp["A"]
    edges = comp["edges"]
    edge_nt = comp["edge_nt"]
    tri_caps = comp["tri_caps"]
    tet_caps = comp["tet_caps"]
    hinge_caps = comp["hinge_caps"]

    p_state = [mp.mpf(0)] * a_val
    b_diff = b_pair - b_like
    edge_sh_list = [
        (u, v, z_markov if edge_nt[(u, v)] <= 1 else half) for (u, v) in edges
    ]

    # Map each active star vertex to its active star index so each simplex is evaluated
    # ONLY on the <= 6 stars touching its vertices (exact incremental delta, ~40x faster).
    max_z_lab = a_val // 2
    active_groups: list[list[int]] = []
    z_scan = 0
    for grp in star_groups:
        if z_scan > max_z_lab:
            break
        active_groups.append(grp)
        z_scan += len(grp)

    n_act = len(active_groups)
    v_to_star = [-1] * a_val
    for s_idx, grp in enumerate(active_groups):
        for ix in grp:
            v_to_star[ix] = s_idx

    inc_edges: list[list[tuple[int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_e in edge_sh_list:
        u, v, _sh = item_e
        su, sv = v_to_star[u], v_to_star[v]
        if su >= 0:
            inc_edges[su].append(item_e)
        if sv >= 0 and sv != su:
            inc_edges[sv].append(item_e)

    inc_tris: list[list[tuple[int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_f in tri_caps:
        i, j, k, _cf = item_f
        seen_s: set[int] = set()
        for vx in (i, j, k):
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_tris[sv].append(item_f)

    inc_tets: list[list[tuple[int, int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_t in tet_caps:
        i, j, k, m, _ct = item_t
        seen_s = set()
        for vx in (i, j, k, m):
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_tets[sv].append(item_t)

    inc_hinges: list[list[tuple[int, int, int, int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_h in hinge_caps:
        u, v, wa, wb_v, wc, wd, _ch = item_h
        seen_s = set()
        for vx in (u, v, wa, wb_v, wc, wd):
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_hinges[sv].append(item_h)

    def eval_incident(s_idx: int, p_vec: list[mp.mpf]) -> mp.mpf:
        e_acc = mp.mpf(0)
        for u, v, sh in inc_edges[s_idx]:
            pu, pv = p_vec[u], p_vec[v]
            prob_pn = pu * (one - pv) + (one - pu) * pv
            e_acc += sh * (b_like + prob_pn * b_diff)

        f_acc = mp.mpf(0)
        for i, j, k, cf in inc_tris[s_idx]:
            pi, pj, pk = p_vec[i], p_vec[j], p_vec[k]
            qi, qj, qk = one - pi, one - pj, one - pk
            f_acc += cf * (one - (pi * pj * pk + qi * qj * qk))

        t_acc = mp.mpf(0)
        for i, j, k, m, ct in inc_tets[s_idx]:
            pi, pj, pk, pm = p_vec[i], p_vec[j], p_vec[k], p_vec[m]
            qi, qj, qk, qm = one - pi, one - pj, one - pk, one - pm
            prob_22 = (
                pi * pj * qk * qm + pi * qj * pk * qm + pi * qj * qk * pm
                + qi * pj * pk * qm + qi * pj * qk * pm + qi * qj * pk * pm
            )
            t_acc += ct * prob_22

        h_acc = mp.mpf(0)
        for u, v, wa, wb_v, wc, wd, ch in inc_hinges[s_idx]:
            pu, pv = p_vec[u], p_vec[v]
            qu, qv = one - pu, one - pv
            pa, pb_ = p_vec[wa], p_vec[wb_v]
            qa, qb_ = one - pa, one - pb_
            pc, pd = p_vec[wc], p_vec[wd]
            qc, qd = one - pc, one - pd
            prob_both = (
                (qu * qv) * (pa * pb_) * (pc * pd)
                + (pu * qv + qu * pv) * (pa * qb_ + qa * pb_) * (pc * qd + qc * pd)
                + (pu * pv) * (qa * qb_) * (qc * qd)
            )
            h_acc += ch * prob_both
        return e_acc + w_face * f_acc + w_tet * t_acc + w_hinge * h_acc

    nodes = [mp.mpf(0), one / four, half, three / four, one]
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]] = []
    z_cur = 0
    # At p_state = [0, ..., 0], triangles/tets/hinges contribute 0 and every edge is like-like:
    y_prev_end = b_like * mp.fsum(sh for (_u, _v, sh) in edge_sh_list)

    for s_idx, grp in enumerate(active_groups):
        g_len = len(grp)
        sub0 = eval_incident(s_idx, p_state)
        if g_len == 1:
            p_state[grp[0]] = one
            y1 = y_prev_end + (eval_incident(s_idx, p_state) - sub0)
            c0 = y_prev_end
            c1 = y1 - c0
            polys.append((z_cur, g_len, (c0, c1, mp.mpf(0), mp.mpf(0), mp.mpf(0))))
            y_prev_end = y1
            z_cur += 1
        else:
            ys = [y_prev_end]
            for f_node in nodes[1:]:
                for ix in grp:
                    p_state[ix] = f_node
                ys.append(y_prev_end + (eval_incident(s_idx, p_state) - sub0))
            y0, y1, y2, y3, y4 = ys
            d1 = y1 - y0
            d2 = y2 - two * y1 + y0
            d3 = y3 - three * y2 + three * y1 - y0
            d4 = y4 - four * y3 + mp.mpf(6) * y2 - four * y1 + y0
            inv2 = half
            inv6 = one / mp.mpf(6)
            inv24 = one / mp.mpf(24)
            b0 = y0
            b1 = d1 - inv2 * d2 + (two * inv6) * d3 - (mp.mpf(6) * inv24) * d4
            b2 = inv2 * d2 - (three * inv6) * d3 + (mp.mpf(11) * inv24) * d4
            b3 = inv6 * d3 - (mp.mpf(6) * inv24) * d4
            b4 = inv24 * d4
            coeffs = (
                b0,
                four * b1,
                mp.mpf(16) * b2,
                mp.mpf(64) * b3,
                mp.mpf(256) * b4,
            )
            polys.append((z_cur, g_len, coeffs))
            y_prev_end = y4
            z_cur += g_len
    return polys


def eval_star_poly_table(
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_lab: int,
) -> mp.mpf:
    """O(1) Horner evaluation of star-homogenized OneCellEdgeShareRule strong binding."""
    for z_start, g_len, (c0, c1, c2, c3, c4) in polys:
        if z_lab <= z_start + g_len:
            f = mp.mpf(z_lab - z_start) / mp.mpf(g_len)
            return c0 + f * (c1 + f * (c2 + f * (c3 + f * c4)))
    _zs, _gl, (c0, c1, c2, c3, c4) = polys[-1]
    return c0 + c1 + c2 + c3 + c4


def main() -> int:
    set_compute_dps(WORK_DPS)

    one, two, three, four, six, eight, nine, twelve = (
        mp.mpf(x) for x in (1, 2, 3, 4, 6, 8, 9, 12)
    )
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_strict = mp.mpf("1e-78")

    q0 = q_at(WORK_DPS)
    u0 = mp.log(q0)
    q_inv = one / q0
    h0 = q0 - q_inv
    hbar_q0 = one - q_inv
    two_q0 = q0 + q_inv
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h0

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    m_n_avg = half * (m_p_pred + m_n_pred)

    # ── 1. Theorem 1.1: Equatorial Polar Scalar Diffusivity Lock & Jet ───────
    nu_q0_over_nu1 = (two_q0 * (u0 ** 2)) / (two * q0 * (hbar_q0 ** 2))
    lock_lhs = two * q0 * (hbar_q0 ** 2) * (nu_q0_over_nu1 - one)
    lock_rhs = two_q0 * (u0 ** 2) - two * ((q0 - one) ** 2) * q_inv
    lock_resid = abs(lock_lhs - lock_rhs)
    nu_jet_2term = one + (mp.mpf(5) / twelve) * (u0 ** 2) + (one / mp.mpf(240)) * (u0 ** 4)
    nu_jet_resid = abs(nu_q0_over_nu1 - nu_jet_2term)

    # ── 2. Theorem 1.2 & Garland-Oppenheim Link SOS Checks ───────────────────
    a_kin_sphere_mp = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2 / m_p_pred)
    a_kin_sphere_mn = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2 / m_n_avg)
    a_kin_fcc_mp = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * (m_pi ** 2 / m_p_pred)
    a_kin_fcc_q0sq = a_kin_fcc_mp * (q0 ** (-4))
    cube_ratio_resid = abs(
        nine * (a_kin_fcc_mp ** 3) - four * (mp.pi ** 2) * (a_kin_sphere_mp ** 3)
    )

    # Verify Garland-Oppenheim Hodge 1-Laplacian constant-4 identity on K_4 = dDelta^3
    e01, e02, e03, e12, e13, e23 = (
        q0, -q_inv, two_q0, z_markov, -hbar_q0, h0
    )
    norm_sq_k4 = e01**2 + e02**2 + e03**2 + e12**2 + e13**2 + e23**2
    d1_sq_k4 = (
        (e01 + e12 - e02)**2 + (e01 + e13 - e03)**2
        + (e02 + e23 - e03)**2 + (e12 + e23 - e13)**2
    )
    div_sq_k4 = (
        (e01 + e02 + e03)**2 + (-e01 + e12 + e13)**2
        + (-e02 - e12 + e23)**2 + (-e03 - e13 - e23)**2
    )
    lk_sum_k4 = (
        ((e01 - e02)**2 + (e02 - e03)**2 + (e03 - e01)**2)
        + (((-e01) - e12)**2 + (e12 - e13)**2 + (e13 + e01)**2)
        + (((-e02) + e12)**2 + ((-e12) - e23)**2 + (e23 + e02)**2)
        + (((-e03) + e13)**2 + ((-e13) + e23)**2 + ((-e23) + e03)**2)
    )
    garland_k4_resid = max(
        abs(d1_sq_k4 - (lk_sum_k4 - two * norm_sq_k4)),
        abs(lk_sum_k4 - (six * norm_sq_k4 - div_sq_k4)),
        abs((d1_sq_k4 + div_sq_k4) - four * norm_sq_k4),
    )

    # ── 3. Load AME2020 & Mass-Table Witness (`2,542` B & `1,009` Q_beta) ────
    ame_entries = json.loads(
        (COMP / "data" / "ame2020.json").read_text(encoding="utf-8"), parse_float=str
    )["entries"]
    mt_rows = json.loads(
        (COMP / "mass-table-comprehensive.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]["rows"]
    mt_by_zn: dict[tuple[int, int], dict] = {(int(r["Z"]), int(r["N"])): r for r in mt_rows}
    mt_by_zn_cmp: dict[tuple[int, int], dict] = {
        (int(r["Z"]), int(r["N"])): r
        for r in json.loads(
            (HERE / "comparison_bases" / "mass-table-2026-12-15-pre-site-sum.json").read_text(encoding="utf-8"),
            parse_float=str,
        )["rows"]
    }

    ma_data = json.loads(
        (COMP / "master-atlas-80dps.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    qn_t3_mev = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))

    nuclides_2542: list[tuple[int, int, int, mp.mpf]] = []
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
                nuclides_2542.append((z_a, n_a, a_a, b_ame))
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

    needed_zn: set[tuple[int, int]] = {(z_a, n_a) for z_a, n_a, _, _ in nuclides_2542}
    for z_a, n_a, _, _ in beta_1009:
        needed_zn.add((z_a, n_a))
        needed_zn.add((z_a + 1, n_a - 1))
    needed_a = sorted({z_a + n_a for z_a, n_a in needed_zn})

    # ── 4. Precompute 3D Simplicial Hodge Counts & Degree-4 Star Polynomials ──
    t_pre0 = time.perf_counter_ns()
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv
    _alpha_em = solve_form_c_alpha(q0)

    fcc_pts = build_fcc_shell_ordering(max(needed_a) + 4)
    root_cache: dict[tuple[int, int], mp.mpf] = {}
    polys_origin_by_a: dict[int, list] = {}
    polys_hole_by_a: dict[int, list] = {}
    hodge_benchmarks: list[dict[str, int | str]] = []
    max_hodge_trace_resid = 0
    exact_onecell_by_zn: dict[tuple[int, int], mp.mpf] = {}

    zn_by_a: dict[int, list[tuple[int, int]]] = defaultdict(list)
    for z_a, n_a in needed_zn:
        zn_by_a[z_a + n_a].append((z_a, n_a))

    for a_val in needed_a:
        comp = build_pure_mp_complex(a_val, fcc_pts, root_cache)
        pts_a = comp["pts"]

        # Verify Hodge-2 face-incidence identity: Tr(Delta_2^filled) = 3 F + 4 N_alpha = sum (3 + c) F_c
        f_tot = len(comp["triangles"])
        n_alpha = len(comp["tetrahedra"])
        f_by_c: dict[int, int] = defaultdict(int)
        for f3 in comp["triangles"]:
            f_by_c[comp["face_nt"][f3]] += 1
        tr_d2_cell = 3 * f_tot + 4 * n_alpha
        tr_d2_face = sum((3 + c_inc) * cnt for c_inc, cnt in f_by_c.items())
        resid_int = abs(tr_d2_cell - tr_d2_face)
        if resid_int > max_hodge_trace_resid:
            max_hodge_trace_resid = resid_int

        e_le1_cnt = sum(1 for e_uv in comp["edges"] if comp["edge_nt"][e_uv] <= 1)
        e_ge2_cnt = len(comp["edges"]) - e_le1_cnt
        if a_val in (4, 12, 16, 40, 56, 120, 208, 238):
            hodge_benchmarks.append({
                "A": a_val,
                "E": len(comp["edges"]),
                "E_le1_boundary": e_le1_cnt,
                "E_ge2_bulk": e_ge2_cnt,
                "F": f_tot,
                "F_0_octahedral": f_by_c.get(0, 0),
                "F_1_tetrahedral": f_by_c.get(1, 0),
                "F_2_interior": f_by_c.get(2, 0),
                "N_alpha_tetrahedra": n_alpha,
                "Tr_Delta0": 2 * len(comp["edges"]),
                "Tr_Delta2_hollow": 3 * f_tot,
                "Tr_Delta2_filled": tr_d2_cell,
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
            group_by_key(comp["p_pref"], lambda pt: pt[0]**2 + pt[1]**2 + pt[2]**2)
            + group_by_key(comp["n_pref"], lambda pt: pt[0]**2 + pt[1]**2 + pt[2]**2)
        )
        stars_hole = (
            group_by_key(comp["p_pref"], lambda pt: (2*pt[0]-1)**2 + (2*pt[1]-1)**2 + (2*pt[2]-1)**2)
            + group_by_key(comp["n_pref"], lambda pt: (2*pt[0]-1)**2 + (2*pt[1]-1)**2 + (2*pt[2]-1)**2)
        )
        polys_origin_by_a[a_val] = precompute_star_polynomials(
            comp, stars_origin, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )
        polys_hole_by_a[a_val] = precompute_star_polynomials(
            comp, stars_hole, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )

        # Discrete site-by-site OneCellEdgeShareRule strong baseline via exact 1-site poly table
        site_order = [ [ix] for ix in (comp["p_pref"] + comp["n_pref"]) ]
        polys_disc = precompute_star_polynomials(
            comp, site_order, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )
        for z_a, n_a in zn_by_a[a_val]:
            z_lab = z_a if z_a <= n_a else n_a
            exact_onecell_by_zn[(z_a, n_a)] = eval_star_poly_table(polys_disc, z_lab)

    # Build O(1) direct-indexed (f, coeffs) lookup arrays per (A, z_lab) so the 2,542-nuclide +
    # 1,009-transition 85-dps Horner evaluation sweep executes in < 25 ms with 0 linear search!
    fast_orig_slot: dict[int, list[tuple[mp.mpf, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]] = {}
    fast_hole_slot: dict[int, list[tuple[mp.mpf, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]] = {}
    for a_val in needed_a:
        max_zl = a_val // 2
        for src_p, dst_d in ((polys_origin_by_a[a_val], fast_orig_slot), (polys_hole_by_a[a_val], fast_hole_slot)):
            row_slots: list[tuple[mp.mpf, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]] = []
            p_ptr = 0
            n_p = len(src_p)
            for zl in range(max_zl + 1):
                while p_ptr + 1 < n_p and zl > src_p[p_ptr][0] + src_p[p_ptr][1]:
                    p_ptr += 1
                zs, gl, cfs = src_p[p_ptr]
                row_slots.append((mp.mpf(zl - zs) / mp.mpf(gl), cfs))
            dst_d[a_val] = row_slots

    precomp_ms = mp.mpf(time.perf_counter_ns() - t_pre0) / mp.mpf("1e6")

    def table_arms(mt_tbl: dict[tuple[int, int], dict]) -> tuple[dict, mp.mpf]:
        """Score every arm on one mass table (Coulomb, shell and production binding come from it).
        Called on the production table (the claim) and on the frozen 2026-12-15 table (comparison)."""
        # Pre-extract corpus Coulomb, shell term, and production binding from witness + sqrt(A) table
        ec_corp_by_zn: dict[tuple[int, int], mp.mpf] = {}
        shell_by_zn: dict[tuple[int, int], mp.mpf] = {}
        b_prod_by_zn: dict[tuple[int, int], mp.mpf] = {}
        for z_a, n_a in needed_zn:
            r_m = mt_tbl[(z_a, n_a)]
            ec_corp_by_zn[(z_a, n_a)] = mp.mpf(str(r_m["E_C_corpus_MeV"])) if r_m.get("E_C_corpus_MeV") else mp.mpf(0)
            shell_by_zn[(z_a, n_a)] = mp.mpf(str(r_m["B_shell_MeV"])) if r_m.get("B_shell_MeV") else mp.mpf(0)
            b_prod_by_zn[(z_a, n_a)] = mp.mpf(str(r_m["B_pred_MeV"])) if r_m.get("B_pred_MeV") else mp.mpf(0)

        kramers_scale = (three * w_tet) / two
        pair_unit_by_a: dict[int, mp.mpf] = {
            a_val: kramers_scale / mp.sqrt(mp.mpf(a_val)) for a_val in needed_a
        }
        inv_a_by_a: dict[int, mp.mpf] = {a_val: one / mp.mpf(a_val) for a_val in needed_a}

        # q-Wigner 1-tetrahedron local Casimir enhancement [2]_{q_0}(q_0^2 + q_0^{-2}) / 4
        q_wigner_1tet = (qn(2) * (q0 ** 2 + q0 ** (-2))) / four

        # ── 5. Fast < 20 ms O(1) 85-dps Evaluation Sweep Across 2,542 B & 1,009 Q_beta ──
        t_sweep0 = time.perf_counter_ns()
        b_star_sphere_nosh: dict[tuple[int, int], mp.mpf] = {}
        b_star_sphere_sh: dict[tuple[int, int], mp.mpf] = {}
        b_star_fcc_q0sq_nosh: dict[tuple[int, int], mp.mpf] = {}
        b_hole_sphere_nosh: dict[tuple[int, int], mp.mpf] = {}

        for z_a, n_a in needed_zn:
            a_a = z_a + n_a
            z_lab = z_a if z_a <= n_a else n_a
            fo, (co0, co1, co2, co3, co4) = fast_orig_slot[a_a][z_lab]
            s_orig = co0 + fo * (co1 + fo * (co2 + fo * (co3 + fo * co4)))
            fh, (ch0, ch1, ch2, ch3, ch4) = fast_hole_slot[a_a][z_lab]
            s_hole = ch0 + fh * (ch1 + fh * (ch2 + fh * (ch3 + fh * ch4)))
            nz2_over_a = mp.mpf((n_a - z_a) ** 2) * inv_a_by_a[a_a]
            u_unp = (z_a & 1) + (n_a & 1)
            d_pair = pair_unit_by_a[a_a] if u_unp == 0 else (-pair_unit_by_a[a_a] if u_unp == 2 else mp.mpf(0))
            ec_c = ec_corp_by_zn[(z_a, n_a)]
            sh_c = shell_by_zn[(z_a, n_a)]

            kin_sph = a_kin_sphere_mp * nz2_over_a
            base_orig = s_orig + d_pair - ec_c
            b_star_sphere_nosh[(z_a, n_a)] = base_orig - kin_sph
            b_star_sphere_sh[(z_a, n_a)] = base_orig + sh_c - kin_sph
            b_star_fcc_q0sq_nosh[(z_a, n_a)] = base_orig - a_kin_fcc_q0sq * nz2_over_a
            b_hole_sphere_nosh[(z_a, n_a)] = (s_hole + d_pair - ec_c) - kin_sph

        sweep_eval_ms = mp.mpf(time.perf_counter_ns() - t_sweep0) / mp.mpf("1e6")

        # ── 6. Score All Zero-Fit Self-Consistent Arms Across 2,542 B & 1,009 Q_beta ──
        def score_arm(b_lookup: dict[tuple[int, int], mp.mpf]) -> dict[str, str | int]:
            b_rels: list[mp.mpf] = []
            b_abs: list[mp.mpf] = []
            b_ame_tot = mp.mpf(0)
            le10_cnt = 0
            for z_a, n_a, _a_a, b_ame in nuclides_2542:
                bp = b_lookup[(z_a, n_a)]
                rel = abs(bp - b_ame) / b_ame
                b_rels.append(rel)
                b_abs.append(abs(bp - b_ame))
                b_ame_tot += b_ame
                if rel <= mp.mpf("0.10"):
                    le10_cnt += 1

            q_rels: list[mp.mpf] = []
            exo_cnt = 0
            heavy_exo = 0
            heavy_tot = 0
            for z_a, n_a, a_a, q_exp in beta_1009:
                qp = qn_t3_mev + b_lookup[(z_a + 1, n_a - 1)] - b_lookup[(z_a, n_a)]
                if qp > 0:
                    exo_cnt += 1
                if a_a >= 100:
                    heavy_tot += 1
                    if qp > 0:
                        heavy_exo += 1
                q_rels.append(abs(qp - q_exp) / q_exp)

            return {
                "n_binding_nuclides": len(nuclides_2542),
                "binding_mean_abs_rel_err": fmt(_avg(b_rels)),
                "binding_median_abs_rel_err": fmt(_med(b_rels)),
                "binding_weighted_abs_rel_err": fmt(mp.fsum(b_abs) / b_ame_tot),
                "binding_mean_pct": fmt(_avg(b_rels) * hundred),
                "binding_median_pct": fmt(_med(b_rels) * hundred),
                "binding_weighted_pct": fmt((mp.fsum(b_abs) / b_ame_tot) * hundred),
                "binding_within_10pct_count": le10_cnt,
                "n_composite_qbeta": len(beta_1009),
                "qbeta_exothermic_count": exo_cnt,
                "qbeta_heavy_a100_exothermic_count": heavy_exo,
                "qbeta_heavy_a100_total": heavy_tot,
                "qbeta_mean_abs_rel_err": fmt(_avg(q_rels)),
                "qbeta_median_abs_rel_err": fmt(_med(q_rels)),
                "qbeta_mean_pct": fmt(_avg(q_rels) * hundred),
                "qbeta_median_pct": fmt(_med(q_rels) * hundred),
            }

        b_discrete_onecell = {
            zn: exact_onecell_by_zn[zn] + shell_by_zn[zn] - ec_corp_by_zn[zn]
            for zn in needed_zn
        }

        arms = {
            "production_contact_budget_baseline": score_arm(b_prod_by_zn),
            "discrete_one_cell_edge_share_only": score_arm(b_discrete_onecell),
            "star_one_cell_pion_sphere_kin_kramers_no_shell": score_arm(b_star_sphere_nosh),
            "star_one_cell_pion_sphere_kin_kramers_with_shell": score_arm(b_star_sphere_sh),
            "star_one_cell_fcc_q0sq_kin_kramers_no_shell": score_arm(b_star_fcc_q0sq_nosh),
            "hole_star_one_cell_pion_sphere_kin_kramers_no_shell": score_arm(b_hole_sphere_nosh),
        }
        return arms, sweep_eval_ms

    arms, sweep_eval_ms = table_arms(mt_by_zn)
    # Comparison arm (owner card 2026-12-27, "Two arms: production + old basis", issue #20862):
    # the same arms on the mass table this probe was written against, frozen in
    # comparison_bases/ (2026-12-15, before the site-sum Coulomb reached the table).
    arms_cmp, _ = table_arms(mt_by_zn_cmp)
    q_wigner_1tet = (qn(2) * (q0 ** 2 + q0 ** (-2))) / four

    # Print summary
    print("=== Simplicial Hodge-2, Polar Diffusivity & Self-Consistent 2,542 B + 1,009 Q_beta (85 dps) ===")
    print(f"  q0 = {mp.nstr(q0, 22)} | nu_q0/nu_1 = {mp.nstr(nu_q0_over_nu1, 18)} (jet resid {mp.nstr(nu_jet_resid, 4)})")
    print(f"  a_kin^sphere(m_p) = {mp.nstr(a_kin_sphere_mp, 10)} MeV | a_kin^FCC(q0^2 lam_pi) = {mp.nstr(a_kin_fcc_q0sq, 10)} MeV | a_kin^FCC(lam_pi) = {mp.nstr(a_kin_fcc_mp, 10)} MeV")
    print(f"  Garland K_4 gap=4 resid = {mp.nstr(garland_k4_resid, 4)} | Hodge-2 trace resid = {max_hodge_trace_resid} | O(1) sweep = {mp.nstr(sweep_eval_ms, 5)} ms (precomp {mp.nstr(precomp_ms, 5)} ms)")
    for k_arm, st_arm in [*arms.items(), *(("CMP " + k, v) for k, v in arms_cmp.items())]:
        print(
            f"  {k_arm:48s}: B_mean={mp.nstr(mp.mpf(str(st_arm['binding_mean_pct'])), 4)}% "
            f"B_med={mp.nstr(mp.mpf(str(st_arm['binding_median_pct'])), 4)}% "
            f"B_wgt={mp.nstr(mp.mpf(str(st_arm['binding_weighted_pct'])), 4)}% | "
            f"Q_exo={st_arm['qbeta_exothermic_count']}/1009 "
            f"Q_mean={mp.nstr(mp.mpf(str(st_arm['qbeta_mean_pct'])), 4)}% "
            f"Q_med={mp.nstr(mp.mpf(str(st_arm['qbeta_median_pct'])), 4)}%"
        )

    # ── 7. Build Deterministic Witness & Certified Assertions ─────────────────
    wb = WitnessBuilder(
        "simplicial-hodge-binding-and-composite-qbeta",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned verification and fast O(1) Horner evaluator for "
        "QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge and "
        "QOU.Transcendental.FluidDynamics.EquatorialPolarViscosityRatioReal (bean qou-5p1k): "
        "equatorial polar scalar diffusivity lock nu_{q_0}/nu_1 = 1.00453674, glued simplicial "
        "Hodge-2 trace Tr(Delta_2^filled) = 3 F + 4 N_alpha (16 N_alpha - 3 F_int when F_0 = 0), "
        "Garland-Oppenheim K_4 = dDelta^3 Hodge 1-Laplacian gap 4, pion-sphere vs FCC Pauli "
        "kinetic cube ratio 9 a_fcc^3 = 4 pi^2 a_sphere^3, and radial-star valence-homogenized "
        "OneCellEdgeShareRule self-consistent 2,542-nuclide binding and 1,009 composite Q_beta."
    )
    wb.add_data("calibration_and_timing", {
        "q0": fmt(q0),
        "ln_q0": fmt(u0),
        "z_markov_q0": fmt(z_markov),
        "m_e_MeV": fmt_datum(m_e, 11),  # CODATA datum, qou-rj7d
        "m_p_pred_MeV": fmt(m_p_pred),
        "m_n_pred_MeV": fmt(m_n_pred),
        "m_pi_pm_MeV": fmt_datum(m_pi, 8),
        "qn_t3_MeV": fmt(qn_t3_mev),
        "precompute_ms": fmt(precomp_ms),
        "o1_sweep_eval_ms": fmt(sweep_eval_ms),
    })
    wb.add_data("equatorial_polar_diffusivity_and_kinetic_scales", {
        "nu_q0_over_nu1": fmt(nu_q0_over_nu1),
        "nu_q0_excess_pct": fmt((nu_q0_over_nu1 - one) * hundred),
        "nu_jet_two_term": fmt(nu_jet_2term),
        "nu_jet_abs_resid": fmt(nu_jet_resid),
        "diffusivity_lock_cleared_resid": fmt(lock_resid),
        "a_kin_sphere_mp_MeV": fmt(a_kin_sphere_mp),
        "a_kin_sphere_mN_MeV": fmt(a_kin_sphere_mn),
        "a_kin_fcc_lam_pi_MeV": fmt(a_kin_fcc_mp),
        "a_kin_fcc_q0sq_lam_pi_MeV": fmt(a_kin_fcc_q0sq),
        "kinetic_cube_ratio_9_afcc3_minus_4pi2_asph3_resid": fmt(cube_ratio_resid),
        "q_wigner_1tet_factor": fmt(q_wigner_1tet),
    })
    wb.add_data("simplicial_hodge_and_garland_k4", {
        "max_hodge2_face_grading_resid": max_hodge_trace_resid,
        "garland_k4_spectral_gap_four_resid": fmt(garland_k4_resid),
        "fcc_clique_hodge_benchmarks": hodge_benchmarks,
    })
    wb.add_data("self_consistent_arms", arms)
    wb.add_data("comparison_basis", {
        "ruling": "owner card 2026-12-27 'Two arms: production + old basis' (issue #20862)",
        "production": "current mass-table-comprehensive witness (site-sum Coulomb); the claim arm",
        "comparison": (
            "mass table at 3751cff62b (2026-12-15), frozen in "
            "comparison_bases/mass-table-2026-12-15-pre-site-sum.json; labelled comparison, not a prediction"
        ),
    })
    wb.add_data("comparison_self_consistent_arms_2026_12_15_table", arms_cmp)

    wb.add_assertion(
        "nu_q0_over_nu1_enclosure_1_004536_to_1_004538",
        1 if (mp.mpf("1.004536") < nu_q0_over_nu1 < mp.mpf("1.004538") and lock_resid < tol_strict) else 0,
        1,
        0,
        source="EquatorialPolarKineticAndSimplicialHodge.equatorial_diffusivity_lock_excess_cleared & EquatorialPolarViscosityRatioReal",
    )
    wb.add_assertion(
        "pion_sphere_vs_fcc_kinetic_cube_ratio_exact",
        1 if (cube_ratio_resid < tol_strict and mp.mpf("8.028") < a_kin_sphere_mp < mp.mpf("8.029")) else 0,
        1,
        0,
        source="EquatorialPolarKineticAndSimplicialHodge.pionSphere_vs_fccPauli_kinetic_cube_ratio",
    )
    wb.add_assertion(
        "simplicial_hodge2_trace_and_garland_k4_gap_four_exact",
        1 if (max_hodge_trace_resid == 0 and garland_k4_resid < tol_strict) else 0,
        1,
        0,
        source="EquatorialPolarKineticAndSimplicialHodge.simplicial_hodge_general_face_grading & k4_tetrahedron_garland_hodge1_spectral_gap_four",
    )
    best_arm = arms["star_one_cell_pion_sphere_kin_kramers_no_shell"]
    hole_arm = arms["hole_star_one_cell_pion_sphere_kin_kramers_no_shell"]
    prod_arm = arms["production_contact_budget_baseline"]
    # Production arm (the claim): the star arms beat the production baseline on the SAME table.
    # Relative only; the absolute levels are reported in self_consistent_arms, not gated, because a
    # threshold re-sized to today's table would be a fit (owner card 2026-12-27).
    wb.add_assertion(
        "production_star_binding_2542_improves_over_production_baseline",
        1 if (
            mp.mpf(str(best_arm["binding_mean_abs_rel_err"])) < mp.mpf(str(prod_arm["binding_mean_abs_rel_err"]))
            and mp.mpf(str(hole_arm["binding_mean_abs_rel_err"])) < mp.mpf(str(prod_arm["binding_mean_abs_rel_err"]))
        ) else 0,
        1,
        0,
        source="conj:star-homogenized-one-cell-kinetic-binding: star arms vs production baseline, current mass table",
    )
    wb.add_assertion(
        "production_star_qbeta_1009_improves_over_production_baseline",
        1 if (
            mp.mpf(str(best_arm["qbeta_median_abs_rel_err"])) < mp.mpf(str(prod_arm["qbeta_median_abs_rel_err"]))
            and mp.mpf(str(hole_arm["qbeta_median_abs_rel_err"])) < mp.mpf(str(prod_arm["qbeta_median_abs_rel_err"]))
            and int(best_arm["qbeta_exothermic_count"]) > int(prod_arm["qbeta_exothermic_count"])
            and int(hole_arm["qbeta_exothermic_count"]) > int(prod_arm["qbeta_exothermic_count"])
        ) else 0,
        1,
        0,
        source="conj:star-homogenized-one-cell-kinetic-binding: star arms vs production baseline, 1,009 composite beta- emitters",
    )
    # Comparison arm: the original claims, unchanged, on the 2026-12-15 mass table they were written on.
    cbest = arms_cmp["star_one_cell_pion_sphere_kin_kramers_no_shell"]
    chole = arms_cmp["hole_star_one_cell_pion_sphere_kin_kramers_no_shell"]
    cprod = arms_cmp["production_contact_budget_baseline"]
    wb.add_assertion(
        "comparison_2026_12_15_table_self_consistent_binding_2542_improves_over_production",
        1 if (
            mp.mpf(str(cbest["binding_mean_abs_rel_err"])) < mp.mpf(str(cprod["binding_mean_abs_rel_err"]))
            and mp.mpf(str(cbest["binding_mean_pct"])) < mp.mpf("3.5")
            and mp.mpf(str(chole["binding_mean_pct"])) < mp.mpf("3.3")
        ) else 0,
        1,
        0,
        source="COMPARISON arm on the 2026-12-15 mass table (not production): original 2,542-nuclide claim",
    )
    wb.add_assertion(
        "comparison_2026_12_15_table_self_consistent_qbeta_1009_improves_over_production",
        1 if (
            mp.mpf(str(cbest["qbeta_median_pct"])) < mp.mpf("40.0")
            and int(cbest["qbeta_exothermic_count"]) >= 975
            and mp.mpf(str(chole["qbeta_median_pct"])) < mp.mpf("28.0")
            and int(chole["qbeta_exothermic_count"]) == 1009
        ) else 0,
        1,
        0,
        source="COMPARISON arm on the 2026-12-15 mass table (not production): original 1,009 composite Q_beta claim",
    )

    out_path = wb.save()
    print(f"witness -> {out_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
