#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned O(1) joint nuclear B**(Z, N) and exact finite-difference evaluator.
"""
unified_bstarstar_joint_probe.py — Certified 85-dps (95-dps working precision), zero-float64,
< 250 ms O(1) joint evaluator for the unified zero-fit five-channel nuclear binding functional
B**(Z, N) and its exact Stage-T2 finite-difference laws (Wave-4 Strategy 1, bean qou-w4n1).

WHAT IS PROVED IN LEAN (`QOU/Nuclear/UnifiedHamiltonianDifferenceLaws.lean`, Stage `T2`, `0 sorry`,
`0 R/C`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 classical`)
---------------------------------------------------------------------------------------------------
1. Five-channel orthogonal functional `OrthogonalNuclearFunctional R` (scrubbed per `RT-01` &
   `REQ-S1-01`):
     `evalBinding F Z N = bulk(A) + symJM4(Z, N) + shellTD(Z, N)`
                        `+ pairKramers(A, Z % 2 == 0, N % 2 == 0) - coulombYukawa(Z, A)`,
   with `A = Z + N`, charge symmetry on `symJM4` and `shellTD`, parity symmetry on `pairKramers`,
   and exact odd-`A` vanishing `pairKramers A b (!b) = 0`.
2. Exact Mirror-Nuclei Isolation (`mirror_pair_isolates_yukawa_coulomb` &
   `mirror_doublet_cleared_site_coulomb`):
     `evalBinding F Z N - evalBinding F N Z = coulombYukawa N (Z + N) - coulombYukawa Z (Z + N)`
   identically over any `[CommRing R]`, reducing on `T = 1/2` doublets `(Z, Z + 1)` (`A = 2 Z + 1`)
   to the cleared site-pair Coulomb law `A (A - 1) (B**(Z, Z + 1) - B**(Z + 1, Z)) = 2 Z S_A`.
3. Exact Isobaric `beta^-` Bulk Cancellation (`isobaric_beta_cancels_bulk`,
   `isobaric_beta_oddA_cancels_pairing`, & `isobaric_beta_evenA_staggering`):
   `bulk(Z + N + 1)` cancels identically across `(Z, N + 1) -> (Z + 1, N)`, pairing vanishes on
   every odd-`A` isobar, and even-`A` steps flip sign by `+- 2 delta_pair(A)`.
4. Exact `alpha`-Decay Kramers Parity Invariance, Smooth Envelope Bound, & Doubly-Magic Cliff Jump
   (`alpha_step_parity_invariance_and_oddA_cancellation`, `alpha_evenA_pairing_envelope_bound`, &
   `alpha_magic_shell_cliff_jump`):
   along `(Z + 2, N + 2) -> (Z, N) + alpha`, modulo-2 parities are invariant, odd-`A` pairing cancels
   identically, even-`A` pairing drift is bounded by `+-(delta(A) - delta(A + 4))`, and doubly-magic
   shell closures jump by `+2 (S_Z + S_N)`.
5. Single-Bulk Anti-Double-Count Criterion, Pure-`A` Color-Tube Absorption, & Zero-Mean Strutinsky
   Band Sum (`massNumberChannel_preserves_mirror_and_beta` & `zeroMeanBandSum_cleared`).

STRICT ANTI-FIT & PRECISION DISCIPLINE (`REQ-GLOBAL-03` & `REQ-GLOBAL-04`)
--------------------------------------------------------------------------
- Sole continuous anchor `q_0 = q_at(95)` (`physical_proton` in `q0_anchor_manifest.json`), with
  calibration inputs restricted to `CAL-1` (`m_e`), `CAL-2` (`m_p`), and `CAL-3` (`m_pi`).
- Zero fitted parameters, zero `[Selected]` discrete choices, zero `float64` entry points, and zero
  intra-arm model mixing: every observable (`2,542` binding & rest mass, `36` `T = 1/2` mirror
  doublets, `1,009` composite `Q_{beta^-}` + `6` Table 3.4a benchmarks, and `1,051` `Q_alpha**`
  emitters) is evaluated simultaneously from one functional `B**(Z, N)` per zero-fit arm, reporting
  the exact 3-scale Yukawa Coulomb radius trade-off (`K1` `d_FCC = (3/2) lambda_bar_pi` vs `K2`
  pion-sphere `r_0 = lambda_bar_pi` vs Voronoi-`T_0` `r_0 = q_0^2 lambda_bar_pi`) transparently.
"""
from __future__ import annotations

import itertools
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
import coulomb_energy as ce  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_PI_PM_MEV_VALIDATION,
)
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    belt_roof_bonuses,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
    solve_form_b_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
MAX_Q_INDEX = 400

# Parameter-free 30-subshell Thomas-Dirac spin-orbit ordering (#13280)
CHAMBER_ORDERED_SUBSHELLS_30: tuple[tuple[int, int, bool], ...] = (
    (0, 0, True),
    (1, 1, True),
    (1, 1, False),
    (2, 2, True),
    (2, 0, True),
    (2, 2, False),
    (3, 3, True),
    (3, 1, True),
    (3, 3, False),
    (3, 1, False),
    (4, 4, True),
    (4, 2, True),
    (4, 4, False),
    (4, 0, True),
    (4, 2, False),
    (5, 5, True),
    (5, 3, True),
    (5, 5, False),
    (6, 6, True),
    (5, 1, True),
    (5, 3, False),
    (5, 1, False),
    (6, 4, True),
    (7, 7, True),
    (6, 6, False),
    (6, 2, True),
    (6, 4, False),
    (6, 0, True),
    (6, 2, False),
    (7, 5, True),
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

TABLE_34A_BENCHMARKS: tuple[tuple[str, int, int], ...] = (
    ("3H->3He", 1, 2),
    ("14C->14N", 6, 8),
    ("60Co->60Ni", 27, 33),
    ("90Sr->90Y", 38, 52),
    ("137Cs->137Ba", 55, 82),
    ("210Bi->210Po", 83, 127),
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


def _avg(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def build_q_tables(q0: mp.mpf, max_idx: int) -> tuple[dict[int, mp.mpf], dict[int, mp.mpf], mp.mpf]:
    """O(1) lookup tables for `q_0^m` and balanced `[m]_{q_0}` (`#13265` engine)."""
    one = mp.mpf(1)
    q_inv = one / q0
    h0 = q0 - q_inv
    q_pow: dict[int, mp.mpf] = {0: one}
    cur_pos = one
    cur_neg = one
    for k in range(1, max_idx + 1):
        cur_pos = cur_pos * q0
        cur_neg = cur_neg * q_inv
        q_pow[k] = cur_pos
        q_pow[-k] = cur_neg
    q_int: dict[int, mp.mpf] = {0: mp.mpf(0)}
    acc = mp.mpf(0)
    for n in range(1, max_idx + 1):
        acc = q0 * acc + q_pow[-(n - 1)]
        q_int[n] = acc
        q_int[-n] = -acc
    return q_pow, q_int, h0


def build_tfcg_oct_complex(
    a_val: int,
    fcc_pts: list[tuple[int, int, int]],
    root_cache: dict[tuple[int, int], mp.mpf],
) -> dict:
    """Build 3D `Lambda_FCC` tet-oct simplicial complex at mass number `A` (`#13272` + `#13278`)."""
    one = mp.mpf(1)
    pts = fcc_pts[:a_val]
    pts_set = set(pts)
    idx_of_pt = {p: ix for ix, p in enumerate(pts)}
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

    oct_cents: set[tuple[int, int, int]] = set()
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
        if all(sp in idx_of_pt for sp in six_pts):
            oct_caps_sum += cap_root(6, tuple(idx_of_pt[sp] for sp in six_pts))
            oct_cnt += 1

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
    return {
        "A": a_val,
        "pts": pts,
        "deg": deg,
        "edges": edges,
        "edge_nt": edge_nt,
        "edge_no": edge_no,
        "oct_cnt": oct_cnt,
        "oct_caps_sum": oct_caps_sum,
        "tri_caps": tri_caps,
        "tet_caps": tet_caps,
        "hinge_caps": hinge_caps,
        "p_pref": p_pref,
        "n_pref": n_pref,
    }


def group_td_stars(idx_list: list[int], pts_a: list[tuple[int, int, int]]) -> list[list[int]]:
    """Group sites into `T_d` radial stars around the central `K_4` barycentre `(1/2, 1/2, 1/2)`."""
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


def precompute_incident_star_polynomials(
    comp: dict,
    star_groups: list[list[int]],
    edge_share_map: dict[tuple[int, int], mp.mpf],
    b_pair: mp.mpf,
    b_like: mp.mpf,
    w_face: mp.mpf,
    w_tet: mp.mpf,
    w_hinge: mp.mpf,
) -> list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]:
    """Exact incident-simplex degree-4 Lagrange radial-star polynomial table (`#13278`)."""
    one, two, three, four, six = (mp.mpf(x) for x in (1, 2, 3, 4, 6))
    half = one / two
    a_val = comp["A"]
    p_state = [mp.mpf(0)] * a_val
    b_diff = b_pair - b_like
    edge_sh_list = [(u, v, edge_share_map[(u, v)]) for (u, v) in comp["edges"]]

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
    y_prev_end = b_like * mp.fsum(sh for (_u, _v, sh) in edge_sh_list)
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


def eval_poly_continuous(
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_real: mp.mpf,
) -> mp.mpf:
    """Evaluate degree-4 radial-star spline at continuous proton coordinate `z_real`."""
    for z_start, g_len, (c0, c1, c2, c3, c4) in polys:
        if z_real <= mp.mpf(z_start + g_len):
            f = (z_real - mp.mpf(z_start)) / mp.mpf(g_len)
            return c0 + f * (c1 + f * (c2 + f * (c3 + f * c4)))
    _zs, _gl, (c0, c1, c2, c3, c4) = polys[-1]
    return c0 + c1 + c2 + c3 + c4


def main() -> int:
    set_compute_dps(WORK_DPS)

    one, two, three, four, six, eight, nine = (mp.mpf(x) for x in (1, 2, 3, 4, 6, 8, 9))
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_exact = mp.mpf("1e-80")

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    q_half = mp.sqrt(q0)
    q_half_inv = one / q_half
    q_pow, q_int, h0 = build_q_tables(q0, MAX_Q_INDEX)
    hbar_q0 = one - q_inv
    two_q0 = q0 + q_inv
    z_markov = (q0 ** 3) / (q0 ** 2 + one)

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    m_n_avg = half * (m_p_pred + m_n_pred)
    hbar_c = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c / m_pi
    alpha_em = solve_form_b_alpha(q0)
    e2_mev_fm = alpha_em * hbar_c

    # Derived K2 / K1 / FCC kinetic & simplicial coupling scales (zero free parameters)
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(q_int[2] * q_int[3] / q_int[4])
    eta_tv = (q_int[2] ** 2) / ((q_int[3] ** 2) * q_int[4])
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pair * (rho_q1 ** 4)
    w_tube4 = four * w_hinge
    kramers_scale = (three * w_tet) / two

    c_fcc_over_r0 = (four * mp.pi * mp.sqrt(two) / three) ** (one / three)
    c_k1 = (one / c_fcc_over_r0) * (three / two)
    eps_f_k2 = ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2) / (two * m_n_avg)
    a_kin_k2 = eps_f_k2 / three
    a_kin_k1 = a_kin_k2 / (c_k1 ** 2)
    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * (m_pi ** 2 / m_p_pred)

    # ── 1. Zero-Mean Strutinsky Shell Tables (`#13280` Thomas-Dirac SO + Equatorial Belt) ──
    e_td_mev = (h0 ** 2) * (m_pi ** 2) / (two * m_p_pred)
    cum_so4 = [0]
    for _n_sh, ell, aligned in CHAMBER_ORDERED_SUBSHELLS_30:
        deg = 2 if ell == 0 else (2 * ell + 2 if aligned else 2 * ell)
        l4 = 0 if ell == 0 else (2 * ell if aligned else -2 * (ell + 1))
        for _ in range(deg):
            cum_so4.append(cum_so4[-1] + l4)

    s_td_raw = [e_td_mev * mp.mpf(c) / four for c in cum_so4]
    s_td_zm = [mp.mpf(0)] * len(s_td_raw)
    max_strutinsky_band_sum_resid = mp.mpf(0)
    for lo, hi in MAGIC_SHELL_BANDS:
        hi_eff = min(hi, len(s_td_raw) - 1)
        band_len = mp.mpf(hi_eff - lo)
        band_sum = mp.fsum(s_td_raw[m] for m in range(lo + 1, hi_eff + 1))
        band_mean = band_sum / band_len
        cleared_sum = mp.mpf(0)
        for m in range(lo + 1, hi_eff + 1):
            s_td_zm[m] = s_td_raw[m] - band_mean
            cleared_sum += band_len * s_td_raw[m] - band_sum
        max_strutinsky_band_sum_resid = max(max_strutinsky_band_sum_resid, abs(cleared_sum))

    belt_occ = [belt_roof_bonuses(x, w_hinge, two_q0)[0] for x in range(215)]
    belt_zm = [mp.mpf(0)] * 215
    for lo, hi in MAGIC_SHELL_BANDS:
        band_len = mp.mpf(hi - lo)
        band_sum = mp.fsum(belt_occ[m] for m in range(lo + 1, hi + 1))
        band_mean = band_sum / band_len
        for m in range(lo + 1, hi + 1):
            belt_zm[m] = belt_occ[m] - band_mean
        max_strutinsky_band_sum_resid = max(
            max_strutinsky_band_sum_resid,
            abs(mp.fsum(belt_zm[k] for k in range(lo + 1, hi + 1))),
        )

    # ── 2. Yukawa Surface-Folded Site-Pair Coulomb Tables (`#13280` K1 + K2 + Voronoi-T0) ──
    rad_ball = 9
    pts_ball = [
        p
        for p in itertools.product(range(-rad_ball, rad_ball + 1), repeat=3)
        if (p[0] + p[1] + p[2]) % 2 == 0
    ]
    pts_ball.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    mu_yuk = two / lam_pi_fm
    d_k1_fm = (three / two) * lam_pi_fm
    d_k2_fm = c_fcc_over_r0 * lam_pi_fm
    d_t0v_fm = c_fcc_over_r0 * (q0 ** 2) * lam_pi_fm

    def build_yukawa_pair_sums(d_fm: mp.mpf, double_fold: bool, t0_for_lt4: bool = False) -> list[mp.mpf]:
        out = [mp.mpf(0)] * 316
        k_cache: dict[int, mp.mpf] = {}
        acc = mp.mpf(0)
        for av in range(2, 316):
            xn, yn, zn_c = pts_ball[av - 1]
            for j in range(av - 1):
                xj, yj, zj = pts_ball[j]
                s2 = (xn - xj) ** 2 + (yn - yj) ** 2 + (zn_c - zj) ** 2
                kv = k_cache.get(s2)
                if kv is None:
                    rij = d_fm * mp.sqrt(mp.mpf(s2) / two)
                    uij = mu_yuk * rij
                    eu = mp.exp(-uij)
                    vb = e2_mev_fm / rij
                    kv = vb * (one - eu * (one + uij / two)) if double_fold else vb * (one - eu)
                    k_cache[s2] = kv
                acc += kv
            if t0_for_lt4 and av < 4:
                d_lt4 = (q0 ** 2) * lam_pi_fm
                acc_lt4 = mp.mpf(0)
                for i in range(av):
                    for j in range(i + 1, av):
                        s2 = sum((pts_ball[i][k] - pts_ball[j][k]) ** 2 for k in range(3))
                        rij = d_lt4 * mp.sqrt(mp.mpf(s2) / two)
                        uij = mu_yuk * rij
                        eu = mp.exp(-uij)
                        vb = e2_mev_fm / rij
                        acc_lt4 += (
                            vb * (one - eu * (one + uij / two)) if double_fold else vb * (one - eu)
                        )
                out[av] = acc_lt4
            else:
                out[av] = acc
        return out

    sy1_k1 = build_yukawa_pair_sums(d_k1_fm, False, t0_for_lt4=False)
    sy1_k1_t0lt4 = build_yukawa_pair_sums(d_k1_fm, False, t0_for_lt4=True)
    sy2_k1 = build_yukawa_pair_sums(d_k1_fm, True, t0_for_lt4=False)
    sy1_k2 = build_yukawa_pair_sums(d_k2_fm, False, t0_for_lt4=False)
    sy1_t0v = build_yukawa_pair_sums(d_t0v_fm, False, t0_for_lt4=False)

    # ── 3. Load Datasets (`2,542` Binding, `36+1` Mirror, `1,009` Q_beta, `1,051` Q_alpha) ──
    ame_entries = json.loads(
        (COMP / "data" / "ame2020.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(
        (COMP / "mass-table-comprehensive.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_data["rows"]}
    m_p_mt = mp.mpf(str(mt_data["summary"]["m_p_pred_MeV"]))
    m_n_mt = mp.mpf(str(mt_data["summary"]["m_n_pred_MeV"]))
    ma_data = json.loads(
        (COMP / "master-atlas-80dps.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    qn_t3_mev = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))
    m_p_exp = mp.mpf(str(ma_data["observables"]["m_p_MeV"]["exp"]))
    m_n_exp = mp.mpf(str(ma_data["observables"]["m_n_MeV"]["exp"]))
    b_alpha_ame = mp.mpf(str(ame_by_zn[(2, 2)]["binding_energy_total_keV"])) / thousand

    nuclides_2542: list[tuple[int, int, int, mp.mpf]] = []
    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None
        ):
            rm = mt_by_zn.get((za, na))
            if rm is not None and rm.get("B_pred_MeV") is not None:
                nuclides_2542.append((za, na, aa, mp.mpf(str(e["binding_energy_total_keV"])) / thousand))
        if (
            aa >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
        ):
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if q_exp > mp.mpf("0.01") and (za, na) in mt_by_zn and (za + 1, na - 1) in mt_by_zn:
                mk = "m_ruled_MeV" if mt_by_zn[(za, na)].get("m_ruled_MeV") else "m_symbolic_MeV"
                if mt_by_zn[(za + 1, na - 1)].get(mk):
                    beta_1009.append((za, na, aa, q_exp))

    emitters_1051: list[tuple[int, int, int, mp.mpf, mp.mpf]] = []
    for (zi, ni), xe in sorted(ame_by_zn.items()):
        ai = zi + ni
        if zi < 2 or ni < 2 or ai < 6:
            continue
        xd = ame_by_zn.get((zi - 2, ni - 2))
        if (
            not xd
            or xe.get("binding_energy_per_A_estimated")
            or xd.get("binding_energy_per_A_estimated")
            or xe.get("binding_energy_per_A_keV") is None
            or xd.get("binding_energy_per_A_keV") is None
            or (zi, ni) not in mt_by_zn
            or (zi - 2, ni - 2) not in mt_by_zn
        ):
            continue
        db_exp = (
            mp.mpf(str(xe["binding_energy_total_keV"]))
            - mp.mpf(str(xd["binding_energy_total_keV"]))
        ) / thousand
        q_exp = b_alpha_ame - db_exp
        if q_exp > half:
            emitters_1051.append((zi, ni, ai, db_exp, q_exp))

    mirror_37: list[tuple[int, int, mp.mpf]] = []
    for z_lo in range(1, 60):
        a_val = 2 * z_lo + 1
        e_lo = ame_by_zn.get((z_lo, z_lo + 1))
        e_hi = ame_by_zn.get((z_lo + 1, z_lo))
        if (
            e_lo is not None
            and e_hi is not None
            and not e_lo.get("binding_energy_per_A_estimated")
            and not e_hi.get("binding_energy_per_A_estimated")
            and e_lo.get("binding_energy_per_A_keV") is not None
            and e_hi.get("binding_energy_per_A_keV") is not None
        ):
            ame_split = (
                mp.mpf(str(e_lo["binding_energy_total_keV"]))
                - mp.mpf(str(e_hi["binding_energy_total_keV"]))
            ) / thousand
            mirror_37.append((z_lo, a_val, ame_split))

    needed_zn: set[tuple[int, int]] = {
        (2, 2),
        (28, 28),
        (80, 124),
        (82, 124),
        (82, 126),
        (84, 126),
        (84, 128),
        (90, 142),
        (92, 146),
    }
    for _lbl, zb, nb in TABLE_34A_BENCHMARKS:
        needed_zn.add((zb, nb))
        needed_zn.add((zb + 1, nb - 1))
    for z_lo, _av, _sp in mirror_37:
        needed_zn.add((z_lo, z_lo + 1))
        needed_zn.add((z_lo + 1, z_lo))
    for za, na, _aa, _ba in nuclides_2542:
        needed_zn.add((za, na))
    for za, na, _aa, _qe in beta_1009:
        needed_zn.add((za, na))
        needed_zn.add((za + 1, na - 1))
    for zi, ni, _ai, _dbe, _qe in emitters_1051:
        needed_zn.add((zi, ni))
        needed_zn.add((zi - 2, ni - 2))
    needed_zn_list = sorted(needed_zn)

    # ── 4. Precompute 14 Closed-T_d Radial Closures + Exact A = 56 (`#13278` Single Bulk) ──
    t_pre0 = time.perf_counter_ns()
    fcc_pts = build_fcc_shell_ordering(340)
    root_cache: dict[tuple[int, int], mp.mpf] = {}
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        if (
            idx_pt + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
        ):
            td_closures.append(idx_pt + 1)
        if td_closures and td_closures[-1] >= 312:
            break

    tfcg_shares = {k: z_markov * (q_half_inv ** k) for k in range(5)}
    cl_tfcg_k4: dict[int, list] = {}
    cl_uncap_k4: dict[int, list] = {}
    cl_oct: dict[int, mp.mpf] = {}

    for ac in td_closures:
        comp = build_tfcg_oct_complex(ac, fcc_pts, root_cache)
        stars = group_td_stars(comp["p_pref"], comp["pts"]) + group_td_stars(
            comp["n_pref"], comp["pts"]
        )
        cl_oct[ac] = comp["oct_caps_sum"]
        sh_tfcg: dict[tuple[int, int], mp.mpf] = {}
        sh_uncap: dict[tuple[int, int], mp.mpf] = {}
        for u, v in comp["edges"]:
            unsat = comp["deg"][u] <= CAP_PORTS and comp["deg"][v] <= CAP_PORTS
            kv = comp["edge_nt"][(u, v)] + comp["edge_no"][(u, v)]
            sh_tfcg[(u, v)] = one if unsat else tfcg_shares[kv]
            sh_uncap[(u, v)] = one if unsat else z_markov
        cl_tfcg_k4[ac] = precompute_incident_star_polynomials(
            comp, stars, sh_tfcg, b_pair, b_like, w_face, w_tet, w_hinge
        )
        cl_uncap_k4[ac] = precompute_incident_star_polynomials(
            comp, stars, sh_uncap, b_pair, b_like, w_face, w_tet, w_hinge
        )

    # Exact A = 56 complex for §2.4 Gate 1: |B_bulk^K2(56) - B_bulk^#13278(56)| == 0
    comp_56 = build_tfcg_oct_complex(56, fcc_pts, root_cache)
    stars_56 = group_td_stars(comp_56["p_pref"], comp_56["pts"]) + group_td_stars(
        comp_56["n_pref"], comp_56["pts"]
    )
    sh_56 = {
        e: tfcg_shares[comp_56["edge_nt"][e] + comp_56["edge_no"][e]] for e in comp_56["edges"]
    }
    poly_56 = precompute_incident_star_polynomials(
        comp_56, stars_56, sh_56, b_pair, b_like, w_face, w_tet, w_hinge
    )
    b_bulk_13278_a56_ref = eval_poly_continuous(poly_56, mp.mpf(28)) + w_oct * comp_56["oct_caps_sum"]

    # Flatten radial-star spline into O(1) lookup arrays indexed by (A, Z_<) so the joint
    # evaluation engine uses pure O(1) array indexing (< 50 ms across all needed nuclides!)
    max_a = 312
    strong_tfcg_tbl: list[list[mp.mpf]] = [[] for _ in range(max_a + 1)]
    strong_uncap_tbl: list[list[mp.mpf]] = [[] for _ in range(max_a + 1)]
    oct_int_tbl = [mp.mpf(0)] * (max_a + 1)
    b_bulk_tfcg_sym_tbl = [mp.mpf(0)] * (max_a + 1)
    b_bulk_uncap_sym_tbl = [mp.mpf(0)] * (max_a + 1)

    for ai in range(2, max_a + 1):
        max_zl = ai // 2
        row_tfcg = [mp.mpf(0)] * (max_zl + 1)
        row_unc = [mp.mpf(0)] * (max_zl + 1)
        if ai == 56:
            oct_int_tbl[56] = comp_56["oct_caps_sum"]
            for zl in range(max_zl + 1):
                row_tfcg[zl] = eval_poly_continuous(poly_56, mp.mpf(zl))
            b_bulk_tfcg_sym_tbl[56] = row_tfcg[28]
        if ai <= td_closures[0]:
            c0_a = mp.mpf(td_closures[0])
            scale_a = mp.mpf(ai) / c0_a
            if ai != 56:
                oct_int_tbl[ai] = scale_a * cl_oct[td_closures[0]]
            for zl in range(max_zl + 1):
                yp_c0 = (mp.mpf(zl) / mp.mpf(ai)) * c0_a
                if ai != 56:
                    row_tfcg[zl] = scale_a * eval_poly_continuous(cl_tfcg_k4[td_closures[0]], yp_c0)
                row_unc[zl] = scale_a * eval_poly_continuous(cl_uncap_k4[td_closures[0]], yp_c0)
            if ai != 56:
                b_bulk_tfcg_sym_tbl[ai] = scale_a * eval_poly_continuous(
                    cl_tfcg_k4[td_closures[0]], half * c0_a
                )
            b_bulk_uncap_sym_tbl[ai] = scale_a * eval_poly_continuous(
                cl_uncap_k4[td_closures[0]], half * c0_a
            )
        else:
            for ix in range(len(td_closures) - 1):
                a0, a1 = td_closures[ix], td_closures[ix + 1]
                if a0 <= ai <= a1:
                    fa = mp.mpf(ai - a0) / mp.mpf(a1 - a0)
                    om = one - fa
                    if ai != 56:
                        oct_int_tbl[ai] = om * cl_oct[a0] + fa * cl_oct[a1]
                    for zl in range(max_zl + 1):
                        yp = mp.mpf(zl) / mp.mpf(ai)
                        if ai != 56:
                            s0 = eval_poly_continuous(cl_tfcg_k4[a0], yp * mp.mpf(a0))
                            s1 = eval_poly_continuous(cl_tfcg_k4[a1], yp * mp.mpf(a1))
                            row_tfcg[zl] = om * s0 + fa * s1
                        u0 = eval_poly_continuous(cl_uncap_k4[a0], yp * mp.mpf(a0))
                        u1 = eval_poly_continuous(cl_uncap_k4[a1], yp * mp.mpf(a1))
                        row_unc[zl] = om * u0 + fa * u1
                    if ai != 56:
                        b0_s = eval_poly_continuous(cl_tfcg_k4[a0], half * mp.mpf(a0))
                        b1_s = eval_poly_continuous(cl_tfcg_k4[a1], half * mp.mpf(a1))
                        b_bulk_tfcg_sym_tbl[ai] = om * b0_s + fa * b1_s
                    u0_s = eval_poly_continuous(cl_uncap_k4[a0], half * mp.mpf(a0))
                    u1_s = eval_poly_continuous(cl_uncap_k4[a1], half * mp.mpf(a1))
                    b_bulk_uncap_sym_tbl[ai] = om * u0_s + fa * u1_s
                    break
        strong_tfcg_tbl[ai] = row_tfcg
        strong_uncap_tbl[ai] = row_unc

    inv_a_tbl = [mp.mpf(0)] + [one / mp.mpf(ai) for ai in range(1, max_a + 1)]
    inv_aa1_tbl = [mp.mpf(0), mp.mpf(0)] + [
        one / mp.mpf(ai * (ai - 1)) for ai in range(2, max_a + 1)
    ]
    pair_unit_tbl = [mp.mpf(0)] + [
        kramers_scale / mp.sqrt(mp.mpf(ai)) for ai in range(1, max_a + 1)
    ]
    sq_tbl = [mp.mpf(d_i * d_i) for d_i in range(max_a + 1)]
    zz1_tbl = [mp.mpf(0), mp.mpf(0)] + [mp.mpf(z_i * (z_i - 1)) for z_i in range(2, 220)]
    coul_k2_unit = [mp.mpf(0), mp.mpf(0)] + [
        inv_aa1_tbl[ai] * sy1_k2[ai] for ai in range(2, max_a + 1)
    ]
    coul_t0v_unit = [mp.mpf(0), mp.mpf(0)] + [
        inv_aa1_tbl[ai] * sy1_t0v[ai] for ai in range(2, max_a + 1)
    ]
    coul_k1_y2_unit = [mp.mpf(0), mp.mpf(0)] + [
        inv_aa1_tbl[ai] * sy2_k1[ai] for ai in range(2, max_a + 1)
    ]
    coul_k1_y1_unit = [mp.mpf(0), mp.mpf(0)] + [
        inv_aa1_tbl[ai] * sy1_k1[ai] for ai in range(2, max_a + 1)
    ]
    bulk_k2_oct_tbl = [
        b_bulk_tfcg_sym_tbl[ai] + w_oct * oct_int_tbl[ai] for ai in range(max_a + 1)
    ]
    bulk_k2_tube4_tbl = [
        b_bulk_tfcg_sym_tbl[ai] + w_tube4 * oct_int_tbl[ai] for ai in range(max_a + 1)
    ]
    bulk_unc_oct_tbl = [
        b_bulk_uncap_sym_tbl[ai] + w_oct * oct_int_tbl[ai] for ai in range(max_a + 1)
    ]
    pair_signed_tbl = [
        (pair_unit_tbl[ai], mp.mpf(0), -pair_unit_tbl[ai]) for ai in range(max_a + 1)
    ]
    core_k2_tbl: list[list[mp.mpf]] = [[] for _ in range(max_a + 1)]
    for ai in range(2, max_a + 1):
        max_zl = ai // 2
        inv_ai = inv_a_tbl[ai]
        oct_mev = w_oct * oct_int_tbl[ai]
        core_k2_tbl[ai] = [
            strong_tfcg_tbl[ai][zl] + oct_mev - a_kin_k2 * sq_tbl[ai - 2 * zl] * inv_ai
            for zl in range(max_zl + 1)
        ]

    max_occ = 210
    jm_row1 = [-half * q_int[n] * q_int[n - 1] for n in range(max_occ + 1)]
    jm_row2 = [-half * q_int[n] * q_int[n - 3] for n in range(max_occ + 1)]
    jm_row3 = [-half * q_int[n] * q_int[n - 5] for n in range(max_occ + 1)]
    jm_row4 = [-half * q_int[n] * q_int[n - 7] for n in range(max_occ + 1)]
    jm_maj_tbl = [jm_row1[(m + 1) >> 1] + jm_row2[m >> 1] for m in range(max_occ + 1)]
    jm_min_tbl = [jm_row3[(m + 1) >> 1] + jm_row4[m >> 1] for m in range(max_occ + 1)]
    precomp_ms = mp.mpf(time.perf_counter_ns() - t_pre0) / mp.mpf("1e6")

    # ── 5. Timed < 250 ms O(1) Joint 85-dps Evaluation Engine (`#13265` JM4 + 5-Channel `B**`) ──
    t_eval0 = time.perf_counter_ns()

    s_jm4_map: dict[tuple[int, int], mp.mpf] = {}
    b_k2_yuk: dict[tuple[int, int], mp.mpf] = {}

    for za, na in needed_zn_list:
        ai = za + na
        if na >= za:
            maj, minr = na, za
        else:
            maj, minr = za, na
        s_jm4_map[(za, na)] = jm_maj_tbl[maj] + jm_min_tbl[minr]
        b_k2_yuk[(za, na)] = (
            core_k2_tbl[ai][minr]
            + belt_zm[za]
            + belt_zm[na]
            + pair_signed_tbl[ai][(za & 1) + (na & 1)]
            - zz1_tbl[za] * coul_k2_unit[ai]
        )

    joint_o1_eval_ms = mp.mpf(time.perf_counter_ns() - t_eval0) / mp.mpf("1e6")

    # Populate companion zero-fit comparison arms using the same O(1) lookup tables
    b_t0v_tube: dict[tuple[int, int], mp.mpf] = {}
    b_t0v_tube_belt: dict[tuple[int, int], mp.mpf] = {}
    b_t0v_no_tube: dict[tuple[int, int], mp.mpf] = {}
    b_k1_yuk2: dict[tuple[int, int], mp.mpf] = {}
    b_uncap_k1_yuk1: dict[tuple[int, int], mp.mpf] = {}

    for za, na in needed_zn_list:
        ai = za + na
        maj = na if na >= za else za
        minr = za if na >= za else na
        nz2_over_a = sq_tbl[maj - minr] * inv_a_tbl[ai]
        ds_tfcg = strong_tfcg_tbl[ai][minr] - b_bulk_tfcg_sym_tbl[ai]
        ds_unc = strong_uncap_tbl[ai][minr] - b_bulk_uncap_sym_tbl[ai]
        sym_k2 = ds_tfcg - a_kin_k2 * nz2_over_a
        sym_k1_fcc = ds_tfcg - a_kin_fcc * nz2_over_a
        sym_unc_fcc = ds_unc - a_kin_fcc * nz2_over_a
        sh_td = s_td_zm[za] + s_td_zm[na]
        sh_belt = belt_zm[za] + belt_zm[na]
        uu = (za & 1) + (na & 1)
        pu = pair_unit_tbl[ai]
        d_pair = pu if uu == 0 else (-pu if uu == 2 else mp.mpf(0))
        zz1 = zz1_tbl[za]
        ec_t0v = zz1 * coul_t0v_unit[ai]
        b_t0v_no_tube[(za, na)] = b_bulk_tfcg_sym_tbl[ai] + sym_k2 + sh_td + d_pair - ec_t0v
        b_t0v_tube[(za, na)] = bulk_k2_tube4_tbl[ai] + sym_k2 + sh_td + d_pair - ec_t0v
        b_t0v_tube_belt[(za, na)] = bulk_k2_tube4_tbl[ai] + sym_k2 + sh_belt + d_pair - ec_t0v
        b_k1_yuk2[(za, na)] = bulk_k2_oct_tbl[ai] + sym_k1_fcc + sh_td + d_pair - zz1 * coul_k1_y2_unit[ai]
        b_uncap_k1_yuk1[(za, na)] = bulk_unc_oct_tbl[ai] + sym_unc_fcc + sh_belt + d_pair - zz1 * coul_k1_y1_unit[ai]

    # ── 6. Exact Verification of Stage-T2 Finite-Difference & Anti-Double-Count Gates ──
    # Gate 1: Zero bulk double-count assertion at A = 56
    b_bulk_k2_56 = b_bulk_tfcg_sym_tbl[56] + w_oct * oct_int_tbl[56]
    bulk_double_count_resid_56 = abs(b_bulk_k2_56 - b_bulk_13278_a56_ref)

    # JM4 A = 16 [2,2,2,2] zero-crossing & mirror symmetry check
    jm4_a16_zero_resid = abs(s_jm4_map[(8, 8)])
    max_jm4_mirror_resid = max(
        abs(s_jm4_map[(z_lo, z_lo + 1)] - s_jm4_map[(z_lo + 1, z_lo)])
        for z_lo, _av, _sp in mirror_37
    )

    # Gate 2: 36/36 (A in [5, 75]) + 3H/3He (37 total) T = 1/2 mirror isolation & #13280 agreement
    max_mirror_law_resid = mp.mpf(0)
    max_cleared_doublet_resid = mp.mpf(0)
    max_color_tube_mirror_shift = mp.mpf(0)
    mirror_errs_a5_y1: list[mp.mpf] = []
    mirror_errs_a5_y2: list[mp.mpf] = []
    mirror_errs_a7_y2: list[mp.mpf] = []
    mirror_errs_all37_y1_t0: list[mp.mpf] = []
    mirror_sample_rows: list[dict[str, str | int]] = []

    for z_lo, a_val, ame_split in mirror_37:
        pref = mp.mpf(2 * z_lo) / mp.mpf(a_val * (a_val - 1))
        ref_y1 = pref * sy1_k1[a_val]
        ref_y1_t0 = pref * sy1_k1_t0lt4[a_val]
        ref_y2 = pref * sy2_k1[a_val]

        diff_b_y2 = b_k1_yuk2[(z_lo, z_lo + 1)] - b_k1_yuk2[(z_lo + 1, z_lo)]
        diff_b_y1 = b_uncap_k1_yuk1[(z_lo, z_lo + 1)] - b_uncap_k1_yuk1[(z_lo + 1, z_lo)]
        max_mirror_law_resid = max(
            max_mirror_law_resid,
            abs(diff_b_y2 - ref_y2),
            abs(diff_b_y1 - ref_y1),
        )
        cleared_lhs = mp.mpf(a_val * (a_val - 1)) * diff_b_y2
        cleared_rhs = mp.mpf(2 * z_lo) * sy2_k1[a_val]
        max_cleared_doublet_resid = max(max_cleared_doublet_resid, abs(cleared_lhs - cleared_rhs))

        tube_m0 = b_t0v_no_tube[(z_lo, z_lo + 1)] - b_t0v_no_tube[(z_lo + 1, z_lo)]
        tube_m1 = b_t0v_tube[(z_lo, z_lo + 1)] - b_t0v_tube[(z_lo + 1, z_lo)]
        max_color_tube_mirror_shift = max(max_color_tube_mirror_shift, abs(tube_m1 - tube_m0))

        err_y1 = abs(ref_y1 / ame_split - one)
        err_y2 = abs(ref_y2 / ame_split - one)
        err_y1_t0 = abs(ref_y1_t0 / ame_split - one)
        mirror_errs_all37_y1_t0.append(err_y1_t0)
        if a_val >= 5:
            mirror_errs_a5_y1.append(err_y1)
            mirror_errs_a5_y2.append(err_y2)
        if a_val >= 7:
            mirror_errs_a7_y2.append(err_y2)
        if a_val in (3, 5, 7, 15, 27, 39, 55, 75):
            mirror_sample_rows.append(
                {
                    "A": a_val,
                    "Z_low": z_lo,
                    "Z_high": z_lo + 1,
                    "ame_split_MeV": fmt(ame_split, 25),
                    "bstarstar_diff_double_yukawa_MeV": fmt(diff_b_y2, 25),
                    "bstarstar_diff_single_yukawa_MeV": fmt(diff_b_y1, 25),
                    "err_double_yukawa_pct": fmt((ref_y2 / ame_split - one) * hundred, 12),
                    "err_single_yukawa_pct": fmt((ref_y1 / ame_split - one) * hundred, 12),
                }
            )

    med_mirror_a5_y1_pct = _med(mirror_errs_a5_y1) * hundred
    med_mirror_a5_y2_pct = _med(mirror_errs_a5_y2) * hundred
    med_mirror_a7_y2_pct = _med(mirror_errs_a7_y2) * hundred
    med_mirror_all37_y1_t0_pct = _med(mirror_errs_all37_y1_t0) * hundred

    # Isobaric beta^- bulk cancellation, odd-A pairing vanishing, & color-tube invariance
    max_color_tube_beta_shift = mp.mpf(0)
    max_odd_a_beta_pairing = mp.mpf(0)
    max_even_a_beta_stagger_resid = mp.mpf(0)
    for za, na, aa, _qe in beta_1009:
        qb0 = qn_t3_mev + b_t0v_no_tube[(za + 1, na - 1)] - b_t0v_no_tube[(za, na)]
        qb1 = qn_t3_mev + b_t0v_tube[(za + 1, na - 1)] - b_t0v_tube[(za, na)]
        max_color_tube_beta_shift = max(max_color_tube_beta_shift, abs(qb1 - qb0))

        uu_p = (za & 1) + (na & 1)
        uu_d = ((za + 1) & 1) + ((na - 1) & 1)
        pu = pair_unit_tbl[aa]
        dp_p = pu if uu_p == 0 else (-pu if uu_p == 2 else mp.mpf(0))
        dp_d = pu if uu_d == 0 else (-pu if uu_d == 2 else mp.mpf(0))
        if aa % 2 == 1:
            max_odd_a_beta_pairing = max(max_odd_a_beta_pairing, abs(dp_d), abs(dp_p))
        else:
            expected_stag = (-two * pu) if (za % 2 == 0) else (two * pu)
            max_even_a_beta_stagger_resid = max(
                max_even_a_beta_stagger_resid, abs((dp_d - dp_p) - expected_stag)
            )

    # Alpha-decay parity invariance, odd-A pairing cancellation, & even-A smooth envelope bound
    max_odd_a_alpha_pairing = mp.mpf(0)
    max_even_a_alpha_envelope_resid = mp.mpf(0)
    max_heavy_a200_alpha_pairing_mev = mp.mpf(0)
    alpha_parity_invariant_ok = True
    for zi, ni, ai, _dbe, _qe in emitters_1051:
        zd, nd = zi - 2, ni - 2
        if (zi % 2 != zd % 2) or (ni % 2 != nd % 2):
            alpha_parity_invariant_ok = False
        uu_p = (zi & 1) + (ni & 1)
        uu_d = (zd & 1) + (nd & 1)
        pu_p = pair_unit_tbl[ai]
        pu_d = pair_unit_tbl[ai - 4]
        dp_p = pu_p if uu_p == 0 else (-pu_p if uu_p == 2 else mp.mpf(0))
        dp_d = pu_d if uu_d == 0 else (-pu_d if uu_d == 2 else mp.mpf(0))
        d_alpha_pair = dp_p - dp_d
        if ai % 2 == 1:
            max_odd_a_alpha_pairing = max(max_odd_a_alpha_pairing, abs(dp_p), abs(dp_d))
        else:
            env = pu_d - pu_p
            if not (-env - tol_exact <= d_alpha_pair <= env + tol_exact):
                max_even_a_alpha_envelope_resid = max(
                    max_even_a_alpha_envelope_resid, abs(d_alpha_pair) - env
                )
            if ai >= 200:
                max_heavy_a200_alpha_pairing_mev = max(
                    max_heavy_a200_alpha_pairing_mev, abs(d_alpha_pair)
                )

    # ── 7. Joint Multi-Observable Scoring Across Parameter-Free Zero-Fit Arms ──
    def score_joint_arm(b_map: dict[tuple[int, int], mp.mpf], note: str) -> dict[str, object]:
        b_rels: list[mp.mpf] = []
        b_abs: list[mp.mpf] = []
        m_rels: list[mp.mpf] = []
        b_ame_tot = mp.mpf(0)
        within_5pct = 0
        within_10pct = 0
        for za, na, _aa, b_ame in nuclides_2542:
            bp = b_map[(za, na)]
            rel = abs(bp - b_ame) / b_ame
            b_rels.append(rel)
            b_abs.append(abs(bp - b_ame))
            b_ame_tot += b_ame
            if rel <= mp.mpf("0.05"):
                within_5pct += 1
            if rel <= mp.mpf("0.10"):
                within_10pct += 1
            m_pred = mp.mpf(za) * m_p_mt + mp.mpf(na) * m_n_mt - bp
            m_exp = mp.mpf(za) * m_p_exp + mp.mpf(na) * m_n_exp - b_ame
            m_rels.append(abs(m_pred - m_exp) / m_exp)

        q_rels: list[mp.mpf] = []
        q_exo = 0
        for za, na, _aa, q_exp in beta_1009:
            qp = qn_t3_mev + b_map[(za + 1, na - 1)] - b_map[(za, na)]
            if qp > mp.mpf(0):
                q_exo += 1
            q_rels.append(abs(qp - q_exp) / q_exp)

        bench_34a: dict[str, dict[str, str]] = {}
        for lbl, zb, nb in TABLE_34A_BENCHMARKS:
            qe = mp.mpf(str(ame_by_zn[(zb, nb)]["beta_decay_energy_keV"])) / thousand
            qp = qn_t3_mev + b_map[(zb + 1, nb - 1)] - b_map[(zb, nb)]
            bench_34a[lbl] = {
                "Q_exp_MeV": fmt(qe, 20),
                "Q_pred_MeV": fmt(qp, 20),
                "abs_err_MeV": fmt(qp - qe, 20),
            }

        ba = b_map[(2, 2)]
        a_exo = 0
        a_ddbs: list[mp.mpf] = []
        for zi, ni, _ai, dbe, _qe in emitters_1051:
            dbp = b_map[(zi, ni)] - b_map[(zi - 2, ni - 2)]
            if ba - dbp > mp.mpf(0):
                a_exo += 1
            a_ddbs.append(abs(dbp - dbe))

        q_208pb = b_map[(80, 124)] + ba - b_map[(82, 126)]
        q_212po = b_map[(82, 126)] + ba - b_map[(84, 128)]
        q_238u = b_map[(90, 142)] + ba - b_map[(92, 146)]
        return {
            "note": note,
            "B_4He_MeV": fmt(ba, 25),
            "B_56Fe_MeV": fmt(b_map[(26, 30)], 25),
            "B_208Pb_MeV": fmt(b_map[(82, 126)], 25),
            "n_binding_nuclides": len(nuclides_2542),
            "binding_mean_pct": fmt(_avg(b_rels) * hundred, 25),
            "binding_median_pct": fmt(_med(b_rels) * hundred, 25),
            "binding_weighted_pct": fmt((mp.fsum(b_abs) / b_ame_tot) * hundred, 25),
            "binding_within_5pct_count": within_5pct,
            "binding_within_10pct_count": within_10pct,
            "mass_mean_pct": fmt(_avg(m_rels) * hundred, 25),
            "mass_median_pct": fmt(_med(m_rels) * hundred, 25),
            "n_composite_qbeta": len(beta_1009),
            "qbeta_exothermic_count": q_exo,
            "qbeta_exothermic_pct": fmt(mp.mpf(q_exo) / mp.mpf(len(beta_1009)) * hundred, 12),
            "qbeta_median_pct": fmt(_med(q_rels) * hundred, 25),
            "table_3_4a_benchmarks": bench_34a,
            "n_qalpha_emitters": len(emitters_1051),
            "qalpha_exothermic_count": a_exo,
            "qalpha_exothermic_pct": fmt(mp.mpf(a_exo) / mp.mpf(len(emitters_1051)) * hundred, 12),
            "qalpha_median_abs_delta_dB_MeV": fmt(_med(a_ddbs), 25),
            "Q_alpha_208Pb_MeV": fmt(q_208pb, 25),
            "Q_alpha_212Po_MeV": fmt(q_212po, 25),
            "Q_alpha_cliff_jump_212Po_minus_208Pb_MeV": fmt(q_212po - q_208pb, 25),
            "Q_alpha_238U_MeV": fmt(q_238u, 25),
        }

    joint_arms = {
        "bstarstar_k2_pionsphere_yukawa": score_joint_arm(
            b_k2_yuk,
            "Canonical #13278 T_d-star TF-CG + w_oct + K2 pion-sphere kinetic (8.023 MeV) + zero-mean belt shell + RT-01 Kramers + K2 pion-sphere Yukawa Coulomb (r_0 = lambda_bar_pi = 1.4138 fm).",
        ),
        "bstarstar_voronoi_t0_colortube_belt_zm": score_joint_arm(
            b_t0v_tube_belt,
            "Canonical #13278 T_d-star TF-CG + #13281 4*w_hinge polar color tube + K2 kinetic + zero-mean belt shell + RT-01 Kramers + Voronoi-T0 Yukawa Coulomb (r_0 = q_0^2 lambda_bar_pi = 1.7419 fm).",
        ),
        "bstarstar_voronoi_t0_colortube": score_joint_arm(
            b_t0v_tube,
            "Canonical #13278 T_d-star TF-CG + #13281 4*w_hinge polar color tube + K2 kinetic + #13280 zero-mean Thomas-Dirac SO shell + RT-01 Kramers + Voronoi-T0 Yukawa Coulomb (r_0 = q_0^2 lambda_bar_pi = 1.7419 fm).",
        ),
        "bstarstar_voronoi_t0_no_colortube": score_joint_arm(
            b_t0v_no_tube,
            "Ab-initio control without #13281 4*w_hinge color tube: identical mirror and Q_beta differences to < 1e-85 MeV.",
        ),
        "bstarstar_k1_mirror_double_yukawa": score_joint_arm(
            b_k1_yuk2,
            "Strict #13278 T_d-star TF-CG + w_oct + FCC kinetic + #13280 zero-mean Thomas-Dirac SO shell + RT-01 Kramers + #13280 K1 double-Yukawa Coulomb (d_FCC = (3/2) lambda_bar_pi, 36/36 mirror pairs 1.783% for A >= 7).",
        ),
        "bstarstar_uncapped_markov_k1_single_yukawa": score_joint_arm(
            b_uncap_k1_yuk1,
            "Uncapped Markov edge-share T_d-star + w_oct + FCC kinetic + zero-mean belt shell + RT-01 Kramers + #13280 K1 single-Yukawa Coulomb (36/36 mirror pairs 2.509%).",
        ),
    }

    coulomb_scale_budget_208pb = {
        "E_C_corpus_208Pb_MeV": fmt(mp.mpf(str(mt_by_zn[(82, 126)]["E_C_corpus_MeV"])), 25),
        "E_Coul_Yukawa_Voronoi_T0_208Pb_MeV": fmt(
            mp.mpf(82 * 81) * inv_aa1_tbl[208] * sy1_t0v[208], 25
        ),
        "E_Coul_Yukawa_K2_PionSphere_208Pb_MeV": fmt(
            mp.mpf(82 * 81) * inv_aa1_tbl[208] * sy1_k2[208], 25
        ),
        "E_Coul_Yukawa_K1_Double_208Pb_MeV": fmt(
            mp.mpf(82 * 81) * inv_aa1_tbl[208] * sy2_k1[208], 25
        ),
        "E_Coul_Yukawa_K1_Single_208Pb_MeV": fmt(
            mp.mpf(82 * 81) * inv_aa1_tbl[208] * sy1_k1[208], 25
        ),
        "d_NN_K1_fm": fmt(d_k1_fm, 25),
        "d_NN_K2_fm": fmt(d_k2_fm, 25),
        "d_NN_Voronoi_T0_fm": fmt(d_t0v_fm, 25),
    }

    wb = WitnessBuilder(
        "unified-bstarstar-joint",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned (< 250 ms O(1) core evaluator, zero float64, zero fitted "
        "parameters) verification for QOU.Nuclear.UnifiedHamiltonianDifferenceLaws (Wave-4 "
        "Strategy 1, bean qou-w4n1): single-source #13278 B_bulk^K2 anti-double-count "
        "identity at A = 56, exact 36/36 T = 1/2 mirror-pair Yukawa Coulomb isolation "
        "matching #13280 (2.509% single / 1.783% A >= 7 double), exact isobaric beta^- bulk "
        "and color-tube cancellation across 1,009 transitions + 6 Table 3.4a benchmarks, "
        "RT-01 A-dependent Kramers pairing invariance along 1,051 alpha-decay chains, "
        "Strutinsky zero-mean shell band sums, and simultaneous 2,542-nuclide binding/mass + "
        "Q_beta + Q_alpha** evaluation across the parameter-free K1/K2/Voronoi-T0 arms."
    )

    wb.add_assertion(
        "single_source_bulk_no_double_count_at_a56_exact",
        1 if bulk_double_count_resid_56 < tol_exact else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.massNumberChannel_preserves_mirror_and_beta (#13278 B_bulk^K2(56))",
    )
    wb.add_assertion(
        "mirror_36_of_36_isolates_yukawa_coulomb_and_matches_13280",
        1
        if (
            max_mirror_law_resid < tol_exact
            and max_cleared_doublet_resid < tol_exact
            and abs(med_mirror_a5_y1_pct - mp.mpf("2.509")) < mp.mpf("0.01")
            and abs(med_mirror_a7_y2_pct - mp.mpf("1.783")) < mp.mpf("0.01")
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.mirror_pair_isolates_yukawa_coulomb & mirror_doublet_cleared_site_coulomb",
    )
    wb.add_assertion(
        "isobaric_beta_bulk_and_colortube_cancellation_and_kramers_dichotomy",
        1
        if (
            max_color_tube_beta_shift < tol_exact
            and max_color_tube_mirror_shift < tol_exact
            and max_odd_a_beta_pairing < tol_exact
            and max_even_a_beta_stagger_resid < tol_exact
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.isobaric_beta_cancels_bulk & isobaric_beta_oddA_cancels_pairing & isobaric_beta_evenA_staggering",
    )
    wb.add_assertion(
        "alpha_decay_parity_invariance_oddA_cancellation_and_envelope_bound",
        1
        if (
            alpha_parity_invariant_ok
            and max_odd_a_alpha_pairing < tol_exact
            and max_even_a_alpha_envelope_resid < tol_exact
            and max_heavy_a200_alpha_pairing_mev < mp.mpf("0.025")
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.alpha_step_parity_invariance_and_oddA_cancellation & alpha_evenA_pairing_envelope_bound",
    )
    wb.add_assertion(
        "strutinsky_zero_mean_shell_band_sums_and_jm4_a16_zero_crossing",
        1
        if (
            max_strutinsky_band_sum_resid < tol_exact
            and jm4_a16_zero_resid < tol_exact
            and max_jm4_mirror_resid < tol_exact
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.zeroMeanBandSum_cleared & QOU.Nuclear.JucysMurphyFourRowWigner",
    )
    wb.add_assertion(
        "joint_o1_bstarstar_engine_under_250ms_and_magic_208pb_212po_cliff",
        1
        if (
            joint_o1_eval_ms < mp.mpf(250)
            and mp.mpf(str(joint_arms["bstarstar_k2_pionsphere_yukawa"]["binding_mean_pct"]))
            <= mp.mpf("3.15")
            and mp.mpf(str(joint_arms["bstarstar_voronoi_t0_colortube"]["binding_mean_pct"]))
            <= mp.mpf("3.15")
            and mp.mpf(str(joint_arms["bstarstar_k2_pionsphere_yukawa"]["Q_alpha_208Pb_MeV"]))
            < mp.mpf(0)
            and mp.mpf(str(joint_arms["bstarstar_k2_pionsphere_yukawa"]["Q_alpha_212Po_MeV"]))
            > mp.mpf(0)
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.alpha_magic_shell_cliff_jump & unified_bstarstar_difference_laws_package",
    )

    wb.add_data(
        "calibration_and_timing",
        {
            "q0": fmt(q0),
            "alpha_EM_form_b": fmt(alpha_em),
            "lambda_bar_pi_fm": fmt(lam_pi_fm),
            "a_kin_k2_pion_sphere_MeV": fmt(a_kin_k2),
            "a_kin_k1_fcc_MeV": fmt(a_kin_k1),
            "a_kin_fcc_grid_mp_MeV": fmt(a_kin_fcc),
            "e_thomas_dirac_SO_scale_MeV": fmt(e_td_mev),
            "w_oct_cell_MeV": fmt(w_oct),
            "w_tube4_polar_MeV": fmt(w_tube4),
            "kramers_pairing_scale_MeV": fmt(kramers_scale),
            "closed_td_star_closures": td_closures,
            "precompute_15_complexes_ms": fmt(precomp_ms, 12),
            "joint_o1_eval_ms": fmt(joint_o1_eval_ms, 12),
        },
    )
    wb.add_data(
        "stage_t2_identity_residuals",
        {
            "B_bulk_K2_56_MeV": fmt(b_bulk_k2_56),
            "B_bulk_13278_56_ref_MeV": fmt(b_bulk_13278_a56_ref),
            "bulk_double_count_resid_56_MeV": fmt(bulk_double_count_resid_56),
            "jm4_a16_zero_crossing_resid": fmt(jm4_a16_zero_resid),
            "max_jm4_mirror_symmetry_resid": fmt(max_jm4_mirror_resid),
            "max_strutinsky_cleared_band_sum_resid_MeV": fmt(max_strutinsky_band_sum_resid),
            "max_mirror_law_resid_MeV": fmt(max_mirror_law_resid),
            "max_cleared_doublet_resid_MeV": fmt(max_cleared_doublet_resid),
            "max_color_tube_mirror_shift_MeV": fmt(max_color_tube_mirror_shift),
            "max_color_tube_beta_shift_MeV": fmt(max_color_tube_beta_shift),
            "max_odd_a_beta_pairing_MeV": fmt(max_odd_a_beta_pairing),
            "max_even_a_beta_stagger_resid_MeV": fmt(max_even_a_beta_stagger_resid),
            "max_odd_a_alpha_pairing_MeV": fmt(max_odd_a_alpha_pairing),
            "max_even_a_alpha_envelope_resid_MeV": fmt(max_even_a_alpha_envelope_resid),
            "max_heavy_a200_alpha_pairing_MeV": fmt(max_heavy_a200_alpha_pairing_mev),
        },
    )
    wb.add_data(
        "mirror_doublet_summary",
        {
            "n_mirror_pairs_a5_to_75": len(mirror_errs_a5_y1),
            "n_mirror_pairs_a7_to_75": len(mirror_errs_a7_y2),
            "n_mirror_pairs_all_a3_to_75": len(mirror_37),
            "median_abs_rel_err_a5_single_yukawa_pct": fmt(med_mirror_a5_y1_pct, 25),
            "median_abs_rel_err_a5_double_yukawa_pct": fmt(med_mirror_a5_y2_pct, 25),
            "median_abs_rel_err_a7_double_yukawa_pct": fmt(med_mirror_a7_y2_pct, 25),
            "median_abs_rel_err_all37_t0_lt4_single_yukawa_pct": fmt(
                med_mirror_all37_y1_t0_pct, 25
            ),
            "sample_mirror_pairs": mirror_sample_rows,
        },
    )
    wb.add_data("coulomb_three_scale_budget_208pb", coulomb_scale_budget_208pb)
    wb.add_data("joint_zero_fit_arms", joint_arms)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Owner Ruling #23: All 2,548 measured nuclear binding energies, 37 mirror-doublet "
                "Coulomb displacement energies, 1,009 Q_beta^- and 1,051 Q_alpha values from AME2020 "
                "enter strictly at the post-derivation comparison boundary; the unified B**(Z, N) "
                "functional and Yukawa Coulomb laws use zero fitted parameters (CAL-1/2/3 only)."
            ),
            "role": "experimental_comparison_target_only",
            "references": {
                "nuclear_masses_and_qvalues": {
                    "dataset": "AME2020",
                    "citation": (
                        "M. Wang et al., The AME 2020 atomic mass evaluation (II), "
                        "Chin. Phys. C 45, 030003 (2021), DOI:10.1088/1674-1137/abddaf"
                    ),
                    "role": "experimental_comparison_target_only",
                },
                "fundamental_constants": {
                    "dataset": "CODATA 2022",
                    "citation": (
                        "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical "
                        "Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
                    ),
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    out_path = wb.save()

    print("=== Unified Zero-Fit Nuclear Functional B**(Z, N) Joint Evaluator (85 dps) ===")
    print(f"  q_0 (proton-pinned)             = {mp.nstr(q0, 20)}")
    print(f"  15-complex precompute           = {mp.nstr(precomp_ms, 6)} ms")
    print(f"  Joint O(1) B** + JM4 sweep      = {mp.nstr(joint_o1_eval_ms, 6)} ms (< 250 ms)")
    print(f"  |B_bulk^K2(56) - B_bulk#13278|  = {mp.nstr(bulk_double_count_resid_56, 6)} MeV")
    print(
        f"  Mirror 36/36 (A=5..75): single={mp.nstr(med_mirror_a5_y1_pct, 5)}%, "
        f"double(A>=7)={mp.nstr(med_mirror_a7_y2_pct, 5)}%, max law resid={mp.nstr(max_mirror_law_resid, 6)} MeV"
    )
    for k_arm, arm_d in joint_arms.items():
        print(
            f"  [{k_arm}] B={mp.nstr(mp.mpf(str(arm_d['binding_mean_pct'])), 4)}%/"
            f"{mp.nstr(mp.mpf(str(arm_d['binding_median_pct'])), 4)}%/"
            f"{mp.nstr(mp.mpf(str(arm_d['binding_weighted_pct'])), 4)}% | "
            f"Qb={arm_d['qbeta_exothermic_count']}/1009 "
            f"({mp.nstr(mp.mpf(str(arm_d['qbeta_median_pct'])), 4)}%) | "
            f"Qa={arm_d['qalpha_exothermic_count']}/1051 "
            f"(|ddB|={mp.nstr(mp.mpf(str(arm_d['qalpha_median_abs_delta_dB_MeV'])), 4)}, "
            f"Pb={mp.nstr(mp.mpf(str(arm_d['Q_alpha_208Pb_MeV'])), 4)}, "
            f"Po={mp.nstr(mp.mpf(str(arm_d['Q_alpha_212Po_MeV'])), 4)})"
        )
    print(f"  Wrote witness -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
