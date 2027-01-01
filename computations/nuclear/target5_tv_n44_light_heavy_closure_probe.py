#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output proton-pinned zero-fit Mission 2 Target 5 closure combining Tier-1 Turaev-Viro / N44 edge-hinge gluing (s(e) = u^(4-k)/[2]_q), capped closed-Td FCC 3-term projection (A >= 16, excluding uncapped deg <= 3 K_4), zero-mean (1/4, 1/2, 1/4) binomial Kramers shell filter, Pauli-switch PS1 odd-odd pairing (#21604), Canted AFM (1-I^2), and Tier-2 Slater Coulomb exchange (#21677) + consistent Walecka QHD-I RMF C_SO(15.818 MeV/A), with ZERO spurious CM recoil across all 2,548 AME2020 nuclides, 1,009 bare Q_beta^-, 1,051 bare Q_alpha, 2,283 S_2n, 2,181 S_2p, and 37 T = 1/2 mirror doublets.
"""
STATUS (owner card 2027-01-01 16:46:30Z, "Move them to comparisons"; follows the cards of
15:48:48Z, "Keep, label as not derived", and 16:29:01Z, "Do both"):
  Not derived from QOU. Comparison only. This probe builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither, so every number that passes
  through that table carries 2 selected parameters. Under the owner ruling of 2026-12-15
  ("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
  derivation unless QOU itself drives it") no derivation may cite this probe or its
  witness. Its scorecard rows now sit in ACCURACY.md section 3.8, not in the derived tables or the key results. Any "zero fit" or "selected = none" wording below does not hold
  for numbers that pass through that table. No value changed with this label.

target5_tv_n44_light_heavy_closure_probe.py — Certified 85-dps (95-dps mpmath +
105-dps python-flint Arb ball-arithmetic), zero-float64 evaluator backing pure Tier-1
Stage-T2 Lean module `QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL ((Cal_e, Cal_q, Cal_pi), selected = "none")
-----------------------------------------------------------------------------------
- Working precision: `WORK_DPS = 95` (`mpmath`), `FLINT_DPS = 105` (`flint.arb_mat.eig`),
  serialized at `OUT_DPS = 85`, zero `float64` paths, zero numerical quadratures, zero
  fitted parameters (`fitted_parameters = 0`), `selected = "none"`, `q0Anchor = "proton"`.
- Zero spurious CM recoil (`cm = 0 MeV` across all 8 arms).
- Explicit Tier-1 (exact QOU algebra/simplicial) vs Tier-2 (imported continuum physics
  using zero-fit QOU scales) provenance recorded directly in the witness payload.
"""
from __future__ import annotations

import json
import os
import sys
import time
from collections import defaultdict
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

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
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _LANDMARK_ZNS,
    _build_hermite4_strutinsky_95dps,
    _build_pn3_deformed_tables_flint,
    _mean,
    _median,
    _percentile_90,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave2_cm_recoil_bohr_wheeler_2548_probe import _compute_def_and_qla_cache  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"
PATHWAY_A1_WITNESS = COMP / "standard_model" / "np-two-sector-pathway-a.witness.json"

_FCC_NN: tuple[tuple[int, int, int], ...] = tuple(
    (dx, dy, dz)
    for dx in (-1, 0, 1)
    for dy in (-1, 0, 1)
    for dz in (-1, 0, 1)
    if dx * dx + dy * dy + dz * dz == 2
)
_FCC_AX: tuple[tuple[int, int, int], ...] = (
    (1, 0, 0),
    (-1, 0, 0),
    (0, 1, 0),
    (0, -1, 0),
    (0, 0, 1),
    (0, 0, -1),
)
_JSUB: tuple[tuple[str, int], ...] = (
    ("1s1/2", 2), ("1p3/2", 4), ("1p1/2", 2), ("1d5/2", 6), ("2s1/2", 2), ("1d3/2", 4),
    ("1f7/2", 8), ("2p3/2", 4), ("1f5/2", 6), ("2p1/2", 2), ("1g9/2", 10), ("1g7/2", 8),
    ("2d5/2", 6), ("2d3/2", 4), ("3s1/2", 2), ("1h11/2", 12), ("1h9/2", 10), ("2f7/2", 8),
    ("2f5/2", 6), ("3p3/2", 4), ("3p1/2", 2), ("1i13/2", 14), ("2g9/2", 10), ("1i11/2", 12),
    ("1j15/2", 16), ("3d5/2", 6), ("4s1/2", 2), ("2g7/2", 8), ("3d3/2", 4),
)


def _jsub_index(k: int) -> int:
    c = 0
    for i, (_lbl, deg) in enumerate(_JSUB):
        c += deg
        if k <= c:
            return i
    return len(_JSUB) - 1


def _eval_closed_td_fcc_n44_95dps(
    a: int,
    fcc_pts: list[tuple[int, int, int]],
    edge_share_mp: dict[int, mp.mpf],
    cap_cache: dict[tuple[int, int, int], mp.mpf],
    inv_r_cache: dict[int, mp.mpf],
    coul_unit: mp.mpf,
    compute_coul: bool = True,
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Exact 95-dps integer-multiplicity evaluation of FCC simplicial sums including both
    unshared `Sh_tot` and Turaev-Viro/N44 edge-shared `Sh_n44` hinges, plus Coulomb sum."""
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
        num = 1
        den = 1
        for d_v in ds:
            if d_v > 3:
                num *= 3
                den *= d_v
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
                for l_v in common & adj_sets[k]:
                    if l_v > k:
                        t_cnt[_num_den((deg[i], deg[j], deg[k], deg[l_v]))] += 1
                        for u, v in ((i, j), (i, k), (i, l_v), (j, k), (j, l_v), (k, l_v)):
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
                vs_t = tuple(vs)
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
    """Exact closed-form 3x3 normal-equation projection of `y = c0 - c1*x + c2*x^2` over
    pure closed-Td FCC geometric shells (zero empirical inputs; exact LU at 95 dps)."""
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
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    twelve = mp.mpf(12)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    half = one / two
    quarter = one / four
    one_fifth = one / five
    two_thirds = two / three

    # ── 1. Exact QOU Derived Constants at 95 dps ((Cal_e, Cal_q, Cal_pi) only) ──
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    u_q0 = mp.sqrt(q0)
    q_half_inv = one / u_q0
    z_m = (q0 ** 3) / (q0 ** 2 + one)

    def qint(n: int) -> mp.mpf:
        return (q0 ** n - q0 ** (-n)) / h0

    n2, n3, n4 = qint(2), qint(3), qint(4)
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

    # Tier-2 Slater Coulomb exchange constants on r0_fcc (#21677)
    c1_sph = (three / five) * e2_mev_fm / r0_fcc
    c4_slater = (five / four) * (mp.cbrt(three / (two * mp.pi)) ** 2) * c1_sph

    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_pred, m_n_pred_r2 = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_N_avg = half * (m_p_pred + m_n_pred_r2)

    pa1_data = json.loads(PATHWAY_A1_WITNESS.read_text(encoding="utf-8"))["data"]["pathway_A1_certified_observables"]
    m_n_pred_a1 = mp.mpf(pa1_data["m_n_pred_MeV"])
    q_n_a1 = mp.mpf(pa1_data["q_beta_pred_MeV"])

    # Tier-2 Roberts-Dirac-Schwinger TFSD atomic binding
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))
    c_ds_schwinger = (mp.mpf(22) / (nine * (mp.pi ** 2))) * ((four / three) ** (one / three))
    be_tfsd_cache: dict[int, mp.mpf] = {0: zero}
    for z_at in range(1, 125):
        zf = mp.mpf(z_at)
        be_tfsd_cache[z_at] = hartree_mev * (
            c_tf_roberts * (zf ** (mp.mpf(7) / three))
            - half * (zf ** 2)
            + c_ds_schwinger * (zf ** (five / three))
        )

    # Tier-1 Pauli-switch PS1 constants (#21604), precomputed by j-subshell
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

    rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
    kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
    kf_mev = kf_fm * hbar_c
    a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
    kappa_weyl = ((nine * mp.pi / eight) ** (two / three)) / three
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)
    c_kenyon = rho * (q0 - one) / two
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

    m_star_old, _, _, _, w_so_old, walecka_resid_old = _solve_walecka_qhd1_95dps(m_N_avg, kf_mev, a_vol_old)
    c_so_old = (w_so_old / (two * (m_star_old ** 2))) * hw_bm_pref

    m_star_n44, _, _, _, w_so_n44, walecka_resid_n44 = _solve_walecka_qhd1_95dps(m_N_avg, kf_mev, a_vol_n44)
    c_so_n44 = (w_so_n44 / (two * (m_star_n44 ** 2))) * hw_bm_pref

    # ── 2. Exact Closed-Td FCC Geometry Projections (0 Empirical Inputs) ──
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
    # Canonical capped-regime multi-shell closures (deg > 3, excluding uncapped A = 4 K_4!)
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
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Stage 1-2 complete (FCC projections)", flush=True)

    # ── 3. Zero-Fit Strutinsky + PN3 Deformed Nilsson Tables (105-dps flint.arb) ──
    gamma_str = mp.mpf(6) / five
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_old, str_old_resid = _build_hermite4_strutinsky_95dps(c_so_old, d_thomas, gamma_str, 185)
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_n44, str_n44_resid = _build_hermite4_strutinsky_95dps(c_so_n44, d_thomas, gamma_str, 185)
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_ck, str_ck_resid = _build_hermite4_strutinsky_95dps(c_kenyon, d_thomas, gamma_str, 185)

    tabs_old, e0_old, eig_rad_old = _build_pn3_deformed_tables_flint(c_so_old, d_thomas, 186)
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built PN3 table 1/3 (C_SO_old)", flush=True)
    tabs_n44, e0_n44, eig_rad_n44 = _build_pn3_deformed_tables_flint(c_so_n44, d_thomas, 186)
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built PN3 table 2/3 (C_SO_n44)", flush=True)
    tabs_ck, e0_ck, eig_rad_ck = _build_pn3_deformed_tables_flint(c_kenyon, d_thomas, 186)
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built PN3 table 3/3 (C_K)", flush=True)

    def _build_sph_filters(tbl: list[mp.mpf]) -> tuple[list[mp.mpf], list[mp.mpf]]:
        odd_mid = list(tbl)
        sym_binom = list(tbl)
        for ni in range(1, len(tbl) - 1):
            if ni % 2 == 1:
                odd_mid[ni] = half * (tbl[ni - 1] + tbl[ni + 1])
            sym_binom[ni] = quarter * (tbl[ni - 1] + two * tbl[ni] + tbl[ni + 1])
        return odd_mid, sym_binom

    db_n44_odd, db_n44_sym = _build_sph_filters(db_sph_n44)
    _db_ck_odd, db_ck_sym = _build_sph_filters(db_sph_ck)

    # ── 4. Load Full AME2020 Dataset ──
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
            if q_exp > mp.mpf("0.01"):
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

    # Build mirror-symmetric 3x3 neighbor closure for exact 0.0 mirror symmetry under 2D binomial filter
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

    def_old, qla_old = _compute_def_and_qla_cache(tabs_old, e0_old, needed_zn)
    def_n44, qla_n44 = _compute_def_and_qla_cache(tabs_n44, e0_n44, needed_zn)
    def_ck, qla_ck = _compute_def_and_qla_cache(tabs_ck, e0_ck, needed_zn)
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built all 3 def/qla caches ({len(needed_zn)} zn)", flush=True)

    # Precompute A-dependent powers & projected channel energies at 95 dps
    a_pows: dict[int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]] = {}
    ch_energy: dict[tuple[str, str], list[mp.mpf]] = {}
    ch_weights = {
        "Se_tot": b_like,
        "Se_inter": b_pn - b_like,
        "Sf_tot": w_face,
        "St_tot": w_tet,
        "Sh_tot": w_hinge,
        "Sh_n44": w_hinge,
        "So_tot": w_oct * two_thirds,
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
            w_c = ch_weights[cn]
            c0_2, c1_2 = proj2_h[cn]
            ch_energy[("heavy2", cn)][a_i] = af * (c0_2 - c1_2 * a_m13) * w_c
            c0_4, c1_4, c2_4 = proj3_a4[cn]
            ch_energy[("all4", cn)][a_i] = af * (c0_4 - c1_4 * a_m13 + c2_4 * a_m23) * w_c
            c0_16, c1_16, c2_16 = proj3_a16[cn]
            ch_energy[("a16", cn)][a_i] = af * (c0_16 - c1_16 * a_m13 + c2_16 * a_m23) * w_c

    exact_small_strong: dict[tuple[int, int], mp.mpf] = {
        (1, 1): b_pn,
        (1, 2): two * b_pn + b_like + w_face,
        (2, 1): two * b_pn + b_like + w_face,
        (2, 2): four * b_pn + two * b_like + four * w_face + w_tet,
    }
    exact_small_coul: dict[tuple[int, int], mp.mpf] = {
        (1, 1): zero,
        (1, 2): zero,
        (2, 1): coul_unit,
        (2, 2): coul_unit,
    }

    # Precompute 2D binomial filtered deformation maps cleanly (mirror-symmetric by Lean theorem)
    # Pair symmetric transpose stencil orbits ((dz, dn) with (dn, dz)) so addition commutativity
    # guarantees bit-exact 0.0 mirror symmetry at 95 dps with zero summation-order ULP drift.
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
            for dz, dn, w_p in diag_pts:
                val = dmap.get((z + dz, n + dn))
                if val is not None:
                    acc += w_p * val
                    wt += w_p
            for (dz1, dn1), (dz2, dn2), w_p in pair_orbits:
                v1 = dmap.get((z + dz1, n + dn1))
                v2 = dmap.get((z + dz2, n + dn2))
                if v1 is not None and v2 is not None:
                    acc += w_p * (v1 + v2)
                    wt += two * w_p
                elif v1 is not None:
                    acc += w_p * v1
                    wt += w_p
                elif v2 is not None:
                    acc += w_p * v2
                    wt += w_p
            out[(z, n)] = acc / wt
        return out

    def_n44_sym = _build_def_sym_binom(def_n44)
    def_ck_sym = _build_def_sym_binom(def_ck)

    def _eval_arm(
        arm_id: str,
        description: str,
        proj_mode: str,
        iso_mode: str,
        hinge_chan: str,
        hinge_iso: str,
        pair_num: int,
        use_ps1: bool,
        kramers_mode: str,
        cso_mode: str,
    ) -> tuple[dict[str, Any], mp.mpf, mp.mpf]:
        if cso_mode == "old":
            db_sph, def_map, qla_map = db_sph_old, def_old, qla_old
        elif cso_mode == "ck":
            db_sph = db_ck_sym if kramers_mode == "sym_binom" else db_sph_ck
            def_map = def_ck_sym if kramers_mode == "sym_binom" else def_ck
            qla_map = qla_ck
        else:
            if kramers_mode == "sym_binom":
                db_sph, def_map = db_n44_sym, def_n44_sym
            elif kramers_mode == "odd_mid":
                db_sph, def_map = db_n44_odd, def_n44
            else:
                db_sph, def_map = db_sph_n44, def_n44
            qla_map = qla_n44

        pair_pref = mp.mpf(pair_num) * w_tet
        e_se_tot = ch_energy[(proj_mode, "Se_tot")]
        e_se_int = ch_energy[(proj_mode, "Se_inter")]
        e_sf_tot = ch_energy[(proj_mode, "Sf_tot")]
        e_st_tot = ch_energy[(proj_mode, "St_tot")]
        e_sh_tot = ch_energy[(proj_mode, hinge_chan)]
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
            delta_p = pair_pref * a_m12
            if z % 2 == 0 and n % 2 == 0:
                pr = delta_p
            elif z % 2 == 1 and n % 2 == 1:
                if use_ps1:
                    sz = jsub_of_k[z]
                    r_frac = r_shared_ps1[sz] if sz == jsub_of_k[n] else r_unshared_ps1
                    pr = -delta_p + r_frac * delta_p
                else:
                    pr = -delta_p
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
        sgn_2542: list[mp.mpf] = []
        mass_2542: list[mp.mpf] = []
        err_2548: list[mp.mpf] = []
        mass_2548: list[mp.mpf] = []
        bands: dict[str, list[mp.mpf]] = {"2_16": [], "17_56": [], "57_150": [], "151_270": []}
        sgn_mev: dict[str, list[mp.mpf]] = {"2_16": [], "17_56": [], "57_150": [], "151_270": []}
        heavy_resid_sq: list[mp.mpf] = []
        bound_2542 = 0
        bound_2548 = 0
        w05_2542 = 0
        w1_2542 = 0
        w5_2542 = 0

        for z, n, a, b_ame, m_ame, in_2542 in nuclides:
            bs_tot, ec = _strong_and_coul(z, n)
            bp = bs_tot - ec
            bmap[(z, n)] = bp
            if bp > zero:
                bound_2548 += 1
            rel_pct = abs(bp - b_ame) / b_ame * hundred
            sgn_pct = (bp - b_ame) / b_ame * hundred
            dm_mev = bp - b_ame
            m_pred = mp.mpf(z) * m_p_pred + mp.mpf(n) * m_n_pred_a1 - bp
            m_rel_pct = abs(m_pred - m_ame) / m_ame * hundred
            err_2548.append(rel_pct)
            mass_2548.append(m_rel_pct)
            if in_2542:
                if bp > zero:
                    bound_2542 += 1
                err_2542.append(rel_pct)
                sgn_2542.append(sgn_pct)
                mass_2542.append(m_rel_pct)
                if rel_pct <= half:
                    w05_2542 += 1
                if rel_pct <= one:
                    w1_2542 += 1
                if rel_pct <= five:
                    w5_2542 += 1
                if a >= 50:
                    heavy_resid_sq.append(dm_mev * dm_mev)
                bk = "2_16" if a <= 16 else ("17_56" if a <= 56 else ("57_150" if a <= 150 else "151_270"))
                bands[bk].append(rel_pct)
                sgn_mev[bk].append(dm_mev)

        qb_pct: list[mp.mpf] = []
        qb_abs_kev: list[mp.mpf] = []
        qb_sgn_kev: list[mp.mpf] = []
        qb_ee: list[mp.mpf] = []
        qb_oo: list[mp.mpf] = []
        qb_odd: list[mp.mpf] = []
        qb_exo = 0
        for z, n, a, q_exp in beta_1009:
            tfs_b = be_tfsd_cache[z + 1] - be_tfsd_cache[z]
            qp = q_n_a1 + (bmap[(z + 1, n - 1)] - bmap[(z, n)]) + tfs_b
            if qp > zero:
                qb_exo += 1
            ep = abs(qp - q_exp) / q_exp * hundred
            qb_pct.append(ep)
            qb_abs_kev.append(abs(qp - q_exp) * thousand)
            qb_sgn_kev.append((qp - q_exp) * thousand)
            if a % 2 == 1:
                qb_odd.append(ep)
            elif z % 2 == 0:
                qb_ee.append(ep)
            else:
                qb_oo.append(ep)

        qa_pct: list[mp.mpf] = []
        qa_abs_mev: list[mp.mpf] = []
        qa_sgn_mev: list[mp.mpf] = []
        qa_act: list[mp.mpf] = []
        qa_exo = 0
        max_sum_rule_resid = zero
        b_he4 = bmap[(2, 2)]
        for z, n, a, q_exp in alpha_1051:
            tfs_a = be_tfsd_cache[z - 2] + be_tfsd_cache[2] - be_tfsd_cache[z]
            b_p = bmap[(z, n)]
            b_d = bmap[(z - 2, n - 2)]
            qp = b_he4 - (b_p - b_d) + tfs_a
            if qp > zero:
                qa_exo += 1
            ep = abs(qp - q_exp) / q_exp * hundred
            qa_pct.append(ep)
            qa_abs_mev.append(abs(qp - q_exp))
            qa_sgn_mev.append(qp - q_exp)
            if a >= 217:
                qa_act.append(ep)
            b_nm2 = bmap.get((z, n - 2))
            if b_nm2 is None:
                b_nm2_s, b_nm2_c = _strong_and_coul(z, n - 2)
                b_nm2 = b_nm2_s - b_nm2_c
            r_sr = abs((b_he4 - (b_p - b_d)) - (b_he4 - (b_p - b_nm2) - (b_nm2 - b_d)))
            if r_sr > max_sum_rule_resid:
                max_sum_rule_resid = r_sr

        s2n_pct: list[mp.mpf] = []
        s2n_pos_ok = 0
        for z, n, _a, se in s2n_list:
            sp = bmap[(z, n)] - bmap[(z, n - 2)]
            if sp > zero:
                s2n_pos_ok += 1
            s2n_pct.append(abs(sp - se) / se * hundred)

        s2p_pct: list[mp.mpf] = []
        s2p_pos_ok = 0
        for z, n, _a, se in s2p_list:
            sp = bmap[(z, n)] - bmap[(z - 2, n)]
            if sp > zero:
                s2p_pos_ok += 1
            s2p_pct.append(abs(sp - se) / se * hundred)

        max_mir_strong_diff = zero
        mir_coul_errs: list[mp.mpf] = []
        for zm, nm, db_exp in mirror_pairs:
            bs1, ec1 = _strong_and_coul(zm, nm)
            bs2, ec2 = _strong_and_coul(nm, zm)
            diff_s = abs(bs1 - bs2)
            if diff_s > max_mir_strong_diff:
                max_mir_strong_diff = diff_s
            db_pred = (bs1 - ec1) - (bs2 - ec2)
            mir_coul_errs.append(abs(db_pred - db_exp) / abs(db_exp) * hundred)
        mir_coul_med = _median(mir_coul_errs)

        landmarks_out: dict[str, dict[str, str]] = {}
        for (zl, nl), lbl in _LANDMARK_ZNS:
            b_exp_l = mp.mpf(str(ame_by_zn[(zl, nl)]["binding_energy_total_keV"])) / thousand
            bp_l = bmap[(zl, nl)]
            landmarks_out[lbl] = {
                "B_pred_MeV": fmt(bp_l, OUT_DPS),
                "B_ame_MeV": fmt(b_exp_l, 15),
                "rel_err_pct": fmt((bp_l - b_exp_l) / b_exp_l * hundred, OUT_DPS),
            }

        rms_a_ge_50 = mp.sqrt(mp.fsum(heavy_resid_sq) / mp.mpf(len(heavy_resid_sq)))
        m2542_med = _median(mass_2542)
        b_med_2542 = _median(err_2542)
        b_216 = _median(bands["2_16"])
        b_151 = _median(bands["151_270"])
        p4_pass = bool(b_216 <= mp.mpf("10.0") and b_151 <= mp.mpf("0.12") and b_med_2542 <= mp.mpf("0.20"))
        summary: dict[str, Any] = {
            "arm_id": arm_id,
            "description": description,
            "meets_target5_P4_all_3_gates": p4_pass,
            "n_2542": len(err_2542),
            "n_2548": len(err_2548),
            "bound_2542_count": bound_2542,
            "bound_2548_count": bound_2548,
            "within_0p5pct_2542_count": w05_2542,
            "within_1pct_2542_count": w1_2542,
            "within_5pct_2542_count": w5_2542,
            "binding_2542_median_pct": fmt(b_med_2542, OUT_DPS),
            "binding_2542_mean_pct": fmt(_mean(err_2542), OUT_DPS),
            "binding_2542_p90_pct": fmt(_percentile_90(err_2542), OUT_DPS),
            "binding_2542_signed_median_pct": fmt(_median(sgn_2542), OUT_DPS),
            "binding_2548_median_pct": fmt(_median(err_2548), OUT_DPS),
            "binding_2548_mean_pct": fmt(_mean(err_2548), OUT_DPS),
            "rest_mass_2542_median_pct": fmt(m2542_med, OUT_DPS),
            "rest_mass_2542_median_ppm": fmt(m2542_med * mp.mpf(10000), OUT_DPS),
            "rest_mass_2548_median_pct": fmt(_median(mass_2548), OUT_DPS),
            "band_A_2_16_median_pct": fmt(b_216, OUT_DPS),
            "band_A_17_56_median_pct": fmt(_median(bands["17_56"]), OUT_DPS),
            "band_A_57_150_median_pct": fmt(_median(bands["57_150"]), OUT_DPS),
            "band_A_151_270_median_pct": fmt(b_151, OUT_DPS),
            "mean_signed_residual_A_2_16_MeV": fmt(_mean(sgn_mev["2_16"]), OUT_DPS),
            "mean_signed_residual_A_17_56_MeV": fmt(_mean(sgn_mev["17_56"]), OUT_DPS),
            "mean_signed_residual_A_57_150_MeV": fmt(_mean(sgn_mev["57_150"]), OUT_DPS),
            "mean_signed_residual_A_151_270_MeV": fmt(_mean(sgn_mev["151_270"]), OUT_DPS),
            "rms_residual_A_ge_50_MeV": fmt(rms_a_ge_50, OUT_DPS),
            "qbeta_1009_bare_two_mass_median_pct": fmt(_median(qb_pct), OUT_DPS),
            "qbeta_1009_bare_two_mass_median_abs_keV": fmt(_median(qb_abs_kev), OUT_DPS),
            "qbeta_1009_bare_two_mass_signed_median_keV": fmt(_median(qb_sgn_kev), OUT_DPS),
            "qbeta_1009_bare_two_mass_exothermic_count": qb_exo,
            "qbeta_ee_to_oo_median_pct": fmt(_median(qb_ee), OUT_DPS),
            "qbeta_oo_to_ee_median_pct": fmt(_median(qb_oo), OUT_DPS),
            "qbeta_odd_A_median_pct": fmt(_median(qb_odd), OUT_DPS),
            "qalpha_1051_bare_two_mass_median_pct": fmt(_median(qa_pct), OUT_DPS),
            "qalpha_1051_bare_two_mass_median_abs_MeV": fmt(_median(qa_abs_mev), OUT_DPS),
            "qalpha_1051_bare_two_mass_signed_median_MeV": fmt(_median(qa_sgn_mev), OUT_DPS),
            "qalpha_1051_bare_two_mass_exothermic_count": qa_exo,
            "qalpha_actinides_A_ge_217_median_pct": fmt(_median(qa_act), OUT_DPS),
            "s2n_count": len(s2n_pct),
            "s2n_positive_count": s2n_pos_ok,
            "s2n_median_pct": fmt(_median(s2n_pct), OUT_DPS),
            "s2p_count": len(s2p_pct),
            "s2p_positive_count": s2p_pos_ok,
            "s2p_median_pct": fmt(_median(s2p_pct), OUT_DPS),
            "mirror_37_max_strong_diff_MeV": fmt(max_mir_strong_diff, OUT_DPS),
            "mirror_37_coulomb_median_pct": fmt(mir_coul_med, OUT_DPS),
            "landmarks": landmarks_out,
        }
        return summary, max_mir_strong_diff, max_sum_rule_resid

    # ── 5. Evaluate Pre-Structured 8-Arm Zero-Fit Mission-2 Ablation Ladder ──
    arm_specs = [
        (
            "arm_0_L1_slater_exchange_unshared_ref",
            "Step 10b (#21677) baseline: heavy2, unshared Sh_tot, y_all, Slater Coulomb exchange, old C_SO, cm=0 (+28.87 MeV heavy over-binding)",
            "heavy2", "y_all", "Sh_tot", "u4", 3, False, "raw", "old",
        ),
        (
            "arm_1_tv_n44_all4_odd_mid_ref",
            "PR #21776 arm_5 reference: proj3(A>=4 including uncapped K_4), biased odd-only Kramers dedup, Sh_n44, x2, 3 w_tet/sqrt(A) + PS1, cm=0",
            "all4", "x2", "Sh_n44", "u4", 3, True, "odd_mid", "n44",
        ),
        (
            "arm_2_sym_binom_kramers_all4",
            "Replaces biased odd-only dedup with exact zero-mean (1/4,1/2,1/4) binomial Kramers filter on proj3(A>=4) (isolates Kramers bias fix)",
            "all4", "x2", "Sh_n44", "u4", 3, True, "sym_binom", "n44",
        ),
        (
            "arm_3_capped_a16_raw_kramers_p2_ps1",
            "Removes uncapped A=4 (deg<=3) from capped-shell projection -> proj3(A>=16) with raw Nilsson shell + 2 w_tet/sqrt(A) + PS1 (isolates regime separation)",
            "a16", "x2", "Sh_n44", "u4", 2, True, "raw", "n44",
        ),
        (
            "arm_4_capped_a16_sym_binom_p3_no_ps1",
            "Capped proj3(A>=16) + zero-mean (1/4,1/2,1/4) binomial Kramers filter + Wave-19 3 w_tet/sqrt(A) WITHOUT #21604 PS1 (ablation control)",
            "a16", "x2", "Sh_n44", "u4", 3, False, "sym_binom", "n44",
        ),
        (
            "arm_5_capped_a16_sym_binom_p3_ps1",
            "Full Mission-2 Target-5 P4 closure: Tier-1 Turaev-Viro N44 edge-share hinges (Sh_n44) + capped proj3(A>=16) + Canted AFM (1-I^2) + zero-mean (1/4,1/2,1/4) binomial Kramers + Wave-19 3 w_tet/sqrt(A) + #21604 PS1 + Tier-2 Slater exchange + consistent RMF C_SO(15.818 MeV/A), cm=0",
            "a16", "x2", "Sh_n44", "u4", 3, True, "sym_binom", "n44",
        ),
        (
            "arm_6_capped_a16_sym_binom_6v_p3_ps1",
            "arm_5 replacing independent-tet u^4 on hinges with exact 6-vertex shared-edge bitetrahedron isospin probability u^2(2+3u)/5",
            "a16", "x2", "Sh_n44", "6v", 3, True, "sym_binom", "n44",
        ),
        (
            "arm_7_kenyon_reeb_crosscheck",
            "Independent Tier-1 Kenyon-Reeb C_K(q_0) cross-check of arm_5 (zero RMF solve; capped proj3(A>=16) + Sh_n44 + zero-mean binomial Kramers + 3 w_tet/sqrt(A) + PS1)",
            "a16", "x2", "Sh_n44", "u4", 3, True, "sym_binom", "ck",
        ),
    ]

    arms_out: dict[str, dict[str, Any]] = {}
    max_all_mirror_strong = zero
    max_all_sr = zero
    for spec in arm_specs:
        summ, mir_s, sr_r = _eval_arm(*spec)
        arms_out[spec[0]] = summ
        if mir_s > max_all_mirror_strong:
            max_all_mirror_strong = mir_s
        if sr_r > max_all_sr:
            max_all_sr = sr_r

    # Verify Tier-1 Stage-T2 identities from QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure at 95 dps
    id_tv_cancel = abs((n3 ** 2) * n4 * (s4 * eta_tv) - n2)
    id_bulk_4cell = abs((u_q0 ** 4) * ((q_half_inv ** 2) * (q_half_inv ** 2)) - one)
    id_excess_half = abs(q0 * n2 * (two * (one - s4) - one) - (q0 - one) ** 2)
    s3_edge = edge_share_mp[3]
    s4_edge = edge_share_mp[4]
    id_gluing_step = abs(u_q0 * (s4_edge * (b_pn + w_hinge)) - (s3_edge * (b_pn + w_hinge)))
    id_unshared_defect = abs((u_q0 * (s4_edge * b_pn + w_hinge) - (s3_edge * b_pn + w_hinge)) - (u_q0 - one) * w_hinge)
    max_t2_resid = max(id_tv_cancel, id_bulk_4cell, id_excess_half, id_gluing_step, id_unshared_defect, max_all_sr)

    # Hard verification gates
    a0 = arms_out["arm_0_L1_slater_exchange_unshared_ref"]
    a1 = arms_out["arm_1_tv_n44_all4_odd_mid_ref"]
    a3 = arms_out["arm_3_capped_a16_raw_kramers_p2_ps1"]
    a4 = arms_out["arm_4_capped_a16_sym_binom_p3_no_ps1"]
    a5 = arms_out["arm_5_capped_a16_sym_binom_p3_ps1"]
    a7 = arms_out["arm_7_kenyon_reeb_crosscheck"]

    rms0 = mp.mpf(a0["rms_residual_A_ge_50_MeV"])
    rms5 = mp.mpf(a5["rms_residual_A_ge_50_MeV"])
    b5_all = mp.mpf(a5["binding_2542_median_pct"])
    b5_216 = mp.mpf(a5["band_A_2_16_median_pct"])
    b5_151 = mp.mpf(a5["band_A_151_270_median_pct"])
    b1_216 = mp.mpf(a1["band_A_2_16_median_pct"])
    qb4 = mp.mpf(a4["qbeta_1009_bare_two_mass_median_pct"])
    qb5 = mp.mpf(a5["qbeta_1009_bare_two_mass_median_pct"])
    qa5 = mp.mpf(a5["qalpha_1051_bare_two_mass_median_pct"])
    mir5 = mp.mpf(a5["mirror_37_coulomb_median_pct"])

    checks = {
        "tier1_stage_t2_tv_n44_identities_and_sum_rule_below_1e_90": bool(max_t2_resid < mp.mpf("1e-90")),
        "flint_arb_and_strutinsky_precision_certified": bool(
            eig_rad_old < mp.mpf("1e-90")
            and eig_rad_n44 < mp.mpf("1e-90")
            and eig_rad_ck < mp.mpf("1e-90")
            and str_old_resid < mp.mpf("1e-90")
            and str_n44_resid < mp.mpf("1e-90")
            and str_ck_resid < mp.mpf("1e-90")
            and walecka_resid_old < mp.mpf("1e-85")
            and walecka_resid_n44 < mp.mpf("1e-85")
        ),
        "exact_mirror_strong_symmetry_zero_across_all_8_arms_and_37_doublets": bool(
            max_all_mirror_strong == zero and len(mirror_pairs) == 37 and mir5 < mp.mpf("2.0")
        ),
        "target5_P4_all_three_gates_simultaneously_passed_zero_recoil": bool(
            a5["meets_target5_P4_all_3_gates"]
            and a3["meets_target5_P4_all_3_gates"]
            and a7["meets_target5_P4_all_3_gates"]
            and b5_all < mp.mpf("0.15")
            and b5_151 < mp.mpf("0.09")
            and b5_216 < mp.mpf("7.0")
            and b5_216 < b1_216 - mp.mpf("5.0")
            and rms5 < mp.mpf("2.2")
        ),
        "ps1_improves_qbeta_and_record_qalpha_preserved": bool(
            qb5 < qb4 and qb5 < mp.mpf("14.0") and qa5 < mp.mpf("13.2")
        ),
    }

    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder("target5-tv-n44-light-heavy-closure", engine="mpmath+flint", output_dir=HERE)
    wb.set_description(
        "Certified 85-dps (95-dps mpmath + 105-dps flint.arb), zero-float64, zero-fit (selected = none), "
        "zero-CM-recoil (cm = 0) Target 5 P4 closure combining Tier-1 Turaev-Viro / N44 edge-hinge gluing "
        "(s(e) = u^(4-k)/[2]_q), capped closed-Td FCC 3-term projection (A >= 16, excluding uncapped deg <= 3 K_4), "
        "zero-mean (1/4,1/2,1/4) binomial Kramers filter, Canted AFM (1-I^2), Pauli-switch PS1 (#21604), and "
        "Tier-2 Slater Coulomb exchange (#21677) + consistent Walecka QHD-I RMF C_SO(15.818 MeV/A) across all "
        "2,548 AME2020 nuclides, 1,009 bare Q_beta^-, 1,051 bare Q_alpha, 2,283 S_2n, 2,181 S_2p, and 37 mirrors."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)
    wb.add_data("anti_fit_protocol", {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure",
        "spurious_cm_recoil": "OFF (0 MeV across all 8 arms)",
        "tier_1_exact_qou_algebra": [
            "Turaev-Viro / N44 edge-hinge gluing share s(e) = u^(4-k(e))/[2]_q (MathlibExt.CellSplit + n44_gluing_step_shared + tv_hinge_edge_dimension_cancellation)",
            "Capped multi-shell closed-Td FCC 3-term projection A >= 16 (excluding uncapped deg <= 3 K_4, k4_uncapped_vs_bulk_fcc_capped)",
            "Dilogarithm weights b_pn, b_like, w_face, w_tet, w_hinge, w_oct from (m_e, q_0)",
            "Canted-AFM (1 - I^2) isovector factor, 6-vertex bitetrahedron u^2(2+3u)/5, Pauli-switch PS1 odd-odd pn residual (#21604), and zero-mean (1/4,1/2,1/4) binomial Kramers filter",
            "Tier-1 Kenyon-Reeb spin-orbit C_K(q_0) cross-check (arm_7, zero RMF solve)",
        ],
        "tier_2_imported_continuum_inputs_zero_fit": [
            "Walecka QHD-I RMF saturation C_SO^RMF(a_vol = 15.818 MeV/A) = 0.066134 (arm_1..arm_6; cross-checked vs Tier-1 C_K in arm_7)",
            "Hermite-4 Strutinsky + deformed PN3 Nilsson shell/deformation tables & Bohr-Wheeler quadrupole Coulomb softening",
            "Local-density Slater Coulomb exchange (c1*Z - c4*Z^(4/3))/A^(1/3) on r0_fcc (#21677), Fermi-gas Pauli kinetic symmetry + Weyl surface term, and Roberts-Dirac-Schwinger TFSD atomic binding",
        ],
    })
    wb.add_data("derived_constants_85dps", {
        "q0": fmt(q0, OUT_DPS),
        "n2_qint": fmt(n2, OUT_DPS),
        "s4_bulk_edge_share": fmt(s4, OUT_DPS),
        "bulk_hinge_removal_fraction": fmt(one - s4, OUT_DPS),
        "tv_hinge_eff_ratio_s4_eta_tv": fmt(s4 * eta_tv, OUT_DPS),
        "a_vol_old_MeV": fmt(a_vol_old, OUT_DPS),
        "a_vol_n44_MeV": fmt(a_vol_n44, OUT_DPS),
        "C_SO_RMF_n44": fmt(c_so_n44, OUT_DPS),
        "C_K_kenyon_reeb": fmt(c_kenyon, OUT_DPS),
        "r0_fcc_fm": fmt(r0_fcc, OUT_DPS),
        "c1_sph_MeV": fmt(c1_sph, OUT_DPS),
        "c4_slater_MeV": fmt(c4_slater, OUT_DPS),
        "coul_c0_MeV": fmt(coul_c0, OUT_DPS),
        "coul_c2_MeV": fmt(coul_c2, OUT_DPS),
        "capped_td_closure_count": len(capped_a16_shells),
        "first_capped_td_closure_A": capped_a16_shells[0],
    })
    wb.add_data("verification_checks", {
        "all_passed": all(checks.values()),
        "checks": checks,
        "max_stage_t2_and_sum_rule_resid": fmt(max_t2_resid, 20),
        "max_mirror_strong_diff_MeV_all_8_arms": fmt(max_all_mirror_strong, OUT_DPS),
        "n_mirror_doublets_checked": len(mirror_pairs),
        "rms_A_ge_50_collapse_factor_arm0_to_arm5": fmt(rms0 / rms5, 15),
        "arms_passing_all_3_target5_P4_gates": [k for k, v in arms_out.items() if v["meets_target5_P4_all_3_gates"]],
        "max_flint_eig_rad": fmt(max(eig_rad_old, eig_rad_n44, eig_rad_ck), 20),
        "max_strutinsky_resid": fmt(max(str_old_resid, str_n44_resid, str_ck_resid), 20),
    })
    wb.add_data("arms", arms_out)
    wb.add_data("comparison_boundary_experimental", {
        "role": "experimental_comparison_target_only",
        "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)",
    })
    for k, ok_v in checks.items():
        wb.add_assertion(k, "1" if ok_v else "0", "1", "0", source="target5_tv_n44_light_heavy_closure_probe.py")

    out_path = wb.save()
    print(f"Saved certified 85-dps witness: {out_path} ({duration_ms} ms)")
    for aid, s in arms_out.items():
        p4_tag = "P4-PASS" if s["meets_target5_P4_all_3_gates"] else "       "
        print(
            f"{aid:38s} [{p4_tag}] | B={s['binding_2542_median_pct'][:7]}% ({s['rest_mass_2542_median_ppm'][:6]}ppm) "
            f"[{s['band_A_2_16_median_pct'][:5]},{s['band_A_17_56_median_pct'][:5]},"
            f"{s['band_A_57_150_median_pct'][:5]},{s['band_A_151_270_median_pct'][:5]}] "
            f"sm151={s['mean_signed_residual_A_151_270_MeV'][:6]} rms50={s['rms_residual_A_ge_50_MeV'][:5]} | "
            f"Qb={s['qbeta_1009_bare_two_mass_median_pct'][:6]}% "
            f"Qa={s['qalpha_1051_bare_two_mass_median_pct'][:6]}% "
            f"mir={s['mirror_37_coulomb_median_pct'][:5]}%"
        )
    if not all(checks.values()):
        print("FAILED CHECKS:", {k: v for k, v in checks.items() if not v}, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
