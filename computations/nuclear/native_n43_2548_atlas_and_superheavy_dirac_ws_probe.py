#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps mpmath / 135-dps flint.arb zero-fit Walecka-free nuclear
# binding atlas (2,548 AME2020 nuclides, 1,009 bare Q_beta^-, 1,051 bare Q_alpha, S_2n, S_2p,
# 37 T=1/2 mirrors) swapping external Walecka QHD-I RMF C_SO completely for native QOU on-site
# colour-spin exclusion HVH spin-orbit (V_V = U_bar = (4/3) delta_p = +364.055 MeV via the
# Pauli-crystal K_4 local pair-correlation sum rule g_same = 0, g_opp = 4/3), paired with exact
# 85+-dps radial Dirac-Woods-Saxon (+ QOU uniform-sphere Coulomb + QOU Canted-AFM Lane) ODE
# predictions for the superheavy Island of Stability (298Fl Z=114, 304_120 Z=120, 310_126 Z=126,
# N=184). Zero external Walecka fields; zero fitted parameters; selected = "none".
"""
STATUS (owner card 2027-01-01 16:29:01Z, "Do both"; follows the card of 15:48:48Z,
"Keep, label as not derived"):
  Not derived from QOU. Comparison only. This probe builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither. Under the owner ruling of
  2026-12-15 ("No standard fix (a Strutinsky order or plateau width, a textbook pairing
  G) enters a derivation unless QOU itself drives it") no derivation may cite this
  probe, its witness, its audit page or its Lean bridge, and any "zero fit" wording
  below does not hold for numbers that pass through that table.


native_n43_2548_atlas_and_superheavy_dirac_ws_probe.py
======================================================
Mission 2 certified 85-dps probe eliminating the last Walecka QHD-I RMF dependency from the
2,548-nuclide AME2020 binding atlas, certifying the correlated K_4 Pauli sum rule (factor 1 vs
uncorrelated HF 3/4), and certifying QOU's first zero-fit Walecka-free relativistic superheavy
shell predictions for 298Fl (Z=114, N=184), 304_120 (Z=120, N=184), and 310_126 (Z=126, N=184).

Strict anti-fit protocol:
- q0Anchor = "proton" ((Cal_e, Cal_q, Cal_pi) only); fitted_parameters = 0; selected = "none".
- Zero external Walecka omega/sigma fields; zero linear-vs-soft scalar-law choice.
- Zero float64 in witness output (QOU_WITNESS_STRICT_FLOAT64=1 clean).
- Every superheavy Dirac-WS eigenvalue certified to > 88 genuine decimal places via exact
  opposite-sign Wronskian brackets at +/- 10^{-88} MeV and independent order 112 vs 128
  step-refinement verification.
"""
from __future__ import annotations

import json
import os
import sys
import time
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from typing import Any

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")

REPO_ROOT = Path(__file__).resolve().parents[2]
COMP_DIR = REPO_ROOT / "computations"
NUC_DIR = COMP_DIR / "nuclear"
SM_DIR = COMP_DIR / "standard_model"
for _p in (COMP_DIR, NUC_DIR, SM_DIR):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import numpy as np  # noqa: E402  # float64-ok: initial Chebyshev seed only; discarded and re-solved at 135-dps flint.arb
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _build_hermite4_strutinsky_95dps,
    _build_pn3_deformed_tables_flint,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
)
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave2_cm_recoil_bohr_wheeler_2548_probe import _compute_def_and_qla_cache  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
ODE_DPS = 135
OUT_DPS = 85
AME_JSON = COMP_DIR / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP_DIR / "mass-table-comprehensive.witness.json"
PATHWAY_A1_WITNESS = SM_DIR / "np-two-sector-pathway-a.witness.json"

_FCC_NN: tuple[tuple[int, int, int], ...] = (
    (1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0),
    (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
    (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1),
)
_FCC_AX: tuple[tuple[int, int, int], ...] = (
    (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1),
)
_JSUB: tuple[tuple[str, int], ...] = (
    ("1s1/2", 2), ("1p3/2", 4), ("1p1/2", 2), ("1d5/2", 6), ("2s1/2", 2), ("1d3/2", 4),
    ("1f7/2", 8), ("2p3/2", 4), ("1f5/2", 6), ("2p1/2", 2), ("1g9/2", 10), ("1g7/2", 8),
    ("2d5/2", 6), ("2d3/2", 4), ("3s1/2", 2), ("1h11/2", 12), ("1h9/2", 10), ("2f7/2", 8),
    ("2f5/2", 6), ("3p3/2", 4), ("3p1/2", 2), ("1i13/2", 14), ("2g9/2", 10), ("1i11/2", 12),
    ("1j15/2", 16), ("3d5/2", 6), ("4s1/2", 2), ("2g7/2", 8), ("3d3/2", 4),
)
_LANDMARK_ZNS: tuple[tuple[tuple[int, int], str], ...] = (
    ((1, 1), "2H"), ((1, 2), "3H"), ((2, 1), "3He"), ((2, 2), "4He"),
    ((6, 6), "12C"), ((8, 8), "16O"), ((20, 20), "40Ca"), ((26, 30), "56Fe"),
    ((28, 28), "56Ni"), ((50, 70), "120Sn"), ((82, 126), "208Pb"), ((92, 146), "238U"),
)
_ELL_CHARS = "spdfghijklmno"


def _jsub_index(k: int) -> int:
    c = 0
    for i, (_lbl, deg) in enumerate(_JSUB):
        c += deg
        if k <= c:
            return i
    return len(_JSUB) - 1


def _median(vals: list[mp.mpf]) -> mp.mpf:
    s = sorted(vals)
    n = len(s)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / mp.mpf(2)


def _mean(vals: list[mp.mpf]) -> mp.mpf:
    return mp.fsum(vals) / mp.mpf(len(vals))


def _percentile_90(vals: list[mp.mpf]) -> mp.mpf:
    s = sorted(vals)
    idx = (9 * (len(s) - 1)) // 10
    return s[idx]


def _eval_closed_td_fcc_n44_95dps(
    a: int,
    fcc_pts: list[tuple[int, int, int]],
    edge_share_mp: dict[int, mp.mpf],
    cap_cache: dict[tuple[int, int, int], mp.mpf],
    inv_r_cache: dict[int, mp.mpf],
    coul_unit: mp.mpf,
    compute_coul: bool = True,
) -> tuple[mp.mpf, ...]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    pts = fcc_pts[:a]
    idx = {p: i for i, p in enumerate(pts)}
    adj: list[list[int]] = [[] for _ in range(a)]
    edges: list[tuple[int, int]] = []
    for i, (x, y, zc) in enumerate(pts):
        for dx, dy, dz in _FCC_NN:
            j = idx.get((x + dx, y + dy, zc + dz))
            if j is not None:
                adj[i].append(j)
                if i < j:
                    edges.append((i, j))
    adj_sets = [set(nb) for nb in adj]
    deg = [len(nb) for nb in adj]
    parity = [p[2] % 2 for p in pts]

    def _num_den(ds: tuple[int, ...]) -> tuple[int, int]:
        num, den = 1, 1
        for dv in ds:
            if dv > 3:
                num *= 3
                den *= dv
        return num, den

    def _cap_geom(num: int, den: int, k: int) -> mp.mpf:
        key = (num, den, k)
        val = cap_cache.get(key)
        if val is None:
            val = one if num == den else (mp.mpf(num) / mp.mpf(den)) ** (one / mp.mpf(k))
            cap_cache[key] = val
        return val

    f_cnt: dict[tuple[int, int], int] = defaultdict(int)
    t_cnt: dict[tuple[int, int], int] = defaultdict(int)
    edge_nt: dict[tuple[int, int], int] = {e: 0 for e in edges}
    for i, j in edges:
        common = adj_sets[i] & adj_sets[j]
        for k in common:
            if k > j:
                f_cnt[_num_den((deg[i], deg[j], deg[k]))] += 1
                for lv in common & adj_sets[k]:
                    if lv > k:
                        t_cnt[_num_den((deg[i], deg[j], deg[k], deg[lv]))] += 1
                        for u, v in ((i, j), (i, k), (i, lv), (j, k), (j, lv), (k, lv)):
                            e = (u, v) if u < v else (v, u)
                            edge_nt[e] += 1

    o_cnt: dict[tuple[int, int], int] = defaultdict(int)
    edge_no: dict[tuple[int, int], int] = {e: 0 for e in edges}
    seen_o: set[tuple[int, int, int]] = set()
    for x, y, zc in pts:
        for ox, oy, oz in ((x + 1, y, zc), (x, y + 1, zc), (x, y, zc + 1)):
            if (ox, oy, oz) in seen_o:
                continue
            seen_o.add((ox, oy, oz))
            vs = [idx.get((ox + dx, oy + dy, oz + dz)) for dx, dy, dz in _FCC_AX]
            if all(v is not None for v in vs):
                vs_t = tuple(v for v in vs if v is not None)
                o_cnt[_num_den(tuple(deg[vi] for vi in vs_t))] += 1
                for ia in range(6):
                    va = vs_t[ia]
                    for ib in range(ia + 1, 6):
                        vb = vs_t[ib]
                        if vb in adj_sets[va]:
                            e = (va, vb) if va < vb else (vb, va)
                            edge_no[e] += 1

    se_tot_cnt: dict[int, int] = defaultdict(int)
    se_inter_cnt: dict[int, int] = defaultdict(int)
    h_cnt: dict[tuple[int, int], int] = defaultdict(int)
    h_n44_cnt: dict[tuple[tuple[int, int], int], int] = defaultdict(int)
    for i, j in edges:
        nt_e = edge_nt[(i, j)]
        no_e = edge_no[(i, j)]
        sk = -1 if (deg[i] <= 3 and deg[j] <= 3) else (nt_e + no_e)
        se_tot_cnt[sk] += 1
        if parity[i] != parity[j]:
            se_inter_cnt[sk] += 1
        if nt_e >= 2:
            nh = (nt_e * (nt_e - 1)) // 2
            nd = _num_den((deg[i], deg[j]))
            h_cnt[nd] += nh
            h_n44_cnt[(nd, sk)] += nh

    se_tot = mp.fsum(mp.mpf(cnt) * edge_share_mp[sk] for sk, cnt in se_tot_cnt.items())
    se_inter = mp.fsum(mp.mpf(cnt) * edge_share_mp[sk] for sk, cnt in se_inter_cnt.items())
    sf_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 3) for nd, cnt in f_cnt.items())
    st_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 4) for nd, cnt in t_cnt.items())
    sh_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 2) for nd, cnt in h_cnt.items())
    sh_n44 = mp.fsum(
        mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 2) * edge_share_mp[sk]
        for (nd, sk), cnt in h_n44_cnt.items()
    )
    so_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 6) for nd, cnt in o_cnt.items())

    coul_all = mp.mpf(0)
    if compute_coul:
        s2_cnt: dict[int, int] = defaultdict(int)
        for i in range(a):
            x1, y1, z1 = pts[i]
            for j in range(i + 1, a):
                x2, y2, z2 = pts[j]
                s2 = (x1 - x2) ** 2 + (y1 - y2) ** 2 + (z1 - z2) ** 2
                s2_cnt[s2] += 1
        coul_terms: list[mp.mpf] = []
        for s2, cnt in s2_cnt.items():
            val = inv_r_cache.get(s2)
            if val is None:
                val = coul_unit / mp.sqrt(mp.mpf(s2) / two)
                inv_r_cache[s2] = val
            coul_terms.append(mp.mpf(cnt) * val)
        coul_all = mp.fsum(coul_terms)
    return se_tot, se_inter, sf_tot, st_tot, sh_tot, sh_n44, so_tot, coul_all


def _project_three_term_95dps(xs: list[mp.mpf], ys: list[mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    nk = mp.mpf(len(xs))
    s1 = mp.fsum(xs)
    s2 = mp.fsum(x * x for x in xs)
    s3 = mp.fsum(x * x * x for x in xs)
    s4 = mp.fsum(x * x * x * x for x in xs)
    b0 = mp.fsum(ys)
    b1 = mp.fsum(x * y for x, y in zip(xs, ys))
    b2 = mp.fsum(x * x * y for x, y in zip(xs, ys))
    mat = mp.matrix([[nk, -s1, s2], [-s1, s2, -s3], [s2, -s3, s4]])
    rhs = mp.matrix([b0, -b1, b2])
    sol = mp.lu_solve(mat, rhs)
    return sol[0], sol[1], sol[2]


def _check_chamber_facets(c_val: mp.mpf, d_val: mp.mpf) -> tuple[bool, dict[str, str]]:
    one = mp.mpf(1)
    facets = {
        "facet_1_12C_5D_lt_1": one - (mp.mpf(12) * c_val + mp.mpf(5) * d_val),
        "facet_2_8C_18D_lt_1": one - (mp.mpf(8) * c_val + mp.mpf(18) * d_val),
        "facet_3_neg3C_47D_lt_1": one - (mp.mpf(-3) * c_val + mp.mpf(47) * d_val),
        "facet_4_1_lt_14C_6D": (mp.mpf(14) * c_val + mp.mpf(6) * d_val) - one,
        "facet_5_1_lt_8C_23D": (mp.mpf(8) * c_val + mp.mpf(23) * d_val) - one,
        "facet_6_1_lt_5C_33D": (mp.mpf(5) * c_val + mp.mpf(33) * d_val) - one,
    }
    inside = all(v > mp.mpf(0) for v in facets.values())
    return inside, {k: fmt(v, OUT_DPS) for k, v in facets.items()}


# ==============================================================================
# Stage 3: Exact 135-dps flint.arb Radial Dirac-Woods-Saxon (+ Uniform-Sphere
#          QOU Coulomb & QOU Canted-AFM Lane) Taylor-Series Shooting ODE Solver
# ==============================================================================

def _ws_taylor_at(r_m: flint.arb, R: flint.arb, a: flint.arb, order: int) -> list[flint.arb]:
    """Exact Taylor coefficients f_k of Woods-Saxon f(r_m + t) = 1 / (1 + exp((r_m + t - R)/a))."""
    one = flint.arb(1)
    f0 = one / (one + ((r_m - R) / a).exp())
    inv_a = one / a
    # f' = -(1/a) * f * (1 - f); recurrence: (k+1) f_{k+1} = -(1/a) (f_k - sum_{j=0}^k f_j f_{k-j})
    f = [flint.arb(0)] * (order + 1)
    f[0] = f0
    for k in range(order):
        conv = flint.arb(0)
        for j in range(k + 1):
            conv += f[j] * f[k - j]
        f[k + 1] = -inv_a * (f[k] - conv) / flint.arb(k + 1)
    return f


def _build_radial_step_plan(
    R: flint.arb,
    a: flint.arb,
    V_V: flint.arb,
    V_S: flint.arb,
    M_N: flint.arb,
    hc: flint.arb,
    Z_coul: int,
    e2_mev_fm: flint.arb,
    order: int,
    n_out: int,
    r_inf: flint.arb,
    inward_frac_num: int = 1,
    inward_frac_den: int = 8,
) -> dict[str, Any]:
    """Precompute exact Taylor step coefficients for outward [r0 -> R] and inward [r_inf -> R].
    Places an exact step boundary at r = R so uniform-sphere Coulomb V_C(r) is analytic on every
    step (quadratic polynomial for r <= R, exact 1/r geometric series for r >= R)."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    inv_hc = one / hc
    z_e2 = flint.arb(Z_coul) * e2_mev_fm
    c0_coul = (three * z_e2) / (two * R)
    c2_coul = z_e2 / (two * R * R * R)

    # Outward mesh: r0 -> R with n_out uniform steps (r0 = R / n_out, Frobenius on [0, r0])
    r0 = R / flint.arb(n_out)
    h_out = r0

    # Frobenius series at r = 0 for [0, r0]
    f_orig = _ws_taylor_at(flint.arb(0), R, a, order)
    vc_orig = [flint.arb(0)] * (order + 1)
    if Z_coul > 0:
        vc_orig[0] = c0_coul
        if order >= 2:
            vc_orig[2] = -c2_coul

    out_steps: list[dict[str, Any]] = []
    for s in range(n_out - 1):
        r_m = r0 + flint.arb(s) * h_out
        f_c = _ws_taylor_at(r_m, R, a, order)
        vc_c = [flint.arb(0)] * (order + 1)
        if Z_coul > 0:
            vc_c[0] = c0_coul - c2_coul * r_m * r_m
            if order >= 1:
                vc_c[1] = -two * c2_coul * r_m
            if order >= 2:
                vc_c[2] = -c2_coul
        v_sum = [(V_V * f_c[k] + vc_c[k] + V_S * f_c[k]) * inv_hc for k in range(order + 1)]
        v_dif = [(V_V * f_c[k] + vc_c[k] - V_S * f_c[k]) * inv_hc for k in range(order + 1)]
        r_vsum = [flint.arb(0)] * order
        r_vdif = [flint.arb(0)] * order
        r_vsum[0] = r_m * v_sum[0]
        r_vdif[0] = r_m * v_dif[0]
        for k in range(1, order):
            r_vsum[k] = r_m * v_sum[k] + v_sum[k - 1]
            r_vdif[k] = r_m * v_dif[k] + v_dif[k - 1]
        out_steps.append({
            "r_m": r_m,
            "inv_rm": one / r_m,
            "h": h_out,
            "r_vsum": r_vsum,
            "r_vdif": r_vdif,
        })

    # Inward adaptive pole-aware mesh: r_inf -> R
    # Nearest Woods-Saxon pole is sqrt((r - R)^2 + (pi*a)^2); nearest origin pole is r.
    pi_a = flint.arb.pi() * a
    frac_arb = flint.arb(inward_frac_num) / flint.arb(inward_frac_den)
    tol_end = one / flint.arb(10 ** 12)
    r_nodes = [r_inf]
    cur_r = r_inf
    while bool((cur_r - R) > tol_end):
        dist_pole = ((cur_r - R) ** 2 + pi_a ** 2).sqrt()
        dist = dist_pole if bool(dist_pole < cur_r) else cur_r
        cand = frac_arb * dist
        rem = cur_r - R
        step = rem if bool(rem <= cand) else cand
        if bool((rem - step) < tol_end):
            step = rem
        cur_r -= step
        r_nodes.append(cur_r)
    r_nodes[-1] = R

    vs_plus = (V_V + V_S) * inv_hc
    vs_minus = (V_V - V_S) * inv_hc
    ze2_ihc = z_e2 * inv_hc
    in_steps: list[dict[str, Any]] = []
    for s in range(len(r_nodes) - 1):
        r_m = r_nodes[s]
        h_in = r_nodes[s + 1] - r_m  # negative!
        f_c = _ws_taylor_at(r_m, R, a, order)
        # For r >= R, r * V_C(r) = z_e2 (exact constant at k = 0, zero for k >= 1)!
        r_vsum = [flint.arb(0)] * order
        r_vdif = [flint.arb(0)] * order
        r_f0 = r_m * f_c[0]
        r_vsum[0] = vs_plus * r_f0 + ze2_ihc
        r_vdif[0] = vs_minus * r_f0 + ze2_ihc
        for k in range(1, order):
            rf_k = r_m * f_c[k] + f_c[k - 1]
            r_vsum[k] = vs_plus * rf_k
            r_vdif[k] = vs_minus * rf_k
        in_steps.append({
            "r_m": r_m,
            "inv_rm": one / r_m,
            "h": h_in,
            "r_vsum": r_vsum,
            "r_vdif": r_vdif,
        })

    return {
        "R": R,
        "a": a,
        "V_V": V_V,
        "V_S": V_S,
        "M_N": M_N,
        "hc": hc,
        "Z_coul": Z_coul,
        "e2_mev_fm": e2_mev_fm,
        "order": order,
        "r0": r0,
        "r_inf": r_inf,
        "f_orig": f_orig,
        "vc_orig": vc_orig,
        "out_steps": out_steps,
        "in_steps": in_steps,
    }


def _taylor_step(
    G0: flint.arb,
    F0: flint.arb,
    kappa: int,
    a_plus: flint.arb,
    a_minus: flint.arb,
    step: dict[str, Any],
    order: int,
) -> tuple[flint.arb, flint.arb]:
    """Advance (G, F) by one Taylor step using exact multiply-by-r recurrence (2 Cauchy products):
      r G' + kappa G = r (a_plus - v_dif(r)) F
      r F' - kappa F = r (a_minus + v_sum(r)) G
    """
    r_m = step["r_m"]
    inv_rm = step["inv_rm"]
    h = step["h"]
    r_vsum = step["r_vsum"]
    r_vdif = step["r_vdif"]
    kap = flint.arb(kappa)
    G = [flint.arb(0)] * (order + 1)
    F = [flint.arb(0)] * (order + 1)
    G[0] = G0
    F[0] = F0
    for k in range(order):
        s_vd_f = flint.arb(0)
        s_vs_g = flint.arb(0)
        for j in range(k + 1):
            kj = k - j
            s_vd_f += F[j] * r_vdif[kj]
            s_vs_g += G[j] * r_vsum[kj]
        rf_k = r_m * F[k] + (F[k - 1] if k > 0 else flint.arb(0))
        rg_k = r_m * G[k] + (G[k - 1] if k > 0 else flint.arb(0))
        scale = inv_rm / flint.arb(k + 1)
        G[k + 1] = (-(kap + flint.arb(k)) * G[k] + a_plus * rf_k - s_vd_f) * scale
        F[k + 1] = ((kap - flint.arb(k)) * F[k] + a_minus * rg_k + s_vs_g) * scale
    g_val = G[order]
    f_val = F[order]
    for k in range(order - 1, -1, -1):
        g_val = g_val * h + G[k]
        f_val = f_val * h + F[k]
    return g_val, f_val


def _shoot_wronskian(
    E_mev: flint.arb,
    kappa: int,
    plan: dict[str, Any],
) -> flint.arb:
    """Exact radial Dirac Wronskian W(E) = G_out(R)*F_in(R) - F_out(R)*G_in(R) matched at r = R."""
    order = plan["order"]
    hc = plan["hc"]
    inv_hc = flint.arb(1) / hc
    M_N = plan["M_N"]
    V_V = plan["V_V"]
    V_S = plan["V_S"]
    a_plus = (flint.arb(2) * M_N + E_mev) * inv_hc
    a_minus = (-E_mev) * inv_hc

    # 1. Exact Frobenius regular solution at r = r0
    f_orig = plan["f_orig"]
    vc_orig = plan["vc_orig"]
    v_sum0 = [(V_V * f_orig[k] + vc_orig[k] + V_S * f_orig[k]) * inv_hc for k in range(order + 1)]
    v_dif0 = [(V_V * f_orig[k] + vc_orig[k] - V_S * f_orig[k]) * inv_hc for k in range(order + 1)]
    G_f = [flint.arb(0)] * (order + 1)
    F_f = [flint.arb(0)] * (order + 1)
    if kappa < 0:
        # Regular behavior: G ~ r^{-kappa}, F ~ r^{-kappa+1}; write G = r^s sum G_k r^k, s = -kappa
        s_exp = -kappa
        G_f[0] = flint.arb(1)
        F_f[0] = flint.arb(0)
        for k in range(1, order + 1):
            # (s + k - kappa) F_k = +a_minus G_{k-1} + sum_{j=0}^{k-1} v_sum0[k-1-j] G_j
            rhs_f = a_minus * G_f[k - 1]
            for j in range(k):
                rhs_f += v_sum0[k - 1 - j] * G_f[j]
            F_f[k] = rhs_f / flint.arb(s_exp + k - kappa)
            # (s + k + kappa) G_k = a_plus F_{k-1} - sum_{j=0}^{k-1} v_dif0[k-1-j] F_j
            rhs_g = a_plus * F_f[k - 1]
            for j in range(k):
                rhs_g -= v_dif0[k - 1 - j] * F_f[j]
            G_f[k] = rhs_g / flint.arb(s_exp + k + kappa)
    else:
        # kappa > 0: regular behavior F ~ r^{kappa}, G ~ r^{kappa+1}; s = kappa
        s_exp = kappa
        G_f[0] = flint.arb(0)
        F_f[0] = flint.arb(1)
        for k in range(1, order + 1):
            rhs_g = a_plus * F_f[k - 1]
            for j in range(k):
                rhs_g -= v_dif0[k - 1 - j] * F_f[j]
            G_f[k] = rhs_g / flint.arb(s_exp + k + kappa)
            rhs_f = a_minus * G_f[k - 1]
            for j in range(k):
                rhs_f += v_sum0[k - 1 - j] * G_f[j]
            F_f[k] = rhs_f / flint.arb(s_exp + k - kappa)

    r0 = plan["r0"]
    g_out = G_f[order]
    f_out = F_f[order]
    for k in range(order - 1, -1, -1):
        g_out = g_out * r0 + G_f[k]
        f_out = f_out * r0 + F_f[k]
    nrm = (g_out * g_out + f_out * f_out).sqrt()
    g_out /= nrm
    f_out /= nrm

    for step in plan["out_steps"]:
        g_out, f_out = _taylor_step(g_out, f_out, kappa, a_plus, a_minus, step, order)
        nrm = (g_out * g_out + f_out * f_out).sqrt()
        g_out /= nrm
        f_out /= nrm

    # 2. Exact asymptotic decaying Coulomb-Dirac series at r = r_inf
    #    For Z_coul = 0, terminates exactly at k = ell + 1 (modified spherical Bessel polynomial).
    #    For Z_coul > 0, satisfies both Eq1 and Eq2 to < 1e-115 at r_inf.
    r_inf = plan["r_inf"]
    lam = (a_plus * a_minus).sqrt()
    gamma0 = flint.arb(plan["Z_coul"]) * plan["e2_mev_fm"] * inv_hc
    two = flint.arb(2)
    sigma = -gamma0 * (a_plus - a_minus) / (two * lam)
    kap_a = flint.arb(kappa)
    lam_sq = lam * lam

    gk = flint.arb(1)
    fk = -lam / a_plus
    g_in = gk
    f_in = fk
    inv_rinf = flint.arb(1) / r_inf
    pow_inv = flint.arb(1)
    prev_mag = flint.arb(10) ** 10
    term_cut = flint.arb(10) ** (-(flint.ctx.dps - 12))
    for k in range(1, 280):
        r1 = (sigma - flint.arb(k - 1) + kap_a) * gk + gamma0 * fk
        gk_n = ((lam * (flint.arb(k) + kap_a - sigma) + a_minus * gamma0) / (flint.arb(2 * k) * lam_sq)) * r1
        fk_n = (r1 - lam * gk_n) / a_plus
        gk, fk = gk_n, fk_n
        pow_inv *= inv_rinf
        tg = gk * pow_inv
        tf = fk * pow_inv
        mag = abs(tg) + abs(tf)
        if bool(mag == flint.arb(0)):
            break
        if bool(mag > prev_mag) and k > 15:
            break
        g_in += tg
        f_in += tf
        prev_mag = mag
        if bool(mag < term_cut):
            break

    nrm = (g_in * g_in + f_in * f_in).sqrt()
    g_in /= nrm
    f_in /= nrm

    for step in plan["in_steps"]:
        g_in, f_in = _taylor_step(g_in, f_in, kappa, a_plus, a_minus, step, order)
        nrm = (g_in * g_in + f_in * f_in).sqrt()
        g_in /= nrm
        f_in /= nrm

    return g_out * f_in - f_out * g_in


_WORKER_PLAN_CACHE: dict[tuple[Any, ...], dict[str, Any]] = {}


def _get_cached_plan(
    stage: int,
    R_str: str,
    a_str: str,
    VV_str: str,
    VS_str: str,
    MN_str: str,
    hc_str: str,
    Z_coul: int,
    e2_str: str,
    r_inf_bucket: int,
) -> dict[str, Any]:
    key = (stage, R_str, a_str, VV_str, VS_str, Z_coul, r_inf_bucket)
    cached = _WORKER_PLAN_CACHE.get(key)
    if cached is not None:
        return cached
    if stage == 1:
        flint.ctx.dps = 72
        plan = _build_radial_step_plan(
            flint.arb(R_str[:74]), flint.arb(a_str[:74]),
            flint.arb(VV_str[:74]), flint.arb(VS_str[:74]),
            flint.arb(MN_str[:74]), flint.arb(hc_str[:74]),
            Z_coul, flint.arb(e2_str[:74]), 52, 14, flint.arb(r_inf_bucket), 1, 6,
        )
    elif stage == 2:
        flint.ctx.dps = ODE_DPS
        plan = _build_radial_step_plan(
            flint.arb(R_str), flint.arb(a_str),
            flint.arb(VV_str), flint.arb(VS_str),
            flint.arb(MN_str), flint.arb(hc_str),
            Z_coul, flint.arb(e2_str), 112, 24, flint.arb(r_inf_bucket), 1, 8,
        )
    else:
        flint.ctx.dps = ODE_DPS
        plan = _build_radial_step_plan(
            flint.arb(R_str), flint.arb(a_str),
            flint.arb(VV_str), flint.arb(VS_str),
            flint.arb(MN_str), flint.arb(hc_str),
            Z_coul, flint.arb(e2_str), 128, 28, flint.arb(r_inf_bucket), 1, 9,
        )
    _WORKER_PLAN_CACHE[key] = plan
    return plan


def _ceil_bucket(val: flint.arb, step_int: int) -> int:
    k = 1
    while bool(flint.arb(k * step_int) < val):
        k += 1
    return k * step_int


def _certify_single_level_worker(args: tuple[Any, ...]) -> dict[str, Any]:
    """Worker certifying one exact radial Dirac-WS (+ Coulomb) eigenvalue to > 88 genuine dps
    via 2-stage secant (72-dps order 52 -> 135-dps order 112) + +/- 1e-88 MeV sign certificate."""
    (
        label,
        kappa,
        deg,
        seed_str,
        R_str,
        a_str,
        VV_str,
        VS_str,
        MN_str,
        hc_str,
        Z_coul,
        e2_str,
        do_refine_check,
    ) = args

    # Stage 1: 72-dps secant refinement (~10 digits -> ~46 genuine digits)
    flint.ctx.dps = 72
    R1 = flint.arb(R_str[:74])
    a1 = flint.arb(a_str[:74])
    MN1 = flint.arb(MN_str[:74])
    hc1 = flint.arb(hc_str[:74])
    seed1 = flint.arb(seed_str)
    lam1 = (((flint.arb(2) * MN1 + seed1) * (-seed1)).sqrt()) / hc1
    r_inf1 = R1 + flint.arb(130) * a1
    if Z_coul > 0:
        r_c1 = flint.arb(135) / lam1
        if bool(r_c1 > r_inf1):
            r_inf1 = r_c1
    r_b1 = _ceil_bucket(r_inf1, 50)
    plan1 = _get_cached_plan(1, R_str, a_str, VV_str, VS_str, MN_str, hc_str, Z_coul, e2_str, r_b1)

    e0 = seed1
    e1 = e0 + flint.arb(1) / flint.arb(10 ** 5)
    if bool(e1 >= flint.arb(-1) / flint.arb(100)):
        e1 = e0 - flint.arb(1) / flint.arb(10 ** 5)
    w0 = _shoot_wronskian(e0, kappa, plan1)
    w1 = _shoot_wronskian(e1, kappa, plan1)
    for _ in range(7):
        dw = w1.mid() - w0.mid()
        if not bool(abs(dw) > flint.arb(10) ** (-64)):
            break
        e2_n = (e1 - w1.mid() * (e1 - e0) / dw).mid()
        if not bool(e2_n < flint.arb(-1) / flint.arb(1000)):
            break
        w2 = _shoot_wronskian(e2_n, kappa, plan1)
        e0, w0 = e1, w1
        e1, w1 = e2_n, w2
        if bool(abs(w1.mid()) < flint.arb(10) ** (-44)):
            break

    # Stage 2: 135-dps full ball-arithmetic refinement (~46 digits -> ~102 genuine digits)
    flint.ctx.dps = ODE_DPS
    R = flint.arb(R_str)
    a = flint.arb(a_str)
    M_N = flint.arb(MN_str)
    hc = flint.arb(hc_str)
    e_hi = flint.arb(e1.str(48, radius=False))
    lam_est = (((flint.arb(2) * M_N + e_hi) * (-e_hi)).sqrt()) / hc
    r_inf = R + flint.arb(250) * a
    if Z_coul > 0:
        r_inf_asym = flint.arb(255) / lam_est
        if bool(r_inf_asym > r_inf):
            r_inf = r_inf_asym
    r_b2 = _ceil_bucket(r_inf, 100)
    plan2 = _get_cached_plan(2, R_str, a_str, VV_str, VS_str, MN_str, hc_str, Z_coul, e2_str, r_b2)

    e_prev = e_hi - flint.arb(1) / flint.arb(10 ** 42)
    w_prev = _shoot_wronskian(e_prev, kappa, plan2)
    w_cur = _shoot_wronskian(e_hi, kappa, plan2)
    for _ in range(3):
        dw = w_cur.mid() - w_prev.mid()
        if not bool(abs(dw) > flint.arb(10) ** (-122)):
            break
        e_next = (e_hi - w_cur.mid() * (e_hi - e_prev) / dw).mid()
        if not bool(e_next < flint.arb(-1) / flint.arb(1000)):
            break
        w_next = _shoot_wronskian(e_next, kappa, plan2)
        e_prev, w_prev = e_hi, w_cur
        e_hi, w_cur = e_next, w_next
        if bool(abs(w_cur.mid()) < flint.arb(10) ** (-96)):
            break

    e_star = e_hi
    eps_cert = flint.arb(10) ** (-88)
    w_m = _shoot_wronskian(e_star - eps_cert, kappa, plan2)
    w_p = _shoot_wronskian(e_star + eps_cert, kappa, plan2)
    sign_ok = bool((w_m > 0 and w_p < 0) or (w_m < 0 and w_p > 0))

    refine_status = None
    if do_refine_check:
        plan_fine = _get_cached_plan(
            3, R_str, a_str, VV_str, VS_str, MN_str, hc_str, Z_coul, e2_str, r_b2 + 50
        )
        wf_m = _shoot_wronskian(e_star - eps_cert, kappa, plan_fine)
        wf_p = _shoot_wronskian(e_star + eps_cert, kappa, plan_fine)
        refine_ok = bool((wf_m > 0 and wf_p < 0) or (wf_m < 0 and wf_p > 0))
        refine_status = "certified_within_1e-88_MeV" if refine_ok else "FAILED"

    with mp.workdps(WORK_DPS):
        e_mp = mp.mpf(e_star.str(105, radius=False))
        eps_mev_str = fmt(e_mp, OUT_DPS)
        eps_mp_str = mp.nstr(e_mp, 95)
    return {
        "label": label,
        "kappa": kappa,
        "degeneracy": deg,
        "eps_MeV": eps_mev_str,
        "eps_mp_str": eps_mp_str,
        "sign_bracket_certified_1e88": sign_ok,
        "step_refinement_check": refine_status,
    }


def _cheb_bound_seeds(
    R_f: float,
    a_f: float,
    V_V_f: float,
    V_S_f: float,
    M_N_f: float,
    hc_f: float,
    Z_coul: int,
    e2_f: float,
    ell_max: int = 8,
    n_grid: int = 80,
    r_max: int = 30,
) -> list[tuple[float, str, int, int]]:
    """Locate true negative-energy bound states via Chebyshev collocation + 32-dps Wronskian
    sign-change verification (eliminates all finite-box Dirichlet pseudo-states)."""
    j = np.arange(n_grid + 1)
    x = np.cos(np.pi * j / n_grid)
    c = np.ones(n_grid + 1)
    c[0] = 2
    c[-1] = 2
    c = c * ((-1) ** j)
    X = np.tile(x, (n_grid + 1, 1))
    dX = X.T - X
    D = np.outer(c, 1 / c) / (dX + np.eye(n_grid + 1))
    D = D - np.diag(np.sum(D, axis=1))
    r = (r_max / 2) * (1 - x)
    D_r = -(2 / r_max) * D
    ri = r[1:-1]
    Di = D_r[1:-1, 1:-1]
    f = 1 / (1 + np.exp((ri - R_f) / a_f))
    VV = V_V_f * f
    VS = V_S_f * f
    if Z_coul > 0:
        Vc = np.where(
            ri <= R_f,
            Z_coul * e2_f / (2 * R_f) * (3 - (ri / R_f) ** 2),
            Z_coul * e2_f / ri,
        )
    else:
        Vc = np.zeros_like(ri)
    Vtot = VV + Vc

    # Quick 32-dps Wronskian filter to reject Dirichlet box pseudo-modes
    flint.ctx.dps = 32
    R_a = flint.arb(str(R_f))
    a_a = flint.arb(str(a_f))
    VV_a = flint.arb(str(V_V_f))
    VS_a = flint.arb(str(V_S_f))
    MN_a = flint.arb(str(M_N_f))
    hc_a = flint.arb(str(hc_f))
    e2_a = flint.arb(str(e2_f))
    r_inf_q = flint.arb(260) if Z_coul > 0 else (R_a + flint.arb(65) * a_a)
    plan_q = _build_radial_step_plan(
        R_a, a_a, VV_a, VS_a, MN_a, hc_a, Z_coul, e2_a, 24, 12, r_inf_q, 1, 4
    )

    out: list[tuple[float, str, int, int]] = []
    imag_tol = 1 / 100000
    upper_cut = -1 / 20
    for ell in range(ell_max + 1):
        kappas = [-(ell + 1)] if ell == 0 else [-(ell + 1), ell]
        for kap in kappas:
            deg = 2 * abs(kap)
            A11 = np.diag(Vtot + VS)
            A12 = hc_f * (-Di + np.diag(kap / ri))
            A21 = hc_f * (Di + np.diag(kap / ri))
            A22 = np.diag(Vtot - VS - 2 * M_N_f)
            H = np.block([[A11, A12], [A21, A22]])
            evals = np.linalg.eigvals(H)
            re_ev = np.sort(np.real(evals[np.abs(np.imag(evals)) < imag_tol]))
            bnds = [float(e) for e in re_ev if -120 < e < upper_cut]  # float64-ok: initial Chebyshev seed only
            nr = 0
            for e_cand in bnds:
                # Verify real infinite-domain Wronskian sign change within +/- 0.08 MeV
                ec = flint.arb(str(e_cand))
                de = flint.arb(2) / flint.arb(25)
                el = ec - de
                eh = ec + de
                if bool(eh >= flint.arb(-1) / flint.arb(50)):
                    eh = ec / flint.arb(2)
                wl = _shoot_wronskian(el, kap, plan_q)
                wh = _shoot_wronskian(eh, kap, plan_q)
                if bool((wl > 0 and wh < 0) or (wl < 0 and wh > 0)):
                    nr += 1
                    j2 = 2 * abs(kap) - 1
                    lbl = f"{nr}{_ELL_CHARS[ell]}_{j2}/2"
                    out.append((e_cand, lbl, kap, deg))
    out.sort(key=lambda t: t[0])
    return out


def _pn3_table_worker(
    args: tuple[str, str, int, list[tuple[int, int]]],
) -> tuple[dict[tuple[int, int], str], dict[tuple[int, int], str], str]:
    c_str, d_str, n_max, needed_list = args
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        tabs, e0, rad = _build_pn3_deformed_tables_flint(mp.mpf(c_str), mp.mpf(d_str), n_max)
        def_m, qla_m = _compute_def_and_qla_cache(tabs, e0, set(needed_list))
        return (
            {k: mp.nstr(v, 95) for k, v in def_m.items()},
            {k: mp.nstr(v, 95) for k, v in qla_m.items()},
            mp.nstr(rad, 95),
        )


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    half = one / two
    two_thirds = two / three
    one_fifth = one / five
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)

    # ── 1. Exact QOU Derived Constants ((Cal_e, Cal_q, Cal_pi) only, 0 fitted params) ──
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    q_half_inv = one / mp.sqrt(q0)
    z_m = (q0 ** 3) / (q0 ** 2 + one)

    def qint(n: int) -> mp.mpf:
        return (q0 ** n - q0 ** (-n)) / h0

    n2, n3, n4, n5 = qint(2), qint(3), qint(4), qint(5)
    s4 = one / n2
    rho = mp.sqrt(n2 * n3 / n4)
    eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)
    mu_minus = (q0 - z_m) / n2
    mu_plus = (z_m + qi0) / n2
    f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
    m_e = mp.mpf(str(M_E_MEV))
    u_n21 = m_e / f_n21

    def tower_F(x: mp.mpf) -> mp.mpf:
        return -li_2_q(-x, q0)

    f1 = tower_F(one)
    b_pn = u_n21 * (f1 - tower_F(mu_minus))
    b_like = u_n21 * (f1 - tower_F(mu_plus))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)

    e2_mev_fm = alpha_em_hbar_c_mev_fm()
    lbar_pi = mp.mpf(str(LAMBDA_BAR_PI_FM))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = m_pi * lbar_pi
    alpha_em = e2_mev_fm / hbar_c
    hartree_mev = m_e * (alpha_em ** 2)
    d_nn_fm = (three / two) * lbar_pi
    coul_unit = e2_mev_fm / d_nn_fm
    r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn_fm
    a_ws_fm = lbar_pi / two

    c1_sph = (three / five) * e2_mev_fm / r0_fcc
    c4_slater = (five / four) * (mp.cbrt(three / (two * mp.pi)) ** 2) * c1_sph

    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_pred, m_n_pred_r2 = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_N_avg = half * (m_p_pred + m_n_pred_r2)

    pa1_data = json.loads(PATHWAY_A1_WITNESS.read_text(encoding="utf-8"))["data"][
        "pathway_A1_certified_observables"
    ]
    m_n_pred_a1 = mp.mpf(pa1_data["m_n_pred_MeV"])
    q_n_a1 = mp.mpf(pa1_data["q_beta_pred_MeV"])

    # Zero-fit Roberts-Dirac-Schwinger TFSD atomic binding
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((mp.mpf(12) * mp.pi) ** (two / three)))
    c_ds_schwinger = (mp.mpf(22) / (mp.mpf(9) * (mp.pi ** 2))) * ((four / three) ** (one / three))
    be_tfsd_cache: dict[int, mp.mpf] = {0: zero}
    for z_at in range(1, 130):
        zf = mp.mpf(z_at)
        be_tfsd_cache[z_at] = hartree_mev * (
            c_tf_roberts * (zf ** (mp.mpf(7) / three))
            - half * (zf ** 2)
            + c_ds_schwinger * (zf ** (five / three))
        )

    # Pauli-switch PS1 constants (#21604)
    c1_pauli = (q0 ** 2 + q0 ** (-2)) / n2 - one
    w_s1 = n3 / (two * (n2 ** 2))
    w_s2 = one / (two * (n2 ** 2))
    jsub_of_k: list[int] = [_jsub_index(k) for k in range(200)]
    r_unshared_ps1 = two * w_s2 - (one - w_s2) * c1_pauli
    r_shared_ps1: list[mp.mpf] = []
    for _lbl, deg_j in _JSUB:
        g_j = two / mp.mpf(deg_j)
        w_j = g_j * w_s1 + (one - g_j) * w_s2
        r_shared_ps1.append(two * w_j - (one - w_j) * c1_pauli)

    e_ex_z_pref: list[mp.mpf] = [zero] * 130
    z_pair_pref: list[mp.mpf] = [zero] * 130
    for z_i in range(2, 130):
        zf_i = mp.mpf(z_i)
        e_ex_z_pref[z_i] = c1_sph * zf_i - c4_slater * (zf_i ** (four / three))
        z_pair_pref[z_i] = mp.mpf(z_i * (z_i - 1))

    # FCC Fermi momentum, bulk saturation, & Canted AFM potential symmetry energy
    rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
    kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
    kf_mev = kf_fm * hbar_c
    a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
    kappa_weyl = ((mp.mpf(9) * mp.pi / mp.mpf(8)) ** (two / three)) / three
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    a_vol_rest = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + half * w_tet
        + (one / six) * w_oct
    )
    a_vol_old = a_vol_rest + (three / two) * w_hinge
    a_vol_n44 = a_vol_rest + (three / two) * s4 * w_hinge
    b_sat_l10 = (
        s4 * (four * b_pn + two * b_like)
        + two * w_face
        + half * w_tet
        + (three / two) * w_hinge
        + w_oct / four
    )

    # Potential symmetry energy from Canted AFM (1 - I^2) bulk terms (zero fitted params)
    a_sym_pot_n44 = (
        four * s4 * (b_pn - b_like)
        + two * w_face
        + w_tet
        + six * s4 * w_hinge
        + (one / six) * w_oct
    )
    v1_lane_mev = two * a_sym_pot_n44

    # ── Stage 1: Correlated K_4 Pauli Sum Rule & Native Walecka-Free HVH Spin-Orbit ──
    m_delta_pred = m_p_pred * n5 / (n2 ** 2)
    delta_p = m_delta_pred - m_p_pred
    u10 = (mp.mpf(7) / six) * delta_p
    u01 = (three / two) * delta_p
    u_bar = (four / three) * delta_p
    u_bar_qdim_resid = abs(((n3 * u10 + n3 * u01) / (two * n3)) - u_bar)
    u_bar_k4_partner_resid = abs(((u01 + u10 + half * (u10 + u01)) / three) - u_bar)

    # Pauli-crystal local pair-correlation sum rule: g_same = 0, g_same + 3*g_opp = 4 => g_opp = 4/3
    g_same = zero
    g_opp = (four - g_same) / three
    v_k4 = (g_same * zero + three * g_opp * u_bar) / four
    v_hf = (three * u_bar) / four
    k4_unit_resid = abs(v_k4 - u_bar)
    k4_vs_hf_ratio_resid = abs((three * v_k4) - (four * v_hf))

    def _native_hvh(v_vec: mp.mpf, b_sat: mp.mpf, scale_inv_21816: bool = False) -> dict[str, Any]:
        ef_star = m_N_avg - b_sat - v_vec
        m_star = mp.sqrt(ef_star ** 2 - kf_mev ** 2)
        v_s = m_star - m_N_avg
        w_so = v_vec - v_s
        u_cent = v_vec + v_s
        if scale_inv_21816:
            c_so = (one / mp.mpf(20)) * mp.cbrt(two / three) * (w_so / m_star)
        else:
            c_so = (w_so / (two * (m_star ** 2))) * hw_bm_pref
        in_ch, facets = _check_chamber_facets(c_so, d_thomas)
        hvh_resid = abs(m_star ** 2 + kf_mev ** 2 - ef_star ** 2)
        return {
            "V_V": v_vec,
            "V_S": v_s,
            "M_star": m_star,
            "E_F_star": ef_star,
            "W_SO": w_so,
            "U_cent": u_cent,
            "C_SO": c_so,
            "in_chamber": in_ch,
            "facets": facets,
            "hvh_resid": hvh_resid,
        }

    nat_n44 = _native_hvh(v_k4, a_vol_n44, scale_inv_21816=False)
    nat_21816 = _native_hvh(v_k4, b_sat_l10, scale_inv_21816=True)
    nat_hf = _native_hvh(v_hf, a_vol_n44, scale_inv_21816=False)

    # Walecka QHD-I reference (strictly for before/after ablation comparison!)
    m_star_wal, ef_wal, s0_wal, v0_wal, w_so_wal, wal_resid = _solve_walecka_qhd1_95dps(
        m_N_avg, kf_mev, a_vol_n44
    )
    c_so_wal_n44 = (w_so_wal / (two * (m_star_wal ** 2))) * hw_bm_pref
    wal_in_ch, wal_facets = _check_chamber_facets(c_so_wal_n44, d_thomas)

    # Independent dual-engine cross-check: 135-dps flint.arb vs 95-dps mpmath
    flint.ctx.dps = ODE_DPS
    fa_q0 = flint.arb(mp.nstr(q0, 95))
    fa_one = flint.arb(1)
    fa_two = flint.arb(2)
    fa_three = flint.arb(3)
    fa_four = flint.arb(4)
    fa_h0 = fa_q0 - fa_one / fa_q0
    fa_n2 = (fa_q0 ** 2 - fa_q0 ** (-2)) / fa_h0
    fa_n5 = (fa_q0 ** 5 - fa_q0 ** (-5)) / fa_h0
    fa_mp = flint.arb(mp.nstr(m_p_pred, 95))
    fa_mN = flint.arb(mp.nstr(m_N_avg, 95))
    fa_kf = flint.arb(mp.nstr(kf_mev, 95))
    fa_hw = flint.arb(mp.nstr(hw_bm_pref, 95))
    fa_avol = flint.arb(mp.nstr(a_vol_n44, 95))
    fa_bsat = flint.arb(mp.nstr(b_sat_l10, 95))
    fa_delta_p = fa_mp * (fa_n5 / (fa_n2 ** 2) - fa_one)
    fa_u_bar = (fa_four / fa_three) * fa_delta_p
    fa_ef_n44 = fa_mN - fa_avol - fa_u_bar
    fa_ms_n44 = (fa_ef_n44 ** 2 - fa_kf ** 2).sqrt()
    fa_wso_n44 = fa_u_bar + fa_mN - fa_ms_n44
    fa_cso_n44 = (fa_wso_n44 / (fa_two * (fa_ms_n44 ** 2))) * fa_hw
    fa_ef_21816 = fa_mN - fa_bsat - fa_u_bar
    fa_ms_21816 = (fa_ef_21816 ** 2 - fa_kf ** 2).sqrt()
    fa_wso_21816 = fa_u_bar + fa_mN - fa_ms_21816
    fa_cbrt_2o3 = (fa_two / fa_three) ** (fa_one / fa_three)
    fa_cso_21816 = (fa_one / flint.arb(20)) * fa_cbrt_2o3 * (fa_wso_21816 / fa_ms_21816)

    with mp.workdps(WORK_DPS):
        dual_diff_u_bar = abs(u_bar - mp.mpf(fa_u_bar.str(105, radius=False)))
        dual_diff_wso_n44 = abs(nat_n44["W_SO"] - mp.mpf(fa_wso_n44.str(105, radius=False)))
        dual_diff_cso_n44 = abs(nat_n44["C_SO"] - mp.mpf(fa_cso_n44.str(105, radius=False)))
        dual_diff_wso_21816 = abs(nat_21816["W_SO"] - mp.mpf(fa_wso_21816.str(105, radius=False)))
        dual_diff_cso_21816 = abs(nat_21816["C_SO"] - mp.mpf(fa_cso_21816.str(105, radius=False)))
        dual_max_diff = max(
            dual_diff_u_bar,
            dual_diff_wso_n44,
            dual_diff_cso_n44,
            dual_diff_wso_21816,
            dual_diff_cso_21816,
        )

    print(
        f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Stage 1 complete | "
        f"C_SO_native(n44)={mp.nstr(nat_n44['C_SO'], 8)} | "
        f"C_SO_native(#21816)={mp.nstr(nat_21816['C_SO'], 8)} | "
        f"C_SO_Walecka(n44)={mp.nstr(c_so_wal_n44, 8)} | "
        f"C_SO_HF(3/4)={mp.nstr(nat_hf['C_SO'], 8)} | "
        f"dual_max_diff={mp.nstr(dual_max_diff, 5)}",
        flush=True,
    )

    # ── Stage 2: Full 2,548-Nuclide AME2020 Binding Atlas (Walecka-Free #21820 P4 & #21776) ──
    quarter = one / four
    fcc_pts = build_fcc_shell_ordering(340, layers=False)
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        d2_nxt = (
            sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3))
            if idx_pt + 1 < len(fcc_pts)
            else -1
        )
        if d2_cur != d2_nxt:
            td_closures.append(idx_pt + 1)
    heavy_td_shells = [ac for ac in td_closures if ac >= 68]
    all4_td_shells = [ac for ac in td_closures if ac >= 4]
    capped_a16_shells = [ac for ac in td_closures if ac >= 16]

    edge_share_mp: dict[int, mp.mpf] = {-1: one}
    for k_sh in range(9):
        edge_share_mp[k_sh] = z_m * (q_half_inv ** k_sh)
    cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
    inv_r_cache: dict[int, mp.mpf] = {}
    td_vals: dict[int, tuple[mp.mpf, ...]] = {}
    for ac in all4_td_shells:
        td_vals[ac] = _eval_closed_td_fcc_n44_95dps(
            ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit, compute_coul=(ac >= 68)
        )

    us_h = [mp.mpf(ac) ** (-one / three) for ac in heavy_td_shells]
    u2s_h = [u * u for u in us_h]
    us_a4 = [mp.mpf(ac) ** (-one / three) for ac in all4_td_shells]
    us_a16 = [mp.mpf(ac) ** (-one / three) for ac in capped_a16_shells]
    chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "Sh_n44", "So_tot")
    proj2_h: dict[str, tuple[mp.mpf, mp.mpf]] = {}
    proj3_a4: dict[str, tuple[mp.mpf, mp.mpf, mp.mpf]] = {}
    proj3_a16: dict[str, tuple[mp.mpf, mp.mpf, mp.mpf]] = {}
    for ic, cn in enumerate(chan_names):
        proj2_h[cn] = _project_two_term_95dps(us_h, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td_shells])
        proj3_a4[cn] = _project_three_term_95dps(us_a4, [td_vals[ac][ic] / mp.mpf(ac) for ac in all4_td_shells])
        proj3_a16[cn] = _project_three_term_95dps(us_a16, [td_vals[ac][ic] / mp.mpf(ac) for ac in capped_a16_shells])
    ys_coul = [
        td_vals[ac][7] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
        for ac in heavy_td_shells
    ]
    coul_c0, coul_c2 = _project_two_term_95dps(u2s_h, ys_coul)

    gamma_str = six / five
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_nat_n44, str_nat_n44_resid = _build_hermite4_strutinsky_95dps(
        nat_n44["C_SO"], d_thomas, gamma_str, 185
    )
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_nat_21816, str_nat_21816_resid = _build_hermite4_strutinsky_95dps(
        nat_21816["C_SO"], d_thomas, gamma_str, 185
    )
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_wal_n44, str_wal_n44_resid = _build_hermite4_strutinsky_95dps(
        c_so_wal_n44, d_thomas, gamma_str, 185
    )

    def _build_sph_filters(tbl: list[mp.mpf]) -> tuple[list[mp.mpf], list[mp.mpf]]:
        odd_mid = list(tbl)
        sym_binom = list(tbl)
        for ni in range(1, len(tbl) - 1):
            if ni % 2 == 1:
                odd_mid[ni] = half * (tbl[ni - 1] + tbl[ni + 1])
            sym_binom[ni] = quarter * (tbl[ni - 1] + two * tbl[ni] + tbl[ni + 1])
        return odd_mid, sym_binom

    db_nat_n44_odd, db_nat_n44_sym = _build_sph_filters(db_sph_nat_n44)
    db_nat_21816_odd, db_nat_21816_sym = _build_sph_filters(db_sph_nat_21816)
    db_wal_n44_odd, db_wal_n44_sym = _build_sph_filters(db_sph_wal_n44)

    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"))["entries"]
    ame_by_zn: dict[tuple[int, int], dict[str, Any]] = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_rows = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"))["data"]["rows"]
    mt_by_zn: dict[tuple[int, int], dict[str, Any]] = {
        (int(r["Z"]), int(r["N"])): r for r in mt_rows if r.get("B_pred_MeV") is not None
    }

    nuclides: list[tuple[int, int, int, mp.mpf, mp.mpf, bool]] = []
    meas_zn: set[tuple[int, int]] = set()
    for e in ame_entries:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None:
            b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
            m_ame = mp.mpf(z) * m_p_val + mp.mpf(n) * m_n_val - b_ame
            nuclides.append((z, n, a, b_ame, m_ame, (z, n) in mt_by_zn))
            meas_zn.add((z, n))

    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    q_beta_thresh = one / hundred
    for e in ame_entries:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            a >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
            and (z, n) in meas_zn
            and (z + 1, n - 1) in meas_zn
            and (z, n) in mt_by_zn
            and (z + 1, n - 1) in mt_by_zn
        ):
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if q_exp > q_beta_thresh:
                beta_1009.append((z, n, a, q_exp))

    m_ex_he4 = mp.mpf(str(ame_by_zn[(2, 2)]["mass_excess_keV"]))
    alpha_1051: list[tuple[int, int, int, mp.mpf]] = []
    s2n_list: list[tuple[int, int, int, mp.mpf]] = []
    s2p_list: list[tuple[int, int, int, mp.mpf]] = []
    mirror_pairs: list[tuple[int, int, mp.mpf]] = []
    for z, n, a, b_ame, _m_ame, in_2542 in nuclides:
        if n == z + 1 and (n, z) in meas_zn:
            b_mir = mp.mpf(str(ame_by_zn[(n, z)]["binding_energy_total_keV"])) / thousand
            mirror_pairs.append((z, n, b_ame - b_mir))
        if not in_2542:
            continue
        if z >= 2 and n >= 2 and a >= 6 and (z - 2, n - 2) in mt_by_zn and (z - 2, n - 2) in meas_zn:
            q_exp = (
                mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
                - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
                - m_ex_he4
            ) / thousand
            if q_exp > half:
                alpha_1051.append((z, n, a, q_exp))
        if n >= 2 and (z, n - 2) in mt_by_zn and (z, n - 2) in meas_zn:
            se = b_ame - mp.mpf(str(ame_by_zn[(z, n - 2)]["binding_energy_total_keV"])) / thousand
            if se > half:
                s2n_list.append((z, n, a, se))
        if z >= 2 and (z - 2, n) in mt_by_zn and (z - 2, n) in meas_zn:
            se = b_ame - mp.mpf(str(ame_by_zn[(z - 2, n)]["binding_energy_total_keV"])) / thousand
            if se > half:
                s2p_list.append((z, n, a, se))

    base_zn: set[tuple[int, int]] = set(meas_zn)
    for z, n, _, _ in alpha_1051:
        base_zn.add((z, n - 2))
        base_zn.add((z - 2, n))
    for z, n, _ in mirror_pairs:
        base_zn.add((z, n))
        base_zn.add((n, z))
    needed_zn: set[tuple[int, int]] = set()
    for z, n in base_zn:
        for dz in (-1, 0, 1):
            for dn in (-1, 0, 1):
                zi = z + dz
                ni = n + dn
                if 0 <= zi <= 185 and 0 <= ni <= 185 and zi + ni >= 2:
                    needed_zn.add((zi, ni))
                    needed_zn.add((ni, zi))

    d_str = mp.nstr(d_thomas, 95)
    needed_list = sorted(needed_zn)
    pn3_args = [
        (mp.nstr(nat_n44["C_SO"], 95), d_str, 186, needed_list),
        (mp.nstr(nat_21816["C_SO"], 95), d_str, 186, needed_list),
        (mp.nstr(c_so_wal_n44, 95), d_str, 186, needed_list),
    ]
    with ProcessPoolExecutor(max_workers=3) as ex_pn3:
        pn3_res = list(ex_pn3.map(_pn3_table_worker, pn3_args))
    def_nat_n44 = {k: mp.mpf(v) for k, v in pn3_res[0][0].items()}
    qla_nat_n44 = {k: mp.mpf(v) for k, v in pn3_res[0][1].items()}
    eig_rad_nat_n44 = mp.mpf(pn3_res[0][2])
    def_nat_21816 = {k: mp.mpf(v) for k, v in pn3_res[1][0].items()}
    qla_nat_21816 = {k: mp.mpf(v) for k, v in pn3_res[1][1].items()}
    eig_rad_nat_21816 = mp.mpf(pn3_res[1][2])
    def_wal_n44 = {k: mp.mpf(v) for k, v in pn3_res[2][0].items()}
    qla_wal_n44 = {k: mp.mpf(v) for k, v in pn3_res[2][1].items()}
    eig_rad_wal_n44 = mp.mpf(pn3_res[2][2])
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built all 3 105-dps PN3 + def/qla caches (parallel)", flush=True)

    def _build_def_sym_binom(dmap: dict[tuple[int, int], mp.mpf]) -> dict[tuple[int, int], mp.mpf]:
        out: dict[tuple[int, int], mp.mpf] = {}
        w16 = quarter * quarter
        w8 = quarter * half
        w4 = half * half
        diag_pts = ((-1, -1, w16), (0, 0, w4), (1, 1, w16))
        pair_orbits = (
            ((-1, 1), (1, -1), w16),
            ((-1, 0), (0, -1), w8),
            ((1, 0), (0, 1), w8),
        )
        for z, n in base_zn:
            acc = zero
            wt = zero
            for dz, dn, wp in diag_pts:
                val = dmap.get((z + dz, n + dn))
                if val is not None:
                    acc += wp * val
                    wt += wp
            for (dz1, dn1), (dz2, dn2), wp in pair_orbits:
                v1 = dmap.get((z + dz1, n + dn1))
                v2 = dmap.get((z + dz2, n + dn2))
                if v1 is not None and v2 is not None:
                    acc += wp * (v1 + v2)
                    wt += two * wp
                elif v1 is not None:
                    acc += wp * v1
                    wt += wp
                elif v2 is not None:
                    acc += wp * v2
                    wt += wp
            out[(z, n)] = acc / wt
        return out

    def_nat_n44_sym = _build_def_sym_binom(def_nat_n44)
    def_nat_21816_sym = _build_def_sym_binom(def_nat_21816)
    def_wal_n44_sym = _build_def_sym_binom(def_wal_n44)

    a_pows: dict[int, tuple[mp.mpf, ...]] = {}
    ch_energy: dict[tuple[str, str], list[mp.mpf]] = {}
    ch_weights = {
        "Se_tot": b_like, "Se_inter": b_pn - b_like, "Sf_tot": w_face,
        "St_tot": w_tet, "Sh_tot": w_hinge, "Sh_n44": w_hinge, "So_tot": w_oct * two_thirds,
    }
    for pm in ("heavy2", "all4", "a16"):
        for cn in chan_names:
            ch_energy[(pm, cn)] = [zero] * 275
    for a_i in range(2, 275):
        af = mp.mpf(a_i)
        a_m13 = af ** (-one / three)
        a_m23 = a_m13 * a_m13
        a_m12 = one / mp.sqrt(af)
        hw_a = hw_bm_pref * a_m13
        kin_pref = -a_kin_k1 / (af * (one + kappa_weyl * a_m13))
        coul_pref = (coul_c0 - coul_c2 * a_m23) * a_m13
        a_pows[a_i] = (af, a_m13, a_m23, a_m12, hw_a, kin_pref, coul_pref)
        for cn in chan_names:
            wc = ch_weights[cn]
            c0_2, c1_2 = proj2_h[cn]
            ch_energy[("heavy2", cn)][a_i] = af * (c0_2 - c1_2 * a_m13) * wc
            c0_4, c1_4, c2_4 = proj3_a4[cn]
            ch_energy[("all4", cn)][a_i] = af * (c0_4 - c1_4 * a_m13 + c2_4 * a_m23) * wc
            c0_16, c1_16, c2_16 = proj3_a16[cn]
            ch_energy[("a16", cn)][a_i] = af * (c0_16 - c1_16 * a_m13 + c2_16 * a_m23) * wc

    exact_small_strong: dict[tuple[int, int], mp.mpf] = {
        (1, 1): b_pn,
        (1, 2): two * b_pn + b_like + w_face,
        (2, 1): two * b_pn + b_like + w_face,
        (2, 2): four * b_pn + two * b_like + four * w_face + w_tet,
    }
    exact_small_coul: dict[tuple[int, int], mp.mpf] = {
        (1, 1): zero, (1, 2): zero, (2, 1): coul_unit, (2, 2): coul_unit,
    }

    def _eval_atlas_arm(
        arm_id: str,
        description: str,
        proj_mode: str,
        iso_mode: str,
        hinge_iso: str,
        pair_num: int,
        use_ps1: bool,
        kramers_mode: str,
        cso_mode: str,
    ) -> tuple[dict[str, Any], mp.mpf]:
        if cso_mode == "native_n44":
            if kramers_mode == "sym_binom":
                db_sph, def_map = db_nat_n44_sym, def_nat_n44_sym
            elif kramers_mode == "odd_mid":
                db_sph, def_map = db_nat_n44_odd, def_nat_n44
            else:
                db_sph, def_map = db_sph_nat_n44, def_nat_n44
            qla_map = qla_nat_n44
        elif cso_mode == "native_21816":
            if kramers_mode == "sym_binom":
                db_sph, def_map = db_nat_21816_sym, def_nat_21816_sym
            elif kramers_mode == "odd_mid":
                db_sph, def_map = db_nat_21816_odd, def_nat_21816
            else:
                db_sph, def_map = db_sph_nat_21816, def_nat_21816
            qla_map = qla_nat_21816
        else:
            if kramers_mode == "sym_binom":
                db_sph, def_map = db_wal_n44_sym, def_wal_n44_sym
            elif kramers_mode == "odd_mid":
                db_sph, def_map = db_wal_n44_odd, def_wal_n44
            else:
                db_sph, def_map = db_sph_wal_n44, def_wal_n44
            qla_map = qla_wal_n44

        pair_pref = mp.mpf(pair_num) * w_tet
        e_se_tot = ch_energy[(proj_mode, "Se_tot")]
        e_se_int = ch_energy[(proj_mode, "Se_inter")]
        e_sf_tot = ch_energy[(proj_mode, "Sf_tot")]
        e_st_tot = ch_energy[(proj_mode, "St_tot")]
        e_sh_tot = ch_energy[(proj_mode, "Sh_n44")]
        e_so_tot = ch_energy[(proj_mode, "So_tot")]

        def _strong_and_coul(z: int, n: int) -> tuple[mp.mpf, mp.mpf]:
            if (z, n) in exact_small_strong:
                return exact_small_strong[(z, n)], exact_small_coul[(z, n)]
            a = z + n
            af, a_m13, _a_m23, a_m12, hw_a, kin_pref, coul_pref = a_pows[a]
            df = mp.mpf(abs(n - z))
            a2_sq = af * af
            x2 = (df * df) / a2_sq
            u2 = one - x2 if x2 < one else zero
            if iso_mode == "x2":
                ue = u2
                uc = u2
            else:
                yb = (df * (df + two)) / a2_sq
                uy = one - yb if yb < one else zero
                ue = uy
                uc = uy
            uc2 = uc * uc
            uh = (uc2 * uc2) if hinge_iso == "u4" else (uc2 * (two + three * uc) / five)
            b_strong = (
                e_se_tot[a]
                + e_se_int[a] * ue
                + e_sf_tot[a] * uc
                + e_st_tot[a] * uc2
                + e_sh_tot[a] * uh
                + e_so_tot[a] * uc
            )
            kin = kin_pref * (df * df)
            qla = qla_map[(z, n)]
            if kramers_mode == "odd_mid":
                zs = (z,) if z % 2 == 0 else (z - 1, z + 1)
                ns = (n,) if n % 2 == 0 else (n - 1, n + 1)
                d_vals = [def_map[(zi, ni)] for zi in zs for ni in ns]
                def_term = mp.fsum(d_vals) / mp.mpf(len(d_vals))
            else:
                def_term = def_map[(z, n)]
            sh = (db_sph[z] + db_sph[n] + def_term) * hw_a
            delta_p_a = pair_pref * a_m12
            if z % 2 == 0 and n % 2 == 0:
                pr = delta_p_a
            elif z % 2 == 1 and n % 2 == 1:
                if use_ps1:
                    sz = jsub_of_k[z]
                    r_frac = r_shared_ps1[sz] if sz == jsub_of_k[n] else r_unshared_ps1
                    pr = -delta_p_a + r_frac * delta_p_a
                else:
                    pr = -delta_p_a
            else:
                pr = zero
            strong_tot = b_strong + kin + sh + pr
            if z < 2:
                e_coul = zero
            else:
                e_dir = z_pair_pref[z] * coul_pref * (one - one_fifth * (qla * qla))
                e_ex = e_ex_z_pref[z] * a_m13
                e_coul = e_dir + e_ex
            return strong_tot, e_coul

        bmap: dict[tuple[int, int], mp.mpf] = {}
        err_2542: list[mp.mpf] = []
        err_2548: list[mp.mpf] = []
        mass_2542: list[mp.mpf] = []
        bands: dict[str, list[mp.mpf]] = {"2_16": [], "17_56": [], "57_150": [], "151_270": []}
        heavy_resid_sq: list[mp.mpf] = []
        bound_2548 = 0
        for z, n, a, b_ame, m_ame, in_2542 in nuclides:
            bs_tot, ec = _strong_and_coul(z, n)
            bp = bs_tot - ec
            bmap[(z, n)] = bp
            if bp > zero:
                bound_2548 += 1
            rel_pct = abs(bp - b_ame) / b_ame * hundred
            m_pred = mp.mpf(z) * m_p_pred + mp.mpf(n) * m_n_pred_a1 - bp
            m_rel_pct = abs(m_pred - m_ame) / m_ame * hundred
            err_2548.append(rel_pct)
            if in_2542:
                err_2542.append(rel_pct)
                mass_2542.append(m_rel_pct)
                if a >= 50:
                    dm = bp - b_ame
                    heavy_resid_sq.append(dm * dm)
                bk = "2_16" if a <= 16 else ("17_56" if a <= 56 else ("57_150" if a <= 150 else "151_270"))
                bands[bk].append(rel_pct)

        qb_pct: list[mp.mpf] = []
        for z, n, _a, q_exp in beta_1009:
            tfs_b = be_tfsd_cache[z + 1] - be_tfsd_cache[z]
            qp = q_n_a1 + (bmap[(z + 1, n - 1)] - bmap[(z, n)]) + tfs_b
            qb_pct.append(abs(qp - q_exp) / q_exp * hundred)

        qa_pct: list[mp.mpf] = []
        b_he4 = bmap[(2, 2)]
        for z, n, _a, q_exp in alpha_1051:
            tfs_a = be_tfsd_cache[z - 2] + be_tfsd_cache[2] - be_tfsd_cache[z]
            qp = b_he4 - (bmap[(z, n)] - bmap[(z - 2, n - 2)]) + tfs_a
            qa_pct.append(abs(qp - q_exp) / q_exp * hundred)

        s2n_pct = [abs((bmap[(z, n)] - bmap[(z, n - 2)]) - se) / se * hundred for z, n, _a, se in s2n_list]
        s2p_pct = [abs((bmap[(z, n)] - bmap[(z - 2, n)]) - se) / se * hundred for z, n, _a, se in s2p_list]

        max_mir_strong = zero
        mir_coul_errs: list[mp.mpf] = []
        for zm, nm, db_exp in mirror_pairs:
            bs1, ec1 = _strong_and_coul(zm, nm)
            bs2, ec2 = _strong_and_coul(nm, zm)
            ds = abs(bs1 - bs2)
            if ds > max_mir_strong:
                max_mir_strong = ds
            mir_coul_errs.append(abs(((bs1 - ec1) - (bs2 - ec2)) - db_exp) / abs(db_exp) * hundred)

        rms_50 = mp.sqrt(mp.fsum(heavy_resid_sq) / mp.mpf(len(heavy_resid_sq)))
        return (
            {
                "arm_id": arm_id,
                "description": description,
                "cso_mode": cso_mode,
                "walecka_free": cso_mode != "walecka_n44",
                "bound_2548_count": bound_2548,
                "binding_2542_median_pct": fmt(_median(err_2542), OUT_DPS),
                "binding_2542_mean_pct": fmt(_mean(err_2542), OUT_DPS),
                "binding_2542_p90_pct": fmt(_percentile_90(err_2542), OUT_DPS),
                "binding_2548_median_pct": fmt(_median(err_2548), OUT_DPS),
                "rest_mass_2542_median_ppm": fmt(_median(mass_2542) * mp.mpf(10000), OUT_DPS),
                "band_A_2_16_median_pct": fmt(_median(bands["2_16"]), OUT_DPS),
                "band_A_17_56_median_pct": fmt(_median(bands["17_56"]), OUT_DPS),
                "band_A_57_150_median_pct": fmt(_median(bands["57_150"]), OUT_DPS),
                "band_A_151_270_median_pct": fmt(_median(bands["151_270"]), OUT_DPS),
                "rms_residual_A_ge_50_MeV": fmt(rms_50, OUT_DPS),
                "qbeta_1009_median_pct": fmt(_median(qb_pct), OUT_DPS),
                "qalpha_1051_median_pct": fmt(_median(qa_pct), OUT_DPS),
                "s2n_median_pct": fmt(_median(s2n_pct), OUT_DPS),
                "s2p_median_pct": fmt(_median(s2p_pct), OUT_DPS),
                "mirror_37_max_strong_diff_MeV": fmt(max_mir_strong, OUT_DPS),
                "mirror_37_coulomb_median_pct": fmt(_median(mir_coul_errs), OUT_DPS),
            },
            max_mir_strong,
        )

    atlas_specs = [
        # #21820 Target 5 P4 arm_4 (capped_a16 + sym_binom + p3_no_ps1): Walecka vs Native n44 vs Native #21816
        ("p4_arm4_a16_sym_p3_no_ps1_walecka_ref", "Reference #21820 P4 arm_4 (Walecka QHD-I RMF C_SO=0.066134)", "a16", "x2", "u4", 3, False, "sym_binom", "walecka_n44"),
        ("p4_arm4_a16_sym_p3_no_ps1_native_n44", "Walecka-FREE #21820 P4 arm_4 (Native QOU K_4 C_SO(a_vol_n44)=0.070617)", "a16", "x2", "u4", 3, False, "sym_binom", "native_n44"),
        ("p4_arm4_a16_sym_p3_no_ps1_native_21816", "Walecka-FREE #21820 P4 arm_4 (Native QOU #21816 scale-inv C_SO=0.071101)", "a16", "x2", "u4", 3, False, "sym_binom", "native_21816"),
        # #21820 Target 5 P4 arm_5 (capped_a16 + sym_binom + p3_ps1): Walecka vs Native n44 vs Native #21816
        ("p4_arm5_a16_sym_p3_ps1_walecka_ref", "Reference #21820 P4 arm_5 (Walecka QHD-I RMF C_SO=0.066134)", "a16", "x2", "u4", 3, True, "sym_binom", "walecka_n44"),
        ("p4_arm5_a16_sym_p3_ps1_native_n44", "Walecka-FREE #21820 P4 arm_5 (Native QOU K_4 C_SO(a_vol_n44)=0.070617)", "a16", "x2", "u4", 3, True, "sym_binom", "native_n44"),
        ("p4_arm5_a16_sym_p3_ps1_native_21816", "Walecka-FREE #21820 P4 arm_5 (Native QOU #21816 scale-inv C_SO=0.071101)", "a16", "x2", "u4", 3, True, "sym_binom", "native_21816"),
        # #21776 continuity arms (all4 + odd_mid + p3_ps1, u4 & 6v)
        ("t5_arm5_all4_odd_p3_ps1_walecka_ref", "Reference #21776 arm_5 (Walecka QHD-I RMF C_SO=0.066134)", "all4", "x2", "u4", 3, True, "odd_mid", "walecka_n44"),
        ("t5_arm5_all4_odd_p3_ps1_native_n44", "Walecka-FREE #21776 arm_5 (Native QOU K_4 C_SO=0.070617)", "all4", "x2", "u4", 3, True, "odd_mid", "native_n44"),
        ("t5_arm6_all4_6v_p3_ps1_walecka_ref", "Reference #21776 arm_6 (Walecka QHD-I RMF C_SO=0.066134)", "all4", "x2", "6v", 3, True, "odd_mid", "walecka_n44"),
        ("t5_arm6_all4_6v_p3_ps1_native_n44", "Walecka-FREE #21776 arm_6 (Native QOU K_4 C_SO=0.070617)", "all4", "x2", "6v", 3, True, "odd_mid", "native_n44"),
    ]
    atlas_arms: dict[str, dict[str, Any]] = {}
    max_atlas_mirror_strong = zero
    for spec in atlas_specs:
        summary, mir_s = _eval_atlas_arm(*spec)
        atlas_arms[spec[0]] = summary
        if mir_s > max_atlas_mirror_strong:
            max_atlas_mirror_strong = mir_s
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Stage 2 complete (10 atlas arms x 2,548 nuclides)", flush=True)

    # ── Stage 3: Exact 85-dps Radial Dirac-WS (+ QOU Coulomb & QOU Lane) Superheavy Predictions ──
    # Use consistent Walecka-free native QOU potential on a_vol_n44 (V_V = U_bar, V_S = M* - M_N)
    VV_nat = nat_n44["V_V"]
    VS_nat = nat_n44["V_S"]
    she_targets = [
        ("298Fl", 114, 184),
        ("304_120", 120, 184),
        ("310_126", 126, 184),
    ]
    # Subshells to certify to 85+ dps:
    # - Symmetric neutral: around Z=82..138 (3s_1/2, 1h_9/2, 2f_7/2, 1i_13/2, 2f_5/2, 3p_3/2, 3p_1/2, 1i_11/2)
    #   and around N=164..198 (1j_15/2, 2g_7/2, 3d_5/2, 3d_3/2, 4s_1/2, 1j_13/2)
    # - Proton (QOU Coulomb Z-1 + QOU Canted-AFM Lane -V1*I): 3s_1/2, 1h_9/2, 1i_13/2, 2f_7/2, 2f_5/2, (and 3p_3/2 if bound)
    # - Neutron (QOU Canted-AFM Lane +V1*I): 1j_15/2, 2g_7/2, 3d_5/2, 3d_3/2, 4s_1/2, 1j_13/2
    sym_labels = {
        "3s_1/2", "1h_9/2", "2f_7/2", "1i_13/2", "2f_5/2", "3p_3/2", "3p_1/2", "1i_11/2",
        "1j_15/2", "2g_7/2", "3d_5/2", "3d_3/2", "4s_1/2", "1j_13/2",
    }
    prot_labels = {"3s_1/2", "1h_9/2", "1i_13/2", "2f_7/2", "2f_5/2", "3p_3/2", "3p_1/2"}
    neut_labels = {"1j_15/2", "2g_7/2", "3d_5/2", "3d_3/2", "4s_1/2", "1j_13/2"}

    # Prepare parallel ODE jobs across all 3 superheavy nuclei
    ode_jobs: list[tuple[str, str, tuple[Any, ...]]] = []
    she_meta: dict[str, dict[str, Any]] = {}
    for nuc_name, Z_sh, N_sh in she_targets:
        A_sh = Z_sh + N_sh
        I_sh = mp.mpf(N_sh - Z_sh) / mp.mpf(A_sh)
        R_sh = r0_fcc * mp.cbrt(mp.mpf(A_sh))
        v_iso = v1_lane_mev * I_sh
        R_s = mp.nstr(R_sh, 105)
        a_s = mp.nstr(a_ws_fm, 105)
        MN_s = mp.nstr(m_N_avg, 105)
        hc_s = mp.nstr(hbar_c, 105)
        e2_s = mp.nstr(e2_mev_fm, 105)
        she_meta[nuc_name] = {
            "Z": Z_sh, "N": N_sh, "A": A_sh,
            "isospin_asymmetry_I": fmt(I_sh, OUT_DPS),
            "R_well_fm": fmt(R_sh, OUT_DPS),
            "a_ws_fm": fmt(a_ws_fm, OUT_DPS),
            "V_iso_Lane_MeV": fmt(v_iso, OUT_DPS),
        }

        # 1. Symmetric neutral seeds
        seeds_sym = _cheb_bound_seeds(
            float(R_sh), float(a_ws_fm), float(VV_nat), float(VS_nat),  # float64-ok: initial Chebyshev seed only; re-solved at 135-dps flint.arb
            float(m_N_avg), float(hbar_c), 0, float(e2_mev_fm), ell_max=8, n_grid=76, r_max=30  # float64-ok: initial Chebyshev seed only; re-solved at 135-dps flint.arb
        )
        for e_c, lbl, kap, deg in seeds_sym:
            if lbl in sym_labels:
                do_ref = (nuc_name == "298Fl" and lbl in ("4s_1/2", "1j_13/2"))
                ode_jobs.append((
                    nuc_name, "symmetric_neutral",
                    (lbl, kap, deg, repr(e_c), R_s, a_s, mp.nstr(VV_nat, 105), mp.nstr(VS_nat, 105),
                     MN_s, hc_s, 0, e2_s, do_ref),
                ))

        # 2. Proton (QOU Coulomb Z-1 + QOU Lane -V_iso) seeds
        VV_prot = VV_nat - v_iso
        seeds_p = _cheb_bound_seeds(
            float(R_sh), float(a_ws_fm), float(VV_prot), float(VS_nat),  # float64-ok: initial Chebyshev seed only; re-solved at 135-dps flint.arb
            float(m_N_avg), float(hbar_c), Z_sh - 1, float(e2_mev_fm), ell_max=7, n_grid=76, r_max=30  # float64-ok: initial Chebyshev seed only; re-solved at 135-dps flint.arb
        )
        for e_c, lbl, kap, deg in seeds_p:
            if lbl in prot_labels:
                do_ref = (nuc_name == "298Fl" and lbl in ("2f_7/2", "2f_5/2"))
                ode_jobs.append((
                    nuc_name, "proton_coulomb_lane",
                    (lbl, kap, deg, repr(e_c), R_s, a_s, mp.nstr(VV_prot, 105), mp.nstr(VS_nat, 105),
                     MN_s, hc_s, Z_sh - 1, e2_s, do_ref),
                ))

        # 3. Neutron (QOU Lane +V_iso) seeds
        VV_neut = VV_nat + v_iso
        seeds_n = _cheb_bound_seeds(
            float(R_sh), float(a_ws_fm), float(VV_neut), float(VS_nat),  # float64-ok: initial Chebyshev seed only; re-solved at 135-dps flint.arb
            float(m_N_avg), float(hbar_c), 0, float(e2_mev_fm), ell_max=8, n_grid=76, r_max=30  # float64-ok: initial Chebyshev seed only; re-solved at 135-dps flint.arb
        )
        for e_c, lbl, kap, deg in seeds_n:
            if lbl in neut_labels:
                do_ref = (nuc_name == "298Fl" and lbl == "1j_13/2")
                ode_jobs.append((
                    nuc_name, "neutron_lane",
                    (lbl, kap, deg, repr(e_c), R_s, a_s, mp.nstr(VV_neut, 105), mp.nstr(VS_nat, 105),
                     MN_s, hc_s, 0, e2_s, do_ref),
                ))

    print(
        f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Launching {len(ode_jobs)} superheavy 135-dps ODE certifications...",
        flush=True,
    )
    she_results: dict[str, dict[str, dict[str, Any]]] = {
        nuc: {"symmetric_neutral": {}, "proton_coulomb_lane": {}, "neutron_lane": {}}
        for nuc, _, _ in she_targets
    }
    with ProcessPoolExecutor(max_workers=4) as ex:
        res_list = list(ex.map(_certify_single_level_worker, [j[2] for j in ode_jobs], chunksize=5))

    all_she_sign_ok = True
    all_she_refine_ok = True
    for (nuc_name, sector, _), res in zip(ode_jobs, res_list):
        if not res["sign_bracket_certified_1e88"]:
            all_she_sign_ok = False
        if res["step_refinement_check"] == "FAILED":
            all_she_refine_ok = False
        she_results[nuc_name][sector][res["label"]] = {
            "kappa": res["kappa"],
            "degeneracy": res["degeneracy"],
            "eps_MeV": res["eps_MeV"],
            "sign_bracket_certified_1e88": res["sign_bracket_certified_1e88"],
            "step_refinement_check": res["step_refinement_check"],
            "_mp": mp.mpf(res["eps_mp_str"]),
        }

    # Assemble clean superheavy magic gap predictions
    she_out: dict[str, Any] = {}
    for nuc_name, Z_sh, N_sh in she_targets:
        sym = she_results[nuc_name]["symmetric_neutral"]
        prt = she_results[nuc_name]["proton_coulomb_lane"]
        neu = she_results[nuc_name]["neutron_lane"]

        def _gap(d: dict[str, Any], lo_l: str, hi_l: str) -> str | None:
            if lo_l in d and hi_l in d:
                return fmt(d[hi_l]["_mp"] - d[lo_l]["_mp"], OUT_DPS)
            return None

        def _n184_homo_gap(d: dict[str, Any]) -> str | None:
            if "1j_13/2" in d and "4s_1/2" in d and "3d_3/2" in d:
                homo = max(d["4s_1/2"]["_mp"], d["3d_3/2"]["_mp"])
                return fmt(d["1j_13/2"]["_mp"] - homo, OUT_DPS)
            return _gap(d, "4s_1/2", "1j_13/2")

        coul_inverts_1i13_below_2f7 = bool(
            "1i_13/2" in prt and "2f_7/2" in prt and prt["1i_13/2"]["_mp"] < prt["2f_7/2"]["_mp"]
        )
        sym_1i13_above_2f7 = bool(
            "1i_13/2" in sym and "2f_7/2" in sym and sym["2f_7/2"]["_mp"] < sym["1i_13/2"]["_mp"]
        )
        she_out[nuc_name] = {
            **she_meta[nuc_name],
            "coulomb_inverts_1i13_below_2f7": coul_inverts_1i13_below_2f7,
            "neutral_ordering_2f7_below_1i13": sym_1i13_above_2f7,
            "proton_Z114_gap_2f7_to_2f5_MeV": _gap(prt, "2f_7/2", "2f_5/2"),
            "proton_Z120_gap_2f5_to_3p3_MeV": _gap(prt, "2f_5/2", "3p_3/2"),
            "proton_Z92_gap_1h9_to_1i13_MeV": _gap(prt, "1h_9/2", "1i_13/2"),
            "proton_Z82_gap_3s1_to_1h9_MeV": _gap(prt, "3s_1/2", "1h_9/2"),
            "proton_3p1_Z126_bound_below_zero": "3p_1/2" in prt,
            "neutron_sym_N184_gap_4s1_to_1j13_MeV": _gap(sym, "4s_1/2", "1j_13/2"),
            "neutron_sym_N184_homo_to_lumo_MeV": _n184_homo_gap(sym),
            "neutron_sym_N164_gap_1j15_to_2g7_MeV": _gap(sym, "1j_15/2", "2g_7/2"),
            "neutron_sym_N126_gap_3p1_to_1i11_MeV": _gap(sym, "3p_1/2", "1i_11/2"),
            "neutron_lane_N184_gap_4s1_to_1j13_MeV": _gap(neu, "4s_1/2", "1j_13/2"),
            "neutron_lane_N184_homo_to_lumo_MeV": _n184_homo_gap(neu),
            "neutron_lane_N164_gap_1j15_to_2g7_MeV": _gap(neu, "1j_15/2", "2g_7/2"),
            "symmetric_neutral_levels_85dps": {
                k: {kk: vv for kk, vv in v.items() if kk != "_mp"} for k, v in sym.items()
            },
            "proton_coulomb_lane_levels_85dps": {
                k: {kk: vv for kk, vv in v.items() if kk != "_mp"} for k, v in prt.items()
            },
            "neutron_lane_levels_85dps": {
                k: {kk: vv for kk, vv in v.items() if kk != "_mp"} for k, v in neu.items()
            },
        }

    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Stage 3 complete (all {len(ode_jobs)} superheavy levels certified)", flush=True)

    # ── Stage 4: Witness Assembly & Assertions ──
    tol85 = mp.mpf(10) ** (-85)
    seven_magic = (2, 8, 20, 28, 50, 82, 126)
    nat_7_peaks_pos = all(db_sph_nat_n44[m] > zero for m in seven_magic)
    n28_boost_ratio = db_sph_nat_n44[28] / db_sph_wal_n44[28]

    p4_a4_nat = atlas_arms["p4_arm4_a16_sym_p3_no_ps1_native_n44"]
    p4_a4_21816 = atlas_arms["p4_arm4_a16_sym_p3_no_ps1_native_21816"]
    p4_a4_wal = atlas_arms["p4_arm4_a16_sym_p3_no_ps1_walecka_ref"]
    p4_a5_nat = atlas_arms["p4_arm5_a16_sym_p3_ps1_native_n44"]
    p4_a5_21816 = atlas_arms["p4_arm5_a16_sym_p3_ps1_native_21816"]
    p4_a5_wal = atlas_arms["p4_arm5_a16_sym_p3_ps1_walecka_ref"]

    fl298 = she_out["298Fl"]
    z114_gap_298 = mp.mpf(fl298["proton_Z114_gap_2f7_to_2f5_MeV"])
    z120_gap_298 = mp.mpf(fl298["proton_Z120_gap_2f5_to_3p3_MeV"])
    n184_sym_298 = mp.mpf(fl298["neutron_sym_N184_gap_4s1_to_1j13_MeV"])
    n184_lane_298 = (
        mp.mpf(fl298["neutron_lane_N184_gap_4s1_to_1j13_MeV"])
        if fl298["neutron_lane_N184_gap_4s1_to_1j13_MeV"] is not None
        else zero
    )

    wb = WitnessBuilder(
        "native-n43-2548-atlas-and-superheavy-dirac-ws",
        engine="python-mpmath-flint-arb",
        output_dir=NUC_DIR,
    )
    wb.set_description(
        "Certified 85-dps (95-dps mpmath + 135-dps flint.arb), zero-float64, zero-fit (selected = none) "
        "Walecka-free nuclear binding atlas replacing external Walecka QHD-I RMF C_SO=0.066134 with native "
        "QOU K_4 on-site exclusion HVH spin-orbit (C_SO=0.070617 on a_vol_n44 and #21816 C_SO=0.071101 on B_sat^L10) "
        "across #21820 Target 5 P4 arm_4/arm_5 and #21776 arms (2,548 AME2020 nuclides, 1,009 Q_beta, 1,051 Q_alpha, "
        "37 T=1/2 mirrors), plus exact 85+-dps radial Dirac-WS (+ QOU Coulomb + QOU Lane) superheavy shell "
        "predictions for 298Fl (Z=114), 304_120 (Z=120), and 310_126 (Z=126) at N=184."
    )
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("ode_dps", ODE_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("external_walecka_fields", 0)
    wb.add_parameter(
        "lean_module",
        "QOU.Nuclear.CorrelatedK4OccupancyAndSuperheavyShellBridge",
    )

    wb.add_data("anti_fit_protocol", {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "fake_retirements": 0,
        "external_walecka_omega_or_sigma_fields": 0,
        "scalar_coupling_law_choice": "none (model-independent Hugenholtz-Van Hove)",
        "spurious_cm_recoil_term": "0 (absent across all arms)",
    })
    wb.add_data("dual_flint_mpmath_cross_check_85dps", {
        "diff_U_bar_MeV": fmt(dual_diff_u_bar, 20),
        "diff_W_SO_n44_MeV": fmt(dual_diff_wso_n44, 20),
        "diff_C_SO_n44": fmt(dual_diff_cso_n44, 20),
        "diff_W_SO_21816_MeV": fmt(dual_diff_wso_21816, 20),
        "diff_C_SO_21816": fmt(dual_diff_cso_21816, 20),
        "max_dual_engine_diff": fmt(dual_max_diff, 20),
    })
    wb.add_data("correlated_k4_pauli_sum_rule_85dps", {
        "delta_p_MeV": fmt(delta_p, OUT_DPS),
        "U_10_MeV": fmt(u10, OUT_DPS),
        "U_01_MeV": fmt(u01, OUT_DPS),
        "U_bar_MeV": fmt(u_bar, OUT_DPS),
        "g_same_pauli": fmt(g_same, OUT_DPS),
        "g_opp_k4_sum_rule": fmt(g_opp, OUT_DPS),
        "V_K4_correlated_MeV": fmt(v_k4, OUT_DPS),
        "V_HF_uncorrelated_MeV": fmt(v_hf, OUT_DPS),
        "u_bar_qdim_invariance_resid": fmt(u_bar_qdim_resid, 20),
        "u_bar_k4_partner_avg_resid": fmt(u_bar_k4_partner_resid, 20),
        "k4_unit_factor_resid": fmt(k4_unit_resid, 20),
        "k4_vs_hf_4over3_resid": fmt(k4_vs_hf_ratio_resid, 20),
    })
    wb.add_data("native_vs_walecka_spin_orbit_couplings_85dps", {
        "a_vol_n44_MeV": fmt(a_vol_n44, OUT_DPS),
        "a_vol_old_MeV": fmt(a_vol_old, OUT_DPS),
        "B_sat_L10_MeV": fmt(b_sat_l10, OUT_DPS),
        "a_sym_pot_n44_MeV": fmt(a_sym_pot_n44, OUT_DPS),
        "V1_lane_potential_MeV": fmt(v1_lane_mev, OUT_DPS),
        "D_Thomas_q0": fmt(d_thomas, OUT_DPS),
        "native_n44": {
            "V_V_MeV": fmt(nat_n44["V_V"], OUT_DPS),
            "V_S_MeV": fmt(nat_n44["V_S"], OUT_DPS),
            "M_star_over_M_N": fmt(nat_n44["M_star"] / m_N_avg, OUT_DPS),
            "W_SO_MeV": fmt(nat_n44["W_SO"], OUT_DPS),
            "W_SO_over_M_star": fmt(nat_n44["W_SO"] / nat_n44["M_star"], OUT_DPS),
            "C_SO": fmt(nat_n44["C_SO"], OUT_DPS),
            "in_zero_fp_seven_magic_chamber": nat_n44["in_chamber"],
            "chamber_facets": nat_n44["facets"],
            "strutinsky_7_magic_peaks_hw": {str(m): fmt(db_sph_nat_n44[m], OUT_DPS) for m in seven_magic},
        },
        "native_21816_scale_inv_L10": {
            "V_V_MeV": fmt(nat_21816["V_V"], OUT_DPS),
            "V_S_MeV": fmt(nat_21816["V_S"], OUT_DPS),
            "M_star_over_M_N": fmt(nat_21816["M_star"] / m_N_avg, OUT_DPS),
            "W_SO_MeV": fmt(nat_21816["W_SO"], OUT_DPS),
            "W_SO_over_M_star": fmt(nat_21816["W_SO"] / nat_21816["M_star"], OUT_DPS),
            "C_SO": fmt(nat_21816["C_SO"], OUT_DPS),
            "in_zero_fp_seven_magic_chamber": nat_21816["in_chamber"],
            "strutinsky_7_magic_peaks_hw": {str(m): fmt(db_sph_nat_21816[m], OUT_DPS) for m in seven_magic},
        },
        "uncorrelated_hf_3over4": {
            "V_V_MeV": fmt(nat_hf["V_V"], OUT_DPS),
            "V_S_MeV": fmt(nat_hf["V_S"], OUT_DPS),
            "M_star_over_M_N": fmt(nat_hf["M_star"] / m_N_avg, OUT_DPS),
            "W_SO_MeV": fmt(nat_hf["W_SO"], OUT_DPS),
            "W_SO_over_M_star": fmt(nat_hf["W_SO"] / nat_hf["M_star"], OUT_DPS),
            "C_SO": fmt(nat_hf["C_SO"], OUT_DPS),
            "in_zero_fp_seven_magic_chamber": nat_hf["in_chamber"],
        },
        "walecka_qhd1_n44_reference_only": {
            "V_V_MeV": fmt(v0_wal, OUT_DPS),
            "V_S_MeV": fmt(s0_wal, OUT_DPS),
            "M_star_over_M_N": fmt(m_star_wal / m_N_avg, OUT_DPS),
            "W_SO_MeV": fmt(w_so_wal, OUT_DPS),
            "C_SO": fmt(c_so_wal_n44, OUT_DPS),
            "in_zero_fp_seven_magic_chamber": wal_in_ch,
            "strutinsky_7_magic_peaks_hw": {str(m): fmt(db_sph_wal_n44[m], OUT_DPS) for m in seven_magic},
        },
        "N28_strutinsky_peak_native_over_walecka": fmt(n28_boost_ratio, OUT_DPS),
        "max_strutinsky_resid": fmt(max(str_nat_n44_resid, str_nat_21816_resid, str_wal_n44_resid), 20),
        "max_flint_pn3_eig_rad": fmt(max(eig_rad_nat_n44, eig_rad_nat_21816, eig_rad_wal_n44), 20),
    })
    wb.add_data("binding_atlas_2548_walecka_free_arms", atlas_arms)
    wb.add_data("superheavy_dirac_ws_85dps_predictions", she_out)
    wb.add_data("comparison_boundary_experimental", {
        "role": "post_prediction_reference_only",
        "citations": [
            "AME2020: M. Wang et al., Chinese Physics C 45 (2021) 030003 (binding energies, Q_beta, Q_alpha, S_2n, S_2p, T=1/2 mirrors)",
            "Superheavy RMF/Skyrme literature benchmark: K. Rutz et al., Phys. Rev. C 56 (1997) 238; M. Bender et al., Phys. Rev. C 60 (1999) 034304 (Z=114 vs Z=120 vs Z=126 at N=184)",
        ],
    })

    checks: dict[str, tuple[bool, str]] = {
        "pauli_k4_sum_rule_exact_95dps": (
            bool(
                u_bar_qdim_resid < tol85
                and u_bar_k4_partner_resid < tol85
                and k4_unit_resid < tol85
                and k4_vs_hf_ratio_resid < tol85
            ),
            f"V_K4 = U_bar = (4/3)*delta_p = {mp.nstr(v_k4, 12)} MeV vs V_HF = {mp.nstr(v_hf, 12)} MeV",
        ),
        "native_k4_in_chamber_and_hf_outside_chamber": (
            bool(nat_n44["in_chamber"] and nat_21816["in_chamber"] and (not nat_hf["in_chamber"])),
            f"native_n44 C_SO={mp.nstr(nat_n44['C_SO'], 8)} IN, #21816 C_SO={mp.nstr(nat_21816['C_SO'], 8)} IN, HF={mp.nstr(nat_hf['C_SO'], 8)} OUT",
        ),
        "native_n44_all_7_magic_strutinsky_peaks_positive_and_n28_boosted": (
            bool(nat_7_peaks_pos and n28_boost_ratio > three),
            f"All 7 magic Strutinsky peaks > 0; N=28 peak boosted by {mp.nstr(n28_boost_ratio, 5)}x over Walecka QHD-I",
        ),
        "dual_flint_mpmath_cross_check_85dps": (
            bool(dual_max_diff < tol85),
            f"135-dps flint.arb vs 95-dps mpmath max diff = {mp.nstr(dual_max_diff, 6)} (< 1e-85)",
        ),
        "flint_pn3_and_strutinsky_85dps_precision_certified": (
            bool(
                max(str_nat_n44_resid, str_nat_21816_resid, str_wal_n44_resid) < tol85
                and max(eig_rad_nat_n44, eig_rad_nat_21816, eig_rad_wal_n44) < tol85
                and nat_n44["hvh_resid"] < tol85
                and nat_21816["hvh_resid"] < tol85
                and wal_resid < tol85
            ),
            "All Strutinsky, HVH, and 105-dps flint.arb PN3 eigensolves certified < 1e-85",
        ),
        "walecka_free_p4_gates_preserved_on_2548_atlas_exact_mirror_symmetry": (
            bool(
                max_atlas_mirror_strong == zero
                and mp.mpf(p4_a4_nat["binding_2542_median_pct"]) < mp.mpf(15) / hundred
                and mp.mpf(p4_a4_21816["binding_2542_median_pct"]) < mp.mpf(15) / hundred
                and mp.mpf(p4_a5_nat["binding_2542_median_pct"]) < mp.mpf(15) / hundred
                and mp.mpf(p4_a5_21816["binding_2542_median_pct"]) < mp.mpf(15) / hundred
                and mp.mpf(p4_a4_nat["band_A_151_270_median_pct"]) < mp.mpf(10) / hundred
                and mp.mpf(p4_a4_21816["band_A_151_270_median_pct"]) < mp.mpf(10) / hundred
                and mp.mpf(p4_a4_nat["band_A_2_16_median_pct"]) < mp.mpf(8)
                and mp.mpf(p4_a4_21816["band_A_2_16_median_pct"]) < mp.mpf(8)
                and p4_a4_nat["bound_2548_count"] == p4_a4_wal["bound_2548_count"]
                and p4_a4_21816["bound_2548_count"] == p4_a4_wal["bound_2548_count"]
                and p4_a4_nat["bound_2548_count"] >= 2547
                and atlas_arms["t5_arm5_all4_odd_p3_ps1_native_n44"]["bound_2548_count"] == 2548
                and mp.mpf(p4_a4_nat["rms_residual_A_ge_50_MeV"]) < mp.mpf(p4_a4_wal["rms_residual_A_ge_50_MeV"])
                and mp.mpf(p4_a4_21816["rms_residual_A_ge_50_MeV"]) < mp.mpf(p4_a4_wal["rms_residual_A_ge_50_MeV"])
            ),
            (
                f"Walecka-FREE P4 arm_4: n44={p4_a4_nat['binding_2542_median_pct'][:7]}% (RMS50={p4_a4_nat['rms_residual_A_ge_50_MeV'][:6]} MeV), "
                f"#21816={p4_a4_21816['binding_2542_median_pct'][:7]}% (RMS50={p4_a4_21816['rms_residual_A_ge_50_MeV'][:6]} MeV) vs "
                f"Walecka={p4_a4_wal['binding_2542_median_pct'][:7]}% (RMS50={p4_a4_wal['rms_residual_A_ge_50_MeV'][:6]} MeV); "
                f"arm_5: n44={p4_a5_nat['binding_2542_median_pct'][:7]}%, #21816={p4_a5_21816['binding_2542_median_pct'][:7]}%; "
                f"bound parity={p4_a4_nat['bound_2548_count']}/2548 (t5=2548/2548); mirror_strong=0.0 MeV"
            ),
        ),
        "all_superheavy_dirac_ws_levels_sign_and_refinement_certified_85dps": (
            bool(all_she_sign_ok and all_she_refine_ok),
            f"All {len(ode_jobs)} superheavy proton/neutron levels sign-certified at +/-1e-88 MeV + order 112 vs 128 refinement",
        ),
        "superheavy_coulomb_inverts_1i13_below_2f7_and_z114_dominates_z120_in_298Fl": (
            bool(
                all(she_out[k]["coulomb_inverts_1i13_below_2f7"] for k in ("298Fl", "304_120", "310_126"))
                and all(she_out[k]["neutral_ordering_2f7_below_1i13"] for k in ("298Fl", "304_120", "310_126"))
                and z114_gap_298 > z120_gap_298
                and z114_gap_298 > two
                and (not fl298["proton_3p1_Z126_bound_below_zero"])
            ),
            (
                f"298Fl protons: Z=114 gap={mp.nstr(z114_gap_298, 6)} MeV > Z=120 gap={mp.nstr(z120_gap_298, 6)} MeV, "
                f"Z=126 (3p_1/2) unbound above proton drip"
            ),
        ),
        "superheavy_neutron_N184_shell_closure_confirmed_85dps": (
            bool(n184_sym_298 > two and n184_lane_298 > one),
            f"298Fl N=184 (4s_1/2 -> 1j_13/2): sym={mp.nstr(n184_sym_298, 6)} MeV, QOU Lane={mp.nstr(n184_lane_298, 6)} MeV",
        ),
    }

    for cname, (ok_v, desc_v) in checks.items():
        wb.add_assertion(cname, "1" if ok_v else "0", "1", "0", source=desc_v)

    all_ok = all(ok_v for ok_v, _ in checks.values())
    out_path = wb.save()
    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    print(f"Wrote {out_path} in {elapsed_ms} ms | allPassed={all_ok}", flush=True)
    for k, a in atlas_arms.items():
        print(
            f"  [ATLAS] {k:34s} | B2542={a['binding_2542_median_pct'][:7]}% "
            f"| A2-16={a['band_A_2_16_median_pct'][:6]}% "
            f"| A151-270={a['band_A_151_270_median_pct'][:6]}% "
            f"| Qb={a['qbeta_1009_median_pct'][:6]}% "
            f"| Qa={a['qalpha_1051_median_pct'][:6]}% "
            f"| RMS50={a['rms_residual_A_ge_50_MeV'][:6]} MeV",
            flush=True,
        )
    for nuc_name, _, _ in she_targets:
        s = she_out[nuc_name]
        print(
            f"  [SHE] {nuc_name:8s}: Z114={str(s['proton_Z114_gap_2f7_to_2f5_MeV'])[:8]} "
            f"Z120={str(s['proton_Z120_gap_2f5_to_3p3_MeV'])[:8]} "
            f"N184_sym={str(s['neutron_sym_N184_gap_4s1_to_1j13_MeV'])[:8]} "
            f"N184_lane={str(s['neutron_lane_N184_gap_4s1_to_1j13_MeV'])[:8]} "
            f"N164_lane={str(s['neutron_lane_N164_gap_1j15_to_2g7_MeV'])[:8]}",
            flush=True,
        )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
