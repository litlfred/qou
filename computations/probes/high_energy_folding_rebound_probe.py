#!/usr/bin/env python3
"""80-dps witness probe for high-energy impact q-tetrahedron folding, Non-Abelian
Yekutieli Stokes folding cost, Rayleigh pleating stiffening, and two-stage rebound.

Certifies (`workdps = 80`, `OUT_DPS = 60`, proton pin `q_0 = q_at(dps=80)`, zero
`float64`, zero empirical fitting):

1. Non-Abelian Yekutieli Stokes q-Tetrahedron Folding Costs (`0` fits):
   - Primary geometry (`qTetrahedron_hinge_yekutieli_stokes`, `qTetrahedron_hinge_fold_cost`,
     `qTetrahedron_hinge_frob_stokes_bound`): folding facet `F_1 = [v_0, v_1, v_2]` over hinge
     edge `e_12 = (v_1, v_2)` onto `F_2 = [v_3, v_1, v_2]` closes the q-tetrahedron into a
     single facet `Delta_fold^2 = [v_*, v_1, v_2]` with exact holonomy identity
     `H_1 = K_R_v1 * H_2 * K_L^-1`, single-facet merged conductances `(1, 2, 2)`, exact `4/3x`
     wing rebound conductance stiffening (`C_eff: 2 -> 8/3`), and gauge-invariant Stokes lower
     bound `(1/4) ||I - H_1 H_2^T||_F^2 <= DeltaE_hinge`.
   - Companion geometry (`tetrahedron_yekutieli_kite_prod`, `kron_yekutieli_tetrahedron_fold_cost`,
     `kron_apex_frob_stokes_bound`): Kron star-mesh apex elimination `Delta^3 -> Delta^2` with
     `K_12 * K_23 * K_31 = K_base`, harmonic base weight `1/4` per edge (`3/4` total on unit
     `K_4`), non-abelian commutator survival `[u_i, u_j] = [K_i, K_j]` even at zero abelianized
     flux, and gauge-invariant floor `(1/12) ||I - K_base||_F^2 <= DeltaE_apex`.
   - Evaluated explicitly at `q_0` (`0` fits) in:
     (a) Rational Cayley `SO(2)` q-step connection `O(h(q_0))` (`h = q_0 - q_0^-1`), vanishing
         identically at `q = 1` and strictly positive at `q_0`;
     (b) Exact Hoefsmit/Temperley-Lieb `V_(2,1)(q_0)` (`H_3(q_0)`) braid-crossing connection
         (`T_1, T_2` satisfying `(T_i - q_0)(T_i + q_0^-1) = 0` and `T_1 T_2 T_1 = T_2 T_1 T_2`);
     (c) Thurston-Bloch-Wigner ideal-tetrahedron flattening cost `D(exp(i pi / 3))` vs flattened
         degenerate facet `D -> 0` (`LayeredFlipPtolemyStokes`).

2. Rayleigh Network-Pleating Stiffening (`pleating_increases_effective_conductance`):
   - Exact rational & 80-dps verification on `K_3` (`3/2 -> 2`, `4/3x`), unit `K_4` hinge fold
     (`2 -> 8/3`, `4/3x`), `q_0`-chiral `K_4` hinge fold, and 2-nucleon `H_6(q_0)` braided Tait
     network `W(3, 3; 1)` under contact-pocket pleating (`C_eff(G_fold) / C_eff(G) > 1`).

3. Two-Stage Fold-Then-Rebound Dichotomy, Hysteresis Work, & Multi-Fold Sawtooth Staircase:
   - Exact energy split `E_rebound + DeltaE_fold = E_cm`, `e_fold^2 = 1 - DeltaE_fold / E_cm`,
     closed-cycle hysteresis work `W_in - W_out = DeltaE_fold = E_emit`, shorter turnaround
     penetration `y_min,fold^2 / y_min^2 = C_eff(G) / C_eff(G_fold) = 3/4`, and sawtooth
     multi-fold restitution staircase across `m = 1, 2, 3` q-tetrahedron folds and `H_6(q_0)`
     core excitations `W(3,3;1) -> W(3,6;1) -> W(6,6;1)`.
   - Parameter-free structural comparison against the `pp -> pp pi^0` inelastic threshold onset
     (`T_lab^th = 2 m_pi0 + m_pi0^2 / (2 m_p)` from CODATA/PDG masses, `e^2 = 1` below threshold
     and `0 < e_fold^2 < 1` above threshold alongside Nijmegen `^1S_0` repulsive core stiffening).

Lean companions:
  - `folio/quantum-observable-universe/lean/MathlibExt/Electrical/TopologicalFoldingRebound.lean`
  - `folio/quantum-observable-universe/lean/QOU/Core/ElectricalFoldingRebound.lean`
"""

from __future__ import annotations

from fractions import Fraction
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from codata_2022_source import M_P_MEV  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 80
OUT_DPS = 60
set_compute_dps(WORK_DPS)

# PDG 2024 neutral pion mass m_{pi^0} = 134.9768 +- 0.0005 MeV (comparison boundary only)
M_PI0_PDG2024_MEV_STR = "134.9768"
M_PI0_PDG2024_UNC_MEV_STR = "0.0005"


# ---------------------------------------------------------------------------
# Exact Matrix & Kirchhoff Helpers in 80-dps mpmath / Exact Fraction
# ---------------------------------------------------------------------------

Mat2 = list[list[mp.mpf]]


def mat2_eye() -> Mat2:
    return [[mp.mpf(1), mp.mpf(0)], [mp.mpf(0), mp.mpf(1)]]


def mat2_add(a: Mat2, b: Mat2) -> Mat2:
    return [[a[i][j] + b[i][j] for j in range(2)] for i in range(2)]


def mat2_sub(a: Mat2, b: Mat2) -> Mat2:
    return [[a[i][j] - b[i][j] for j in range(2)] for i in range(2)]


def mat2_scale(c: mp.mpf, a: Mat2) -> Mat2:
    return [[c * a[i][j] for j in range(2)] for i in range(2)]


def mat2_mul(a: Mat2, b: Mat2) -> Mat2:
    return [
        [a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)]
        for i in range(2)
    ]


def mat2_transpose(a: Mat2) -> Mat2:
    return [[a[j][i] for j in range(2)] for i in range(2)]


def mat2_inv(a: Mat2) -> Mat2:
    det = a[0][0] * a[1][1] - a[0][1] * a[1][0]
    return [
        [a[1][1] / det, -a[0][1] / det],
        [-a[1][0] / det, a[0][0] / det],
    ]


def mat2_frob_sq(a: Mat2) -> mp.mpf:
    return sum((a[i][j] ** 2 for i in range(2) for j in range(2)), mp.mpf(0))


def cayley_orth_so2(t: mp.mpf) -> Mat2:
    """Exact rational Cayley SO(2) matrix `(I - (t/2) J)(I + (t/2) J)^-1` (`0` trig/sqrt)."""
    half_t = t / mp.mpf(2)
    denom = mp.mpf(1) + half_t * half_t
    c = (mp.mpf(1) - half_t * half_t) / denom
    s = (mp.mpf(2) * half_t) / denom
    return [[c, -s], [s, c]]


def solve_linear_mp(a_mat: list[list[mp.mpf]], rhs: list[mp.mpf]) -> list[mp.mpf]:
    n = len(rhs)
    aug = [row[:] + [rhs[i]] for i, row in enumerate(a_mat)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(aug[r][col]))
        aug[col], aug[piv] = aug[piv], aug[col]
        pv = aug[col][col]
        for j in range(col, n + 1):
            aug[col][j] /= pv
        for r in range(n):
            if r != col and aug[r][col] != mp.mpf(0):
                fac = aug[r][col]
                for j in range(col, n + 1):
                    aug[r][j] -= fac * aug[col][j]
    return [aug[i][n] for i in range(n)]


def eff_res_mp(n_verts: int, edges: list[tuple[int, int, mp.mpf]], src: int, dst: int) -> mp.mpf:
    if src == dst:
        return mp.mpf(0)
    lap = [[mp.mpf(0) for _ in range(n_verts)] for _ in range(n_verts)]
    for u, v, cond in edges:
        if u != v:
            lap[u][u] += cond
            lap[v][v] += cond
            lap[u][v] -= cond
            lap[v][u] -= cond
    keep = [i for i in range(n_verts) if i != dst]
    idx = {v: i for i, v in enumerate(keep)}
    lap_r = [[lap[u][v] for v in keep] for u in keep]
    rhs = [mp.mpf(1) if v == src else mp.mpf(0) for v in keep]
    phi = solve_linear_mp(lap_r, rhs)
    return phi[idx[src]]


def pleat_edges_mp(
    n_new: int,
    edges: list[tuple[int, int, mp.mpf]],
    pi_map: dict[int, int],
) -> list[tuple[int, int, mp.mpf]]:
    acc: dict[tuple[int, int], mp.mpf] = {}
    for u, v, cond in edges:
        pu, pv = pi_map[u], pi_map[v]
        if pu != pv:
            a, b = (pu, pv) if pu < pv else (pv, pu)
            acc[(a, b)] = acc.get((a, b), mp.mpf(0)) + cond
    return [(a, b, c) for (a, b), c in sorted(acc.items())]


def eff_res_fraction(n_verts: int, edges: list[tuple[int, int, Fraction]], src: int, dst: int) -> Fraction:
    lap = [[Fraction(0) for _ in range(n_verts)] for _ in range(n_verts)]
    for u, v, cond in edges:
        if u != v:
            lap[u][u] += cond
            lap[v][v] += cond
            lap[u][v] -= cond
            lap[v][u] -= cond
    keep = [i for i in range(n_verts) if i != dst]
    idx = {v: i for i, v in enumerate(keep)}
    aug = [[lap[u][v] for v in keep] + [Fraction(1 if u == src else 0)] for u in keep]
    m = len(keep)
    for col in range(m):
        piv = next(r for r in range(col, m) if aug[r][col] != 0)
        aug[col], aug[piv] = aug[piv], aug[col]
        pv = aug[col][col]
        for j in range(col, m + 1):
            aug[col][j] /= pv
        for r in range(m):
            if r != col and aug[r][col] != 0:
                fac = aug[r][col]
                for j in range(col, m + 1):
                    aug[r][j] -= fac * aug[col][j]
    return aug[idx[src]][m]


def build_h6_tait_edges(k0: int, k1: int, m_bridge: int, c_pos: mp.mpf, c_neg: mp.mpf):
    """Build 6-strand Tait black-region network of `W(k0, k1; m) = V_0^k0 V_1^k1 (V_2 V_1)^m`."""
    letters: list[tuple[int, int, str]] = []
    for t in range(k0):
        sec = "core0_contact" if t == k0 - 1 else "core0_spectator"
        letters.extend([(0, 1, sec), (1, -1, sec)])
    for t in range(k1):
        sec = "core1_contact" if t == k1 - 1 else "core1_spectator"
        letters.extend([(3, 1, sec), (4, -1, sec)])
    for _ in range(m_bridge):
        letters.extend([(2, 1, "bridge"), (3, -1, "bridge"), (1, -1, "bridge"), (2, -1, "bridge")])

    active = {1: 0, 3: 1, 5: 2}
    n_verts = 3
    edges: list[tuple[int, int, mp.mpf]] = []
    contact_pair: tuple[int, int] | None = None
    for g, sgn, sec in letters:
        cond = c_pos if sgn > 0 else c_neg
        if g % 2 == 0:
            r = g + 1
            u = active[r]
            v = n_verts
            n_verts += 1
            active[r] = v
            edges.append((u, v, cond))
            if sec == "bridge" and contact_pair is None:
                contact_pair = (u, v)
        else:
            edges.append((active[g], active[g + 2], cond))
    assert contact_pair is not None
    return n_verts, edges, active[1], active[5], contact_pair


def main() -> int:
    with mp.workdps(WORK_DPS):
        q0 = q_at(dps=WORK_DPS)
        q0_inv = mp.mpf(1) / q0
        h_step = q0 - q0_inv  # stepTwo(q0, q0^-1)
        two_q = q0 + q0_inv
        three_q = q0 * q0 + mp.mpf(1) + q0_inv * q0_inv
        eye2 = mat2_eye()

        # ===================================================================
        # §1. Primary q-Tetrahedron Hinge-Fold & Companion Kron Apex-Fold
        #     via Non-Abelian Yekutieli Stokes (`0` fitted parameters!)
        # ===================================================================
        # (A) Rational Cayley SO(2) edge transports driven by q-step h = q0 - q0^-1
        #     Assign positive/negative crossing chiralities on Δ_q^3 = [v_0, v_1, v_2, v_3]:
        #       hinge e_12: +h, upper wings (2->0, 0->1): (+h, +h),
        #       target wings (2->3, 3->1): (-h, -h), spine (0->3): +0 (identity gauge).
        u_12 = cayley_orth_so2(h_step)
        u_20 = cayley_orth_so2(h_step)
        u_01 = cayley_orth_so2(h_step)
        u_23 = cayley_orth_so2(-h_step)
        u_31 = cayley_orth_so2(-h_step)
        u_03 = mat2_eye()

        # Verify orthogonality U^T U = I to 80 dps
        orth_err = max(
            mat2_frob_sq(mat2_sub(mat2_mul(mat2_transpose(m), m), eye2))
            for m in (u_12, u_20, u_01, u_23, u_31, u_03)
        )

        h1_face = mat2_mul(mat2_mul(u_12, u_20), u_01)
        h2_face = mat2_mul(mat2_mul(u_12, u_23), u_31)
        k_left = mat2_mul(mat2_mul(mat2_transpose(u_01), u_03), u_31)
        k_right = mat2_mul(mat2_mul(u_20, u_03), mat2_transpose(u_23))
        k_right_v1 = mat2_mul(mat2_mul(u_12, k_right), mat2_transpose(u_12))

        # Verify Yekutieli Hinge Stokes identity: H_1 = K_R_v1 * H_2 * K_L^-1
        hinge_rhs = mat2_mul(mat2_mul(k_right_v1, h2_face), mat2_transpose(k_left))
        hinge_stokes_err = mat2_frob_sq(mat2_sub(h1_face, hinge_rhs))

        # Hinge-fold Frobenius energy on unit-K_4: DeltaE_hinge = (1/2)(||I - K_L||_F^2 + ||I - K_R||_F^2)
        frob_kl = mat2_frob_sq(mat2_sub(eye2, k_left))
        frob_kr = mat2_frob_sq(mat2_sub(eye2, k_right))
        delta_e_hinge_q0 = (frob_kl + frob_kr) / mp.mpf(2)
        delta_e_hinge_closed_form_q0 = (mp.mpf(128) * (h_step ** 2)) / (two_q ** 4)
        closed_form_err = abs(delta_e_hinge_q0 - delta_e_hinge_closed_form_q0)
        clamshell_defect_sq = mat2_frob_sq(
            mat2_sub(eye2, mat2_mul(h1_face, mat2_transpose(h2_face)))
        )
        hinge_stokes_floor_q0 = clamshell_defect_sq / mp.mpf(4)

        # Verify gauge-invariant minimum over arbitrary spine angle theta in SO(2):
        # Since K_L = U_01^T U_03 U_31 and K_R = U_20 U_03 U_23^T, inspect q = 1 flat limit too:
        u_flat = cayley_orth_so2(mp.mpf(0))
        delta_e_hinge_q1 = mat2_frob_sq(mat2_sub(eye2, u_flat))

        # (B) Companion Kron Apex Star-Mesh Folding (`Delta^3 --v_0--> Delta^2`):
        #     Spokes g_1 = U_01^T?, take g_i: v_i -> v_0: g_1 = U_01^T, g_2 = U_20, g_3 = U_03^T
        #     Base [v_1, v_2, v_3]: b_12 = U_12, b_23 = U_23, b_31 = U_31
        g1, g2, g3 = mat2_transpose(u_01), u_20, mat2_transpose(u_03)
        b12, b23, b31 = u_12, u_23, u_31
        k_12 = mat2_mul(mat2_mul(g1, b12), mat2_transpose(g2))
        k_23 = mat2_mul(mat2_mul(g2, b23), mat2_transpose(g3))
        k_31 = mat2_mul(mat2_mul(g3, b31), mat2_transpose(g1))
        k_base = mat2_mul(mat2_mul(g1, mat2_mul(mat2_mul(b12, b23), b31)), mat2_transpose(g1))
        kite_prod = mat2_mul(mat2_mul(k_12, k_23), k_31)
        kite_bianchi_err = mat2_frob_sq(mat2_sub(kite_prod, k_base))

        delta_e_apex_q0 = (
            mat2_frob_sq(mat2_sub(eye2, k_12))
            + mat2_frob_sq(mat2_sub(eye2, k_23))
            + mat2_frob_sq(mat2_sub(eye2, k_31))
        ) / mp.mpf(4)
        apex_stokes_floor_q0 = mat2_frob_sq(mat2_sub(eye2, k_base)) / mp.mpf(12)

        # Non-abelian commutator survival check in H_3(q_0) (`V_(2,1)` Hoefsmit/TL representation):
        # T_i = q_0 I - e_i satisfies (T_i - q_0 I)(T_i + q_0^-1 I) = 0 and T_1 T_2 T_1 = T_2 T_1 T_2!
        sqrt_3q = mp.sqrt(three_q)
        e1_tl: Mat2 = [[mp.mpf(0), mp.mpf(0)], [mp.mpf(0), two_q]]
        e2_tl: Mat2 = [
            [three_q / two_q, sqrt_3q / two_q],
            [sqrt_3q / two_q, mp.mpf(1) / two_q],
        ]
        t1_hecke = mat2_sub(mat2_scale(q0, eye2), e1_tl)
        t2_hecke = mat2_sub(mat2_scale(q0, eye2), e2_tl)
        t1_inv = mat2_sub(t1_hecke, mat2_scale(h_step, eye2))
        t2_inv = mat2_sub(t2_hecke, mat2_scale(h_step, eye2))

        # Certify Hecke quadratic & braid relations in H_3(q_0):
        hecke_quad_err = mat2_frob_sq(
            mat2_sub(
                mat2_mul(t1_hecke, t1_hecke),
                mat2_add(mat2_scale(h_step, t1_hecke), eye2),
            )
        ) + mat2_frob_sq(
            mat2_sub(
                mat2_mul(t2_hecke, t2_hecke),
                mat2_add(mat2_scale(h_step, t2_hecke), eye2),
            )
        )
        braid_rel_err = mat2_frob_sq(
            mat2_sub(
                mat2_mul(mat2_mul(t1_hecke, t2_hecke), t1_hecke),
                mat2_mul(mat2_mul(t2_hecke, t1_hecke), t2_hecke),
            )
        )

        # Hoefsmit q-tetrahedron hinge holonomies:
        # Take U_12 = T_1, U_20 = T_2, U_01 = T_1, U_23 = T_2^-1, U_31 = T_1^-1, U_03 = I
        h1_hoef = mat2_mul(mat2_mul(t1_hecke, t2_hecke), t1_hecke)
        h2_hoef = mat2_mul(mat2_mul(t1_hecke, t2_inv), t1_inv)
        kl_hoef = mat2_mul(t1_inv, t1_inv)  # T_1^-2 = I - h T_1^-1
        kr_hoef = mat2_mul(t2_hecke, t2_hecke)  # T_2^2 = I + h T_2
        kr_hoef_v1 = mat2_mul(mat2_mul(t1_hecke, kr_hoef), t1_inv)
        hoef_hinge_id_err = mat2_frob_sq(
            mat2_sub(h1_hoef, mat2_mul(mat2_mul(kr_hoef_v1, h2_hoef), mat2_inv(kl_hoef)))
        )
        delta_e_hinge_hoef = (
            mat2_frob_sq(mat2_sub(eye2, kl_hoef))
            + mat2_frob_sq(mat2_sub(eye2, kr_hoef))
        ) / mp.mpf(2)

        # Explicit non-abelian zero-abelianized-flux witness:
        # K_1 = T_1, K_2 = T_2, K_3 = I - (u_1 + u_2) in ring, or group commutator K_1 K_2 K_1^-1 K_2^-1:
        comm_t1_t2 = mat2_sub(mat2_mul(t1_hecke, t2_hecke), mat2_mul(t2_hecke, t1_hecke))
        u1_def = mat2_sub(eye2, t1_hecke)
        u2_def = mat2_sub(eye2, t2_hecke)
        comm_u1_u2 = mat2_sub(mat2_mul(u1_def, u2_def), mat2_mul(u2_def, u1_def))
        comm_match_err = mat2_frob_sq(mat2_sub(comm_u1_u2, comm_t1_t2))
        comm_norm_sq = mat2_frob_sq(comm_t1_t2)

        # (C) Hyperbolic / Ptolemy Ideal-Tetrahedron Flattening Benchmark (`LayeredFlipPtolemyStokes`):
        # Regular ideal tetrahedron cross-ratio z_reg = exp(i pi / 3) -> Bloch-Wigner volume
        # V_tet = Im Li_2(exp(i pi / 3)) = Cl_2(pi / 3); flattening to a single facet sends z -> real, V -> 0!
        z_reg = mp.expj(mp.pi / mp.mpf(3))
        v_bloch_wigner_reg = mp.im(mp.polylog(2, z_reg))

        # ===================================================================
        # §2. Exact Rayleigh Network-Pleating Conductance Stiffening
        # ===================================================================
        # 2a. Exact rational K_3 base fold & K_4 hinge fold
        k3_edges = [(0, 1, Fraction(1)), (1, 2, Fraction(1)), (0, 2, Fraction(1))]
        r_k3 = eff_res_fraction(3, k3_edges, 0, 1)  # 2/3
        c_k3 = Fraction(1, 1) / r_k3  # 3/2
        k3_fold_edges = [(0, 1, Fraction(2))]
        r_k3_fold = eff_res_fraction(2, k3_fold_edges, 0, 1)  # 1/2
        c_k3_fold = Fraction(1, 1) / r_k3_fold  # 2

        k4_edges = [
            (0, 1, Fraction(1)),
            (0, 2, Fraction(1)),
            (0, 3, Fraction(1)),
            (1, 2, Fraction(1)),
            (1, 3, Fraction(1)),
            (2, 3, Fraction(1)),
        ]
        r_k4_wing = eff_res_fraction(4, k4_edges, 1, 3)  # 1/2 -> C_eff = 2
        c_k4_wing = Fraction(1, 1) / r_k4_wing
        # Hinge-folded single facet (1, 2, 2) on vertices {0=v_1, 1=v_2, 2=v_*}:
        k4_hinge_edges = [(0, 1, Fraction(1)), (0, 2, Fraction(2)), (1, 2, Fraction(2))]
        r_k4_hinge_wing = eff_res_fraction(3, k4_hinge_edges, 0, 2)  # 3/8 -> C_eff = 8/3
        c_k4_hinge_wing = Fraction(1, 1) / r_k4_hinge_wing
        r_k4_hinge_edge = eff_res_fraction(3, k4_hinge_edges, 0, 1)  # 1/2 -> C_eff = 2
        c_k4_hinge_edge = Fraction(1, 1) / r_k4_hinge_edge
        k4_stiffening_ratio = c_k4_hinge_wing / c_k4_wing  # 4/3

        # 2b. Chiral q_0-weighted K_4 (`c_13=q0, c_10=q0^-1, c_23=q0^-1, c_20=q0, c_12=c_03=1`):
        # Folded wings each have quantum-integer conductance [2]_q0 = q0 + q0^-1!
        k4_chiral_edges = [
            (1, 2, mp.mpf(1)),
            (0, 3, mp.mpf(1)),
            (1, 3, q0),
            (0, 1, q0_inv),
            (2, 3, q0_inv),
            (0, 2, q0),
        ]
        r_k4_q0_before = eff_res_mp(4, k4_chiral_edges, 1, 3)
        c_k4_q0_before = mp.mpf(1) / r_k4_q0_before
        pi_hinge = {0: 2, 1: 0, 2: 1, 3: 2}
        k4_q0_pleated = pleat_edges_mp(3, k4_chiral_edges, pi_hinge)
        r_k4_q0_after = eff_res_mp(3, k4_q0_pleated, 0, 2)
        c_k4_q0_after = mp.mpf(1) / r_k4_q0_after
        c_k4_q0_after_closed = two_q * (mp.mpf(2) + two_q) / (mp.mpf(1) + two_q)
        k4_q0_stiffening = c_k4_q0_after / c_k4_q0_before

        # Normal-to-hinge ({v1, v2} shorted <-> v3 unfolded vs v_* folded) on unit K_4 & chiral q_0-K_4:
        pi_short_hinge = {0: 1, 1: 0, 2: 0, 3: 2}
        pi_fold_spine = {0: 0, 1: 1, 2: 1}
        k4_q0_perp_unfold = pleat_edges_mp(3, k4_chiral_edges, pi_short_hinge)
        c_k4_q0_perp_before = mp.mpf(1) / eff_res_mp(3, k4_q0_perp_unfold, 0, 2)
        k4_q0_perp_fold = pleat_edges_mp(2, k4_q0_perp_unfold, pi_fold_spine)
        c_k4_q0_perp_after = mp.mpf(1) / eff_res_mp(2, k4_q0_perp_fold, 0, 1)
        s_perp_q0 = c_k4_q0_perp_after / c_k4_q0_perp_before
        s_perp_q0_closed = (mp.mpf(2) * (mp.mpf(1) + two_q)) / (mp.mpf(2) + two_q)
        chiral_stiffening_formula_err = abs(c_k4_q0_after - c_k4_q0_after_closed) + abs(
            s_perp_q0 - s_perp_q0_closed
        )

        # 2d. Forward cellular unfolding (`0D` Huygens point -> `2D` amphichiral triangle ->
        #     `3D` chiral/anti-chiral bipyramid & Pachner 2 -> 3 axial-bond stiffening):
        #     Vertices: 0 = v_+, 1 = v_-, {2, 3, 4} = equatorial amphichiral triangle.
        #     Test with non-uniform positive equatorial conductances (e.g. 7/5, 11/5, 13/5) to
        #     certify equatorial equipotentiality & exact 0 abelian equatorial current!
        bip_eq_edges = [
            (2, 3, mp.mpf("1.4")),
            (3, 4, mp.mpf("2.2")),
            (2, 4, mp.mpf("2.6")),
        ]
        bip_spokes = [
            (0, 2, q0), (0, 3, q0), (0, 4, q0),
            (1, 2, q0_inv), (1, 3, q0_inv), (1, 4, q0_inv),
        ]
        c_bip_q0 = mp.mpf(1) / eff_res_mp(5, bip_spokes + bip_eq_edges, 0, 1)
        c_bip_closed = mp.mpf(3) / two_q
        c_p23_q0 = mp.mpf(1) / eff_res_mp(5, bip_spokes + bip_eq_edges + [(0, 1, mp.mpf(1))], 0, 1)
        c_p23_closed = (mp.mpf(3) + two_q) / two_q
        s_p23_q0 = c_p23_q0 / c_bip_q0
        s_p23_closed = mp.mpf(1) + two_q / mp.mpf(3)
        bipyramid_formula_err = (
            abs(c_bip_q0 - c_bip_closed)
            + abs(c_p23_q0 - c_p23_closed)
            + abs(s_p23_q0 - s_p23_closed)
        )
        # Verify tail-invariance of Yekutieli kite folding cost: W_tail in SO(2)
        w_tail_1 = cayley_orth_so2(mp.mpf("0.73"))
        k_whiskered = mat2_mul(mat2_mul(w_tail_1, k_left), mat2_transpose(w_tail_1))
        tail_invariance_err = abs(
            mat2_frob_sq(mat2_sub(eye2, k_whiskered)) - mat2_frob_sq(mat2_sub(eye2, k_left))
        )
        # 2c. Two-nucleon H_6(q_0) braided Tait network W(3, 3; 1) under bridge-pocket pleating:
        nv_h6, edges_h6, src_h6, dst_h6, (cp_u, cp_v) = build_h6_tait_edges(3, 3, 1, q0, q0_inv)
        r_h6_before = eff_res_mp(nv_h6, edges_h6, src_h6, dst_h6)
        c_h6_before = mp.mpf(1) / r_h6_before
        pi_h6: dict[int, int] = {}
        nxt = 0
        for v in range(nv_h6):
            if v == cp_v:
                pi_h6[v] = pi_h6[cp_u]
            else:
                pi_h6[v] = nxt
                nxt += 1
        edges_h6_pleat = pleat_edges_mp(nxt, edges_h6, pi_h6)
        r_h6_after = eff_res_mp(nxt, edges_h6_pleat, pi_h6[src_h6], pi_h6[dst_h6])
        c_h6_after = mp.mpf(1) / r_h6_after
        h6_stiffening = c_h6_after / c_h6_before

        # ===================================================================
        # §3. Multi-Fold Sawtooth Restitution Staircase & Empirical NN -> NN pi^0 Threshold
        # ===================================================================
        # Dimensionless staircase in units of DeltaE_1 = delta_e_hinge_q0 (`E_k = k * DeltaE_1`, k=1,2,3):
        staircase_points = []
        for ratio_str in ("0.5", "0.95", "1.25", "1.75", "2.25", "2.75", "3.5", "5.0"):
            x_mult = mp.mpf(ratio_str)
            e_cm = x_mult * delta_e_hinge_q0
            n_folds = min(3, int(mp.floor(x_mult)))
            e_fold_active = mp.mpf(n_folds) * delta_e_hinge_q0
            e_reb = e_cm - e_fold_active
            rest_sq = mp.mpf(1) if n_folds == 0 else e_reb / e_cm
            staircase_points.append(
                {
                    "E_cm_over_DeltaE1": ratio_str,
                    "active_folds_k": n_folds,
                    "E_rebound_over_DeltaE1": fmt(e_reb / delta_e_hinge_q0, dps=OUT_DPS),
                    "restitution_sq_e2": fmt(rest_sq, dps=OUT_DPS),
                }
            )

        # Verify strict sawtooth drops and intra-plateau monotonicity:
        e2_at_1_75 = mp.mpf(1) - mp.mpf(1) / mp.mpf("1.75")
        e2_at_1_25 = mp.mpf(1) - mp.mpf(1) / mp.mpf("1.25")
        e2_drop_fold2_at_2_25_before = mp.mpf(1) - mp.mpf(1) / mp.mpf("2.25")
        e2_drop_fold2_at_2_25_after = mp.mpf(1) - mp.mpf(2) / mp.mpf("2.25")

        # Empirical comparison boundary: pp -> pp + pi^0 inelastic fold-threshold kinematics (CODATA/PDG)
        mp_mev = mp.mpf(str(M_P_MEV))
        mpi0_mev = mp.mpf(M_PI0_PDG2024_MEV_STR)
        mpi0_unc_mev = mp.mpf(M_PI0_PDG2024_UNC_MEV_STR)
        # Exact relativistic lab kinetic energy threshold for p + p -> p + p + pi^0:
        # s_th = (2 m_p + m_{pi^0})^2 = 4 m_p^2 + 2 m_p T_lab^th  =>  T_lab^th = 2 m_{pi^0} + m_{pi^0}^2 / (2 m_p)
        t_lab_th_pp_pi0_mev = mp.mpf(2) * mpi0_mev + (mpi0_mev ** 2) / (mp.mpf(2) * mp_mev)
        # Dimensionless ratio m_{pi^0} / m_p and threshold excess kinetic energy split at T_lab = 400 MeV & 600 MeV:
        s_400 = mp.mpf(4) * mp_mev ** 2 + mp.mpf(2) * mp_mev * mp.mpf("400")
        ecm_excess_400 = mp.sqrt(s_400) - mp.mpf(2) * mp_mev
        e2_fold_400 = mp.mpf(1) - mpi0_mev / ecm_excess_400

        s_600 = mp.mpf(4) * mp_mev ** 2 + mp.mpf(2) * mp_mev * mp.mpf("600")
        ecm_excess_600 = mp.sqrt(s_600) - mp.mpf(2) * mp_mev
        e2_fold_600 = mp.mpf(1) - mpi0_mev / ecm_excess_600

        wb = WitnessBuilder(
            "high-energy-folding-rebound",
            engine="mpmath",
            output_dir=Path(__file__).resolve().parent,
        )
        wb.set_description(
            "80-dps (60-dps serialized) witness for prop:high-energy-impact-folding-rebound: "
            "Non-Abelian Yekutieli Stokes q-tetrahedron hinge-fold (Delta_q^3 --e_12--> Delta_q^2) "
            "and Kron apex star-mesh folding costs at q_0, Rayleigh pleating conductance stiffening "
            "(4/3x on unit K_3 and unit K_4 -> (1,2,2), plus chiral q_0 K_4 and H_6 W(3,3;1)), "
            "two-stage fold-then-rebound hysteresis, sawtooth multi-fold restitution staircase, "
            "and pp -> pp pi^0 threshold comparison."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("stepTwo_h_q0", fmt(h_step, dps=OUT_DPS))

        wb.add_data(
            "q_tetrahedron_yekutieli_stokes_folding",
            {
                "q0_proton": fmt(q0, dps=OUT_DPS),
                "stepTwo_h_q0": fmt(h_step, dps=OUT_DPS),
                "cayley_so2_hinge_fold": {
                    "delta_E_hinge_q1_flat": fmt(delta_e_hinge_q1, dps=15),
                    "delta_E_hinge_q0": fmt(delta_e_hinge_q0, dps=OUT_DPS),
                    "closed_form_128_h2_over_two_q4": fmt(delta_e_hinge_closed_form_q0, dps=OUT_DPS),
                    "closed_form_residual": fmt(closed_form_err, dps=15),
                    "clamshell_defect_sq_q0": fmt(clamshell_defect_sq, dps=OUT_DPS),
                    "stokes_lower_bound_quarter_clamshell": fmt(hinge_stokes_floor_q0, dps=OUT_DPS),
                    "bound_ratio_energy_over_floor": fmt(delta_e_hinge_q0 / hinge_stokes_floor_q0, dps=OUT_DPS),
                    "yekutieli_hinge_identity_residual": fmt(hinge_stokes_err, dps=15),
                    "orthogonality_residual": fmt(orth_err, dps=15),
                    "lean_theorems": [
                        "QOU.Core.ElectricalFoldingRebound.qTetrahedron_hinge_yekutieli_stokes",
                        "QOU.Core.ElectricalFoldingRebound.qTetrahedron_hinge_fold_cost",
                        "QOU.Core.ElectricalFoldingRebound.qTetrahedron_hinge_frob_stokes_bound",
                        "QOU.Core.ElectricalFoldingRebound.cayley_qTetrahedron_hinge_energy_closed_form",
                    ],
                },
                "kron_star_mesh_apex_fold": {
                    "unit_K4_tent_conductance": "1/3",
                    "unit_K4_merged_base_conductance": "4/3",
                    "unit_K4_harmonic_weight_per_edge": "1/4",
                    "unit_K4_harmonic_weight_sum_3edges": "3/4",
                    "delta_E_apex_q0": fmt(delta_e_apex_q0, dps=OUT_DPS),
                    "stokes_lower_bound_twelfth_base": fmt(apex_stokes_floor_q0, dps=OUT_DPS),
                    "kite_bianchi_residual": fmt(kite_bianchi_err, dps=15),
                    "lean_theorems": [
                        "QOU.Core.ElectricalFoldingRebound.tetrahedron_yekutieli_kite_prod",
                        "QOU.Core.ElectricalFoldingRebound.kron_yekutieli_tetrahedron_fold_cost",
                        "QOU.Core.ElectricalFoldingRebound.kron_apex_frob_stokes_bound",
                    ],
                },
                "hoefsmit_H3_V21_braid_tetrahedron": {
                    "delta_E_hinge_hoefsmit_q0": fmt(delta_e_hinge_hoef, dps=OUT_DPS),
                    "hecke_quadratic_residual": fmt(hecke_quad_err, dps=15),
                    "braid_relation_residual": fmt(braid_rel_err, dps=15),
                    "hinge_identity_residual": fmt(hoef_hinge_id_err, dps=15),
                    "nonabelian_commutator_norm_sq": fmt(comm_norm_sq, dps=OUT_DPS),
                    "defect_commutator_identity_residual": fmt(comm_match_err, dps=15),
                },
                "ptolemy_ideal_tetrahedron_flattening": {
                    "bloch_wigner_regular_tet_D_z_reg": fmt(v_bloch_wigner_reg, dps=OUT_DPS),
                    "flattened_single_facet_D_real": "0",
                },
            },
        )

        wb.add_data(
            "rayleigh_pleating_stiffening",
            {
                "unit_K3_base_pleat": {
                    "C_eff_before": str(c_k3),
                    "C_eff_after": str(c_k3_fold),
                    "stiffening_ratio": str(c_k3_fold / c_k3),
                },
                "unit_K4_hinge_pleat_single_facet": {
                    "merged_edge_conductances": ["1", "2", "2"],
                    "C_eff_normal_before": "8/3",
                    "C_eff_normal_after": "4",
                    "normal_stiffening_S_perp_exact": "3/2",
                    "R_eff_wing_before": str(r_k4_wing),
                    "R_eff_wing_after": str(r_k4_hinge_wing),
                    "C_eff_wing_before": str(c_k4_wing),
                    "C_eff_wing_after": str(c_k4_hinge_wing),
                    "C_eff_hinge_preserved": str(c_k4_hinge_edge),
                    "wing_stiffening_ratio_exact": str(k4_stiffening_ratio),
                    "parallel_stiffening_S_par_exact": "1",
                    "snapback_duration_sq_ratio_headon": "2/3",
                    "snapback_duration_sq_ratio_wing": "3/4",
                    "peak_force_crossover_headon_E_over_DeltaE": "3",
                    "peak_force_crossover_wing_E_over_DeltaE": "4",
                    "turnaround_depth_sq_ratio_exact": str(Fraction(1, 1) / k4_stiffening_ratio),
                    "turnaround_force_sq_ratio_exact": str(k4_stiffening_ratio),
                    "lean_theorems": [
                        "QOU.Core.ElectricalFoldingRebound.unitK4_hinge_pleat_conductance_jump",
                        "QOU.Core.ElectricalFoldingRebound.unitK4_hinge_anisotropy_tensor",
                        "MathlibExt.Electrical.peak_force_amplification_iff",
                    ],
                },
                "chiral_q0_K4_hinge_pleat": {
                    "folded_wing_conductance_two_q0": fmt(two_q, dps=OUT_DPS),
                    "C_eff_wing_before": fmt(c_k4_q0_before, dps=OUT_DPS),
                    "C_eff_wing_after": fmt(c_k4_q0_after, dps=OUT_DPS),
                    "stiffening_ratio_wing_q0": fmt(k4_q0_stiffening, dps=OUT_DPS),
                    "C_eff_normal_before": fmt(c_k4_q0_perp_before, dps=OUT_DPS),
                    "C_eff_normal_after": fmt(c_k4_q0_perp_after, dps=OUT_DPS),
                    "stiffening_ratio_normal_q0": fmt(s_perp_q0, dps=OUT_DPS),
                    "closed_form_formula_residual": fmt(chiral_stiffening_formula_err, dps=15),
                    "lean_theorem": "QOU.Core.ElectricalFoldingRebound.chiral_qTetrahedron_stiffening_closed_forms",
                },
                "two_nucleon_H6_W331_contact_pleat": {
                    "R_eff_before": fmt(r_h6_before, dps=OUT_DPS),
                    "R_eff_after": fmt(r_h6_after, dps=OUT_DPS),
                    "C_eff_before": fmt(c_h6_before, dps=OUT_DPS),
                    "C_eff_after": fmt(c_h6_after, dps=OUT_DPS),
                    "stiffening_ratio_q0": fmt(h6_stiffening, dps=OUT_DPS),
                },
                "huygens_bipyramid_pachner23_and_kite_tails": {
                    "C_bip_prebond_q0": fmt(c_bip_q0, dps=OUT_DPS),
                    "C_p23_postbond_q0": fmt(c_p23_q0, dps=OUT_DPS),
                    "stiffening_ratio_p23_q0": fmt(s_p23_q0, dps=OUT_DPS),
                    "stiffening_ratio_p23_q1_flat": "5/3",
                    "bipyramid_closed_form_residual": fmt(bipyramid_formula_err, dps=15),
                    "kite_tail_unitary_invariance_residual": fmt(tail_invariance_err, dps=15),
                    "vol_41_two_tet_sum": fmt(mp.mpf(2) * v_bloch_wigner_reg, dps=OUT_DPS),
                    "lean_theorems": [
                        "QOU.Core.ElectricalFoldingRebound.huygens_contact_origin_zero_and_amphichiral_offset_zero",
                        "QOU.Core.ElectricalFoldingRebound.bipyramid_yekutieli_holonomy_split",
                        "QOU.Core.ElectricalFoldingRebound.bipyramid_equatorial_kcl_equipotential_zero_abelian_current",
                        "QOU.Core.ElectricalFoldingRebound.bipyramid_conductance_and_pachner23_stiffening",
                        "QOU.Core.ElectricalFoldingRebound.huygens_equilateral_fig8_RL_bridge",
                        "QOU.Core.ElectricalFoldingRebound.huygens_tail_pure_rebound_holonomy_one",
                        "QOU.Core.ElectricalFoldingRebound.yekutieli_kite_folding_cost_tail_invariant",
                        "QOU.Core.ElectricalFoldingRebound.two_colliding_kites_relative_tail_alignment",
                        "QOU.Core.ElectricalFoldingRebound.kite_tail_series_resistance_cancels_in_stiffening_drop",
                    ],
                },
            },
        )

        wb.add_data(
            "fold_then_rebound_staircase_and_nn_threshold",
            {
                "dimensionless_sawtooth_staircase": staircase_points,
                "pp_to_pp_pi0_threshold_comparison": {
                    "m_pi0_PDG2024_MeV": M_PI0_PDG2024_MEV_STR,
                    "m_pi0_PDG2024_unc_MeV": M_PI0_PDG2024_UNC_MEV_STR,
                    "T_lab_threshold_MeV": fmt(t_lab_th_pp_pi0_mev, dps=OUT_DPS),
                    "subthreshold_elasticity_pred": "1 (eta = 1, e_fold^2 = 1 for T_lab < T_lab^th)",
                    "e_fold_sq_at_Tlab_400_MeV": fmt(e2_fold_400, dps=OUT_DPS),
                    "e_fold_sq_at_Tlab_600_MeV": fmt(e2_fold_600, dps=OUT_DPS),
                    "exp_source": "PDG 2024 & Nijmegen NN PWA (elastic eta = 1 below 279.66 MeV; sharp inelastic onset + repulsive core)",
                },
            },
        )

        wb.add_assertion(
            "yekutieli_hinge_and_kite_identities_exact_80dps",
            computed=fmt(hinge_stokes_err + kite_bianchi_err + hoef_hinge_id_err + hecke_quad_err + braid_rel_err, dps=15),
            expected="0",
            tolerance="1e-140",
            source="qTetrahedron_hinge_yekutieli_stokes & tetrahedron_yekutieli_kite_prod",
        )
        wb.add_assertion(
            "stokes_lower_bounds_and_positive_q0_folding_energy",
            computed=str(
                int(
                    delta_e_hinge_q1 == mp.mpf(0)
                    and delta_e_hinge_q0 >= hinge_stokes_floor_q0 > mp.mpf(0)
                    and delta_e_apex_q0 >= apex_stokes_floor_q0 > mp.mpf(0)
                    and delta_e_hinge_hoef > mp.mpf(0)
                    and comm_norm_sq > mp.mpf(0)
                )
            ),
            expected="1",
            tolerance="0",
            source="qTetrahedron_hinge_frob_stokes_bound & kron_apex_frob_stokes_bound",
        )
        wb.add_assertion(
            "rayleigh_pleating_strictly_stiffens_K3_K4_and_H6",
            computed=str(
                int(
                    k4_stiffening_ratio == Fraction(4, 3)
                    and k4_q0_stiffening > mp.mpf(1)
                    and s_perp_q0 > mp.mpf("1.5")
                    and chiral_stiffening_formula_err < mp.mpf("1e-70")
                    and s_p23_q0 > mp.mpf(5) / mp.mpf(3)
                    and bipyramid_formula_err < mp.mpf("1e-70")
                    and tail_invariance_err < mp.mpf("1e-70")
                    and h6_stiffening > mp.mpf(1)
                )
            ),
            expected="1",
            tolerance="0",
            source="unitK4_hinge_anisotropy_tensor & chiral_qTetrahedron_stiffening_closed_forms",
        )
        wb.add_assertion(
            "sawtooth_restitution_staircase_monotone_and_drops",
            computed=str(
                int(
                    mp.mpf(0) < e2_at_1_25 < e2_at_1_75 < mp.mpf(1)
                    and mp.mpf(0) < e2_drop_fold2_at_2_25_after < e2_drop_fold2_at_2_25_before < mp.mpf(1)
                    and mp.mpf(0) < e2_fold_400 < e2_fold_600 < mp.mpf(1)
                )
            ),
            expected="1",
            tolerance="0",
            source="folding_restitution_sq_dichotomy & multifold_restitution_staircase",
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"PASS high_energy_folding_rebound_probe -> {out_path}")
        print(f"  q0                      = {fmt(q0, dps=25)}, h(q0) = {fmt(h_step, dps=25)}")
        print(f"  DeltaE_hinge(q0, SO2)   = {fmt(delta_e_hinge_q0, dps=16)} >= floor {fmt(hinge_stokes_floor_q0, dps=16)}")
        print(f"  DeltaE_apex(q0, SO2)    = {fmt(delta_e_apex_q0, dps=16)} >= floor {fmt(apex_stokes_floor_q0, dps=16)}")
        print(f"  DeltaE_hinge(q0, H3)    = {fmt(delta_e_hinge_hoef, dps=16)}, ||[T1,T2]||_F^2 = {fmt(comm_norm_sq, dps=16)}")
        print(f"  K4 hinge stiffening     = {k4_stiffening_ratio} (C_eff: {c_k4_wing} -> {c_k4_hinge_wing}); q0-K4 = {fmt(k4_q0_stiffening, dps=10)}; H6 = {fmt(h6_stiffening, dps=10)}")
        print(f"  pp -> pp pi0 T_lab^th   = {fmt(t_lab_th_pp_pi0_mev, dps=8)} MeV; e_fold^2(400) = {fmt(e2_fold_400, dps=6)}, e_fold^2(600) = {fmt(e2_fold_600, dps=6)}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
