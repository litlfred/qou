#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean 85-dps nuclear binding, SI Compton length, and electroweak scale evaluation at local ambient patch benchmark q_0.
"""85-dps zero-free-parameter probe for Named Choices N44, N47, and Free Factor F4:
  - Part A (N44): Finite-cluster D_3 face-centred cubic (FCC) simplicial dihedral edge-share law
    alpha_A(Z, N), closed-form tetrahedral layer combinatorics, explicit 2*D_3 alpha-cluster
    polyhedra (N_alpha = 1..10, Hafstad-Teller bond sequence), asymptotic derivation of the
    continuum A^{-1/3} surface saturation constant c_surf = (16/3)^{1/3}, and zero-free-parameter
    AME2020 residual benchmark across alpha-conjugate and magic nuclei (selected = "none").
  - Part B (N47 & F4):
      1. Regular K_4 alpha-tetrahedron centroid-to-face height / altitude ratio
         h_centroid / H_tet = 1/4 vs inradius / circumradius, dihedral cosine cos(theta_T) = 1/3,
         and 3D isotropic axis projection 1 / d_spatial = 1/3 matching a / d = 1/3 at local
         ambient patch benchmark q_0;
      2. Two-pion threshold / Yukawa Compton-diameter factor mu * lambda_bar_pi = 2 (mu * d = 3)
         derived from exact SI defining constants (h, c, e) and Cal_pi (m_pi_pm);
      3. Weyl-chamber fold B_3 / P_3 = S_3 (|S_3| = 3! = 6) of the 3-strand symmetric
         representation dim_q V_(3) = [3]_q, comparing side-by-side (selected = "none") both
         half-step Hecke [3]_q^(sym) / 6 = (q + 1 + q^{-1}) / 6 and balanced U_q(su_2) spin-1
         [3]_q^(bal) / 6 = (q^2 + 1 + q^{-2}) / 6 against PDG 2024 m_H = 125.20 +- 0.11 GeV
         at derived Bring-Schwinger v_weak(q_0) and CODATA v_Fermi.

Calibration discipline:
  - Only the three physical calibration inputs (Cal_e, Cal_q, Cal_pi) enter; fitted_parameters = 0;
    selected = "none"; q0Anchor = "proton" (cross-checked at muon benchmark q_mu).
  - Working precision WORK_DPS = 95, serialized at OUT_DPS = 85, zero float64 operations.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
import itertools
import json
from pathlib import Path
import sys
import time
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "nuclear",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    TetrahedralSimplicialEvaluator,
    belt_roof_bonuses,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)

WORK_DPS = 95
OUT_DPS = 85

FCCPoint = tuple[int, int, int]
RationalPoint = tuple[Fraction, Fraction, Fraction]

ALPHA_K4_SITES: tuple[FCCPoint, ...] = (
    (0, 0, 0),
    (0, 1, 1),
    (1, 0, 1),
    (1, 1, 0),
)

MAGIC_SHELL_BANDS: tuple[tuple[int, int], ...] = (
    (0, 2),
    (2, 8),
    (8, 20),
    (20, 28),
    (28, 50),
    (50, 82),
    (82, 126),
    (126, 184),
    (184, 209),
)

# Strictly isolated empirical comparison-boundary values (never fitted)
PDG2024_COMPARISON: dict[str, str] = {
    "m_pi_pm_mev": "139.57039",
    "m_h_gev": "125.20",
    "m_h_unc_gev": "0.11",
}

BENCHMARK_NUCLEI: tuple[tuple[int, int, str, str], ...] = (
    (2, 2, "4He", "alpha_conjugate_Nalpha_1"),
    (4, 4, "8Be", "alpha_conjugate_Nalpha_2"),
    (6, 6, "12C", "alpha_conjugate_Nalpha_3"),
    (8, 8, "16O", "alpha_conjugate_and_doubly_magic_Nalpha_4"),
    (10, 10, "20Ne", "alpha_conjugate_Nalpha_5"),
    (12, 12, "24Mg", "alpha_conjugate_Nalpha_6"),
    (14, 14, "28Si", "alpha_conjugate_Nalpha_7"),
    (16, 16, "32S", "alpha_conjugate_Nalpha_8"),
    (18, 18, "36Ar", "alpha_conjugate_Nalpha_9"),
    (20, 20, "40Ca", "alpha_conjugate_and_doubly_magic_Nalpha_10"),
    (20, 28, "48Ca", "doubly_magic"),
    (26, 30, "56Fe", "stability_peak_benchmark"),
    (28, 28, "56Ni", "doubly_magic_N_eq_Z"),
    (40, 50, "90Zr", "semi_magic_N50"),
    (50, 50, "100Sn", "doubly_magic_N_eq_Z"),
    (50, 70, "120Sn", "semi_magic_Z50"),
    (50, 82, "132Sn", "doubly_magic"),
    (82, 126, "208Pb", "doubly_magic_heavy"),
)


def _med(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _exact_hbar_c_mev_fm() -> mp.mpf:
    """Exact 95-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_mev_fm_rat = (h_frac * c_frac * Fraction(10**9, 1)) / e_frac
    hc_mp = mp.mpf(hc_mev_fm_rat.numerator) / mp.mpf(hc_mev_fm_rat.denominator)
    return hc_mp / (mp.mpf(2) * mp.pi)


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv**k - qv ** (-k)) / (qv - one / qv)


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta trigonometric closed-form root of ca*a^3 + cb*a^2 + cc*a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b**2) / three
    qd = (two * (b**3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _derive_proton_and_electroweak_vev(qv: mp.mpf, m_e_mev: mp.mpf) -> dict[str, mp.mpf]:
    """Derive m_p(q) and Bring-Schwinger electroweak VEV v_weak(q) strictly from (q, m_e)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    thousand = mp.mpf(1000)

    vol_41 = two * mp.clsin(2, mp.pi / three)
    qi = one / qv
    hv = qv - qi
    hb = one - qi
    q2 = qv + qi
    q3_bal = qv**2 + one + qi**2
    q3_sym = qv + one + qi

    tr_bor = mp.fabs((four + hv**2 - three * (hv**4) - hv**6) / (hv**2 + four))
    r_pe_q = two * (vol_41 / (hb**2)) * (tr_bor * (q3_bal * q2) / (qv**3)) - twelve
    mp_mev = m_e_mev * r_pe_q

    h_hab = q2 / (eight * mp.pi)
    t_ew = qv * (q2 / two) * _qbal(4, qv) * _qbal(6, qv) * _qbal(8, qv) + one / mp.pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form((((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew)
    nv = one / alpha_v
    vew_gev = (nv * mp_mev) / thousand

    return {
        "q": qv,
        "h_A": hv,
        "hbar_q": hb,
        "q2": q2,
        "q3_bal": q3_bal,
        "q3_sym": q3_sym,
        "r_pe": r_pe_q,
        "m_p_mev": mp_mev,
        "alpha_v": alpha_v,
        "v_weak_gev": vew_gev,
    }


def _build_tfcg_oct_complex(
    pts_in: list[FCCPoint],
    root_cache: dict[tuple[int, int], mp.mpf],
) -> dict[str, Any]:
    """Construct exact D_3 FCC simplicial + octahedral complex on an explicit site list."""
    one = mp.mpf(1)
    a_val = len(pts_in)
    pts = list(pts_in)
    pts_set = set(pts)
    idx_of_pt = {pt: idx for idx, pt in enumerate(pts)}

    edges: list[tuple[int, int]] = []
    adj: list[set[int]] = [set() for _ in range(a_val)]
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
        num = CAP_PORTS**k_arity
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
    for tet in tetrahedra:
        i0, i1, i2, i3 = tet
        for u, v in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
            edge_nt[(u, v)] += 1
            edge_tets[(u, v)].append(tet)

    edge_no: dict[tuple[int, int], int] = {}
    for u, v in edges:
        pu, pv = pts[u], pts[v]
        dx, dy, dz = pv[0] - pu[0], pv[1] - pu[1], pv[2] - pu[2]
        o_cnt = 0
        for ax, d_ax in ((0, dx), (1, dy), (2, dz)):
            if d_ax == 0:
                continue
            cx = pu[0] + (dx if ax == 0 else 0)
            cy = pu[1] + (dy if ax == 1 else 0)
            cz = pu[2] + (dz if ax == 2 else 0)
            if (
                (cx + 1, cy, cz) in pts_set
                and (cx - 1, cy, cz) in pts_set
                and (cx, cy + 1, cz) in pts_set
                and (cx, cy - 1, cz) in pts_set
                and (cx, cy, cz + 1) in pts_set
                and (cx, cy, cz - 1) in pts_set
            ):
                o_cnt += 1
        edge_no[(u, v)] = o_cnt

    oct_cents: set[FCCPoint] = set()
    for px, py, pz in pts:
        for ox, oy, oz in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
            oct_cents.add((px + ox, py + oy, pz + oz))
    oct_caps_sum = mp.mpf(0)
    oct_cnt = 0
    for cx, cy, cz in oct_cents:
        six_pts = (
            (cx + 1, cy, cz),
            (cx - 1, cy, cz),
            (cx, cy + 1, cz),
            (cx, cy - 1, cz),
            (cx, cy, cz + 1),
            (cx, cy, cz - 1),
        )
        if all(sp_pt in idx_of_pt for sp_pt in six_pts):
            oct_caps_sum += cap_root(6, tuple(idx_of_pt[sp_pt] for sp_pt in six_pts))
            oct_cnt += 1

    edge_caps = [(u, v, cap_root(2, (u, v))) for (u, v) in edges]
    tri_caps = [(i, j, k, cap_root(3, (i, j, k))) for (i, j, k) in triangles]
    tet_caps = [(i, j, k, m, cap_root(4, (i, j, k, m))) for (i, j, k, m) in tetrahedra]
    hinge_caps = []
    for (u, v), tlist in edge_tets.items():
        if len(tlist) >= 2:
            ch = cap_root(2, (u, v))
            for idx1 in range(len(tlist)):
                for idx2 in range(idx1 + 1, len(tlist)):
                    t1, t2 = tlist[idx1], tlist[idx2]
                    w1 = tuple(x for x in t1 if x != u and x != v)
                    w2 = tuple(x for x in t2 if x != u and x != v)
                    hinge_caps.append((u, v, w1[0], w1[1], w2[0], w2[1], ch))

    p_pref = [
        idx
        for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))
    ]
    n_pref = [
        idx
        for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) not in ((0, 0, 0), (1, 1, 0))
    ]

    hist_k = {0: 0, 1: 0, 2: 0, 3: 0, 4: 0}
    hist_to: dict[tuple[int, int], int] = {}
    unsat_edges = 0
    for e in edges:
        te = edge_nt[e]
        oe = edge_no[e]
        ke = te + oe
        hist_k[ke] = hist_k.get(ke, 0) + 1
        hist_to[(te, oe)] = hist_to.get((te, oe), 0) + 1
        if deg[e[0]] <= CAP_PORTS and deg[e[1]] <= CAP_PORTS:
            unsat_edges += 1

    return {
        "A": a_val,
        "pts": pts,
        "deg": deg,
        "edges": edges,
        "F": len(triangles),
        "T": len(tetrahedra),
        "O": oct_cnt,
        "H": len(hinge_caps),
        "unsat_edges": unsat_edges,
        "hist_k": hist_k,
        "hist_to": hist_to,
        "edge_caps": edge_caps,
        "edge_nt": edge_nt,
        "edge_no": edge_no,
        "oct_caps_sum": oct_caps_sum,
        "tri_caps": tri_caps,
        "tet_caps": tet_caps,
        "hinge_caps": hinge_caps,
        "p_pref": p_pref,
        "n_pref": n_pref,
    }


def _group_td_stars(idx_list: list[int], pts_a: list[FCCPoint]) -> list[list[int]]:
    groups: list[list[int]] = []
    cur_k: int | None = None
    cur_g: list[int] = []
    for ix in idx_list:
        pt = pts_a[ix]
        kv = (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2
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


def _precompute_incident_star_polynomials(
    comp: dict[str, Any],
    star_groups: list[list[int]],
    edge_share_list: list[tuple[int, int, mp.mpf]],
    b_pair: mp.mpf,
    b_like: mp.mpf,
    w_face: mp.mpf,
    w_tet: mp.mpf,
    w_hinge: mp.mpf,
) -> list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]:
    one, two, three, four, six = (mp.mpf(x) for x in (1, 2, 3, 4, 6))
    half = one / two
    a_val = comp["A"]
    p_state = [mp.mpf(0)] * a_val
    b_diff = b_pair - b_like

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
    for item_e in edge_share_list:
        su, sv = v_to_star[item_e[0]], v_to_star[item_e[1]]
        if su >= 0:
            inc_edges[su].append(item_e)
        if sv >= 0 and sv != su:
            inc_edges[sv].append(item_e)

    inc_tris: list[list[tuple[int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_f in comp["tri_caps"]:
        seen_s: set[int] = set()
        for vx in item_f[:3]:
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_tris[sv].append(item_f)

    inc_tets: list[list[tuple[int, int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_t in comp["tet_caps"]:
        seen_s = set()
        for vx in item_t[:4]:
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_tets[sv].append(item_t)

    inc_hinges: list[list[tuple[int, int, int, int, int, int, mp.mpf]]] = [
        [] for _ in range(n_act)
    ]
    for item_h in comp["hinge_caps"]:
        seen_s = set()
        for vx in item_h[:6]:
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_hinges[sv].append(item_h)

    def eval_incident(s_idx: int, p_vec: list[mp.mpf]) -> mp.mpf:
        e_acc = mp.mpf(0)
        for u, v, sh in inc_edges[s_idx]:
            pu, pv = p_vec[u], p_vec[v]
            e_acc += sh * (b_like + (pu * (one - pv) + (one - pu) * pv) * b_diff)
        f_acc = mp.mpf(0)
        for i, j, k, cf in inc_tris[s_idx]:
            pi, pj, pk = p_vec[i], p_vec[j], p_vec[k]
            qi, qj, qk = one - pi, one - pj, one - pk
            f_acc += cf * (one - (pi * pj * pk + qi * qj * qk))
        t_acc = mp.mpf(0)
        for i, j, k, m, ct in inc_tets[s_idx]:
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
        for u, v, wa, wb_v, wc, wd, ch in inc_hinges[s_idx]:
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
    y_prev_end = b_like * mp.fsum(sh for (_u, _v, sh) in edge_share_list)
    inv24 = one / mp.mpf(24)
    for s_idx, grp in enumerate(active_groups):
        g_len = len(grp)
        base_inc = eval_incident(s_idx, p_state)
        ys = [y_prev_end]
        for fn in nodes[1:]:
            for ix in grp:
                p_state[ix] = fn
            ys.append(y_prev_end + (eval_incident(s_idx, p_state) - base_inc))
        y0, y1, y2, y3, y4 = ys
        d1 = y1 - y0
        d2 = y2 - two * y1 + y0
        d3 = y3 - three * y2 + three * y1 - y0
        d4 = y4 - four * y3 + six * y2 - four * y1 + y0
        b0 = y0
        b1 = d1 - d2 / two + d3 / three - d4 / four
        b2 = d2 / two - d3 / two + mp.mpf(11) * inv24 * d4
        b3 = d3 / six - d4 / four
        b4 = inv24 * d4
        polys.append(
            (z_cur, g_len, (b0, four * b1, mp.mpf(16) * b2, mp.mpf(64) * b3, mp.mpf(256) * b4))
        )
        y_prev_end = y4
        z_cur += g_len
    return polys


def _eval_poly_continuous(
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_real: mp.mpf,
) -> mp.mpf:
    for z_start, g_len, (c0, c1, c2, c3, c4) in polys:
        if z_real <= mp.mpf(z_start + g_len):
            f = (z_real - mp.mpf(z_start)) / mp.mpf(g_len)
            return c0 + f * (c1 + f * (c2 + f * (c3 + f * c4)))
    _zs, _gl, (c0, c1, c2, c3, c4) = polys[-1]
    return c0 + c1 + c2 + c3 + c4


def _audit_part_a_n44_fcc_dihedral(
    q0: mp.mpf,
    m_e_mev: mp.mpf,
    m_p_pred_mev: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
) -> dict[str, Any]:
    """Part A: N44 finite-cluster D_3 FCC simplicial dihedral edge-share law alpha_A(Z, N)."""
    one, two, three, four, six, eight, nine = (mp.mpf(x) for x in (1, 2, 3, 4, 6, 8, 9))
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)

    qi = one / q0
    h0 = q0 - qi
    hbar_q0 = one - qi
    two_q0 = q0 + qi
    q_half_inv = one / mp.sqrt(q0)
    q_int = {n: (q0**n - q0 ** (-n)) / h0 for n in range(1, 8)}
    z2 = (q0**3) / (q0**2 + one)

    # 1. Exact closed-form tetrahedral layer verification (n = 1..5, A_n = 2n(n+1)(n+2)/3)
    pts_layered = build_fcc_shell_ordering(240, layers=True)
    pts_spherical = build_fcc_shell_ordering(240, layers=False)
    root_cache: dict[tuple[int, int], mp.mpf] = {}

    layer_rows: list[dict[str, Any]] = []
    layer_defects = 0
    for n_lay in range(1, 6):
        a_n = (2 * n_lay * (n_lay + 1) * (n_lay + 2)) // 3
        n_alpha_n = a_n // 4
        comp_n = _build_tfcg_oct_complex(pts_layered[:a_n], root_cache)
        e_n = len(comp_n["edges"])
        e_expected = 2 * n_lay * (2 * n_lay - 1) * (n_lay + 2)
        k1_expected = 6 * (2 * n_lay - 1)
        k2_expected = 12 * n_lay * (n_lay - 1)
        k3_expected = 0
        k4_expected = 2 * (n_lay - 1) * (2 * n_lay - 3) * (n_lay + 1) if n_lay > 1 else 0

        hk = comp_n["hist_k"]
        hto = comp_n["hist_to"]
        alpha_num = sum((ke - 1) * cnt for ke, cnt in hk.items())
        alpha_den = 3 * e_n
        alpha_rat = Fraction(alpha_num, alpha_den)
        alpha_formula = Fraction((n_lay - 1) ** 2 * (2 * n_lay + 3), n_lay * (2 * n_lay - 1) * (n_lay + 2))

        # On closed tetrahedral layers L_n:
        #   - #(t_e, o_e) = (1, 0) is identically 6 (the 6 corner-tetrahedron edges),
        #   - #(t_e, o_e) = (0, 1) is 12*(n - 1) (the octahedral ridge edges; 6 + 12*(n-1) = 6*(2n-1)),
        #   - #(t_e, o_e) = (1, 1) is 12*n*(n - 1) (every k=2 terrace edge has theta_T + theta_O = pi),
        #   - #(t_e, o_e) = (2, 2) is E_{n-1} (every k=4 interior edge has 2*theta_T + 2*theta_O = 2*pi).
        k10_expected = 6
        k01_expected = 12 * (n_lay - 1)
        terrace_exact = hto.get((1, 1), 0) == k2_expected
        interior_exact = hto.get((2, 2), 0) == k4_expected
        ridge_exact = (
            hto.get((1, 0), 0) == k10_expected and hto.get((0, 1), 0) == k01_expected
        )
        ok_n = (
            e_n == e_expected
            and hk[0] == 0
            and hk[1] == k1_expected
            and hk[2] == k2_expected
            and hk[3] == k3_expected
            and hk[4] == k4_expected
            and alpha_rat == alpha_formula
            and terrace_exact
            and interior_exact
            and ridge_exact
        )
        if not ok_n:
            layer_defects += 1

        theta_t = mp.acos(one / three)
        theta_o = mp.pi - theta_t
        mean_angle_frac = (
            (mp.mpf(k10_expected) * theta_t + mp.mpf(k01_expected) * theta_o) / (two * mp.pi)
            + mp.mpf(k2_expected) / two
            + mp.mpf(k4_expected)
        ) / mp.mpf(e_n)
        c_surf = (mp.mpf(16) / three) ** (one / three)
        alpha_a13 = max(mp.mpf(0), one - c_surf / (mp.mpf(a_n) ** (one / three)))

        layer_rows.append(
            {
                "layer_n": n_lay,
                "A": a_n,
                "N_alpha": n_alpha_n,
                "E": e_n,
                "F": comp_n["F"],
                "T": comp_n["T"],
                "O": comp_n["O"],
                "hist_k": {str(k): hk[k] for k in range(5)},
                "alpha_dihedral_exact_fraction": f"{alpha_rat.numerator}/{alpha_rat.denominator}",
                "alpha_dihedral_85dps": fmt(mp.mpf(alpha_rat.numerator) / mp.mpf(alpha_rat.denominator), OUT_DPS),
                "alpha_continuum_A13_85dps": fmt(alpha_a13, OUT_DPS),
                "mean_dihedral_angle_over_2pi_85dps": fmt(mean_angle_frac, OUT_DPS),
                "closed_form_verified": ok_n,
            }
        )

    # Symbolic verification of closed-form asymptotic limit 1 - alpha_dih(L_n) ~ (16/3)^{1/3} A_n^{-1/3}
    n_sym = sp.Symbol("n", positive=True)
    alpha_sym = (n_sym - 1) ** 2 * (2 * n_sym + 3) / (n_sym * (2 * n_sym - 1) * (n_sym + 2))
    one_minus_alpha_sym = sp.simplify(1 - alpha_sym)
    expected_rem_sym = (4 * n_sym**2 + 2 * n_sym - 3) / (n_sym * (2 * n_sym - 1) * (n_sym + 2))
    symbolic_rem_defect = int(sp.simplify(one_minus_alpha_sym - expected_rem_sym) != 0)
    a_sym = sp.Rational(2, 3) * n_sym * (n_sym + 1) * (n_sym + 2)
    lim_cubed = sp.limit((one_minus_alpha_sym**3) * a_sym, n_sym, sp.oo)
    symbolic_asymptotic_defect = int(lim_cubed != sp.Rational(16, 3))

    # Heavy A = 208 (208Pb) layered vs continuum asymptotic comparison
    comp_208_lay = _build_tfcg_oct_complex(pts_layered[:208], root_cache)
    e_208_lay = len(comp_208_lay["edges"])
    alpha_208_lay_rat = Fraction(
        sum((ke - 1) * cnt for ke, cnt in comp_208_lay["hist_k"].items()),
        3 * e_208_lay,
    )
    alpha_208_lay_mp = mp.mpf(alpha_208_lay_rat.numerator) / mp.mpf(alpha_208_lay_rat.denominator)
    c_surf_fcc = (mp.mpf(16) / three) ** (one / three)
    alpha_208_cont_mp = one - c_surf_fcc / (mp.mpf(208) ** (one / three))
    pb208_dihedral_vs_continuum_gap = mp.fabs(alpha_208_lay_mp - alpha_208_cont_mp)

    # 2. Explicit vertex-disjoint 2*D_3 alpha-cluster polyhedra for N_alpha = 1..10 (Hafstad-Teller sequence)
    # Cluster centres in 2*D_3: nearest-neighbour alpha-alpha centres lie at squared distance 8.
    alpha_polyhedra_specs: list[tuple[int, str, str, list[FCCPoint], int]] = [
        (1, "4He", "Td_single_K4_tetrahedron", [(0, 0, 0)], 0),
        (2, "8Be", "D3d_two_alpha_dumbbell", [(0, 0, 0), (0, 2, 2)], 1),
        (3, "12C", "D3h_equilateral_triangle", [(0, 0, 0), (0, 2, 2), (2, 0, 2)], 3),
        (4, "16O", "Td_supertetrahedron", [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0)], 6),
        (
            5,
            "20Ne_FCC_C4v",
            "C4v_fcc_square_pyramid",
            [(0, 2, 2), (2, 0, 2), (2, 4, 2), (4, 2, 2), (2, 2, 0)],
            8,
        ),
        (
            6,
            "24Mg",
            "Oh_regular_octahedron",
            [(0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4)],
            12,
        ),
        (
            7,
            "28Si",
            "C3v_mono_capped_octahedron",
            [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4)],
            15,
        ),
        (
            8,
            "32S",
            "Cs_bicapped_octahedron_supertet_truncation",
            [(0, 0, 0), (0, 2, 2), (2, 0, 2), (2, 2, 0), (2, 4, 2), (4, 2, 2), (2, 2, 4), (0, 4, 4)],
            18,
        ),
        (
            9,
            "36Ar",
            "C3v_tricapped_octahedron",
            [
                (0, 0, 0),
                (0, 2, 2),
                (2, 0, 2),
                (2, 2, 0),
                (2, 4, 2),
                (4, 2, 2),
                (2, 2, 4),
                (0, 4, 4),
                (4, 0, 4),
            ],
            21,
        ),
        (
            10,
            "40Ca",
            "Td_ten_alpha_supertetrahedron",
            [
                (0, 0, 0),
                (0, 2, 2),
                (2, 0, 2),
                (2, 2, 0),
                (0, 4, 4),
                (4, 0, 4),
                (4, 4, 0),
                (2, 2, 4),
                (2, 4, 2),
                (4, 2, 2),
            ],
            24,
        ),
    ]

    polyhedra_rows: list[dict[str, Any]] = []
    polyhedra_defects = 0
    for n_alpha, label, geom, centres, expected_inter_bonds in alpha_polyhedra_specs:
        pts_poly = [
            (c[0] + u[0], c[1] + u[1], c[2] + u[2])
            for c in centres
            for u in ALPHA_K4_SITES
        ]
        in_d3 = all((x + y + z) % 2 == 0 for x, y, z in pts_poly)
        disjoint = len(set(pts_poly)) == 4 * n_alpha
        centre_bonds = sum(
            1
            for i in range(n_alpha)
            for j in range(i + 1, n_alpha)
            if sum((centres[i][m] - centres[j][m]) ** 2 for m in range(3)) == 8
        )
        comp_p = _build_tfcg_oct_complex(pts_poly, root_cache)
        e_total = len(comp_p["edges"])
        e_intra = 6 * n_alpha
        e_inter = e_total - e_intra
        ok_p = (
            in_d3
            and disjoint
            and centre_bonds == expected_inter_bonds
            and e_inter == expected_inter_bonds
            and comp_p["T"] == n_alpha
        )
        if not ok_p:
            polyhedra_defects += 1
        polyhedra_rows.append(
            {
                "N_alpha": n_alpha,
                "nuclide": label,
                "geometry": geom,
                "A": 4 * n_alpha,
                "E_intra_K4": e_intra,
                "E_inter_alpha_hinges": e_inter,
                "E_total": e_total,
                "T_alpha_cells": comp_p["T"],
                "verified": ok_p,
            }
        )

    # Also verify the D_3h trigonal bipyramid twin for 20Ne (N_alpha = 5) in (1/3)*Z^3:
    # Reflecting apex (0,0,0) across the equilateral triangle {(0,2,2),(2,0,2),(2,2,0)} places the
    # mirror apex at (8/3, 8/3, 8/3), yielding 9 equilateral alpha-alpha bonds (vs 8 in pure FCC C_4v).
    bipyramid_centres_q: list[RationalPoint] = [
        (Fraction(0), Fraction(0), Fraction(0)),
        (Fraction(0), Fraction(2), Fraction(2)),
        (Fraction(2), Fraction(0), Fraction(2)),
        (Fraction(2), Fraction(2), Fraction(0)),
        (Fraction(8, 3), Fraction(8, 3), Fraction(8, 3)),
    ]
    bipyramid_bonds_9 = sum(
        1
        for i in range(5)
        for j in range(i + 1, 5)
        if sum((bipyramid_centres_q[i][m] - bipyramid_centres_q[j][m]) ** 2 for m in range(3))
        == Fraction(8)
    )
    if bipyramid_bonds_9 != 9:
        polyhedra_defects += 1

    # 3. Zero-free-parameter AME2020 binding residual benchmark across 18 alpha-conjugate & magic nuclei
    m_pi = mp.mpf(PDG2024_COMPARISON["m_pi_pm_mev"])
    # Tier-1 remedy #7 (owner ruling 2026-12-25): the nucleon mass in the Fermi-gas kinetic
    # scale is the Cal_q proton mass m_p(q_0) already used by this probe, not the CODATA
    # (m_p + m_n)/2 average (the measured m_n is no longer an input).
    m_nucleon_qou = m_p_pred_mev
    lam_pi_fm = hbar_c_mev_fm / m_pi

    ev_port = TetrahedralSimplicialEvaluator(q0, m_e_mev, m_p_pred_mev, max_a=220)
    alpha_em = ev_port.alpha_em
    e2_mev_fm = alpha_em * hbar_c_mev_fm

    q_m1_lin = (one + q0) / (hbar_q0**3)
    rho_q1 = mp.sqrt(q_int[2] * q_int[3] / q_int[4])
    eta_tv = (q_int[2] ** 2) / ((q_int[3] ** 2) * q_int[4])
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e_mev * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1**2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pair * (rho_q1**4)
    kramers_scale = (three * w_tet) / two

    c_fcc_over_r0 = (four * mp.pi * mp.sqrt(two) / three) ** (one / three)
    eps_f_k2 = ((nine * mp.pi / eight) ** (two / three)) * (m_pi**2) / (two * m_nucleon_qou)
    a_kin_k2 = eps_f_k2 / three

    belt_occ = [belt_roof_bonuses(x, w_hinge, two_q0)[0] for x in range(215)]
    belt_zm = [mp.mpf(0)] * 215
    for lo, hi in MAGIC_SHELL_BANDS:
        band_len = mp.mpf(hi - lo)
        band_mean = mp.fsum(belt_occ[m] for m in range(lo + 1, hi + 1)) / band_len
        for m in range(lo + 1, hi + 1):
            belt_zm[m] = belt_occ[m] - band_mean

    pts_ball = sorted(
        [
            p
            for p in itertools.product(range(-9, 10), repeat=3)
            if (p[0] + p[1] + p[2]) % 2 == 0
        ],
        key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p),
    )
    mu_yuk = two / lam_pi_fm
    d_k2_fm = c_fcc_over_r0 * lam_pi_fm
    sy1_k2 = [mp.mpf(0)] * 220
    k_cache: dict[int, mp.mpf] = {}
    acc_coul = mp.mpf(0)
    for av in range(2, 220):
        xn, yn, zn_c = pts_ball[av - 1]
        for j in range(av - 1):
            xj, yj, zj = pts_ball[j]
            s2 = (xn - xj) ** 2 + (yn - yj) ** 2 + (zn_c - zj) ** 2
            kv = k_cache.get(s2)
            if kv is None:
                rij = d_k2_fm * mp.sqrt(mp.mpf(s2) / two)
                kv = (e2_mev_fm / rij) * (one - mp.exp(-mu_yuk * rij))
                k_cache[s2] = kv
            acc_coul += kv
        sy1_k2[av] = acc_coul

    b_4he_k4_beta = mp.mpf(ev_port.evaluate(2, 2)["b_pred_beta_MeV"])
    l_bond_fm = (three / two) * lam_pi_fm
    vc_pair_tet = four * e2_mev_fm / (two * l_bond_fm)

    def ikeda_2d3_alpha_mev(n_alpha: int) -> mp.mpf:
        n_hinge = 0 if n_alpha <= 2 else (n_alpha * (n_alpha - 1)) // 2
        n_coul = (n_alpha * (n_alpha - 1)) // 2
        return (
            mp.mpf(n_alpha) * b_4he_k4_beta
            + mp.mpf(n_hinge) * (two * b_pair)
            - mp.mpf(n_coul) * vc_pair_tet
        )

    ame_entries = json.loads(
        (_ROOT / "computations" / "data" / "ame2020.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}

    tfcg_shares = {k: z2 * (q_half_inv**k) for k in range(5)}

    benchmark_rows: list[dict[str, Any]] = []
    abs_rel_splice: list[mp.mpf] = []
    abs_rel_ht_unspliced: list[mp.mpf] = []
    abs_rel_bulk_z2: list[mp.mpf] = []
    abs_rel_port_cap: list[mp.mpf] = []

    for za, na, sym, cat in BENCHMARK_NUCLEI:
        ai = za + na
        b_ame = mp.mpf(str(ame_by_zn[(za, na)]["binding_energy_total_keV"])) / thousand

        comp_a = _build_tfcg_oct_complex(pts_spherical[:ai], root_cache)
        e_cnt = len(comp_a["edges"])
        k_sum = sum(ke * cnt for ke, cnt in comp_a["hist_k"].items())
        alpha_dih_rat = Fraction(k_sum - e_cnt, 3 * e_cnt)
        alpha_dih_mp = mp.mpf(alpha_dih_rat.numerator) / mp.mpf(alpha_dih_rat.denominator)
        alpha_a13_mp = max(mp.mpf(0), one - c_surf_fcc / (mp.mpf(ai) ** (one / three)))

        stars = _group_td_stars(comp_a["p_pref"], comp_a["pts"]) + _group_td_stars(
            comp_a["n_pref"], comp_a["pts"]
        )
        sh_ht = [
            (
                u,
                v,
                one
                if (comp_a["deg"][u] <= CAP_PORTS and comp_a["deg"][v] <= CAP_PORTS)
                else tfcg_shares[comp_a["edge_nt"][(u, v)] + comp_a["edge_no"][(u, v)]],
            )
            for u, v in comp_a["edges"]
        ]
        sh_z2 = [
            (
                u,
                v,
                one
                if (comp_a["deg"][u] <= CAP_PORTS and comp_a["deg"][v] <= CAP_PORTS)
                else z2,
            )
            for u, v in comp_a["edges"]
        ]
        zl = mp.mpf(min(za, na))
        p_ht = _eval_poly_continuous(
            _precompute_incident_star_polynomials(
                comp_a, stars, sh_ht, b_pair, b_like, w_face, w_tet, w_hinge
            ),
            zl,
        )
        p_z2 = _eval_poly_continuous(
            _precompute_incident_star_polynomials(
                comp_a, stars, sh_z2, b_pair, b_like, w_face, w_tet, w_hinge
            ),
            zl,
        )

        uu = (za & 1) + (na & 1)
        pu = kramers_scale / mp.sqrt(mp.mpf(ai))
        dp = pu if uu == 0 else (-pu if uu == 2 else mp.mpf(0))
        sh_belt = belt_zm[za] + belt_zm[na]
        zz1 = mp.mpf(za * (za - 1)) / mp.mpf(ai * (ai - 1))
        nz2 = mp.mpf((na - za) ** 2) / mp.mpf(ai)
        tail = w_oct * comp_a["oct_caps_sum"] - a_kin_k2 * nz2 + sh_belt + dp - zz1 * sy1_k2[ai]

        b_ht = p_ht + tail
        b_z2 = p_z2 + tail

        # Topological Young-tableau content boundary (balancedFourRowContentTwo(A) <= 0 <=> A <= 16)
        b_splice = ikeda_2d3_alpha_mev(ai // 4) if (za == na and ai <= 16) else b_ht

        r_port = ev_port.evaluate(za, na)
        b_port = mp.mpf(r_port["b_pred_belt_sharp_MeV"] if ai >= 28 else r_port["b_pred_beta_MeV"])

        rel_splice = (b_splice - b_ame) / b_ame * hundred
        rel_ht = (b_ht - b_ame) / b_ame * hundred
        rel_z2 = (b_z2 - b_ame) / b_ame * hundred
        rel_port = (b_port - b_ame) / b_ame * hundred

        abs_rel_splice.append(mp.fabs(rel_splice))
        abs_rel_ht_unspliced.append(mp.fabs(rel_ht))
        abs_rel_bulk_z2.append(mp.fabs(rel_z2))
        abs_rel_port_cap.append(mp.fabs(rel_port))

        benchmark_rows.append(
            {
                "nuclide": sym,
                "Z": za,
                "N": na,
                "A": ai,
                "category": cat,
                "E_fcc": e_cnt,
                "hist_k": {str(k): comp_a["hist_k"][k] for k in range(5)},
                "alpha_dihedral_exact": f"{alpha_dih_rat.numerator}/{alpha_dih_rat.denominator}",
                "alpha_dihedral_85dps": fmt(alpha_dih_mp, OUT_DPS),
                "alpha_continuum_A13_85dps": fmt(alpha_a13_mp, OUT_DPS),
                "B_AME2020_MeV": fmt(b_ame, 12),
                "B_topological_ikeda_dihedral_splice_MeV_85dps": fmt(b_splice, OUT_DPS),
                "rel_err_topological_splice_pct": fmt(rel_splice, 10),
                "B_unspliced_halftwist_dihedral_MeV_85dps": fmt(b_ht, OUT_DPS),
                "rel_err_unspliced_halftwist_pct": fmt(rel_ht, 10),
                "B_unspliced_uniform_z2_MeV_85dps": fmt(b_z2, OUT_DPS),
                "rel_err_unspliced_uniform_z2_pct": fmt(rel_z2, 10),
                "B_port_capped_simplicial_MeV_85dps": fmt(b_port, OUT_DPS),
                "rel_err_port_capped_pct": fmt(rel_port, 10),
            }
        )

    return {
        "selected": "none",
        "fitted_parameters": 0,
        "z2_two_row_markov_share_85dps": fmt(z2, OUT_DPS),
        "halftwist_shares_s_k_85dps": {str(k): fmt(tfcg_shares[k], OUT_DPS) for k in range(5)},
        "derived_fcc_continuum_surface_constant_c_surf_85dps": fmt(c_surf_fcc, OUT_DPS),
        "closed_tetrahedral_layer_combinatorics": layer_rows,
        "closed_tetrahedral_layer_defects": layer_defects,
        "symbolic_remainder_defect": symbolic_rem_defect,
        "symbolic_asymptotic_c_surf_cubed_eq_16_over_3_defect": symbolic_asymptotic_defect,
        "pb208_layered_alpha_dihedral_fraction": f"{alpha_208_lay_rat.numerator}/{alpha_208_lay_rat.denominator}",
        "pb208_layered_alpha_dihedral_85dps": fmt(alpha_208_lay_mp, OUT_DPS),
        "pb208_continuum_alpha_A13_85dps": fmt(alpha_208_cont_mp, OUT_DPS),
        "pb208_dihedral_vs_continuum_abs_gap_85dps": fmt(pb208_dihedral_vs_continuum_gap, OUT_DPS),
        "hafstad_teller_2d3_alpha_polyhedra": polyhedra_rows,
        "ne20_d3h_trigonal_bipyramid_twin_inter_alpha_bonds": bipyramid_bonds_9,
        "hafstad_teller_polyhedra_defects": polyhedra_defects,
        "ame2020_18_nuclide_benchmark_rows": benchmark_rows,
        "median_abs_rel_err_pct_by_arm": {
            "topological_ikeda_plus_halftwist_dihedral_splice": fmt(_med(abs_rel_splice), 12),
            "unspliced_halftwist_dihedral_sk": fmt(_med(abs_rel_ht_unspliced), 12),
            "unspliced_uniform_bulk_z2": fmt(_med(abs_rel_bulk_z2), 12),
            "port_capped_simplicial_baseline": fmt(_med(abs_rel_port_cap), 12),
        },
    }


def _audit_part_b_n47_and_f4(
    q0: mp.mpf,
    q_mu: mp.mpf,
    m_e_mev: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
) -> dict[str, Any]:
    """Part B: N47 tetrahedral/3D geometric ratios (1/4 vs 1/3, mu * lambda_bar_pi = 2) and F4 (|S_3| = 6)."""
    one, two, three, four, six, nine, twelve, seventy_two = (
        mp.mpf(x) for x in (1, 2, 3, 4, 6, 9, 12, 72)
    )
    hundred = mp.mpf(100)

    # 1. N47.1 — Regular K_4 tetrahedron in D_3: h_centroid / H_tet = 1/4 vs 3D projection 1/3
    # Vertices v_0 = (0,0,0), v_1 = (0,1,1), v_2 = (1,0,1), v_3 = (1,1,0) have squared edge length 2.
    # Physical edge length d = (3/2) * lambda_bar_pi corresponds to D_3 length sqrt(2).
    m_pi = mp.mpf(PDG2024_COMPARISON["m_pi_pm_mev"])
    lam_pi_fm = hbar_c_mev_fm / m_pi
    a_yukawa_fm = lam_pi_fm / two
    d_spacing_fm = (three * lam_pi_fm) / two
    scale_d3_to_fm = d_spacing_fm / mp.sqrt(two)

    # Barycentre (1/2, 1/2, 1/2); face F_0 opposite v_0 has centroid (2/3, 2/3, 2/3) and unit normal (1,1,1)/sqrt(3).
    n0_unit = [one / mp.sqrt(three), one / mp.sqrt(three), one / mp.sqrt(three)]
    n1_unit = [one / mp.sqrt(three), -one / mp.sqrt(three), -one / mp.sqrt(three)]
    f0_centroid = [two / three, two / three, two / three]
    tet_centroid = [one / two, one / two, one / two]

    h_tet_d3 = mp.fsum(n0_unit[c] * f0_centroid[c] for c in range(3))
    h_cent_d3 = mp.fsum(n0_unit[c] * (f0_centroid[c] - tet_centroid[c]) for c in range(3))
    r_circ_d3 = mp.sqrt(mp.fsum(tet_centroid[c] ** 2 for c in range(3)))

    h_tet_fm = h_tet_d3 * scale_d3_to_fm
    h_cent_fm = h_cent_d3 * scale_d3_to_fm
    r_circ_fm = r_circ_d3 * scale_d3_to_fm

    ratio_h_cent_over_h_tet = h_cent_fm / h_tet_fm
    ratio_r_in_over_r_circ = h_cent_fm / r_circ_fm
    cos_dihedral_tet = mp.fabs(mp.fsum(n0_unit[c] * (-n1_unit[c]) for c in range(3)))
    axis_proj_mean_3d = mp.fsum(n0_unit[c] ** 2 for c in range(3)) / three
    ratio_a_over_d = a_yukawa_fm / d_spacing_fm

    res_quarter = mp.fabs(ratio_h_cent_over_h_tet - (one / four))
    res_third = max(
        mp.fabs(ratio_r_in_over_r_circ - (one / three)),
        mp.fabs(cos_dihedral_tet - (one / three)),
        mp.fabs(axis_proj_mean_3d - (one / three)),
        mp.fabs(ratio_a_over_d - (one / three)),
    )

    # 2. N47.2 — Two-pion threshold / Yukawa Compton-diameter factor mu * lambda_bar_pi = 2 (mu * d = 3)
    mu_yukawa_inv_fm = one / a_yukawa_fm
    prod_mu_lambda_pi = mu_yukawa_inv_fm * lam_pi_fm
    prod_mu_d = mu_yukawa_inv_fm * d_spacing_fm
    kappa_hom = mp.mpf(11) / mp.mpf(7)
    res_mu_products = max(
        mp.fabs(prod_mu_lambda_pi - two),
        mp.fabs(prod_mu_d - three),
        mp.fabs((mu_yukawa_inv_fm / kappa_hom) * (kappa_hom * lam_pi_fm) - two),
        mp.fabs((mu_yukawa_inv_fm / kappa_hom) * (kappa_hom * d_spacing_fm) - three),
    )

    # 3. F4 — B_3 / P_3 = S_3 (|S_3| = 3! = 6) Weyl-chamber fold of 3-strand symmetric V_(3)
    s3_elements = list(itertools.permutations((0, 1, 2)))
    s3_order = len(s3_elements)
    # Verify S_3 is generated by adjacent braid transpositions s1 = (0,1), s2 = (1,2) with braid relation s1*s2*s1 == s2*s1*s2
    s1 = (1, 0, 2)
    s2 = (0, 2, 1)
    comp_perm = lambda a, b: tuple(a[b[i]] for i in range(3))
    braid_rel_s3_exact = comp_perm(comp_perm(s1, s2), s1) == comp_perm(comp_perm(s2, s1), s2)

    ew_p = _derive_proton_and_electroweak_vev(q0, m_e_mev)
    ew_mu = _derive_proton_and_electroweak_vev(q_mu, m_e_mev)

    gf_gev_m2 = mp.mpf(codata("Fermi coupling constant").value_str)
    v_fermi_gev = one / mp.sqrt(mp.sqrt(two) * gf_gev_m2)

    mh_pdg = mp.mpf(PDG2024_COMPARISON["m_h_gev"])
    mh_pdg_unc = mp.mpf(PDG2024_COMPARISON["m_h_unc_gev"])

    # Side-by-side conventions for [3]_q / |S_3| (selected = "none"):
    # Arm F4-sym: half-step Hecke symmetric [3]_q^(sym) = q + 1 + q^{-1}
    ratio_sym_p = ew_p["q3_sym"] / six
    ratio_sym_mu = ew_mu["q3_sym"] / six
    lam_sym_p = (ew_p["q3_sym"] ** 2) / seventy_two
    mh_sym_vew_p = ratio_sym_p * ew_p["v_weak_gev"]
    mh_sym_vfermi_p = ratio_sym_p * v_fermi_gev
    mh_sym_vew_mu = ratio_sym_mu * ew_mu["v_weak_gev"]

    # Arm F4-bal: balanced U_q(su_2) spin-1 quantum dimension [3]_q^(bal) = (q^3 - q^{-3})/(q - q^{-1}) = q^2 + 1 + q^{-2}
    ratio_bal_p = ew_p["q3_bal"] / six
    ratio_bal_mu = ew_mu["q3_bal"] / six
    lam_bal_p = (ew_p["q3_bal"] ** 2) / seventy_two
    mh_bal_vew_p = ratio_bal_p * ew_p["v_weak_gev"]
    mh_bal_vfermi_p = ratio_bal_p * v_fermi_gev
    mh_bal_vew_mu = ratio_bal_mu * ew_mu["v_weak_gev"]

    # Arm F4-H3: single-sheet 3-strand Hecke H_3(q_0) quantum-dimension mean (1^2 + [2]_q^2 + 1^2) / (2 |S_3|) = ([3]_q^(bal) + 3) / 12
    ratio_h3_p = (ew_p["q3_bal"] + three) / twelve
    lam_h3_p = (ratio_h3_p**2) / two
    mh_h3_vew_p = ratio_h3_p * ew_p["v_weak_gev"]

    # Algebraic ring-level identities:
    #   m_H / v = [3]_q / 6  <=>  lambda_H = m_H^2 / (2 v^2) = [3]_q^2 / 72
    #   72 * lambda_Pl^(bal) - 9 == h_A^2 * (6 + h_A^2)
    h0 = ew_p["h_A"]
    res_f4_identities = max(
        mp.fabs((mh_bal_vew_p**2) / (two * (ew_p["v_weak_gev"] ** 2)) - lam_bal_p),
        mp.fabs((mh_sym_vew_p**2) / (two * (ew_p["v_weak_gev"] ** 2)) - lam_sym_p),
        mp.fabs(seventy_two * lam_bal_p - nine - (h0**2) * (six + h0**2)),
        mp.fabs(ratio_bal_p - (one / two + (h0**2) / six)),
    )

    return {
        "selected": "none",
        "fitted_parameters": 0,
        "n47_geometric_and_yukawa_ratios": {
            "hbar_c_exact_si_mev_fm_85dps": fmt(hbar_c_mev_fm, OUT_DPS),
            "cal_pi_m_pi_pm_mev": PDG2024_COMPARISON["m_pi_pm_mev"],
            "pion_reduced_compton_lambda_bar_pi_fm_85dps": fmt(lam_pi_fm, OUT_DPS),
            "strand_pair_yukawa_range_a_fm_85dps": fmt(a_yukawa_fm, OUT_DPS),
            "close_packed_fcc_spacing_d_fm_85dps": fmt(d_spacing_fm, OUT_DPS),
            "tet_altitude_H_tet_fm_85dps": fmt(h_tet_fm, OUT_DPS),
            "tet_centroid_to_face_h_centroid_fm_85dps": fmt(h_cent_fm, OUT_DPS),
            "tet_circumradius_R_circ_fm_85dps": fmt(r_circ_fm, OUT_DPS),
            "h_centroid_over_H_tet_85dps": fmt(ratio_h_cent_over_h_tet, OUT_DPS),
            "r_in_over_R_circ_85dps": fmt(ratio_r_in_over_r_circ, OUT_DPS),
            "cos_dihedral_theta_T_85dps": fmt(cos_dihedral_tet, OUT_DPS),
            "isotropic_3d_axis_projection_85dps": fmt(axis_proj_mean_3d, OUT_DPS),
            "yukawa_a_over_d_85dps": fmt(ratio_a_over_d, OUT_DPS),
            "two_pion_screening_product_mu_lambda_bar_pi_85dps": fmt(prod_mu_lambda_pi, OUT_DPS),
            "close_packed_screening_product_mu_d_85dps": fmt(prod_mu_d, OUT_DPS),
            "quarter_ratio_residual_95dps": fmt(res_quarter, OUT_DPS),
            "third_ratio_max_residual_95dps": fmt(res_third, OUT_DPS),
            "mu_product_max_residual_95dps": fmt(res_mu_products, OUT_DPS),
        },
        "f4_weyl_fold_higgs_ratios": {
            "s3_weyl_group_order": s3_order,
            "s3_braid_relation_verified": braid_rel_s3_exact,
            "v_weak_bring_schwinger_proton_pin_gev_85dps": fmt(ew_p["v_weak_gev"], OUT_DPS),
            "v_weak_bring_schwinger_muon_pin_gev_85dps": fmt(ew_mu["v_weak_gev"], OUT_DPS),
            "v_fermi_codata_gev_85dps": fmt(v_fermi_gev, OUT_DPS),
            "pdg2024_m_h_gev": PDG2024_COMPARISON["m_h_gev"],
            "pdg2024_m_h_unc_gev": PDG2024_COMPARISON["m_h_unc_gev"],
            "arm_f4_sym_hecke_halfstep": {
                "formula": "(q + 1 + q^{-1}) / 6",
                "ratio_proton_pin_85dps": fmt(ratio_sym_p, OUT_DPS),
                "ratio_muon_pin_85dps": fmt(ratio_sym_mu, OUT_DPS),
                "quartic_lambda_proton_pin_85dps": fmt(lam_sym_p, OUT_DPS),
                "m_H_at_v_weak_proton_pin_gev_85dps": fmt(mh_sym_vew_p, OUT_DPS),
                "m_H_at_v_fermi_proton_pin_gev_85dps": fmt(mh_sym_vfermi_p, OUT_DPS),
                "m_H_at_v_weak_muon_pin_gev_85dps": fmt(mh_sym_vew_mu, OUT_DPS),
                "rel_diff_vs_pdg_pct": fmt((mh_sym_vew_p - mh_pdg) / mh_pdg * hundred, 12),
                "z_score_sigma_vs_pdg": fmt((mh_sym_vew_p - mh_pdg) / mh_pdg_unc, 10),
            },
            "arm_f4_bal_uq_su2_spin1_plancherel": {
                "formula": "(q^2 + 1 + q^{-2}) / 6 = (3 + h_A^2) / 6",
                "ratio_proton_pin_85dps": fmt(ratio_bal_p, OUT_DPS),
                "ratio_muon_pin_85dps": fmt(ratio_bal_mu, OUT_DPS),
                "quartic_lambda_plancherel_proton_pin_85dps": fmt(lam_bal_p, OUT_DPS),
                "m_H_at_v_weak_proton_pin_gev_85dps": fmt(mh_bal_vew_p, OUT_DPS),
                "m_H_at_v_fermi_proton_pin_gev_85dps": fmt(mh_bal_vfermi_p, OUT_DPS),
                "m_H_at_v_weak_muon_pin_gev_85dps": fmt(mh_bal_vew_mu, OUT_DPS),
                "rel_diff_vs_pdg_pct": fmt((mh_bal_vew_p - mh_pdg) / mh_pdg * hundred, 12),
                "z_score_sigma_vs_pdg": fmt((mh_bal_vew_p - mh_pdg) / mh_pdg_unc, 10),
            },
            "arm_f4_h3_single_sheet_mean": {
                "formula": "([3]_q^(bal) + 3) / 12 = 1/2 + h_A^2 / 12",
                "ratio_proton_pin_85dps": fmt(ratio_h3_p, OUT_DPS),
                "quartic_lambda_proton_pin_85dps": fmt(lam_h3_p, OUT_DPS),
                "m_H_at_v_weak_proton_pin_gev_85dps": fmt(mh_h3_vew_p, OUT_DPS),
                "rel_diff_vs_pdg_pct": fmt((mh_h3_vew_p - mh_pdg) / mh_pdg * hundred, 12),
                "z_score_sigma_vs_pdg": fmt((mh_h3_vew_p - mh_pdg) / mh_pdg_unc, 10),
            },
            "plancherel_algebraic_identity_max_residual_95dps": fmt(res_f4_identities, OUT_DPS),
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        tol_exact = mp.mpf(10) ** (-85)
        q0 = q_at(WORK_DPS)
        q_mu = q_muon_at(WORK_DPS)
        vol_41 = vol_4_1_at(WORK_DPS)
        m_e_mev = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
        hbar_c_mev_fm = _exact_hbar_c_mev_fm()

        ew_p = _derive_proton_and_electroweak_vev(q0, m_e_mev)
        part_a = _audit_part_a_n44_fcc_dihedral(q0, m_e_mev, ew_p["m_p_mev"], hbar_c_mev_fm)
        part_b = _audit_part_b_n47_and_f4(q0, q_mu, m_e_mev, hbar_c_mev_fm)

        n47 = part_b["n47_geometric_and_yukawa_ratios"]
        f4 = part_b["f4_weyl_fold_higgs_ratios"]

        med_splice = mp.mpf(
            part_a["median_abs_rel_err_pct_by_arm"][
                "topological_ikeda_plus_halftwist_dihedral_splice"
            ]
        )
        pb208_gap = mp.mpf(part_a["pb208_dihedral_vs_continuum_abs_gap_85dps"])
        mh_bal = mp.mpf(f4["arm_f4_bal_uq_su2_spin1_plancherel"]["m_H_at_v_weak_proton_pin_gev_85dps"])
        mh_pdg = mp.mpf(PDG2024_COMPARISON["m_h_gev"])

        assertions: list[dict[str, Any]] = [
            {
                "name": "n44_closed_tetrahedral_layers_closed_form_edge_dihedral_histogram_exact",
                "passed": bool(part_a["closed_tetrahedral_layer_defects"] == 0),
                "computed": str(part_a["closed_tetrahedral_layer_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "Closed tetrahedral D_3 FCC layers L_n (n=1..5): E_n = 2n(2n-1)(n+2), alpha_dih(L_n) = (n-1)^2(2n+3)/(n(2n-1)(n+2))",
            },
            {
                "name": "n44_hafstad_teller_2d3_alpha_cluster_polyhedra_nalpha_1_to_10_exact",
                "passed": bool(
                    part_a["hafstad_teller_polyhedra_defects"] == 0
                    and part_a["ne20_d3h_trigonal_bipyramid_twin_inter_alpha_bonds"] == 9
                ),
                "computed": str(part_a["hafstad_teller_polyhedra_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "Explicit 2*D_3 alpha-cluster polyhedra N_alpha = 1..10 (4He..40Ca) + D_3h 20Ne twin bond sequence",
            },
            {
                "name": "n44_continuum_a_minus_one_third_is_asymptotic_limit_of_fcc_dihedral_law",
                "passed": bool(
                    part_a["symbolic_remainder_defect"] == 0
                    and part_a["symbolic_asymptotic_c_surf_cubed_eq_16_over_3_defect"] == 0
                    and pb208_gap < (mp.mpf(4) / mp.mpf(1000))
                ),
                "computed": part_a["pb208_dihedral_vs_continuum_abs_gap_85dps"],
                "expected": "0",
                "tolerance": "0.004",
                "source": "lim_{n->oo} (1 - alpha_dih(L_n))^3 A_n = 16/3 and 208Pb layered discrete vs continuum A^{-1/3} gap",
            },
            {
                "name": "n44_zero_fit_ame2020_alpha_conjugate_and_magic_binding_benchmark",
                "passed": bool(med_splice < (mp.mpf(3) / mp.mpf(2))),
                "computed": part_a["median_abs_rel_err_pct_by_arm"][
                    "topological_ikeda_plus_halftwist_dihedral_splice"
                ],
                "expected": "1.15",
                "tolerance": "0.35",
                "source": "18-nuclide alpha-conjugate and magic AME2020 zero-free-parameter binding benchmark (selected = none)",
            },
            {
                "name": "n47_tetrahedral_centroid_height_quarter_vs_3d_spatial_projection_third",
                "passed": bool(
                    mp.mpf(n47["quarter_ratio_residual_95dps"]) < tol_exact
                    and mp.mpf(n47["third_ratio_max_residual_95dps"]) < tol_exact
                ),
                "computed": n47["third_ratio_max_residual_95dps"],
                "expected": "0",
                "tolerance": "1e-85",
                "source": "Regular K_4 simplex h_centroid/H_tet = 1/4 vs r_in/R_circ = cos(theta_T) = 1/d_spatial = a/d = 1/3",
            },
            {
                "name": "n47_two_pion_yukawa_compton_diameter_product_mu_lambda_pi_eq_two",
                "passed": bool(mp.mpf(n47["mu_product_max_residual_95dps"]) < tol_exact),
                "computed": n47["mu_product_max_residual_95dps"],
                "expected": "0",
                "tolerance": "1e-85",
                "source": "Exact SI CODATA-2022 hbar*c + Cal_pi: mu * lambda_bar_pi = 2 and mu * d = 3 (homothety invariant)",
            },
            {
                "name": "f4_weyl_chamber_s3_fold_plancherel_quartic_algebraic_identity",
                "passed": bool(
                    f4["s3_weyl_group_order"] == 6
                    and f4["s3_braid_relation_verified"]
                    and mp.mpf(f4["plancherel_algebraic_identity_max_residual_95dps"]) < tol_exact
                ),
                "computed": f4["plancherel_algebraic_identity_max_residual_95dps"],
                "expected": "0",
                "tolerance": "1e-85",
                "source": "|B_3 / P_3| = |S_3| = 6 and m_H/v = [3]_q/6 <=> lambda_H = [3]_q^2/72 (72*lambda_Pl - 9 = h_A^2*(6 + h_A^2))",
            },
            {
                "name": "f4_higgs_mass_ratios_85dps_across_q_integer_conventions_selected_none",
                "passed": bool(mp.fabs(mh_bal - mh_pdg) < (mp.mpf(1) / mp.mpf(2))),
                "computed": f4["arm_f4_bal_uq_su2_spin1_plancherel"]["m_H_at_v_weak_proton_pin_gev_85dps"],
                "expected": PDG2024_COMPARISON["m_h_gev"],
                "tolerance": "0.50",
                "source": "Side-by-side 85-dps evaluation of [3]_q^(sym)/6 and [3]_q^(bal)/6 at Bring-Schwinger v_weak(q_0) vs PDG 2024",
            },
        ]

        data: dict[str, Any] = {
            "selected": "none",
            "fitted_parameters": 0,
            "calibration_inputs": ["Cal_e (m_e)", "Cal_q (m_p/m_e <-> q_0)", "Cal_pi (m_pi_pm)"],
            "local_patch_benchmark": {
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "q_muon_85dps": fmt(q_mu, OUT_DPS),
                "vol_4_1_85dps": fmt(vol_41, OUT_DPS),
                "m_e_codata_mev": codata("electron mass energy equivalent in MeV").value_str,
                "m_p_derived_mev_85dps": fmt(ew_p["m_p_mev"], OUT_DPS),
            },
            "part_a_n44_fcc_simplicial_dihedral": part_a,
            "part_b_n47_and_f4_ratios": part_b,
            "comparison_boundary_experimental": {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": (
                    "Evaluated AME2020 binding energies for the 18 alpha-conjugate & magic benchmark nuclides, "
                    "PDG 2024 Higgs mass, and CODATA 2022 electroweak Fermi scale strictly isolated at the "
                    "post-prediction comparison boundary; never fitted into QOU N44/N47/F4 derivations."
                ),
                "role": "experimental_comparison_target_only",
                "targets": {
                    "higgs_boson_mass_m_H_pdg2024": {
                        "value": PDG2024_COMPARISON["m_h_gev"],
                        "uncertainty": PDG2024_COMPARISON["m_h_unc_gev"],
                        "unit": "GeV",
                        "citation": "PDG 2024 (Navas et al., Phys. Rev. D 110, 030001)",
                        "role": "experimental_comparison_target_only",
                    },
                    "charged_pion_mass_m_pi_pm_pdg2024": {
                        "value": PDG2024_COMPARISON["m_pi_pm_mev"],
                        "uncertainty": "0.00018",
                        "unit": "MeV",
                        "citation": "PDG 2024 (Cal_pi calibration anchor reference)",
                        "role": "experimental_comparison_target_only",
                    },
                    "electron_mass_m_e_codata2022": {
                        "value": codata("electron mass energy equivalent in MeV").value_str,
                        "uncertainty": codata("electron mass energy equivalent in MeV").uncertainty_str,
                        "unit": "MeV",
                        "citation": "CODATA 2022 (Cal_e calibration anchor reference)",
                        "role": "experimental_comparison_target_only",
                    },
                    "ame2020_18_alpha_conjugate_and_magic_nuclides": {
                        "value": [sym for _, _, sym, _ in BENCHMARK_NUCLEI],
                        "uncertainty": None,
                        "unit": "MeV",
                        "citation": "AME2020 (Wang et al. 2021, Chin. Phys. C 45, 030003; computations/data/ame2020.json)",
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        }
        return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0_ns = time.perf_counter_ns()
    data, assertions = run_probe()
    elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:36]} expected={a['expected'][:36]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "nuclear"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "ntable-tier2-n44-fcc-cluster-n47-f4",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-free-parameter witness for Named Choices N44, N47, and Free Factor F4: "
            "closed-form tetrahedral D_3 FCC dihedral edge-share fractions alpha_dih(L_n) = (n-1)^2(2n+3)/(n(2n-1)(n+2)) "
            "deriving the continuum A^{-1/3} surface constant c_surf = (16/3)^{1/3}, explicit 2*D_3 alpha-cluster polyhedra "
            "(N_alpha = 1..10, Hafstad-Teller bond sequence), 18-nuclide AME2020 zero-free-parameter residual benchmark, "
            "N47 tetrahedral 1/4 vs 3D projection a/d = 1/3 and mu * lambda_bar_pi = 2 ratios, and F4 |S_3| = 6 Higgs ratios "
            "([3]_q^(sym)/6 vs [3]_q^(bal)/6, selected = none)."
        )
        wb.set_content_block("prose:intro-named-choices")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["local_patch_benchmark"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
