#!/usr/bin/env python3
"""Zero-fit 3D q-tetrahedral electrical-Stokes simplicial binding probe across A = 2..270 (AME2020).

Supersedes and benchmarks the legacy 1D sorted chain proxy `p..p n..n`
(`computations/mass_table_comprehensive.py:547, 624-626`, `-68.62%` mean error across 2,542
measured AME2020 nuclides) against a deterministic, parameter-free 3D FCC / q-tetrahedral
close-packed simplicial complex K_3D(Z, N) (`free_parameters = 0`, `0` float64, 85-dps mpmath).

Refs:
  - Child Bean I: `qou-clkh` (parent epic `qou-ijm3`, milestone `qou-0uga`)
  - Lean companion: `folio/quantum-observable-universe/lean/QOU/Nuclear/ThreeDimTetrahedralVsOneDimChainSaturation.lean`
  - Upstream theorems & witnesses (`0` fitted Weizsacker constants):
    1. `#10827` (`QOU.MassTheory.MTower.SpectralLoopCurrentBridge`): activated (`k >= 1`)
       Byers-Yang holonomy loop-current cubic spectral-pole multiplier
       `q_0 * M_1(q_0^{-1}) = (1 + q_0) / hbar_q^3` (`hbar_q = 1 - q_0^{-1}`).
    2. `#10804` (`whole_nucleus_weight_state_probe.py`): exact 6-strand fundamental slot-1
       quantum-6j recoupling bond drop `B_1^{Markov}(K_2; q_0)` on `V^3` Borromean nucleons
       (recomputed directly at 85 dps in ~10 ms and cross-checked against `#10804`), giving
       the strict `(m_e, q_0)` pair energy unit `b_pair = m_e * q_0 * M_1(q_0^{-1}) * B_1^{Markov}(K_2)`
       and isospin `T_z = +-1` vs `T_z = 0` suppression `w_like / w_pn = B_1^{weight}(nn) / B_1^{weight}(pn)`.
    3. `FaceWeightQ6j` / `f3c_qtet_angles` (`tan_sq_eq_pivot_product`): Jones-Wenzl q-tetrahedron
       Kenyon conductance ratio `rho_Q1 = cot(alpha_2) / cot(alpha_1) = sqrt([2]_q [3]_q / [4]_q)`
       on mixed-isospin Yekutieli 2-facets (`w_2 = rho_Q1 * b_pair`) and Pauli-singlet `2p + 2n`
       q-tetrahedra (`w_3 = rho_Q1^2 * b_pair`), together with the Turaev-Viro theta-net gluing
       weight `eta_TV = [2]_q^2 / ([3]_q^2 [4]_q)` across shared 2-vertex hinges between adjacent
       `2p + 2n` unit-cube tetrahedra, under 3-quark-strand port sharing `cap_v = min(1, 3 / deg(v))`
       (`ToricConicOpt.FusionResonance.nTait`).
    4. `#10822` (`collision_open_issues_canonical_rho_gamow_probe.py`) & `#9665/#9699`: Form-B
       `alpha_EM(q_0)`, Jackson-lattice `0s` Hahn-Exton q-Hankel shape factor `f_s(q_0)`, and
       derived beta-gap nuclear radius `D_beta(q_0, M_p / m_e)` (with Casimir `h^2 C` arm reported
       side-by-side), summed over all `Z(Z-1)/2` proton pairs via exact 3D FCC `d_NN / r_{ij}`
       inverse Euclidean distances.
    5. `QOU.MassTheory.MTower.Cushion`: exact 85-dps Cholesky Kirchhoff Cushion resistance drop
       `Delta R_Kirchhoff(K_3D) = (alpha_SM / beta_SM) * (A - Tr((I_A + beta_SM * L_A)^{-1}))`
       evaluating passive 1-skeleton current rerouting alongside non-abelian simplicial holonomy.

Empirical `AME2020` binding energies enter strictly at the post-derivation comparison boundary.
"""
from __future__ import annotations

import argparse
from functools import lru_cache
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

import mpmath as mp  # noqa: E402
from codata_2022_source import M_E_MEV, M_P_MEV  # noqa: E402
from coulomb_shape_factor_qbessel_probe import (  # noqa: E402
    hahn_exton_on_lattice,
    shell_f,
)
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

WORK_DPS = 85
SER_DPS = 60
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS


def fmt(x: mp.mpf, digits: int = SER_DPS) -> str:
    return mp.nstr(x, digits)


def fmt_pct(x: mp.mpf, digits: int = 4) -> str:
    sign = "+" if x >= 0 else ""
    return f"{sign}{mp.nstr(x * mp.mpf(100), digits)}%"


# ---------------------------------------------------------------------------
# §1. Direct 85-dps Quantum-6j Slot-1 K_2 Evaluator (n = 6 strands, < 15 ms)
# ---------------------------------------------------------------------------
def compute_k2_slot1_invariants_85dps(q: mp.mpf) -> dict[str, mp.mpf]:
    """Compute exact 85-dps Cell-G K_2 & A=2 slot-1 invariants directly from quantum-6j recoupling."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    h = q - one / q

    @lru_cache(maxsize=None)
    def qint(m: int) -> mp.mpf:
        return (q**m - q ** (-m)) / h

    @lru_cache(maxsize=None)
    def qfact(m: int) -> mp.mpf:
        out = one
        for i in range(1, m + 1):
            out *= qint(i)
        return out

    def _tri(a: int, b: int, c: int) -> bool:
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

    def _delta(a: int, b: int, c: int) -> mp.mpf:
        return mp.sqrt(
            qfact((a + b - c) // 2)
            * qfact((a - b + c) // 2)
            * qfact((-a + b + c) // 2)
            / qfact((a + b + c) // 2 + 1)
        )

    @lru_cache(maxsize=None)
    def sixj(j1: int, j2: int, j3: int, j4: int, j5: int, j6: int) -> mp.mpf:
        if not (
            _tri(j1, j2, j3)
            and _tri(j1, j5, j6)
            and _tri(j4, j2, j6)
            and _tri(j4, j5, j3)
        ):
            return mp.mpf(0)
        a1 = (j1 + j2 + j3) // 2
        a2 = (j1 + j5 + j6) // 2
        a3 = (j4 + j2 + j6) // 2
        a4 = (j4 + j5 + j3) // 2
        b1 = (j1 + j2 + j4 + j5) // 2
        b2 = (j2 + j3 + j5 + j6) // 2
        b3 = (j3 + j1 + j6 + j4) // 2
        s = mp.mpf(0)
        for t in range(max(a1, a2, a3, a4), min(b1, b2, b3) + 1):
            term = qfact(t + 1) / (
                qfact(t - a1)
                * qfact(t - a2)
                * qfact(t - a3)
                * qfact(t - a4)
                * qfact(b1 - t)
                * qfact(b2 - t)
                * qfact(b3 - t)
            )
            s += -term if t % 2 else term
        return (
            _delta(j1, j2, j3)
            * _delta(j1, j5, j6)
            * _delta(j4, j2, j6)
            * _delta(j4, j5, j3)
            * s
        )

    def lam1(c: int, sign: int) -> mp.mpf:
        v = q ** (mp.mpf(c * (c + 2)) / mp.mpf(4))
        if ((2 - c) // 2) % 2:
            v = -v
        return v if sign == 1 else one / v

    @lru_cache(maxsize=None)
    def paths1(n: int) -> dict[int, list[tuple[int, ...]]]:
        ps: list[tuple[int, ...]] = [(1,)]
        for _ in range(n - 1):
            ps = [
                p + (j,)
                for p in ps
                for j in range(abs(p[-1] - 1), p[-1] + 2, 2)
            ]
        out: dict[int, list[tuple[int, ...]]] = {}
        for p in ps:
            out.setdefault(p[-1], []).append(p)
        return out

    @lru_cache(maxsize=None)
    def op_mat(n: int, g: int, sign: int, j_tot: int) -> list[list[mp.mpf]]:
        plist = paths1(n)[j_tot]
        d = len(plist)
        idx = {p: i for i, p in enumerate(plist)}
        mat = [[mp.mpf(0) for _ in range(d)] for _ in range(d)]
        if g == 0:
            for i, p in enumerate(plist):
                mat[i][i] = lam1(p[1], sign)
        else:
            for i, p in enumerate(plist):
                a, e, jr = p[g - 1], p[g], p[g + 1]
                for e2 in range(abs(a - 1), a + 2, 2):
                    if not _tri(e2, 1, jr):
                        continue
                    p2 = p[:g] + (e2,) + p[g + 1 :]
                    if p2 not in idx:
                        continue
                    val = mp.mpf(0)
                    for c in (0, 2):
                        if not _tri(a, c, jr):
                            continue
                        ph = -one if ((a + 2 + jr) // 2) % 2 else one
                        u1 = ph * mp.sqrt(qint(e2 + 1) * qint(c + 1)) * sixj(a, 1, e2, 1, jr, c)
                        u0 = ph * mp.sqrt(qint(e + 1) * qint(c + 1)) * sixj(a, 1, e, 1, jr, c)
                        val += u1 * lam1(c, sign) * u0
                    mat[idx[p2]][i] = val
        return mat

    kp = (qint(3) * lam1(2, 1) + qint(1) * lam1(0, 1)) / qint(2)
    km = (qint(3) * lam1(2, -1) + qint(1) * lam1(0, -1)) / qint(2)
    a_fr = one / mp.sqrt(kp * km)
    b_fr = mp.sqrt(km / kp)

    def f_tower(x: mp.mpf) -> mp.mpf:
        tot, t, step = mp.mpf(0), x / q, q ** (-2)
        thresh = mp.mpf(10) ** (-(WORK_DPS + 4))
        while True:
            term = mp.log1p(t)
            tot += term
            if abs(term) < thresh:
                break
            t *= step
        return h * tot

    f1 = f_tower(one)

    def eval_word_m1(n: int, gens_signs: list[tuple[int, int]], w_fn) -> mp.mpf:
        # gens_signs: list of (g, sign in {+1, -1}) where +1 => d=0 (beta=0), -1 => d=-h (beta=1)
        an = a_fr**n
        a2n = a_fr ** (2 * n)
        one_sum = mp.mpf(0)
        tr_w_sum = mp.mpf(0)
        tr_dw_sum = mp.mpf(0)
        for j_tot, plist in paths1(n).items():
            wj = w_fn(j_tot)
            if wj == 0:
                continue
            d = len(plist)
            cur = [[one if r == c else mp.mpf(0) for c in range(d)] for r in range(d)]
            for g, sgn in gens_signs:
                cp = b_fr if sgn == 1 else mp.mpf(0)
                cm = mp.mpf(0) if sgn == 1 else (one / b_fr)
                m_op = op_mat(n, g, 1, j_tot) if sgn == 1 else op_mat(n, g, -1, j_tot)
                scale = cp if sgn == 1 else cm
                nxt = [[mp.mpf(0) for _ in range(d)] for _ in range(d)]
                for r in range(d):
                    for k in range(d):
                        v_rk = scale * m_op[r][k]
                        if v_rk != 0:
                            for c in range(d):
                                nxt[r][c] += v_rk * cur[k][c]
                cur = nxt
            one_sum += wj * mp.mpf(d)
            tr_w_sum += wj * an * mp.fsum(cur[i][i] for i in range(d))
            tr_dw_sum += wj * a2n * mp.fsum(cur[r][c] * cur[r][c] for r in range(d) for c in range(d))
        r_val = one_sum * tr_dw_sum / (tr_w_sum * tr_w_sum)
        return f_tower(one / r_val) - f1

    # Single Cell-G nucleon (3 strands): V_0^3 = (sigma_0^{+1} sigma_1^{-1})^3
    w_nuc = [(0, 1), (1, -1)] * 3
    # K_2 whole-nucleus word (6 strands, appended): block0 + block1 + bond(2)
    # where block0 = V_0^3, block1 = V_3^3, bond(2) = (sigma_2^{+1} sigma_3^{-1})^3
    w_k2_appended = [(0, 1), (1, -1)] * 3 + [(3, 1), (4, -1)] * 3 + [(2, 1), (3, -1)] * 3
    # Interleaved chain word (6 strands): block0 + bond(2) + block1
    w_p2_chain = [(0, 1), (1, -1)] * 3 + [(2, 1), (3, -1)] * 3 + [(3, 1), (4, -1)] * 3

    markov_fn = lambda j: qint(j + 1)
    weight_w0 = lambda j: one if (j >= 0 and j % 2 == 0) else mp.mpf(0)
    weight_w1 = lambda j: one if (j >= 1 and (j - 1) % 2 == 0) else mp.mpf(0)
    weight_w2 = lambda j: one if (j >= 2 and (j - 2) % 2 == 0) else mp.mpf(0)

    m1_nuc_markov = eval_word_m1(3, w_nuc, markov_fn)
    m1_nuc_weight = eval_word_m1(3, w_nuc, weight_w1)

    b1_k2_markov = two * m1_nuc_markov - eval_word_m1(6, w_k2_appended, markov_fn)
    b1_k2_weight_pn = two * m1_nuc_weight - eval_word_m1(6, w_k2_appended, weight_w0)
    b1_p2_weight_pn = two * m1_nuc_weight - eval_word_m1(6, w_p2_chain, weight_w0)
    b1_p2_weight_like = two * m1_nuc_weight - eval_word_m1(6, w_p2_chain, weight_w2)

    # Level-consistent zero point (strand-level audit, PR #10984, owner choice B):
    # the slot-1 functional is not additive, so two nucleons with NO bond letters on the
    # same 6 strands already give a nonzero "binding". Measure B against that bond-free
    # word (split union), i.e. B_bond = m1(split) - m1(bonded).
    w_split = [(0, 1), (1, -1)] * 3 + [(3, 1), (4, -1)] * 3
    m1_split_markov = eval_word_m1(6, w_split, markov_fn)
    m1_split_w0 = eval_word_m1(6, w_split, weight_w0)
    m1_split_w2 = eval_word_m1(6, w_split, weight_w2)
    b1_k2_markov_bond = m1_split_markov - eval_word_m1(6, w_k2_appended, markov_fn)
    b1_p2_pn_bond = m1_split_w0 - eval_word_m1(6, w_p2_chain, weight_w0)
    b1_p2_like_bond = m1_split_w2 - eval_word_m1(6, w_p2_chain, weight_w2)

    return {
        "m1_nuc_markov": m1_nuc_markov,
        "b1_k2_markov_bond": b1_k2_markov_bond,
        "b1_k2_split_zero_point_markov": two * m1_nuc_markov - m1_split_markov,
        "b1_p2_pn_bond": b1_p2_pn_bond,
        "b1_p2_like_bond": b1_p2_like_bond,
        "w_like_over_pn_bond": b1_p2_like_bond / b1_p2_pn_bond,
        "b1_k2_markov": b1_k2_markov,
        "b1_k2_weight_pn": b1_k2_weight_pn,
        "b1_p2_weight_pn": b1_p2_weight_pn,
        "b1_p2_weight_like": b1_p2_weight_like,
        "w_like_over_pn": b1_p2_weight_like / b1_p2_weight_pn,
    }


# ---------------------------------------------------------------------------
# §2. Exact 85-dps Cholesky Solver & Grounded Tait Cushion Parameters
# ---------------------------------------------------------------------------
def cholesky_trace_inv_mp(mat: list[list[mp.mpf]]) -> mp.mpf:
    """Compute exact Tr(mat^{-1}) for symmetric positive-definite `mat` via 85-dps Cholesky."""
    n = len(mat)
    low = [[mp.mpf(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(i + 1):
            s = mat[i][j] - mp.fsum(low[i][k] * low[j][k] for k in range(j))
            if i == j:
                low[i][j] = mp.sqrt(s)
            else:
                low[i][j] = s / low[j][j]
    # Invert lower-triangular `low`: `linv[i][j]` for i >= j, then Tr(mat^{-1}) = ||linv||_F^2
    linv = [[mp.mpf(0) for _ in range(n)] for _ in range(n)]
    for j in range(n):
        linv[j][j] = mp.mpf(1) / low[j][j]
        for i in range(j + 1, n):
            s = mp.fsum(low[i][k] * linv[k][j] for k in range(j, i))
            linv[i][j] = -s / low[i][i]
    return mp.fsum(linv[i][j] * linv[i][j] for i in range(n) for j in range(i + 1))


def tait_cushion_invariants_85dps(q: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact 3-strand Borromean grounded Tait network parameters (R_0, alpha_SM, beta_SM)."""
    cp, cm = q, mp.mpf(1) / q
    edges = [(0, 2, cp), (2, 1, cm), (2, 3, cp), (3, 1, cm), (3, 4, cp), (4, 1, cm)]
    lap = [[mp.mpf(0) for _ in range(5)] for _ in range(5)]
    for u, v, c in edges:
        lap[u][u] += c
        lap[v][v] += c
        lap[u][v] -= c
        lap[v][u] -= c
    keep = [1, 2, 3, 4]
    m_mat = mp.matrix([[lap[u][v] for v in keep] for u in keep])
    e_vec = mp.matrix([1, 0, 0, 0])
    g_vec = mp.matrix([0, 0, 0, 1])
    mi_e = mp.lu_solve(m_mat, e_vec)
    mi_g = mp.lu_solve(m_mat, g_vec)
    r0 = (e_vec.T * mi_e)[0, 0]
    alpha_sm = ((e_vec.T * mi_g)[0, 0]) ** 2
    beta_sm = (g_vec.T * mi_g)[0, 0]
    return r0, alpha_sm, beta_sm


# ---------------------------------------------------------------------------
# §3. Deterministic Zero-Parameter 3D FCC Simplicial Complex K_3D(Z, N)
# ---------------------------------------------------------------------------
def build_fcc_shell_ordering(max_a: int = 300) -> list[tuple[int, int, int]]:
    """Deterministic FCC `{x+y+z even}` ordering around unit-cube centroid `(1/2, 1/2, 1/2)`.

    Shell key `4|x - c_0|^2 = (2x-1)^2 + (2y-1)^2 + (2z-1)^2` places the unit-cube
    regular tetrahedron `{(0,0,0), (1,1,0), (1,0,1), (0,1,1)}` first (`A = 2 -> K_2`,
    `A = 3 -> K_3`, `A = 4 -> K_4`, `A = 16 -> closed truncated-tetrahedral shell`),
    breaking intra-shell ties greedily by nearest-neighbour connectivity to the placed core.
    """
    cands: list[tuple[int, int, int, int]] = []
    rad = 8
    for x in range(-rad, rad + 2):
        for y in range(-rad, rad + 2):
            for z in range(-rad, rad + 2):
                if (x + y + z) % 2 == 0:
                    d2_4 = (2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2
                    cands.append((d2_4, x, y, z))
    shells: dict[int, list[tuple[int, int, int]]] = {}
    for d2_4, x, y, z in cands:
        shells.setdefault(d2_4, []).append((x, y, z))

    ordered: list[tuple[int, int, int]] = []
    placed: set[tuple[int, int, int]] = set()

    def nn_to_core(pt: tuple[int, int, int]) -> int:
        px, py, pz = pt
        return sum(
            1
            for qx, qy, qz in placed
            if (px - qx) ** 2 + (py - qy) ** 2 + (pz - qz) ** 2 == 2
        )

    for d2_4 in sorted(shells.keys()):
        rem = shells[d2_4][:]
        while rem and len(ordered) < max_a:
            rem.sort(
                key=lambda pt: (
                    -nn_to_core(pt),
                    abs(pt[0]) + abs(pt[1]) + abs(pt[2]),
                    pt,
                )
            )
            best = rem.pop(0)
            ordered.append(best)
            placed.add(best)
        if len(ordered) >= max_a:
            break
    return ordered


def precompute_complex_for_a(
    a_val: int,
    fcc_pts: list[tuple[int, int, int]],
    inv_d_cache: dict[int, mp.mpf],
) -> dict:
    """Build edges, Yekutieli 2-facets, unit-cube q-tetrahedra, hinges, and 3-strand port caps."""
    one, two, three, four = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4)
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

    # 3-quark-strand vertex port-sharing factor (`FusionResonance.nTait`: <= 3 half-bonds/vertex)
    cap_v = [min(one, three / mp.mpf(max(1, deg[i]))) for i in range(a_val)]
    edge_caps = [(u, v, mp.sqrt(cap_v[u] * cap_v[v])) for u, v in edges]
    tri_caps = [
        (i, j, k, (cap_v[i] * cap_v[j] * cap_v[k]) ** (one / three))
        for i, j, k in triangles
    ]
    tet_caps = [
        (i, j, k, m, (cap_v[i] * cap_v[j] * cap_v[k] * cap_v[m]) ** (one / four))
        for i, j, k, m in tetrahedra
    ]

    edge_tets: dict[tuple[int, int], list[tuple[int, int, int, int]]] = {
        e: [] for e in edges
    }
    for tet in tetrahedra:
        i0, i1, i2, i3 = tet
        for u, v in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
            edge_tets[(u, v)].append(tet)

    hinge_caps: list[
        tuple[int, int, tuple[int, int, int, int], tuple[int, int, int, int], mp.mpf]
    ] = []
    for (u, v), tlist in edge_tets.items():
        if len(tlist) >= 2:
            ch = mp.sqrt(cap_v[u] * cap_v[v])
            for idx1 in range(len(tlist)):
                for idx2 in range(idx1 + 1, len(tlist)):
                    hinge_caps.append((u, v, tlist[idx1], tlist[idx2], ch))

    # Pairwise inverse-distance table `d_NN / r_{ij} = sqrt(2 / |x_i - x_j|^2)`
    inv_dist_rows: list[list[mp.mpf]] = []
    for i in range(a_val):
        xi, yi, zi = pts[i]
        row: list[mp.mpf] = []
        for j in range(i + 1, a_val):
            xj, yj, zj = pts[j]
            d2 = (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2
            if d2 not in inv_d_cache:
                inv_d_cache[d2] = mp.sqrt(two / mp.mpf(d2))
            row.append(inv_d_cache[d2])
        inv_dist_rows.append(row)

    # Canonical (Z/2Z)^2 Wigner SU(4) sublattice indices:
    # proton-preferred `{0: (0,0,0), 1: (1,1,0)}`, neutron-preferred `{2: (1,0,1), 3: (0,1,1)}`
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

    # Grouped structure for `eval_nuclide_3d` (exact integer counting): every cap is a
    # function of vertex degrees only, `cap_v = min(1, 3 / deg)`, so a simplex's cap is fixed
    # by the sorted tuple of its vertices' effective degrees `max(3, deg)`. Summing integer
    # multiplicities per tuple, then multiplying once by the cap, is the same sum as the
    # per-simplex loop of `eval_nuclide_3d_reference`.
    eff = [max(3, deg[i]) for i in range(a_val)]
    cap_of_deg = {d: min(one, three / mp.mpf(d)) for d in set(eff)}
    edge_key_val: dict[tuple, mp.mpf] = {}
    for u, v in edges:
        key = tuple(sorted((eff[u], eff[v])))
        if key not in edge_key_val:
            edge_key_val[key] = mp.sqrt(cap_of_deg[key[0]] * cap_of_deg[key[1]])
    tri_key_val: dict[tuple, mp.mpf] = {}
    for i, j, k in triangles:
        key = tuple(sorted((eff[i], eff[j], eff[k])))
        if key not in tri_key_val:
            tri_key_val[key] = (cap_of_deg[key[0]] * cap_of_deg[key[1]] * cap_of_deg[key[2]]) ** (one / three)
    tet_key_val: dict[tuple, mp.mpf] = {}
    for i, j, k, m in tetrahedra:
        key = tuple(sorted((eff[i], eff[j], eff[k], eff[m])))
        if key not in tet_key_val:
            tet_key_val[key] = (
                cap_of_deg[key[0]] * cap_of_deg[key[1]] * cap_of_deg[key[2]] * cap_of_deg[key[3]]
            ) ** (one / four)
    grouped = {
        "edges": [(u, v, tuple(sorted((eff[u], eff[v])))) for u, v in edges],
        "tris": [(i, j, k, tuple(sorted((eff[i], eff[j], eff[k])))) for i, j, k in triangles],
        "tets": [
            (i, j, k, m, tuple(sorted((eff[i], eff[j], eff[k], eff[m]))))
            for i, j, k, m in tetrahedra
        ],
        "hinges": [
            (t1, t2, tuple(sorted((eff[u], eff[v]))))
            for (u, v), tlist in edge_tets.items()
            if len(tlist) >= 2
            for idx1, t1 in enumerate(tlist)
            for t2 in tlist[idx1 + 1:]
        ],
        "edge_val": edge_key_val,
        "tri_val": tri_key_val,
        "tet_val": tet_key_val,
    }

    return {
        "A": a_val,
        "pts": pts,
        "grouped": grouped,
        "edges": edges,
        "E": len(edges),
        "F": len(triangles),
        "T": len(tetrahedra),
        "H": len(hinge_caps),
        "beta1": len(edges) + 1 - a_val,
        "edge_caps": edge_caps,
        "tri_caps": tri_caps,
        "tet_caps": tet_caps,
        "hinge_caps": hinge_caps,
        "inv_dist_rows": inv_dist_rows,
        "p_pref": p_pref,
        "n_pref": n_pref,
    }


def assign_wigner_isospin(comp: dict, z_val: int) -> list[bool]:
    """Assign `Z` protons on `K_3D(Z, N)` via canonical `(Z/2Z)^2` Wigner SU(4) sublattices."""
    a_val = comp["A"]
    p_pref = comp["p_pref"]
    n_pref = comp["n_pref"]
    is_p = [False] * a_val
    if z_val <= len(p_pref):
        for idx in p_pref[:z_val]:
            is_p[idx] = True
    else:
        for idx in p_pref:
            is_p[idx] = True
        for idx in n_pref[: (z_val - len(p_pref))]:
            is_p[idx] = True
    return is_p


def eval_nuclide_3d(
    comp: dict,
    z_val: int,
    b_pair: mp.mpf,
    w_like_ratio: mp.mpf,
    rho_q1: mp.mpf,
    eta_tv: mp.mpf,
    e_coul_beta: mp.mpf,
    e_coul_cas: mp.mpf,
    fullword_ratio: dict[int, mp.mpf] | None = None,
) -> dict[str, mp.mpf | int]:
    """Grouped form of `eval_nuclide_3d_reference`: the same five sums, counted exactly.

    Each simplex weight is (cap of its degree tuple) x (a constant), and each Coulomb term is
    `sqrt(2 / d2)` for an integer `d2`. So every sum is `sum_key count(key) * value(key)` with
    integer counts gathered in Python ints and one mpf multiply per distinct key, instead of
    one mpf multiply-add per simplex or proton pair. The value is the same sum; only the
    order of floating additions changes (agreement is checked in `main`).
    """
    a_val = comp["A"]
    grp = comp["grouped"]
    is_p = assign_wigner_isospin(comp, z_val)
    cnt_pn: dict[tuple, int] = {}
    cnt_like: dict[tuple, int] = {}
    n_pn_edges = 0
    for u, v, key in grp["edges"]:
        if is_p[u] != is_p[v]:
            n_pn_edges += 1
            cnt_pn[key] = cnt_pn.get(key, 0) + 1
        else:
            cnt_like[key] = cnt_like.get(key, 0) + 1
    ev = grp["edge_val"]
    e_sum = b_pair * mp.fsum(c * ev[k] for k, c in cnt_pn.items()) + (
        b_pair * w_like_ratio
    ) * mp.fsum(c * ev[k] for k, c in cnt_like.items())

    cnt_f: dict[tuple, int] = {}
    n_active_faces = 0
    for i, j, k, key in grp["tris"]:
        if int(is_p[i]) + int(is_p[j]) + int(is_p[k]) in (1, 2):
            n_active_faces += 1
            cnt_f[key] = cnt_f.get(key, 0) + 1
    f_sum = (b_pair * rho_q1) * mp.fsum(c * grp["tri_val"][k] for k, c in cnt_f.items())

    cnt_t: dict[tuple, int] = {}
    n_alpha_tets = 0
    for i, j, k, m, key in grp["tets"]:
        if int(is_p[i]) + int(is_p[j]) + int(is_p[k]) + int(is_p[m]) == 2:
            n_alpha_tets += 1
            cnt_t[key] = cnt_t.get(key, 0) + 1
    w_tet = b_pair * (rho_q1**2)
    t_sum = w_tet * mp.fsum(c * grp["tet_val"][k] for k, c in cnt_t.items())

    cnt_h: dict[tuple, int] = {}
    n_active_hinges = 0
    for t1, t2, key in grp["hinges"]:
        if (
            int(is_p[t1[0]]) + int(is_p[t1[1]]) + int(is_p[t1[2]]) + int(is_p[t1[3]]) == 2
            and int(is_p[t2[0]]) + int(is_p[t2[1]]) + int(is_p[t2[2]]) + int(is_p[t2[3]]) == 2
        ):
            n_active_hinges += 1
            cnt_h[key] = cnt_h.get(key, 0) + 1
    h_sum = (w_tet * eta_tv) * mp.fsum(c * ev[k] for k, c in cnt_h.items())

    # Coulomb: count proton pairs per integer squared distance d2.
    pts = comp["pts"]
    p_pts = [pts[idx] for idx in range(a_val) if is_p[idx]]
    cnt_d2: dict[int, int] = {}
    for ii in range(len(p_pts)):
        xi, yi, zi = p_pts[ii]
        for jj in range(ii + 1, len(p_pts)):
            xj, yj, zj = p_pts[jj]
            d2 = (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2
            cnt_d2[d2] = cnt_d2.get(d2, 0) + 1
    two = mp.mpf(2)
    coul_geom = mp.fsum(c * mp.sqrt(two / mp.mpf(d2)) for d2, c in cnt_d2.items())

    b_strong = e_sum + f_sum + t_sum + h_sum
    b_strong_no_hinge = e_sum + f_sum + t_sum
    strong_source = "graph"
    if fullword_ratio is not None and a_val in fullword_ratio:
        b_strong = fullword_ratio[a_val] * b_pair
        b_strong_no_hinge = b_strong
        strong_source = f"full {3 * a_val}-strand word (Markov arm, bond-only)"
    coul_beta = e_coul_beta * coul_geom
    coul_cas = e_coul_cas * coul_geom
    return {
        "n_pn_edges": n_pn_edges,
        "n_active_faces": n_active_faces,
        "n_alpha_tets": n_alpha_tets,
        "n_active_hinges": n_active_hinges,
        "e_sum_MeV": e_sum,
        "f_sum_MeV": f_sum,
        "t_sum_MeV": t_sum,
        "h_sum_MeV": h_sum,
        "b_strong_MeV": b_strong,
        "coul_geom_sum": coul_geom,
        "coul_beta_MeV": coul_beta,
        "coul_cas_MeV": coul_cas,
        "b_pred_beta_MeV": b_strong - coul_beta,
        "b_pred_cas_MeV": b_strong - coul_cas,
        "b_pred_no_hinge_beta_MeV": b_strong_no_hinge - coul_beta,
        "strong_source": strong_source,
    }


def eval_nuclide_3d_reference(
    comp: dict,
    z_val: int,
    b_pair: mp.mpf,
    w_like_ratio: mp.mpf,
    rho_q1: mp.mpf,
    eta_tv: mp.mpf,
    e_coul_beta: mp.mpf,
    e_coul_cas: mp.mpf,
    fullword_ratio: dict[int, mp.mpf] | None = None,
) -> dict[str, mp.mpf | int]:
    """Evaluate zero-fit 3D q-tetrahedral electrical-Stokes + hinge - 3D Coulomb binding.

    If `fullword_ratio` has an entry for this A (A = 3, 4), the strong part is the
    full 3A-strand word's bond-only slot-1 Markov binding, B(K_A)/B(K_2) x b_pair,
    instead of the graph's edge + face + tetrahedron + hinge sum. The Markov arm is
    isospin-blind in Cell G, so it is the same for every (Z, N) with that A.
    """
    a_val = comp["A"]
    is_p = assign_wigner_isospin(comp, z_val)

    # 1-skeleton edge sum (`pn` vs `like` from #10804 + #10827)
    b_like = b_pair * w_like_ratio
    e_sum = mp.mpf(0)
    n_pn_edges = 0
    for u, v, ce in comp["edge_caps"]:
        if is_p[u] != is_p[v]:
            n_pn_edges += 1
            e_sum += ce * b_pair
        else:
            e_sum += ce * b_like

    # 2-skeleton Yekutieli plaquette sum on mixed-isospin (`ppn` / `pnn`) triangles
    w_face = b_pair * rho_q1
    f_sum = mp.mpf(0)
    n_active_faces = 0
    for i, j, k, cf in comp["tri_caps"]:
        np_tri = int(is_p[i]) + int(is_p[j]) + int(is_p[k])
        if np_tri in (1, 2):
            n_active_faces += 1
            f_sum += cf * w_face

    # 3-skeleton q-tetrahedral sum on Pauli-singlet `2p + 2n` alpha-tetrahedra
    w_tet = b_pair * (rho_q1**2)
    t_sum = mp.mpf(0)
    n_alpha_tets = 0
    for i, j, k, m, ct in comp["tet_caps"]:
        if int(is_p[i]) + int(is_p[j]) + int(is_p[k]) + int(is_p[m]) == 2:
            n_alpha_tets += 1
            t_sum += ct * w_tet

    # Inter-tetrahedral Turaev-Viro hinge sum across shared edges of `2p + 2n` tetrahedra
    w_hinge = w_tet * eta_tv
    h_sum = mp.mpf(0)
    n_active_hinges = 0
    for _u, _v, t1, t2, ch in comp["hinge_caps"]:
        if (
            int(is_p[t1[0]]) + int(is_p[t1[1]]) + int(is_p[t1[2]]) + int(is_p[t1[3]]) == 2
            and int(is_p[t2[0]]) + int(is_p[t2[1]]) + int(is_p[t2[2]]) + int(is_p[t2[3]]) == 2
        ):
            n_active_hinges += 1
            h_sum += ch * w_hinge

    # 3D FCC pairwise `d_NN / r_{ij}` Coulomb sum across all Z(Z-1)/2 proton pairs
    p_indices = [idx for idx in range(a_val) if is_p[idx]]
    inv_rows = comp["inv_dist_rows"]
    coul_geom = mp.mpf(0)
    for ii in range(len(p_indices)):
        i = p_indices[ii]
        ri = inv_rows[i]
        coul_geom += mp.fsum(
            ri[p_indices[jj] - i - 1] for jj in range(ii + 1, len(p_indices))
        )

    b_strong = e_sum + f_sum + t_sum + h_sum
    b_strong_no_hinge = e_sum + f_sum + t_sum
    strong_source = "graph"
    if fullword_ratio is not None and a_val in fullword_ratio:
        b_strong = fullword_ratio[a_val] * b_pair
        b_strong_no_hinge = b_strong
        strong_source = f"full {3 * a_val}-strand word (Markov arm, bond-only)"
    coul_beta = e_coul_beta * coul_geom
    coul_cas = e_coul_cas * coul_geom
    return {
        "n_pn_edges": n_pn_edges,
        "n_active_faces": n_active_faces,
        "n_alpha_tets": n_alpha_tets,
        "n_active_hinges": n_active_hinges,
        "e_sum_MeV": e_sum,
        "f_sum_MeV": f_sum,
        "t_sum_MeV": t_sum,
        "h_sum_MeV": h_sum,
        "b_strong_MeV": b_strong,
        "coul_geom_sum": coul_geom,
        "coul_beta_MeV": coul_beta,
        "coul_cas_MeV": coul_cas,
        "b_pred_beta_MeV": b_strong - coul_beta,
        "b_pred_cas_MeV": b_strong - coul_cas,
        "b_pred_no_hinge_beta_MeV": b_strong_no_hinge - coul_beta,
        "strong_source": strong_source,
    }


def eval_kirchhoff_cushion_ratio(
    comp: dict,
    z_val: int,
    w_like_ratio: mp.mpf,
    alpha_sm: mp.mpf,
    beta_sm: mp.mpf,
) -> mp.mpf:
    """Exact 85-dps Cholesky Kirchhoff Cushion resistance drop normalized to K_2(pn) = 1."""
    one, two = mp.mpf(1), mp.mpf(2)
    a_val = comp["A"]
    is_p = assign_wigner_isospin(comp, z_val)
    mat = [[one if r == c else mp.mpf(0) for c in range(a_val)] for r in range(a_val)]
    for u, v in comp["edges"]:
        w = one if (is_p[u] != is_p[v]) else w_like_ratio
        bw = beta_sm * w
        mat[u][u] += bw
        mat[v][v] += bw
        mat[u][v] -= bw
        mat[v][u] -= bw
    tr_inv = cholesky_trace_inv_mp(mat)
    drop_total = (alpha_sm / beta_sm) * (mp.mpf(a_val) - tr_inv)
    drop_k2 = two * alpha_sm / (one + two * beta_sm)
    return drop_total / drop_k2


def equatorial_belt_len(n_osc: int) -> int:
    """Perimeter tetrahedron count `m_N = 2(N + 1)` of oscillator layer `N`."""
    return 2 * (n_osc + 1)


def interior_layer_cap(n_osc: int) -> int:
    """Interior oscillator partner capacity `N(N + 1)` of layer `N`."""
    return n_osc * (n_osc + 1)


def borromean_belt_active(n_osc: int) -> bool:
    """`B_3` Borromean spin-orbit / belt-extrusion threshold `N(N + 1) > |S_3| = 3! = 6`."""
    return n_osc * (n_osc + 1) > 6


def belt_major_shell_cap(m_shell: int) -> int:
    """Derived major-shell capacity `[2, 6, 12, 8, 22, 32, 44, 58, ...]` (0 hardcoded magic numbers)."""
    total = 0
    for n_osc in range(m_shell + 2):
        sh_belt = n_osc if borromean_belt_active(n_osc) else n_osc
        sh_int = (n_osc + 1) if borromean_belt_active(n_osc) else n_osc
        if sh_belt == m_shell:
            total += equatorial_belt_len(n_osc)
        if sh_int == m_shell:
            total += interior_layer_cap(n_osc)
    return total


def belt_magic_closure(k_shell: int) -> int:
    """Cumulative nuclear magic closure `[2, 8, 20, 28, 50, 82, 126, 184, ...]`."""
    return sum(belt_major_shell_cap(m_idx) for m_idx in range(k_shell + 1))


def belt_roof_bonuses(x_count: int, w_hinge: mp.mpf, q_two: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Return `(port_occlusion_bonus, sharp_hoop_bonus)` at nucleon count `x_count` (`0` free params).

    Above the Borromean threshold `K >= 3` (`x_count >= 28`, closures `28, 50, 82, 126, 184`),
    the closed `m_K = 2(K + 1)`-tetrahedron equatorial belt carries `m_K` roof hinges.
    - `port_occlusion_bonus`: `max(0, m_K - v) * [2]_{q_0} * w_hinge` as `v` valence fermions
      above `belt_magic_closure(K)` occlude roof hinges one by one (`beltPortOcclusion`).
    - `sharp_hoop_bonus`: `m_K * w_hinge` when `v == 0` (unbroken `beta_1 = 1` hoop) and `0`
      when `v > 0` (`beta_1 = 0` broken arc).
    """
    if x_count < 28:
        return mp.mpf(0), mp.mpf(0)
    k_closed = 0
    while belt_magic_closure(k_closed + 1) <= x_count:
        k_closed += 1
    if k_closed < 3:
        return mp.mpf(0), mp.mpf(0)
    v_val = x_count - belt_magic_closure(k_closed)
    m_k = equatorial_belt_len(k_closed)
    occ = mp.mpf(max(0, m_k - v_val)) * q_two * w_hinge
    sharp = (mp.mpf(m_k) * w_hinge) if v_val == 0 else mp.mpf(0)
    return occ, sharp


def solve_form_b_alpha_85dps(q: mp.mpf) -> mp.mpf:
    """Solve QOU Form-B Bring-Schwinger cubic for `alpha_EM(q)` at 85 dps."""
    one, two, three, four, eight = (
        mp.mpf(1),
        mp.mpf(2),
        mp.mpf(3),
        mp.mpf(4),
        mp.mpf(8),
    )
    h = q - one / q
    q9 = (q**9 - q ** (-9)) / h
    q10 = (q**10 - q ** (-10)) / h
    t_term = q * q9 * q10 + two / (three * mp.pi)
    h_term = ((q**2 - q ** (-2)) / h) / (eight * mp.pi)
    a_val = (-t_term + mp.sqrt(t_term * t_term + four * h_term)) / (two * h_term)
    for _ in range(45):
        fa = -h_term * (h**2) * (a_val**3) + h_term * (a_val**2) + t_term * a_val - one
        dfa = -three * h_term * (h**2) * (a_val**2) + two * h_term * a_val + t_term
        da = fa / dfa
        a_val -= da
        if abs(da) < mp.mpf(10) ** (-82):
            break
    return a_val


def mean_mp(xs: list[mp.mpf]) -> mp.mpf:
    return mp.fsum(xs) / mp.mpf(len(xs))


def median_mp(xs: list[mp.mpf]) -> mp.mpf:
    s = sorted(xs)
    n = len(s)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / mp.mpf(2)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true", help="skip writing witness JSON")
    ap.add_argument(
        "--fullword-a34",
        action="store_true",
        help=(
            "comparison arm: score A = 3, 4 with the full 9/12-strand word instead of the graph "
            "(owner ruled against scoring this, 2026-12-03: it mixes levels across the A = 4/5 seam)"
        ),
    )
    ap.add_argument(
        "--reference-all",
        action="store_true",
        help="check the grouped evaluator against the per-simplex reference on every nuclide",
    )
    args = ap.parse_args()

    t0 = time.monotonic()
    mp.mp.dps = WORK_DPS
    one, two, three, four = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4)
    hundred, thousand = mp.mpf(100), mp.mpf(1000)

    q0 = q_at(WORK_DPS)
    ln_q0 = mp.log(q0)
    h0 = q0 - one / q0
    hbar_q0 = one - one / q0
    me_mev = mp.mpf(str(M_E_MEV))
    mp_mev = mp.mpf(str(M_P_MEV))
    qn = lambda n: (q0**n - q0 ** (-n)) / h0

    # 1. Derived (m_e, q_0) couplings & scales (`free_parameters = 0`)
    m1_lin = (one + one / q0) / (hbar_q0**3)
    q_m1_lin = (one + q0) / (hbar_q0**3)
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))

    slot1 = compute_k2_slot1_invariants_85dps(q0)
    b1_k2_markov = slot1["b1_k2_markov"]
    # Level-consistent zero point (PR #10984): the pair scale and the like/pn ratio are
    # measured against the bond-free 6-strand word, not against 2 x (3-strand nucleon).
    b1_k2_markov_bond = slot1["b1_k2_markov_bond"]
    w_like_ratio = slot1["w_like_over_pn_bond"]
    b_pair_mev = me_mev * q_m1_lin * b1_k2_markov_bond
    b_pair_mev_old_zero_point = me_mev * q_m1_lin * b1_k2_markov
    w_like_ratio_old_zero_point = slot1["w_like_over_pn"]

    # Full 9/12-strand word for A = 3, 4 (owner choice B). Bond-only slot-1 Markov values
    # B(K_A) = m1(split union) - m1(K_A) are read from the k4-colour-tower-slots witness
    # (Cell G, k = 1); its 2H entry must equal this probe's b1_k2_markov_bond.
    w_k4 = json.loads(
        (
            REPO / "computations" / "probes" / "k4_colour_tower_slots_k2"
            / "k4-colour-tower-slots-k2.witness.json"
        ).read_text(encoding="utf-8"),
        parse_float=str,
    )

    def _k4_bond(nuc: str, graph: str, route: str, variant: str) -> mp.mpf:
        r = next(
            x for x in w_k4["data"]["slot_and_tower_results"]
            if x["nuclide"] == nuc and x["graph"] == graph and x["route"] == route
            and x["variant"] == variant and x["cell"] == "G"
        )
        return mp.mpf(r["per_slot"]["1"]["markov"]["B_k_split_union_dimless"])

    k2_bond_k4w = _k4_bond("2H", "K_2", "single pair", "-")
    diff_k2_bond_k4w = abs(b1_k2_markov_bond - k2_bond_k4w)
    fullword_ratio = {
        3: _k4_bond("3H", "K_3", "all pairs", "over") / k2_bond_k4w,
        4: _k4_bond("4He", "K_4", "D+D pairing a", "over") / k2_bond_k4w,
    }
    fullword_ratio_spread = {
        "A3_K3_over": fullword_ratio[3],
        "A3_K3_under": _k4_bond("3H", "K_3", "all pairs", "under") / k2_bond_k4w,
        "A4_K4_DD_over": fullword_ratio[4],
        "A4_K4_DD_under": _k4_bond("4He", "K_4", "D+D pairing a", "under") / k2_bond_k4w,
        "A4_K4_3H_plus_p_over": _k4_bond("4He", "K_4", "3H+p", "over") / k2_bond_k4w,
    }
    # Owner ruling 2026-12-03 (card on PR #10984): score with the zero point only; the
    # full-word A = 3, 4 values are a diagnostic, because Q_alpha and fusion would subtract
    # a full-word 4He from graph-weight nuclei (0 of 1051 alpha decays exothermic).
    fullword_diag_ratio = dict(fullword_ratio)
    if not args.fullword_a34:
        fullword_ratio = {}

    # Cross-check direct 85-dps quantum-6j invariants against `#10804` witness
    w_10804 = json.loads(
        (
            REPO
            / "computations"
            / "probes"
            / "symmetry_energy"
            / "whole-nucleus-weight-state.witness.json"
        ).read_text(encoding="utf-8"),
        parse_float=str,
    )
    k2_10804 = next(
        r
        for r in w_10804["data"]["k_complete_rows"]
        if r["nuclide"] == "2H" and r["cell"] == "G"
    )
    diff_k2_10804 = abs(b1_k2_markov - mp.mpf(k2_10804["markov"]["B1_dimensionless"]))

    # Derived Form-B alpha_EM(q_0), Jackson-lattice 0s q-Hankel f_s(q_0), & #10822 nuclear radii
    alpha_em = solve_form_b_alpha_85dps(q0)
    p_step = one / q0
    q_str_85 = mp.nstr(q0, WORK_DPS)
    ks = list(range(-70, 70))
    ws_raw = [
        p_step ** (2 * k) * hahn_exton_on_lattice(one / two, k, q_str_85) ** 2
        for k in ks
    ]
    tot_w = mp.fsum(ws_raw)
    f_s_hankel = shell_f([p_step**k for k in ks], [w / tot_w for w in ws_raw])[0]

    tau_e = (q0**3) * (q0**4 + one) / ((q0**2 + one) ** 2)
    c_der = one / (-mp.log(tau_e))
    d_beta = mp.log(q0**2 + q0 ** (-2))
    d_cas_h2 = (q0**4 + q0 ** (-4)) - (q0**2 + q0 ** (-2))
    mp_over_me = mp_mev / me_mev
    rad_beta = mp.sqrt(q0 / two) / mp.sqrt((c_der * d_beta) / mp_over_me)
    rad_cas = mp.sqrt(q0 / two) / mp.sqrt((c_der * d_cas_h2) / mp_over_me)
    e_coul_beta_mev = f_s_hankel * alpha_em * mp_mev / rad_beta
    e_coul_cas_mev = f_s_hankel * alpha_em * mp_mev / rad_cas

    r0_tait, alpha_sm, beta_sm = tait_cushion_invariants_85dps(q0)

    # 2. Load legacy 1D chain proxy (`mass-table-comprehensive.witness.json`) & `AME2020`
    mt_raw = json.loads(
        (REPO / "computations" / "mass-table-comprehensive.witness.json").read_text(
            encoding="utf-8"
        ),
        parse_float=str,
    )
    mt_by_zn: dict[tuple[int, int], dict] = {
        (int(r["Z"]), int(r["N"])): r for r in mt_raw["data"]["rows"]
    }

    # Also compute the exact 1D sorted chain proxy on A=4 (`mass_table_comprehensive.py:624-626`)
    # where `B_pred_MeV` was omitted in Table 3.1c (`try_binding_q_clt_proxy` formula):
    z_d = (q0**3) / (q0**2 + one)
    f_like_ruled = z_d - h0 / two
    alpha_qclt = me_mev * mp.mpf(8) * mp.catalan

    ame_raw = json.loads(
        (REPO / "computations" / "data" / "ame2020.json").read_text(encoding="utf-8"),
        parse_float=str,
    )
    ame_by_zn: dict[tuple[int, int], dict] = {
        (int(e["Z"]), int(e["N"])): e for e in ame_raw["entries"]
    }

    # Exact `Table 3.2b` 2,542-nuclide cohort (`scripts/generate-accuracy-scorecard.py:526-535`)
    # plus full 2,548-nuclide measured `AME2020` (`A >= 2, B_exp > 0`) cohort (incl. 3He, 4He, 4H..6H, 4Li)
    cohort: list[tuple[int, int, int, str, mp.mpf, mp.mpf]] = []
    cohort_all_ame: list[tuple[int, int, int, str, mp.mpf, mp.mpf]] = []
    b2_1d_seed = mp.mpf(str(mt_by_zn[(1, 1)]["B_pred_MeV"]))
    for e in ame_raw["entries"]:
        z_i, n_i, a_i = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            a_i < 2
            or e.get("binding_energy_per_A_estimated")
            or e.get("binding_energy_per_A_keV") is None
        ):
            continue
        b_exp = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
        r_mt = mt_by_zn.get((z_i, n_i))
        if r_mt is not None and r_mt.get("B_pred_MeV") is not None:
            b_1d = mp.mpf(str(r_mt["B_pred_MeV"]))
            cohort.append((z_i, n_i, a_i, str(e["element"]), b_1d, b_exp))
            if b_exp > 0:
                cohort_all_ame.append((z_i, n_i, a_i, str(e["element"]), b_1d, b_exp))
        elif b_exp > 0:
            b_1d_ext = mp.mpf(a_i - 1) * b2_1d_seed
            cohort_all_ame.append((z_i, n_i, a_i, str(e["element"]), b_1d_ext, b_exp))

    # 3. Precompute all distinct 3D FCC simplicial complexes (`A = 2..270`)
    all_needed_zn: set[tuple[int, int]] = (
        {(x[0], x[1]) for x in cohort}
        | {(x[0], x[1]) for x in cohort_all_ame}
        | {(1, 1), (1, 2), (2, 1), (2, 2), (3, 3), (3, 4), (5, 6), (6, 6), (8, 8), (20, 20), (26, 30), (50, 70), (80, 124), (82, 124), (82, 126), (84, 126), (84, 128), (90, 144), (92, 146)}
    )
    # Include beta-decay daughters (Z+1, N-1) and alpha daughters (Z-2, N-2)
    for e in ame_raw["entries"]:
        z_i, n_i, a_i = int(e["Z"]), int(e["N"]), int(e["A"])
        if a_i >= 2:
            if (z_i, n_i) in mt_by_zn and (z_i + 1, n_i - 1) in mt_by_zn and n_i >= 1:
                all_needed_zn.add((z_i, n_i))
                all_needed_zn.add((z_i + 1, n_i - 1))
            if z_i >= 2 and n_i >= 2 and a_i >= 6 and (z_i, n_i) in mt_by_zn and (z_i - 2, n_i - 2) in mt_by_zn:
                all_needed_zn.add((z_i, n_i))
                all_needed_zn.add((z_i - 2, n_i - 2))

    max_a = max(z_i + n_i for z_i, n_i in all_needed_zn)
    fcc_pts = build_fcc_shell_ordering(max_a + 4)
    distinct_a = sorted({z_i + n_i for z_i, n_i in all_needed_zn if z_i + n_i >= 2})
    inv_d_cache: dict[int, mp.mpf] = {}
    comp_by_a = {
        a_val: precompute_complex_for_a(a_val, fcc_pts, inv_d_cache)
        for a_val in distinct_a
    }

    # Precompute 3D dictionary across all needed (Z, N) once (`A = 1` monomer has B = 0)
    eval_3d_cache: dict[tuple[int, int], dict] = {}
    for z_i, n_i in sorted(all_needed_zn):
        a_i = z_i + n_i
        if a_i >= 2:
            eval_3d_cache[(z_i, n_i)] = eval_nuclide_3d(
                comp_by_a[a_i],
                z_i,
                b_pair_mev,
                w_like_ratio,
                rho_q1,
                eta_tv,
                e_coul_beta_mev,
                e_coul_cas_mev,
                fullword_ratio=fullword_ratio,
            )

    # Grouped evaluator vs the per-simplex reference loop, on every A <= 12 nuclide and every
    # 25th of the rest (the reference costs ~10 ms per heavy nuclide; the full set is the
    # `--reference-all` arm). Fields compared: every mpf in the returned dict.
    ref_keys = sorted(eval_3d_cache)
    ref_sample = [k for k in ref_keys if sum(k) <= 12] + [
        k for idx, k in enumerate(ref_keys) if sum(k) > 12 and (args.reference_all or idx % 25 == 0)
    ]
    grouped_vs_reference_max_rel = mp.mpf(0)
    for z_i, n_i in ref_sample:
        ref = eval_nuclide_3d_reference(
            comp_by_a[z_i + n_i], z_i, b_pair_mev, w_like_ratio, rho_q1, eta_tv,
            e_coul_beta_mev, e_coul_cas_mev, fullword_ratio=fullword_ratio,
        )
        new = eval_3d_cache[(z_i, n_i)]
        for fld, rv in ref.items():
            if isinstance(rv, mp.mpf):
                dev = abs(new[fld] - rv) / max(abs(rv), mp.mpf(1))
                grouped_vs_reference_max_rel = max(grouped_vs_reference_max_rel, dev)
            elif new[fld] != rv:
                grouped_vs_reference_max_rel = mp.mpf(1)
    grouped_vs_reference_n = len(ref_sample)

    def b3d_beta_of(z_i: int, n_i: int) -> mp.mpf:
        if z_i + n_i < 2:
            return mp.mpf(0)
        return eval_3d_cache[(z_i, n_i)]["b_pred_beta_MeV"]

    def b3d_cas_of(z_i: int, n_i: int) -> mp.mpf:
        if z_i + n_i < 2:
            return mp.mpf(0)
        return eval_3d_cache[(z_i, n_i)]["b_pred_cas_MeV"]

    w_hinge_global = b_pair_mev * (rho_q1**2) * eta_tv
    q_two_q0 = q0 + one / q0
    derived_magic_7 = [belt_magic_closure(k) for k in range(7)]
    derived_caps_7 = [belt_major_shell_cap(m) for m in range(7)]
    belt_cache: dict[int, tuple[mp.mpf, mp.mpf]] = {}
    for x_c in range(0, 200):
        belt_cache[x_c] = belt_roof_bonuses(x_c, w_hinge_global, q_two_q0)

    def b3d_belt_occ_of(z_i: int, n_i: int) -> mp.mpf:
        if z_i + n_i < 2:
            return mp.mpf(0)
        return (
            eval_3d_cache[(z_i, n_i)]["b_pred_beta_MeV"]
            + belt_cache[z_i][0]
            + belt_cache[n_i][0]
        )

    def b3d_belt_sharp_of(z_i: int, n_i: int) -> mp.mpf:
        if z_i + n_i < 2:
            return mp.mpf(0)
        return (
            eval_3d_cache[(z_i, n_i)]["b_pred_beta_MeV"]
            + belt_cache[z_i][1]
            + belt_cache[n_i][1]
        )

    # Verify exact Cholesky Kirchhoff Cushion identity against `Cushion.dropOne` on K_2, K_3, K_4
    drop_k2_ref = two * alpha_sm / (one + two * beta_sm)
    kirch_k3_num = eval_kirchhoff_cushion_ratio(comp_by_a[3], 1, one, alpha_sm, beta_sm)
    kirch_k3_exact = (two * (three * alpha_sm / (one + three * beta_sm))) / drop_k2_ref
    kirch_k4_num = eval_kirchhoff_cushion_ratio(comp_by_a[4], 2, one, alpha_sm, beta_sm)
    kirch_k4_exact = (three * (four * alpha_sm / (one + four * beta_sm))) / drop_k2_ref
    cholesky_cushion_dev = max(
        abs(kirch_k3_num - kirch_k3_exact), abs(kirch_k4_num - kirch_k4_exact)
    )

    # 4. Evaluate full 2,542-nuclide Table 3.2b cohort & full 2,548-nuclide AME2020 cohort
    records: list[dict] = []
    max_z_ge5_coul_ratio = mp.mpf(0)
    for z_i, n_i, a_i, elem, b_1d, b_exp in cohort:
        res3 = eval_3d_cache[(z_i, n_i)]
        b_3d_beta = res3["b_pred_beta_MeV"]
        b_3d_cas = res3["b_pred_cas_MeV"]
        b_3d_noh = res3["b_pred_no_hinge_beta_MeV"]
        b_3d_belt = b3d_belt_occ_of(z_i, n_i)
        if z_i >= 5:
            pairs_z = mp.mpf(z_i * (z_i - 1) // 2)
            max_z_ge5_coul_ratio = max(
                max_z_ge5_coul_ratio, res3["coul_geom_sum"] / pairs_z
            )
        records.append(
            {
                "Z": z_i,
                "N": n_i,
                "A": a_i,
                "el": elem,
                "b_exp": b_exp,
                "b_1d": b_1d,
                "b_3d_beta": b_3d_beta,
                "b_3d_cas": b_3d_cas,
                "b_3d_noh": b_3d_noh,
                "b_3d_belt": b_3d_belt,
                "rel_1d": abs(b_1d - b_exp) / b_exp if b_exp > 0 else mp.mpf(0),
                "rel_3d_beta": abs(b_3d_beta - b_exp) / b_exp if b_exp > 0 else mp.mpf(0),
                "rel_3d_cas": abs(b_3d_cas - b_exp) / b_exp if b_exp > 0 else mp.mpf(0),
                "rel_3d_noh": abs(b_3d_noh - b_exp) / b_exp if b_exp > 0 else mp.mpf(0),
                "rel_3d_belt": abs(b_3d_belt - b_exp) / b_exp if b_exp > 0 else mp.mpf(0),
            }
        )

    records_all_2548: list[dict] = []
    for z_i, n_i, a_i, elem, b_1d, b_exp in cohort_all_ame:
        res3 = eval_3d_cache[(z_i, n_i)]
        b_3d_beta = res3["b_pred_beta_MeV"]
        b_3d_cas = res3["b_pred_cas_MeV"]
        records_all_2548.append(
            {
                "A": a_i,
                "b_exp": b_exp,
                "b_1d": b_1d,
                "b_3d_beta": b_3d_beta,
                "b_3d_cas": b_3d_cas,
                "rel_1d": abs(b_1d - b_exp) / b_exp,
                "rel_3d_beta": abs(b_3d_beta - b_exp) / b_exp,
                "rel_3d_cas": abs(b_3d_cas - b_exp) / b_exp,
            }
        )

    # Mass-number band breakdown matching ACCURACY.md Table 3.2b
    bands = [
        ("A_2_to_16", lambda a: 2 <= a <= 16),
        ("A_17_to_56", lambda a: 17 <= a <= 56),
        ("A_57_to_150", lambda a: 57 <= a <= 150),
        ("A_ge_151", lambda a: a >= 151),
        ("All_measured_A_ge_2", lambda a: a >= 2),
    ]
    band_summary: dict[str, dict] = {}
    for b_key, b_pred_fn in bands:
        sub = [r for r in records if b_pred_fn(r["A"])]
        r1 = [r["rel_1d"] for r in sub]
        r3b = [r["rel_3d_beta"] for r in sub]
        r3c = [r["rel_3d_cas"] for r in sub]
        r3m = [r["rel_3d_belt"] for r in sub]
        band_summary[b_key] = {
            "count": len(sub),
            "bound_1d": sum(1 for r in sub if r["b_1d"] > 0),
            "bound_3d_beta": sum(1 for r in sub if r["b_3d_beta"] > 0),
            "bound_3d_cas": sum(1 for r in sub if r["b_3d_cas"] > 0),
            "mean_abs_rel_err_1d": fmt(mean_mp(r1)),
            "median_abs_rel_err_1d": fmt(median_mp(r1)),
            "mean_abs_rel_err_3d_beta": fmt(mean_mp(r3b)),
            "median_abs_rel_err_3d_beta": fmt(median_mp(r3b)),
            "mean_abs_rel_err_3d_cas": fmt(mean_mp(r3c)),
            "median_abs_rel_err_3d_cas": fmt(median_mp(r3c)),
            "mean_abs_rel_err_3d_belt": fmt(mean_mp(r3m)),
            "median_abs_rel_err_3d_belt": fmt(median_mp(r3m)),
            "within_10pct_3d_belt": sum(1 for x in r3m if x <= mp.mpf("0.10")),
            "mean_B_over_A_exp_MeV": fmt(
                mean_mp([r["b_exp"] / mp.mpf(r["A"]) for r in sub])
            ),
            "mean_B_over_A_1d_MeV": fmt(
                mean_mp([r["b_1d"] / mp.mpf(r["A"]) for r in sub])
            ),
            "mean_B_over_A_3d_beta_MeV": fmt(
                mean_mp([r["b_3d_beta"] / mp.mpf(r["A"]) for r in sub])
            ),
            "mean_B_over_A_3d_cas_MeV": fmt(
                mean_mp([r["b_3d_cas"] / mp.mpf(r["A"]) for r in sub])
            ),
            "within_5pct_3d_beta": sum(1 for x in r3b if x <= mp.mpf("0.05")),
            "within_10pct_3d_beta": sum(1 for x in r3b if x <= mp.mpf("0.10")),
            "within_15pct_3d_beta": sum(1 for x in r3b if x <= mp.mpf("0.15")),
            "within_5pct_3d_cas": sum(1 for x in r3c if x <= mp.mpf("0.05")),
            "within_10pct_3d_cas": sum(1 for x in r3c if x <= mp.mpf("0.10")),
            "within_15pct_3d_cas": sum(1 for x in r3c if x <= mp.mpf("0.15")),
            "within_10pct_1d": sum(1 for x in r1 if x <= mp.mpf("0.10")),
        }

    r1_all2548 = [r["rel_1d"] for r in records_all_2548]
    r3b_all2548 = [r["rel_3d_beta"] for r in records_all_2548]
    r3c_all2548 = [r["rel_3d_cas"] for r in records_all_2548]
    all_2548_summary = {
        "count": len(records_all_2548),
        "mean_abs_rel_err_1d": fmt(mean_mp(r1_all2548)),
        "median_abs_rel_err_1d": fmt(median_mp(r1_all2548)),
        "mean_abs_rel_err_3d_beta": fmt(mean_mp(r3b_all2548)),
        "median_abs_rel_err_3d_beta": fmt(median_mp(r3b_all2548)),
        "within_10pct_3d_beta": sum(1 for x in r3b_all2548 if x <= mp.mpf("0.10")),
        "within_15pct_3d_beta": sum(1 for x in r3b_all2548 if x <= mp.mpf("0.15")),
        "mean_abs_rel_err_3d_cas": fmt(mean_mp(r3c_all2548)),
        "median_abs_rel_err_3d_cas": fmt(median_mp(r3c_all2548)),
        "within_10pct_3d_cas": sum(1 for x in r3c_all2548 if x <= mp.mpf("0.10")),
        "within_15pct_3d_cas": sum(1 for x in r3c_all2548 if x <= mp.mpf("0.15")),
    }

    # 4b. Downstream Leverage 1: Table 3.4b 1,009 composite beta^- emitters
    ma_wit = json.loads(
        (REPO / "computations" / "master-atlas-80dps.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )
    qbeta_n_qou = mp.mpf(str(ma_wit["data"]["observables"]["q_beta_base_MeV"]["pred"]))
    beta_1d_rels: list[mp.mpf] = []
    beta_3d_beta_rels: list[mp.mpf] = []
    beta_3d_cas_rels: list[mp.mpf] = []
    n_beta_1d_exo = 0
    n_beta_3d_beta_exo = 0
    n_beta_3d_cas_exo = 0
    for e in ame_raw["entries"]:
        z_i, n_i, a_i = int(e["Z"]), int(e["N"]), int(e["A"])
        if a_i < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
        if q_exp <= mp.mpf("0.01"):
            continue
        if (z_i, n_i) not in mt_by_zn or (z_i + 1, n_i - 1) not in mt_by_zn:
            continue
        mk = "m_ruled_MeV" if mt_by_zn[(z_i, n_i)].get("m_ruled_MeV") else "m_symbolic_MeV"
        if not mt_by_zn[(z_i + 1, n_i - 1)].get(mk):
            continue
        q_1d = mp.mpf(str(mt_by_zn[(z_i, n_i)][mk])) - mp.mpf(str(mt_by_zn[(z_i + 1, n_i - 1)][mk])) - me_mev
        q_3d_b = qbeta_n_qou + (b3d_beta_of(z_i + 1, n_i - 1) - b3d_beta_of(z_i, n_i))
        q_3d_c = qbeta_n_qou + (b3d_cas_of(z_i + 1, n_i - 1) - b3d_cas_of(z_i, n_i))
        if q_1d > 0:
            n_beta_1d_exo += 1
        if q_3d_b > 0:
            n_beta_3d_beta_exo += 1
        if q_3d_c > 0:
            n_beta_3d_cas_exo += 1
        beta_1d_rels.append(abs(q_1d - q_exp) / q_exp)
        beta_3d_beta_rels.append(abs(q_3d_b - q_exp) / q_exp)
        beta_3d_cas_rels.append(abs(q_3d_c - q_exp) / q_exp)

    downstream_qbeta = {
        "n_composite_transitions": len(beta_1d_rels),
        "qbeta_free_neutron_qou_MeV": fmt(qbeta_n_qou),
        "legacy_1d_ruled": {
            "exothermic": n_beta_1d_exo,
            "mean_abs_rel_err": fmt(mean_mp(beta_1d_rels)),
            "median_abs_rel_err": fmt(median_mp(beta_1d_rels)),
        },
        "zero_fit_3d_beta_coulomb": {
            "exothermic": n_beta_3d_beta_exo,
            "mean_abs_rel_err": fmt(mean_mp(beta_3d_beta_rels)),
            "median_abs_rel_err": fmt(median_mp(beta_3d_beta_rels)),
        },
        "zero_fit_3d_casimir_coulomb": {
            "exothermic": n_beta_3d_cas_exo,
            "mean_abs_rel_err": fmt(mean_mp(beta_3d_cas_rels)),
            "median_abs_rel_err": fmt(median_mp(beta_3d_cas_rels)),
        },
    }

    # 4c. Downstream Leverage 2: Table 3.5b 1,051 exothermic alpha-emitters (self-consistent!)
    b4_ame_val = mp.mpf(str(ame_by_zn[(2, 2)]["binding_energy_total_keV"])) / thousand
    b4_chain_ext = two * mp.mpf(str(mt_by_zn[(4, 4)]["B_pred_MeV"])) - mp.mpf(str(mt_by_zn[(6, 6)]["B_pred_MeV"]))
    b4_3d_beta = b3d_beta_of(2, 2)
    b4_3d_cas = b3d_cas_of(2, 2)
    alpha_chain_rels: list[mp.mpf] = []
    alpha_3d_beta_rels: list[mp.mpf] = []
    alpha_3d_cas_rels: list[mp.mpf] = []
    alpha_3d_belt_rels: list[mp.mpf] = []
    alpha_q_3d_beta_vals: list[mp.mpf] = []
    alpha_q_3d_cas_vals: list[mp.mpf] = []
    alpha_q_3d_belt_vals: list[mp.mpf] = []
    alpha_q_exp_vals: list[mp.mpf] = []
    n_alpha_chain_exo = 0
    n_alpha_3d_beta_exo = 0
    n_alpha_3d_cas_exo = 0
    n_alpha_3d_belt_exo = 0
    n_alpha_3d_sharp_exo = 0
    for e in ame_raw["entries"]:
        z_i, n_i, a_i = int(e["Z"]), int(e["N"]), int(e["A"])
        if z_i < 2 or n_i < 2 or a_i < 6:
            continue
        if e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        ed = ame_by_zn.get((z_i - 2, n_i - 2))
        if ed is None or ed.get("binding_energy_per_A_estimated") or ed.get("binding_energy_per_A_keV") is None:
            continue
        if (z_i, n_i) not in mt_by_zn or (z_i - 2, n_i - 2) not in mt_by_zn:
            continue
        b_par_exp = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
        b_dau_exp = mp.mpf(str(ed["binding_energy_total_keV"])) / thousand
        q_exp = b_dau_exp + b4_ame_val - b_par_exp
        if q_exp <= mp.mpf("0.5"):
            continue
        b_par_1d = mp.mpf(str(mt_by_zn[(z_i, n_i)]["B_pred_MeV"]))
        b_dau_1d = mp.mpf(str(mt_by_zn[(z_i - 2, n_i - 2)]["B_pred_MeV"]))
        q_ch = b_dau_1d + b4_chain_ext - b_par_1d
        q_3b = b3d_beta_of(z_i - 2, n_i - 2) + b4_3d_beta - b3d_beta_of(z_i, n_i)
        q_3c = b3d_cas_of(z_i - 2, n_i - 2) + b4_3d_cas - b3d_cas_of(z_i, n_i)
        q_3m = b3d_belt_occ_of(z_i - 2, n_i - 2) + b4_3d_beta - b3d_belt_occ_of(z_i, n_i)
        q_3s = b3d_belt_sharp_of(z_i - 2, n_i - 2) + b4_3d_beta - b3d_belt_sharp_of(z_i, n_i)
        if q_ch > 0:
            n_alpha_chain_exo += 1
        if q_3b > 0:
            n_alpha_3d_beta_exo += 1
        if q_3c > 0:
            n_alpha_3d_cas_exo += 1
        if q_3m > 0:
            n_alpha_3d_belt_exo += 1
        if q_3s > 0:
            n_alpha_3d_sharp_exo += 1
        alpha_chain_rels.append(abs(q_ch - q_exp) / q_exp)
        alpha_3d_beta_rels.append(abs(q_3b - q_exp) / q_exp)
        alpha_3d_cas_rels.append(abs(q_3c - q_exp) / q_exp)
        alpha_3d_belt_rels.append(abs(q_3m - q_exp) / q_exp)
        alpha_q_3d_beta_vals.append(q_3b)
        alpha_q_3d_cas_vals.append(q_3c)
        alpha_q_3d_belt_vals.append(q_3m)
        alpha_q_exp_vals.append(q_exp)

    def _qa_pair(fn_b, z_p: int, n_p: int) -> mp.mpf:
        return fn_b(z_p - 2, n_p - 2) + b4_3d_beta - fn_b(z_p, n_p)

    def _qa_ame_pair(z_p: int, n_p: int) -> mp.mpf:
        bp = mp.mpf(str(ame_by_zn[(z_p, n_p)]["binding_energy_total_keV"])) / thousand
        bd = mp.mpf(str(ame_by_zn[(z_p - 2, n_p - 2)]["binding_energy_total_keV"])) / thousand
        return bd + b4_ame_val - bp

    qa_pb208_ame = _qa_ame_pair(82, 126)
    qa_po210_ame = _qa_ame_pair(84, 126)
    qa_po212_ame = _qa_ame_pair(84, 128)
    qa_u238_ame = _qa_ame_pair(92, 146)

    qa_pb208_smooth = _qa_pair(b3d_beta_of, 82, 126)
    qa_po210_smooth = _qa_pair(b3d_beta_of, 84, 126)
    qa_po212_smooth = _qa_pair(b3d_beta_of, 84, 128)
    qa_u238_smooth = _qa_pair(b3d_beta_of, 92, 146)

    qa_pb208_occ = _qa_pair(b3d_belt_occ_of, 82, 126)
    qa_po210_occ = _qa_pair(b3d_belt_occ_of, 84, 126)
    qa_po212_occ = _qa_pair(b3d_belt_occ_of, 84, 128)
    qa_u238_occ = _qa_pair(b3d_belt_occ_of, 92, 146)

    qa_pb208_sharp = _qa_pair(b3d_belt_sharp_of, 82, 126)
    qa_po210_sharp = _qa_pair(b3d_belt_sharp_of, 84, 126)
    qa_po212_sharp = _qa_pair(b3d_belt_sharp_of, 84, 128)
    qa_u238_sharp = _qa_pair(b3d_belt_sharp_of, 92, 146)

    downstream_qalpha = {
        "n_alpha_emitters": len(alpha_q_exp_vals),
        "median_Q_exp_MeV": fmt(median_mp(alpha_q_exp_vals)),
        "derived_borromean_major_caps": derived_caps_7,
        "derived_borromean_magic_closures": derived_magic_7,
        "self_consistent_1d_chain": {
            "exothermic": n_alpha_chain_exo,
            "mean_abs_rel_err": fmt(mean_mp(alpha_chain_rels)),
            "median_abs_rel_err": fmt(median_mp(alpha_chain_rels)),
        },
        "self_consistent_3d_beta_coulomb": {
            "exothermic": n_alpha_3d_beta_exo,
            "median_Q_pred_MeV": fmt(median_mp(alpha_q_3d_beta_vals)),
            "mean_abs_rel_err": fmt(mean_mp(alpha_3d_beta_rels)),
            "median_abs_rel_err": fmt(median_mp(alpha_3d_beta_rels)),
        },
        "self_consistent_3d_casimir_coulomb": {
            "exothermic": n_alpha_3d_cas_exo,
            "median_Q_pred_MeV": fmt(median_mp(alpha_q_3d_cas_vals)),
            "mean_abs_rel_err": fmt(mean_mp(alpha_3d_cas_rels)),
            "median_abs_rel_err": fmt(median_mp(alpha_3d_cas_rels)),
        },
        "self_consistent_3d_belt_occlusion": {
            "exothermic": n_alpha_3d_belt_exo,
            "exothermic_sharp_hoop": n_alpha_3d_sharp_exo,
            "median_Q_pred_MeV": fmt(median_mp(alpha_q_3d_belt_vals)),
            "mean_abs_rel_err": fmt(mean_mp(alpha_3d_belt_rels)),
            "median_abs_rel_err": fmt(median_mp(alpha_3d_belt_rels)),
        },
        "doubly_magic_82_126_shell_kink": {
            "belt_bonus_208Pb_sharp_MeV": fmt(belt_cache[82][1] + belt_cache[126][1]),
            "belt_bonus_208Pb_occ_MeV": fmt(belt_cache[82][0] + belt_cache[126][0]),
            "208Pb_Q_alpha_AME_MeV": fmt(qa_pb208_ame),
            "208Pb_Q_alpha_smooth_MeV": fmt(qa_pb208_smooth),
            "208Pb_Q_alpha_belt_occ_MeV": fmt(qa_pb208_occ),
            "208Pb_Q_alpha_belt_sharp_MeV": fmt(qa_pb208_sharp),
            "210Po_Q_alpha_AME_MeV": fmt(qa_po210_ame),
            "210Po_Q_alpha_smooth_MeV": fmt(qa_po210_smooth),
            "210Po_Q_alpha_belt_occ_MeV": fmt(qa_po210_occ),
            "210Po_Q_alpha_belt_sharp_MeV": fmt(qa_po210_sharp),
            "212Po_Q_alpha_AME_MeV": fmt(qa_po212_ame),
            "212Po_Q_alpha_smooth_MeV": fmt(qa_po212_smooth),
            "212Po_Q_alpha_belt_occ_MeV": fmt(qa_po212_occ),
            "212Po_Q_alpha_belt_sharp_MeV": fmt(qa_po212_sharp),
            "238U_Q_alpha_AME_MeV": fmt(qa_u238_ame),
            "238U_Q_alpha_smooth_MeV": fmt(qa_u238_smooth),
            "238U_Q_alpha_belt_occ_MeV": fmt(qa_u238_occ),
            "kink_212Po_minus_208Pb_AME_MeV": fmt(qa_po212_ame - qa_pb208_ame),
            "kink_212Po_minus_208Pb_smooth_MeV": fmt(qa_po212_smooth - qa_pb208_smooth),
            "kink_212Po_minus_208Pb_belt_occ_MeV": fmt(qa_po212_occ - qa_pb208_occ),
            "kink_212Po_minus_208Pb_belt_sharp_MeV": fmt(qa_po212_sharp - qa_pb208_sharp),
        },
    }

    # 4d. Downstream Leverage 3: Table 3.7a 12 light-ion fusion reactions + 6Li -> 4He + d
    fusion_reactions = [
        ("d + t -> 4He + n", [(1, 2), (1, 3)], [(2, 4), (0, 1)]),
        ("d + d -> t + p", [(1, 2), (1, 2)], [(1, 3), (1, 1)]),
        ("d + d -> 3He + n", [(1, 2), (1, 2)], [(2, 3), (0, 1)]),
        ("d + 3He -> 4He + p", [(1, 2), (2, 3)], [(2, 4), (1, 1)]),
        ("t + t -> 4He + 2n", [(1, 3), (1, 3)], [(2, 4), (0, 1), (0, 1)]),
        ("3He + 3He -> 4He + 2p", [(2, 3), (2, 3)], [(2, 4), (1, 1), (1, 1)]),
        ("p + 6Li -> 3He + 4He", [(1, 1), (3, 6)], [(2, 3), (2, 4)]),
        ("d + 6Li -> 2 4He", [(1, 2), (3, 6)], [(2, 4), (2, 4)]),
        ("p + 7Li -> 2 4He", [(1, 1), (3, 7)], [(2, 4), (2, 4)]),
        ("p + 11B -> 3 4He", [(1, 1), (5, 11)], [(2, 4), (2, 4), (2, 4)]),
        ("p + d -> 3He + gamma", [(1, 1), (1, 2)], [(2, 3)]),
        ("d + d -> 4He + gamma", [(1, 2), (1, 2)], [(2, 4)]),
    ]
    fusion_rows: list[dict] = []
    n_fusion_exo_3d = 0
    fusion_abs_rels: list[mp.mpf] = []
    for rx_lbl, reac, prod in fusion_reactions:
        q_3d_rx = mp.fsum(b3d_beta_of(z_f, a_f - z_f) for z_f, a_f in prod) - mp.fsum(
            b3d_beta_of(z_r, a_r - z_r) for z_r, a_r in reac
        )
        q_exp_rx = mp.fsum(
            mp.mpf(str(ame_by_zn[(z_r, a_r - z_r)]["mass_excess_keV"])) / thousand
            for z_r, a_r in reac
        ) - mp.fsum(
            mp.mpf(str(ame_by_zn[(z_f, a_f - z_f)]["mass_excess_keV"])) / thousand
            for z_f, a_f in prod
        )
        if q_3d_rx > 0:
            n_fusion_exo_3d += 1
        rel_rx = abs(q_3d_rx - q_exp_rx) / q_exp_rx
        fusion_abs_rels.append(rel_rx)
        fusion_rows.append(
            {
                "reaction": rx_lbl,
                "Q_pred_3d_MeV": fmt(q_3d_rx),
                "Q_AME2020_MeV": fmt(q_exp_rx),
                "pred_over_meas": fmt(q_3d_rx / q_exp_rx),
                "rel_err": fmt((q_3d_rx - q_exp_rx) / q_exp_rx),
                "exothermic": q_3d_rx > 0,
            }
        )
    sd_6li_3d = b3d_beta_of(3, 3) - (b3d_beta_of(2, 2) + b3d_beta_of(1, 1))
    sd_6li_exp = (
        mp.mpf(str(ame_by_zn[(2, 2)]["mass_excess_keV"]))
        + mp.mpf(str(ame_by_zn[(1, 1)]["mass_excess_keV"]))
        - mp.mpf(str(ame_by_zn[(3, 3)]["mass_excess_keV"]))
    ) / thousand
    downstream_fusion = {
        "n_reactions": len(fusion_reactions),
        "exothermic_3d_beta": n_fusion_exo_3d,
        "mean_abs_rel_err_Q": fmt(mean_mp(fusion_abs_rels)),
        "median_abs_rel_err_Q": fmt(median_mp(fusion_abs_rels)),
        "Sd_6Li_pred_MeV": fmt(sd_6li_3d),
        "Sd_6Li_AME2020_MeV": fmt(sd_6li_exp),
        "reactions": fusion_rows,
    }

    # 5. Evaluate the 10 representative benchmarks (`2H .. 238U`) with unit-free ratios
    benchmark_specs = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "4He", "12C", "16O", "40Ca", "56Fe", "120Sn", "208Pb", "238U")]
    b2_exp_ref = mp.mpf(str(ame_by_zn[(1, 1)]["binding_energy_total_keV"])) / thousand
    b2_3d_ref = eval_nuclide_3d(
        comp_by_a[2],
        1,
        b_pair_mev,
        w_like_ratio,
        rho_q1,
        eta_tv,
        e_coul_beta_mev,
        e_coul_cas_mev,
        fullword_ratio=fullword_ratio,
    )["b_pred_beta_MeV"]
    b2_1d_ref = mp.mpf(str(mt_by_zn[(1, 1)]["B_pred_MeV"]))

    benchmark_rows: list[dict] = []
    print(
        "Nucl  (Z,  N,  A) |  E    F   T   H  b1 | Kirch/K2 | 1D Pred/Meas (  Err  ) | 3D Pred/Meas (  Err  ) | B_3D/B_3D(2H) vs AME",
        flush=True,
    )
    for label, z_i, n_i in benchmark_specs:
        a_i = z_i + n_i
        comp = comp_by_a[a_i]
        res3 = eval_nuclide_3d(
            comp,
            z_i,
            b_pair_mev,
            w_like_ratio,
            rho_q1,
            eta_tv,
            e_coul_beta_mev,
            e_coul_cas_mev,
            fullword_ratio=fullword_ratio,
        )
        kirch_ratio = eval_kirchhoff_cushion_ratio(
            comp, z_i, w_like_ratio, alpha_sm, beta_sm
        )
        b_exp = mp.mpf(str(ame_by_zn[(z_i, n_i)]["binding_energy_total_keV"])) / thousand
        r_mt = mt_by_zn.get((z_i, n_i))
        if r_mt is not None and r_mt.get("B_pred_MeV") is not None:
            b_1d = mp.mpf(str(r_mt["B_pred_MeV"]))
            note_1d = "mass-table Q-CLT 1D chain"
        else:
            # A=4 1D chain extrapolation `(A - 1) = 3` edges from `b2_1d_ref` (`ACCURACY.md:250` `6.84 MeV`)
            b_1d = mp.mpf(a_i - 1) * b2_1d_ref
            note_1d = "extrapolated 3-edge 1D chain (omitted in mass-table)"

        b_3d = res3["b_pred_beta_MeV"]
        b_3d_cas = res3["b_pred_cas_MeV"]
        ratio_pred_meas_1d = b_1d / b_exp
        ratio_pred_meas_3d = b_3d / b_exp
        ratio_pred_meas_3d_cas = b_3d_cas / b_exp
        err_1d = ratio_pred_meas_1d - one
        err_3d = ratio_pred_meas_3d - one
        err_3d_cas = ratio_pred_meas_3d_cas - one
        unit_free_over_2h_3d = b_3d / b2_3d_ref
        unit_free_over_2h_ame = b_exp / b2_exp_ref

        verdict_bucket = (
            "within_5pct"
            if abs(err_3d) <= mp.mpf("0.05")
            else (
                "within_10pct"
                if abs(err_3d) <= mp.mpf("0.10")
                else ("within_15pct" if abs(err_3d) <= mp.mpf("0.15") else "gt_15pct")
            )
        )
        print(
            f"{label:5s} ({z_i:2d},{n_i:3d},{a_i:3d}) | "
            f"{comp['E']:4d} {comp['F']:4d} {comp['T']:3d} {comp['H']:3d} {comp['beta1']:3d} | "
            f"{mp.nstr(kirch_ratio, 6):>8s} | "
            f"{mp.nstr(ratio_pred_meas_1d, 5):>6s} ({fmt_pct(err_1d, 3):>8s}) | "
            f"{mp.nstr(ratio_pred_meas_3d, 5):>6s} ({fmt_pct(err_3d, 3):>8s}) | "
            f"{mp.nstr(unit_free_over_2h_3d, 6):>8s} vs {mp.nstr(unit_free_over_2h_ame, 6):>8s}",
            flush=True,
        )
        benchmark_rows.append(
            {
                "nuclide": label,
                "Z": z_i,
                "N": n_i,
                "A": a_i,
                "simplicial_counts": {
                    "E_edges": comp["E"],
                    "F_two_facets": comp["F"],
                    "T_tetrahedra": comp["T"],
                    "H_hinges": comp["H"],
                    "beta_1_cycles": comp["beta1"],
                    "n_pn_edges": res3["n_pn_edges"],
                    "n_active_faces": res3["n_active_faces"],
                    "n_alpha_2p2n_tets": res3["n_alpha_tets"],
                    "n_active_hinges": res3["n_active_hinges"],
                },
                "kirchhoff_1skeleton_ratio_over_K2": fmt(kirch_ratio),
                "legacy_1d_chain": {
                    "note": note_1d,
                    "edges_1d": a_i - 1,
                    "n_pn_1d": 1,
                    "B_pred_MeV": fmt(b_1d),
                    "pred_over_meas": fmt(ratio_pred_meas_1d),
                    "rel_err": fmt(err_1d),
                },
                "zero_fit_3d_tetrahedral_beta_coulomb": {
                    "e_sum_MeV": fmt(res3["e_sum_MeV"]),
                    "f_sum_MeV": fmt(res3["f_sum_MeV"]),
                    "t_sum_MeV": fmt(res3["t_sum_MeV"]),
                    "h_sum_MeV": fmt(res3["h_sum_MeV"]),
                    "coulomb_3d_MeV": fmt(res3["coul_beta_MeV"]),
                    "B_pred_MeV": fmt(b_3d),
                    "B_pred_over_A_MeV": fmt(b_3d / mp.mpf(a_i)),
                    "B_over_B2H_unit_free": fmt(unit_free_over_2h_3d),
                    "pred_over_meas": fmt(ratio_pred_meas_3d),
                    "rel_err": fmt(err_3d),
                    "verdict_bucket": verdict_bucket,
                },
                "zero_fit_3d_tetrahedral_casimir_coulomb": {
                    "coulomb_3d_MeV": fmt(res3["coul_cas_MeV"]),
                    "B_pred_MeV": fmt(b_3d_cas),
                    "pred_over_meas": fmt(ratio_pred_meas_3d_cas),
                    "rel_err": fmt(err_3d_cas),
                },
                "COMPARISON_AME2020": {
                    "B_exp_MeV": fmt(b_exp),
                    "B_exp_over_A_MeV": fmt(b_exp / mp.mpf(a_i)),
                    "B_exp_over_B2H_unit_free": fmt(unit_free_over_2h_ame),
                },
            }
        )

    all_stats = band_summary["All_measured_A_ge_2"]
    print(
        f"\nAll {all_stats['count']} Table-3.2b nuclides (A >= 2):\n"
        f"  Legacy 1D chain proxy : mean |dB|/B = {fmt_pct(mp.mpf(all_stats['mean_abs_rel_err_1d']), 4)}, "
        f"median = {fmt_pct(mp.mpf(all_stats['median_abs_rel_err_1d']), 4)}, "
        f"<=10%: {all_stats['within_10pct_1d']}/{all_stats['count']}\n"
        f"  3D q-tet + TV (beta)  : mean |dB|/B = {fmt_pct(mp.mpf(all_stats['mean_abs_rel_err_3d_beta']), 4)}, "
        f"median = {fmt_pct(mp.mpf(all_stats['median_abs_rel_err_3d_beta']), 4)}, "
        f"<=10%: {all_stats['within_10pct_3d_beta']}/{all_stats['count']}, "
        f"<=15%: {all_stats['within_15pct_3d_beta']}/{all_stats['count']}\n"
        f"  3D q-tet + TV (cas)   : mean |dB|/B = {fmt_pct(mp.mpf(all_stats['mean_abs_rel_err_3d_cas']), 4)}, "
        f"median = {fmt_pct(mp.mpf(all_stats['median_abs_rel_err_3d_cas']), 4)}, "
        f"<=10%: {all_stats['within_10pct_3d_cas']}/{all_stats['count']}, "
        f"<=15%: {all_stats['within_15pct_3d_cas']}/{all_stats['count']}\n"
        f"All {all_2548_summary['count']} AME2020 measured A >= 2 nuclides:\n"
        f"  3D q-tet + TV (beta)  : mean = {fmt_pct(mp.mpf(all_2548_summary['mean_abs_rel_err_3d_beta']), 4)}, "
        f"median = {fmt_pct(mp.mpf(all_2548_summary['median_abs_rel_err_3d_beta']), 4)}, "
        f"<=10%: {all_2548_summary['within_10pct_3d_beta']}/{all_2548_summary['count']}\n"
        f"  3D q-tet + TV (cas)   : mean = {fmt_pct(mp.mpf(all_2548_summary['mean_abs_rel_err_3d_cas']), 4)}, "
        f"median = {fmt_pct(mp.mpf(all_2548_summary['median_abs_rel_err_3d_cas']), 4)}, "
        f"<=10%: {all_2548_summary['within_10pct_3d_cas']}/{all_2548_summary['count']}\n"
        f"Downstream Q_beta ({downstream_qbeta['n_composite_transitions']} composite beta-):\n"
        f"  1D ruled: exo={downstream_qbeta['legacy_1d_ruled']['exothermic']}, "
        f"mean={fmt_pct(mp.mpf(downstream_qbeta['legacy_1d_ruled']['mean_abs_rel_err']), 4)}, "
        f"med={fmt_pct(mp.mpf(downstream_qbeta['legacy_1d_ruled']['median_abs_rel_err']), 4)}\n"
        f"  3D beta : exo={downstream_qbeta['zero_fit_3d_beta_coulomb']['exothermic']}, "
        f"mean={fmt_pct(mp.mpf(downstream_qbeta['zero_fit_3d_beta_coulomb']['mean_abs_rel_err']), 4)}, "
        f"med={fmt_pct(mp.mpf(downstream_qbeta['zero_fit_3d_beta_coulomb']['median_abs_rel_err']), 4)}\n"
        f"Downstream Q_alpha ({downstream_qalpha['n_alpha_emitters']} alpha emitters, self-consistent):\n"
        f"  1D chain: exo={downstream_qalpha['self_consistent_1d_chain']['exothermic']}, "
        f"mean={fmt_pct(mp.mpf(downstream_qalpha['self_consistent_1d_chain']['mean_abs_rel_err']), 4)}, "
        f"med={fmt_pct(mp.mpf(downstream_qalpha['self_consistent_1d_chain']['median_abs_rel_err']), 4)}\n"
        f"  3D beta : exo={downstream_qalpha['self_consistent_3d_beta_coulomb']['exothermic']}, "
        f"med Q={mp.nstr(mp.mpf(downstream_qalpha['self_consistent_3d_beta_coulomb']['median_Q_pred_MeV']), 4)} vs "
        f"{mp.nstr(mp.mpf(downstream_qalpha['median_Q_exp_MeV']), 4)} MeV, "
        f"mean={fmt_pct(mp.mpf(downstream_qalpha['self_consistent_3d_beta_coulomb']['mean_abs_rel_err']), 4)}, "
        f"med={fmt_pct(mp.mpf(downstream_qalpha['self_consistent_3d_beta_coulomb']['median_abs_rel_err']), 4)}\n"
        f"  3D belt : exo={downstream_qalpha['self_consistent_3d_belt_occlusion']['exothermic']} (sharp={downstream_qalpha['self_consistent_3d_belt_occlusion']['exothermic_sharp_hoop']}), "
        f"med Q={mp.nstr(mp.mpf(downstream_qalpha['self_consistent_3d_belt_occlusion']['median_Q_pred_MeV']), 4)} MeV, "
        f"mean={fmt_pct(mp.mpf(downstream_qalpha['self_consistent_3d_belt_occlusion']['mean_abs_rel_err']), 4)}, "
        f"med={fmt_pct(mp.mpf(downstream_qalpha['self_consistent_3d_belt_occlusion']['median_abs_rel_err']), 4)}\n"
        f"  3D belt bulk (2542): mean={fmt_pct(mp.mpf(all_stats['mean_abs_rel_err_3d_belt']), 4)}, "
        f"med={fmt_pct(mp.mpf(all_stats['median_abs_rel_err_3d_belt']), 4)}, <=10%={all_stats['within_10pct_3d_belt']}/{all_stats['count']}\n"
        f"  82/126 kink (212Po vs 208Pb): AME={mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['212Po_Q_alpha_AME_MeV']), 4)} vs {mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['208Pb_Q_alpha_AME_MeV']), 4)} MeV "
        f"(kink={mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['kink_212Po_minus_208Pb_AME_MeV']), 4)}), "
        f"smooth={mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['212Po_Q_alpha_smooth_MeV']), 4)} vs {mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['208Pb_Q_alpha_smooth_MeV']), 4)}, "
        f"belt_occ={mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['212Po_Q_alpha_belt_occ_MeV']), 4)} vs {mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['208Pb_Q_alpha_belt_occ_MeV']), 4)}, "
        f"belt_sharp={mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['212Po_Q_alpha_belt_sharp_MeV']), 4)} vs {mp.nstr(mp.mpf(downstream_qalpha['doubly_magic_82_126_shell_kink']['208Pb_Q_alpha_belt_sharp_MeV']), 4)}\n"
        f"Downstream Fusion ({downstream_fusion['n_reactions']} fuel reactions):\n"
        f"  3D beta : exo={downstream_fusion['exothermic_3d_beta']}/{downstream_fusion['n_reactions']}, "
        f"mean |dQ|/Q={fmt_pct(mp.mpf(downstream_fusion['mean_abs_rel_err_Q']), 4)}, "
        f"med |dQ|/Q={fmt_pct(mp.mpf(downstream_fusion['median_abs_rel_err_Q']), 4)}, "
        f"Sd(6Li)={mp.nstr(mp.mpf(downstream_fusion['Sd_6Li_pred_MeV']), 4)} vs {mp.nstr(mp.mpf(downstream_fusion['Sd_6Li_AME2020_MeV']), 4)} MeV",
        flush=True,
    )

    # 6. Build certified Witness JSON
    wb = WitnessBuilder(
        "tetrahedral-3d-electrical-stokes-binding-table-probe",
        engine="mpmath (85-dps quantum-6j + Cholesky Kirchhoff + FCC simplicial Stokes)",
        start_time=t0,
    )
    wb.set_description(
        "Zero-fit 85-dps 3D FCC q-tetrahedral electrical-Stokes + Turaev-Viro hinge simplicial "
        "binding benchmark across all 2,542 Table-3.2b and 2,548 measured AME2020 nuclides (A = 2..270), "
        "10 representative nuclides (2H..238U), 1,009 composite Q_beta^- transitions, 1,051 derived Q_alpha "
        "emitters, and 12 light-ion fusion reactions, anchored strictly at (m_e, q_0) with free_parameters = 0 "
        "and benchmarked head-to-head against the legacy 1D p..p n..n chain proxy. "
        "Lean companion: QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation (Refs: qou-clkh, qou-ijm3)."
    )
    wb.add_parameter("free_parameters", 0)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", SER_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter("ln_q0", fmt(ln_q0))

    wb.add_data(
        "derived_scales_from_me_q0",
        {
            "free_parameters": 0,
            "hbar_q0": fmt(hbar_q0),
            "M1_linear_q_inv": fmt(m1_lin),
            "q0_times_M1_linear": fmt(q_m1_lin),
            "B1_K2_markov_dimless": fmt(b1_k2_markov),
            "B1_K2_markov_bond_only_dimless": fmt(b1_k2_markov_bond),
            "B1_K2_split_union_zero_point_markov": fmt(slot1["b1_k2_split_zero_point_markov"]),
            "w_like_over_w_pn_slot1": fmt(w_like_ratio),
            "w_like_over_w_pn_slot1_old_zero_point": fmt(w_like_ratio_old_zero_point),
            "b_pair_me_q0_MeV": fmt(b_pair_mev),
            "b_pair_me_q0_MeV_old_zero_point": fmt(b_pair_mev_old_zero_point),
            "zero_point_convention": (
                "level-consistent (PR #10984): B measured against the same 3A strands with no bond "
                "letters (split union), not against A x (3-strand nucleon)"
            ),
            "A3_A4_strong_source": (
                "graph weights (edge + face rho_Q1 + tetrahedron rho_Q1^2 + hinge) for every A; the full "
                "9/12-strand word values are recorded under fullword_a34_diagnostic and are not scored "
                "(owner ruling 2026-12-03, PR #10984)"
                if not args.fullword_a34
                else "COMPARISON ARM: full 9/12-strand word at A = 3, 4, graph weights at A >= 5"
            ),
            "fullword_bond_ratio_over_K2": {k: fmt(v) for k, v in fullword_ratio_spread.items()},
            "rho_Q1_kenyon_qtet": fmt(rho_q1),
            "eta_TV_hinge_gluing": fmt(eta_tv),
            "alpha_em_inv_form_B": fmt(one / alpha_em),
            "f_s_jackson_qhankel": fmt(f_s_hankel),
            "D_beta_gap_dimless": fmt(rad_beta),
            "D_casimir_h2C_dimless": fmt(rad_cas),
            "e_coul_nn_beta_MeV": fmt(e_coul_beta_mev),
            "e_coul_nn_casimir_MeV": fmt(e_coul_cas_mev),
            "tait_cushion_R0": fmt(r0_tait),
            "tait_cushion_alpha_SM": fmt(alpha_sm),
            "tait_cushion_beta_SM": fmt(beta_sm),
            "tait_cushion_D_inf": fmt(alpha_sm / beta_sm),
            "legacy_1d_alpha_qclt_MeV": fmt(alpha_qclt),
            "legacy_1d_f_like_ruled": fmt(f_like_ruled),
        },
    )
    fullword_diag = {}
    for lab, z_i, n_i in (("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2)):
        a_i = z_i + n_i
        r_fw = eval_nuclide_3d(
            comp_by_a[a_i], z_i, b_pair_mev, w_like_ratio, rho_q1, eta_tv,
            e_coul_beta_mev, e_coul_cas_mev, fullword_ratio=fullword_diag_ratio,
        )
        r_gr = eval_nuclide_3d(
            comp_by_a[a_i], z_i, b_pair_mev, w_like_ratio, rho_q1, eta_tv,
            e_coul_beta_mev, e_coul_cas_mev,
        )
        b_exp_i = mp.mpf(str(ame_by_zn[(z_i, n_i)]["binding_energy_total_keV"])) / thousand
        fullword_diag[lab] = {
            "fullword_strong_over_b_pair": fmt(fullword_diag_ratio[a_i]),
            "fullword_B_beta_MeV": fmt(r_fw["b_pred_beta_MeV"]),
            "fullword_rel_err_vs_AME": fmt(r_fw["b_pred_beta_MeV"] / b_exp_i - one),
            "graph_B_beta_MeV": fmt(r_gr["b_pred_beta_MeV"]),
            "graph_rel_err_vs_AME": fmt(r_gr["b_pred_beta_MeV"] / b_exp_i - one),
            "graph_strong_over_b_pair": fmt(r_gr["b_strong_MeV"] / b_pair_mev),
        }
    wb.add_data(
        "fullword_a34_diagnostic",
        {
            "status": "DIAGNOSTIC, NOT SCORED (owner ruling 2026-12-03, PR #10984)",
            "source": "k4-colour-tower-slots-k2.witness.json, Cell G, k = 1, Markov arm, bond-only (split union)",
            "why_not_scored": (
                "Q_alpha and fusion Q-values subtract B(4He) from graph-weight nuclei; scoring the full-word "
                "4He mixes levels across the A = 4/5 seam (0 of 1051 alpha decays exothermic vs 233)"
            ),
            "nuclides": fullword_diag,
        },
    )
    wb.add_data("ame2020_band_comparison_2542", band_summary)
    wb.add_data("ame2020_all_measured_2548", all_2548_summary)
    wb.add_data("representative_benchmarks_10", benchmark_rows)
    wb.add_data("downstream_composite_qbeta_1009", downstream_qbeta)
    wb.add_data("downstream_derived_qalpha_1051", downstream_qalpha)
    wb.add_data("downstream_fusion_12_reactions", downstream_fusion)
    wb.add_data(
        "epistemic_scope_and_honesty",
        {
            "status": "DIAGNOSTIC / EXPLORATORY ZERO-FIT SIMPLICIAL BENCHMARK (AME2020 comparison only)",
            "lean_proved": [
                "QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.oneDimSortedChain_linear_deficit",
                "QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.alphaTetrahedron_simplicial_counts",
                "QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.polytetrahedralStack_counts",
                "QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.fccUnitCubeHinge_combinatorics",
                "QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.threeDimTetrahedralCluster_saturation",
                "QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation.shermanMorrisonSpectralCushion_and_qtet_enclosures",
            ],
            "open_questions": [
                "Deriving the 3-quark-strand vertex port-sharing rule and selecting the linear spectral measure q_0 * M_1(q_0^{-1}) vs M_1(q_0^{-2}) from the full 3A-strand multi-colour M_tower state sum.",
                "Incorporating Mayer-Jensen spin-orbit shell closures responsible for the ~9-12% magic-shell residuals on 12C, 16O, 40Ca, and 56Fe and local sub-MeV discrete steps in Q_beta^- / Q_alpha.",
            ],
        },
    )

    # Structural & mathematical assertions (never fitted to empirical miss sizes)
    wb.add_assertion(
        "k2_slot1_85dps_matches_10804_witness",
        computed=fmt(diff_k2_10804, 15),
        expected="0",
        tolerance="1e-22",
        source="85-dps quantum-6j K_2 B1_dimensionless vs whole-nucleus-weight-state.witness.json",
    )
    wb.add_assertion(
        "k2_bond_only_matches_k4_colour_tower_witness",
        computed=fmt(diff_k2_bond_k4w, 15),
        expected="0",
        tolerance="1e-20",
        source="this probe's m1(split) - m1(K_2) vs k4-colour-tower-slots-k2 2H B_k_split_union_dimless (k=1, Cell G)",
    )
    wb.add_assertion(
        "cholesky_kirchhoff_matches_cushion_dropOne_K3_K4",
        computed=fmt(cholesky_cushion_dev, 15),
        expected="0",
        tolerance="1e-75",
        source="Tr((I_A + beta_SM * L_{K_A})^{-1}) Cholesky identity vs Cushion.dropOne",
    )
    wb.add_assertion(
        "grouped_evaluator_matches_per_simplex_reference",
        computed=fmt(grouped_vs_reference_max_rel, 15),
        expected="0",
        tolerance="1e-75",
        source=(
            f"eval_nuclide_3d (integer-grouped) vs eval_nuclide_3d_reference on "
            f"{grouped_vs_reference_n} nuclides, max relative deviation over every mpf field"
        ),
    )
    wb.add_assertion(
        "k4_alpha_simplex_exact_counts",
        computed=1
        if (
            comp_by_a[4]["E"] == 6
            and comp_by_a[4]["F"] == 4
            and comp_by_a[4]["T"] == 1
            and comp_by_a[4]["beta1"] == 3
        )
        else 0,
        expected=1,
        tolerance=0,
        source="alphaTetrahedron_simplicial_counts (E=6, F=4, T=1, beta_1=3)",
    )
    wb.add_assertion(
        "fcc_k5_exclusion_softens_coulomb_for_all_Z_ge_5",
        computed=1 if max_z_ge5_coul_ratio < one else 0,
        expected=1,
        tolerance=0,
        source="fccUnitCubeHinge_combinatorics + threeDimTetrahedralCluster_saturation (sum_{i<j} d_NN/r_{ij} < C(Z,2) for all Z >= 5)",
    )
    wb.add_assertion(
        "cohort_count_matches_scorecard_table_3_2b",
        computed=len(cohort),
        expected=2542,
        tolerance=0,
        source="ACCURACY.md Table 3.2b measured AME2020 cohort (A >= 2)",
    )
    wb.add_assertion(
        "all_2542_nuclides_bound_positive_in_3d_network",
        computed=all_stats["bound_3d_beta"],
        expected=2542,
        tolerance=0,
        source="B_3D(Z, N) > 0 across 2,542 / 2,542 measured nuclides",
    )
    wb.add_assertion(
        "three_dim_network_strictly_improves_global_mean_and_median_over_1d_chain",
        computed=1
        if (
            mp.mpf(all_stats["mean_abs_rel_err_3d_beta"])
            < mp.mpf(all_stats["mean_abs_rel_err_1d"])
            and mp.mpf(all_stats["median_abs_rel_err_3d_beta"])
            < mp.mpf(all_stats["median_abs_rel_err_1d"])
        )
        else 0,
        expected=1,
        tolerance=0,
        source="3D tetrahedral electrical-Stokes network vs legacy 1D p..p n..n chain proxy",
    )

    wb.add_assertion(
        "derived_borromean_belt_magic_closures_exact",
        computed=1
        if (
            derived_caps_7 == [2, 6, 12, 8, 22, 32, 44]
            and derived_magic_7 == [2, 8, 20, 28, 50, 82, 126]
        )
        else 0,
        expected=1,
        tolerance=0,
        source="beltFolding_magic_closures_and_alpha_kink (B_3 threshold N(N+1) > 3! = 6, zero hardcoded magic numbers)",
    )
    wb.add_assertion(
        "belt_folding_strictly_increases_212po_qalpha_and_82_126_kink",
        computed=1
        if (
            qa_po212_occ > qa_po212_smooth
            and qa_po212_sharp > qa_po212_smooth
            and (qa_po212_occ - qa_pb208_occ) > (qa_po212_smooth - qa_pb208_smooth)
        )
        else 0,
        expected=1,
        tolerance=0,
        source="beltFolding_magic_closures_and_alpha_kink (locked 82/126 hoop vs loose 2p+2n alpha corner in 212Po)",
    )

    if not args.dry_run:
        wpath = wb.save()
        print(f"✓ Witness saved: {wpath} (wall {mp.nstr(mp.mpf(str(time.monotonic() - t0)), 4)} s)", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
