#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean Watson-Cserti FCC lattice Green's function & Thomson Coulomb probe at proton-pinned q_0.
"""85-dps Watson-Joyce-Cserti FCC lattice Green's function & zero-parameter Thomson Coulomb probe.

Evaluates the exact 1939 Watson elliptic origin constant `I_FCC(0) = (sqrt(3)/pi^2) [K(k_3)]^2`
(`k_3 = (sqrt(3) - 1) / (2 sqrt(2))`), the combinatorial 12-neighbour FCC Poisson Green's
function `G_comb(r) = (1/4) I_FCC(r)` (`4 G_comb(0) = I_FCC(0)`), Cserti's resistor-network
nearest-neighbour return resistance `R_nn = 2(G_comb(0) - G_comb(1,1,0)) = 1/6`, and the
continuum-matched FCC Green's function `G_tilde_FCC(r) = (2 sqrt(2) pi / d_Bor) I_FCC(r)`
(`lim_{|r| -> inf} r_phys G_tilde_FCC(r) = 1`) at the Borromean spacing
`d_Bor = 8 G_q hbar c / m_p = 1.542352... fm` weighted by the annular holonomy blob factor
`q_0^{-2}`.

Proton site placement on `Lambda_FCC` (`D_3 = {(x, y, z) in Z^3 | 2 | x + y + z}`) is fixed
deterministically with zero free parameters via Thomson electrostatic ground-state minimization
`min_{q in {0,1}^A, sum q_i = Z} sum_{i < j} q_i q_j K(r_i - r_j)`.

Precision & anti-fit discipline:
  - `mpmath` at `WORK_DPS = 110` (`OUT_DPS = 85` serialized), `q0Anchor = "proton"`,
  - zero `float64` literals, casts, `math`/`numpy` imports, or JSON float parses (`parse_float=str`),
  - zero fitted parameters beyond the three calibration inputs `(m_e, m_p / m_e <-> q_0, m_pi)`,
  - Lean backing: `QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice` (`WatsonFccThomsonBlobCoulombClass`,
    `a3ToD3LinearEquiv`, `sl3_smallest_colour_singlet_at_three_quarks`,
    `sl4_antisymmetric_quartet_closes_at_four`, `watson_cserti_harmonic_nn_identity`).
"""
from __future__ import annotations

from itertools import combinations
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
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from mpmath import mpf  # noqa: E402
from codata_2022_source import M_E_MEV, M_P_MEV  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from fcc_lattice_green_exact import (  # noqa: E402
    WatsonFccExactEvaluator,
    asad_axis_triple,
    poisson_residual_exact,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering,
    solve_form_b_alpha,
)

WORK_DPS = 110
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

AME_JSON_PATH = COMP / "data" / "ame2020.json"

MULTISTART_MAX_SITES = 64

MIRROR_PAIRS: list[tuple[str, int, int, int]] = [
    ("3H/3He", 1, 2, 3),
    ("7Li/7Be", 3, 4, 7),
    ("11B/11C", 5, 6, 11),
    ("13C/13N", 6, 7, 13),
    ("15N/15O", 7, 8, 15),
    ("23Na/23Mg", 11, 12, 23),
    ("27Al/27Si", 13, 14, 27),
    ("39K/39Ca", 19, 20, 39),
]

HEAVY_BENCHMARKS: list[tuple[str, int, int, str]] = [
    ("3He", 3, 2, "0.763752"),
    ("4He", 4, 2, "0.763752"),
    ("12C", 12, 6, "7.680"),
    ("16O", 16, 8, "13.700"),
    ("40Ca", 40, 20, "72.000"),
    ("208Pb", 208, 82, "808.000"),
]

FCC_NN_12: list[tuple[int, int, int]] = [
    (1, 1, 0),
    (1, -1, 0),
    (-1, 1, 0),
    (-1, -1, 0),
    (1, 0, 1),
    (1, 0, -1),
    (-1, 0, 1),
    (-1, 0, -1),
    (0, 1, 1),
    (0, 1, -1),
    (0, -1, 1),
    (0, -1, -1),
]


def s85(val: mpf) -> str:
    return mp.nstr(val, OUT_DPS)


def compute_quantum_catalan(q: mpf) -> mpf:
    """Evaluate G_q = Im Li_2^q(i) = sum_{k>=0} (-1)^k / ((2k+1) [2k+1]_q) in active workdps."""
    one = mpf(1)
    neg_one = mpf(-1)
    h = q - one / q
    thresh = mpf(10) ** (-(WORK_DPS + 8))
    terms: list[mpf] = []
    k = 0
    while True:
        n = 2 * k + 1
        qn = (q**n - q ** (-n)) / h
        term = (neg_one**k) / (mpf(n) * qn)
        terms.append(term)
        if abs(term) < thresh:
            break
        k += 1
    return mp.fsum(terms)


def build_origin_fcc_shells(max_a: int = 260) -> list[tuple[int, int, int]]:
    """Origin-centered D_3 shell ordering sorted by x^2 + y^2 + z^2 for geometry comparison."""
    cands: list[tuple[int, int, int, int, int]] = []
    rad = 8
    for x in range(-rad, rad + 1):
        for y in range(-rad, rad + 1):
            for z in range(-rad, rad + 1):
                if (x + y + z) % 2 == 0:
                    r2 = x * x + y * y + z * z
                    l1 = abs(x) + abs(y) + abs(z)
                    cands.append((r2, l1, x, y, z))
    cands.sort()
    return [(x, y, z) for _, _, x, y, z in cands[:max_a]]


class WatsonFccGreensEvaluator:
    """REFERENCE ONLY since 2026-12-04 (run with `--reference-quadrature`). The probe now uses
    the exact rational table `fcc_lattice_green_exact.WatsonFccExactEvaluator`; at 76 x 152
    this quadrature is off by up to 5.8e-70 at the far sites (measured against the exact
    table and against a 110 x 220 grid, which agree to < 1e-100).

    High-precision pure-mpmath evaluator for I_FCC(l, m, n) on D_3 (`2 | l + m + n`).

    Integrates z in [0, pi] analytically via the exact Poisson-kernel Fourier identity
        (1/pi) int_0^pi cos(n z) / (A - B cos z) dz = (B / (A + sqrt(A^2 - B^2)))^|n| / sqrt(A^2 - B^2),
    folds (x, y) in [0, pi]^2 across x + y = pi (exact invariance when 2 | l + m + n) and
    x = y, removes the conical origin singularity analytically via polar coordinates
    (x, y) = (rho cos theta, rho sin theta) using 1 - cos u = 2 sin^2(u/2), and integrates the
    smooth analytic polar integrand by Gauss-Legendre quadrature.
    """

    def __init__(self, n_theta: int = 76, n_rho: int = 152, max_coord: int = 16) -> None:
        one, two, four = mpf(1), mpf(2), mpf(4)
        nodes_th, weights_th = mp.gauss_quadrature(n_theta, "legendre")
        nodes_rh, weights_rh = mp.gauss_quadrature(n_rho, "legendre")
        ts_th = [(u + one) / two for u in nodes_th]
        ws_th = [w / two for w in weights_th]
        ts_rh = [(u + one) / two for u in nodes_rh]
        ws_rh = [w / two for w in weights_rh]

        qtr_pi = mp.pi / four
        prefac = (two / (mp.pi**2)) * qtr_pi
        self.max_coord = max_coord
        self._grid: list[tuple[mpf, list[mpf], list[mpf], list[mpf]]] = []
        for t_th, w_th in zip(ts_th, ws_th):
            theta = qtr_pi * t_th
            ct = mp.cos(theta)
            st = mp.sin(theta)
            rho_max = mp.pi / (ct + st)
            w_outer = prefac * w_th * rho_max
            for t_rh, w_rh in zip(ts_rh, ws_rh):
                rho = rho_max * t_rh
                x = rho * ct
                y = rho * st
                cx = mp.cos(x)
                cy = mp.cos(y)
                a_term = mpf(3) - cx * cy
                b_term = cx + cy
                sx2 = two * (mp.sin(x / two) ** 2)
                sy2 = two * (mp.sin(y / two) ** 2)
                a_minus_b = two * (sx2 + sy2) - sx2 * sy2
                rad = mp.sqrt(a_minus_b * (a_term + b_term))
                r_z = b_term / (a_term + rad)
                w_tot = w_outer * w_rh * (rho / rad)

                cx_k = [one, cx]
                cy_k = [one, cy]
                rz_k = [one, r_z]
                for _ in range(2, max_coord + 1):
                    cx_k.append(two * cx * cx_k[-1] - cx_k[-2])
                    cy_k.append(two * cy * cy_k[-1] - cy_k[-2])
                    rz_k.append(rz_k[-1] * r_z)
                self._grid.append((w_tot, cx_k, cy_k, rz_k))

        k3 = (mp.sqrt(mpf(3)) - one) / (two * mp.sqrt(two))
        self.k3 = k3
        self.K_k3 = mp.ellipk(k3**2)
        self.I_exact_000 = (mp.sqrt(mpf(3)) / (mp.pi**2)) * (self.K_k3**2)
        self.I_exact_110 = self.I_exact_000 - one / mpf(3)
        self._cache: dict[tuple[int, int, int], mpf] = {}

    def quadrature_raw(self, dx: int, dy: int, dz: int) -> mpf:
        l_idx, m_idx, n_idx = sorted((abs(dx), abs(dy), abs(dz)), reverse=True)
        if (l_idx + m_idx + n_idx) % 2 != 0:
            raise ValueError(f"({dx}, {dy}, {dz}) is not in D_3 (odd sum)")
        if l_idx > self.max_coord:
            raise ValueError(f"coordinate {l_idx} exceeds max_coord={self.max_coord}")
        return mp.fsum(
            w * rz_k[n_idx] * (cx_k[l_idx] * cy_k[m_idx] + cx_k[m_idx] * cy_k[l_idx])
            for (w, cx_k, cy_k, rz_k) in self._grid
        )

    def I_fcc(self, dx: int, dy: int, dz: int) -> mpf:
        l_idx, m_idx, n_idx = sorted((abs(dx), abs(dy), abs(dz)), reverse=True)
        key = (l_idx, m_idx, n_idx)
        if key in self._cache:
            return self._cache[key]
        if key == (0, 0, 0):
            val = self.I_exact_000
        elif key == (1, 1, 0):
            val = self.I_exact_110
        else:
            val = self.quadrature_raw(l_idx, m_idx, n_idx)
        self._cache[key] = val
        return val


def thomson_ground_state(
    sites: list[tuple[int, int, int]],
    z_protons: int,
    pair_energy_fn,
) -> tuple[mpf, list[int]]:
    """Deterministic zero-parameter Thomson electrostatic ground-state minimizer on `sites`."""
    n = len(sites)
    zero = mpf(0)
    eps = mpf(10) ** (-(WORK_DPS - 15))
    if z_protons <= 1:
        return zero, list(range(z_protons))

    k_mat = [[zero] * n for _ in range(n)]
    for i in range(n):
        xi, yi, zi = sites[i]
        for j in range(i + 1, n):
            xj, yj, zj = sites[j]
            v = pair_energy_fn(xi - xj, yi - yj, zi - zj)
            k_mat[i][j] = v
            k_mat[j][i] = v

    if n <= 16:
        best_e: mpf | None = None
        best_comb: list[int] = []
        for comb in combinations(range(n), z_protons):
            e_val = mp.fsum(
                k_mat[comb[a]][comb[b]]
                for a in range(z_protons)
                for b in range(a + 1, z_protons)
            )
            if best_e is None or e_val < best_e - eps:
                best_e = e_val
                best_comb = list(comb)
        assert best_e is not None
        return best_e, best_comb

    # Multi-start local search (2026-12-04): greedy fill + single-swap descent from every
    # site as a seed, keep the lowest energy (ties within eps -> lexicographically smallest
    # configuration). The former single-start greedy broke exact symmetric ties on rounding
    # noise and could stop in a higher local minimum (39K/39Ca, Z = 20).
    def _descend(start: int) -> tuple[mpf, list[int]]:
        chosen_s = {start}
        pot_s = [k_mat[i][start] for i in range(n)]
        while len(chosen_s) < z_protons:
            nxt = min(
                (i for i in range(n) if i not in chosen_s),
                key=lambda i: (mp.nint(pot_s[i] / eps), i),
            )
            chosen_s.add(nxt)
            for i in range(n):
                pot_s[i] += k_mat[i][nxt]
        while True:
            best_gain = zero
            best_swap: tuple[int, int] | None = None
            for u in sorted(chosen_s):
                for v in range(n):
                    if v in chosen_s:
                        continue
                    gain = pot_s[u] - (pot_s[v] - k_mat[v][u])
                    if gain > best_gain + eps:
                        best_gain = gain
                        best_swap = (u, v)
            if best_swap is None:
                break
            u_rem, v_add = best_swap
            chosen_s.remove(u_rem)
            chosen_s.add(v_add)
            for i in range(n):
                pot_s[i] += k_mat[i][v_add] - k_mat[i][u_rem]
        cs = sorted(chosen_s)
        e_s = mp.fsum(
            k_mat[cs[a]][cs[b]] for a in range(z_protons) for b in range(a + 1, z_protons)
        )
        return e_s, cs

    best_e_ms: mpf | None = None
    chosen_list: list[int] = []
    # Every site is a seed up to MULTISTART_MAX_SITES; above that (208Pb only) the seeds are
    # the two ends of the lowest-energy pair, as in the former single-start search.
    if n <= MULTISTART_MAX_SITES:
        seeds = list(range(n))
    else:
        i0, j0 = min(
            ((i, j) for i in range(n) for j in range(i + 1, n)),
            key=lambda ij: (mp.nint(k_mat[ij[0]][ij[1]] / eps), ij),
        )
        seeds = [i0, j0]
    for start in seeds:
        e_s, cs = _descend(start)
        if best_e_ms is None or e_s < best_e_ms - eps or (abs(e_s - best_e_ms) <= eps and cs < chosen_list):
            best_e_ms, chosen_list = e_s, cs
    chosen = set(chosen_list)

    ch_sorted = sorted(chosen)
    total_e = mp.fsum(
        k_mat[ch_sorted[a]][ch_sorted[b]]
        for a in range(z_protons)
        for b in range(a + 1, z_protons)
    )
    return total_e, ch_sorted


def load_ame_by_za() -> dict[tuple[int, int], dict[str, str]]:
    raw = json.loads(AME_JSON_PATH.read_text(encoding="utf-8"), parse_float=str)
    out: dict[tuple[int, int], dict[str, str]] = {}
    for entry in raw["entries"]:
        if not entry.get("estimated", False):
            out[(int(entry["Z"]), int(entry["A"]))] = entry
    return out


def main() -> int:
    t0_ns = time.monotonic_ns()
    one, two, three, four, six, eight, twelve = (
        mpf(1),
        mpf(2),
        mpf(3),
        mpf(4),
        mpf(6),
        mpf(8),
        mpf(12),
    )
    thousand = mpf(1000)

    q0 = +q_at(dps=WORK_DPS)
    alpha_em = solve_form_b_alpha(q0)
    blob_q_inv_sq = q0 ** (-2)

    h_j_s = codata("Planck constant").value
    hbar_j_s = h_j_s / (two * mp.pi)
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_c_mev_fm = (hbar_j_s / e_c * mpf("1e-6")) * (c_m_s * mpf("1e15"))
    m_p_mev = +mpf(str(M_P_MEV))
    m_e_mev = +mpf(str(M_E_MEV))
    u_mev = codata("atomic mass constant energy equivalent in mev").value

    g_q = compute_quantum_catalan(q0)
    g_catalan = +mp.catalan
    d_bor_fm = eight * g_q * hbar_c_mev_fm / m_p_mev
    d_bor_catalan_fm = eight * g_catalan * hbar_c_mev_fm / m_p_mev
    d_cd_sublattice_fm = mp.sqrt(two) * d_bor_fm

    ev = WatsonFccExactEvaluator(max_coord=16)
    exact_table_sites = len(ev.table)
    exact_poisson_failures = poisson_residual_exact(ev.table)
    exact_axis_mismatches = sum(
        1 for n in range(9) if asad_axis_triple(n) != ev.table[(2 * n, 0, 0)]
    )
    if "--reference-quadrature" in sys.argv:
        ref = WatsonFccGreensEvaluator(n_theta=110, n_rho=220, max_coord=16)
        ref_err = max(abs(ref.quadrature_raw(*k) - ev.I_fcc(*k)) for k in ev.table)
        print(f"reference 110x220 polar quadrature vs exact table: max |diff| = {mp.nstr(ref_err, 5)}")

    g_comb_000 = ev.I_exact_000 / four
    g_comb_110 = ev.I_exact_110 / four
    r_nn_cserti = two * (g_comb_000 - g_comb_110)

    # Verify discrete 12-neighbour Poisson equation 12 I(r) - sum_{e in N_12} I(r + e) = 4 delta_{r,0}
    poisson_checks: dict[str, str] = {}
    max_poisson_err = mpf(0)
    for pt in [(0, 0, 0), (1, 1, 0), (2, 0, 0), (2, 1, 1), (2, 2, 0), (4, 2, 0)]:
        lhs = twelve * ev.I_fcc(*pt) - mp.fsum(
            ev.I_fcc(pt[0] + e[0], pt[1] + e[1], pt[2] + e[2]) for e in FCC_NN_12
        )
        rhs = four if pt == (0, 0, 0) else mpf(0)
        res = abs(lhs - rhs)
        if res > max_poisson_err:
            max_poisson_err = res
        poisson_checks[f"{pt[0]}_{pt[1]}_{pt[2]}"] = s85(res)

    # Continuum normalization: G_tilde_FCC(r) = (2 sqrt(2) pi / d_Bor) * I_FCC(r)
    # Physical distance for v in D_3: r_phys(v) = (d_Bor / sqrt(2)) * sqrt(x^2 + y^2 + z^2)
    g_tilde_prefac_inv_fm = (two * mp.sqrt(two) * mp.pi) / d_bor_fm
    g_tilde_000_inv_fm = g_tilde_prefac_inv_fm * ev.I_exact_000
    g_tilde_110_inv_fm = g_tilde_prefac_inv_fm * ev.I_exact_110

    # Asymptotic continuum check at (12, 8, 4): r_phys * G_tilde_FCC(r) -> 1
    far_pt = (12, 8, 4)
    r_phys_far_fm = (d_bor_fm / mp.sqrt(two)) * mp.sqrt(
        mpf(far_pt[0] ** 2 + far_pt[1] ** 2 + far_pt[2] ** 2)
    )
    continuum_ratio_far = r_phys_far_fm * g_tilde_prefac_inv_fm * ev.I_fcc(*far_pt)

    # Electrostatic pair energy prefactors WITH annular q_0^{-2} blob factor (in MeV)
    e_watson_prefac_mev = alpha_em * hbar_c_mev_fm * blob_q_inv_sq * g_tilde_prefac_inv_fm
    e_cont_prefac_mev = alpha_em * hbar_c_mev_fm * blob_q_inv_sq * (mp.sqrt(two) / d_bor_fm)

    # Single-site intra-nucleon EM isospin shift -(1/6) alpha_EM hbar c G_tilde_FCC(0)
    intra_nucleon_em_shift_mev = -(one / six) * alpha_em * hbar_c_mev_fm * g_tilde_000_inv_fm

    ame = load_ame_by_za()

    def ame_binding_mev(z_val: int, a_val: int) -> mpf:
        return mpf(ame[(z_val, a_val)]["binding_energy_total_keV"]) / thousand

    def ame_binding_unc_mev(z_val: int, a_val: int) -> mpf:
        return mpf(ame[(z_val, a_val)]["binding_energy_per_A_unc_keV"]) * mpf(a_val) / thousand

    def ame_mass_excess_mev(z_val: int, a_val: int) -> mpf:
        return mpf(ame[(z_val, a_val)]["mass_excess_keV"]) / thousand

    def ame_mass_excess_unc_mev(z_val: int, a_val: int) -> mpf:
        return mpf(ame[(z_val, a_val)]["mass_excess_unc_keV"]) / thousand

    # 1. 3He - 3H Coulomb split & d + d mirror branch split
    split_3h_3he_ame_mev = ame_binding_mev(1, 3) - ame_binding_mev(2, 3)
    split_3h_3he_unc_mev = mp.sqrt(ame_binding_unc_mev(1, 3) ** 2 + ame_binding_unc_mev(2, 3) ** 2)

    q_dd_tp_ame_mev = (
        two * ame_mass_excess_mev(1, 2)
        - ame_mass_excess_mev(1, 3)
        - ame_mass_excess_mev(1, 1)
    )
    q_dd_3hen_ame_mev = (
        two * ame_mass_excess_mev(1, 2)
        - ame_mass_excess_mev(2, 3)
        - ame_mass_excess_mev(0, 1)
    )
    dq_dd_ame_mev = q_dd_tp_ame_mev - q_dd_3hen_ame_mev
    dq_dd_unc_mev = mp.sqrt(
        ame_mass_excess_unc_mev(1, 3) ** 2
        + ame_mass_excess_unc_mev(1, 1) ** 2
        + ame_mass_excess_unc_mev(2, 3) ** 2
        + ame_mass_excess_unc_mev(0, 1) ** 2
    )

    e_3he_cont_blob_mev = e_cont_prefac_mev / mp.sqrt(two)
    e_3he_watson_blob_mev = e_watson_prefac_mev * ev.I_exact_110

    rel_3he_cont = (e_3he_cont_blob_mev - split_3h_3he_ame_mev) / split_3h_3he_ame_mev
    rel_3he_watson = (e_3he_watson_blob_mev - split_3h_3he_ame_mev) / split_3h_3he_ame_mev
    pull_3he_cont = (e_3he_cont_blob_mev - split_3h_3he_ame_mev) / split_3h_3he_unc_mev
    pull_3he_watson = (e_3he_watson_blob_mev - split_3h_3he_ame_mev) / split_3h_3he_unc_mev

    rel_dd_cont = (e_3he_cont_blob_mev - dq_dd_ame_mev) / dq_dd_ame_mev
    rel_dd_watson = (e_3he_watson_blob_mev - dq_dd_ame_mev) / dq_dd_ame_mev
    pull_dd_cont = (e_3he_cont_blob_mev - dq_dd_ame_mev) / dq_dd_unc_mev
    pull_dd_watson = (e_3he_watson_blob_mev - dq_dd_ame_mev) / dq_dd_unc_mev

    # 2. Mirror-nuclei chain A = 3..39 (8 pairs)
    fcc_ordered_250 = build_fcc_shell_ordering(250)
    origin_fcc_250 = build_origin_fcc_shells(250)

    def pair_watson(dx: int, dy: int, dz: int) -> mpf:
        return e_watson_prefac_mev * ev.I_fcc(dx, dy, dz)

    def pair_cont(dx: int, dy: int, dz: int) -> mpf:
        return e_cont_prefac_mev / mp.sqrt(mpf(dx * dx + dy * dy + dz * dz))

    mirror_rows: list[dict[str, object]] = []
    ratios_watson: list[mpf] = []
    ratios_cont: list[mpf] = []
    abs_rel_watson: list[mpf] = []
    abs_rel_cont: list[mpf] = []

    for pair_lbl, z_lo, z_hi, a_num in MIRROR_PAIRS:
        s_ame = ame_binding_mev(z_lo, a_num) - ame_binding_mev(z_hi, a_num)
        s_unc = mp.sqrt(ame_binding_unc_mev(z_lo, a_num) ** 2 + ame_binding_unc_mev(z_hi, a_num) ** 2)
        sites_a = fcc_ordered_250[:a_num]

        ew_lo, _ = thomson_ground_state(sites_a, z_lo, pair_watson)
        ew_hi, _ = thomson_ground_state(sites_a, z_hi, pair_watson)
        dw_mev = ew_hi - ew_lo

        ec_lo, _ = thomson_ground_state(sites_a, z_lo, pair_cont)
        ec_hi, _ = thomson_ground_state(sites_a, z_hi, pair_cont)
        dc_mev = ec_hi - ec_lo

        rw = dw_mev / s_ame
        rc = dc_mev / s_ame
        ratios_watson.append(rw)
        ratios_cont.append(rc)
        abs_rel_watson.append(abs(rw - one))
        abs_rel_cont.append(abs(rc - one))

        mirror_rows.append(
            {
                "pair": pair_lbl,
                "Z_lo": z_lo,
                "Z_hi": z_hi,
                "A": a_num,
                "split_AME_MeV": s85(s_ame),
                "split_AME_unc_MeV": s85(s_unc),
                "thomson_watson_blob_MeV": s85(dw_mev),
                "thomson_continuum_blob_MeV": s85(dc_mev),
                "ratio_pred_over_AME_watson": s85(rw),
                "ratio_pred_over_AME_continuum": s85(rc),
                "rel_err_watson": s85(rw - one),
                "rel_err_continuum": s85(rc - one),
            }
        )

    n_mir = mpf(len(MIRROR_PAIRS))
    mean_ratio_watson = mp.fsum(ratios_watson) / n_mir
    rms_ratio_watson = mp.sqrt(mp.fsum((r - mean_ratio_watson) ** 2 for r in ratios_watson) / n_mir)
    mean_abs_rel_watson = mp.fsum(abs_rel_watson) / n_mir
    sorted_w = sorted(abs_rel_watson)
    median_abs_rel_watson = (sorted_w[3] + sorted_w[4]) / two

    mean_ratio_cont = mp.fsum(ratios_cont) / n_mir
    rms_ratio_cont = mp.sqrt(mp.fsum((r - mean_ratio_cont) ** 2 for r in ratios_cont) / n_mir)
    mean_abs_rel_cont = mp.fsum(abs_rel_cont) / n_mir
    sorted_c = sorted(abs_rel_cont)
    median_abs_rel_cont = (sorted_c[3] + sorted_c[4]) / two

    # 3. Heavy closed-core benchmarks (3He, 4He, 12C, 16O, 40Ca, 208Pb)
    heavy_rows: list[dict[str, object]] = []
    # Cook-Dallacasa antiferromagnetic isospin sublattice spacing sqrt(2) * d_Bor (no blob)
    e_cd_sublattice_prefac = (
        alpha_em * hbar_c_mev_fm * ((two * mp.sqrt(two) * mp.pi) / d_cd_sublattice_fm)
    )

    for nucl, a_num, z_num, ref_str in HEAVY_BENCHMARKS:
        ref_mev = mpf(ref_str)
        sites_tet = fcc_ordered_250[:a_num]
        sites_orig = origin_fcc_250[:a_num]

        ew_tet, _ = thomson_ground_state(sites_tet, z_num, pair_watson)
        ec_tet, _ = thomson_ground_state(sites_tet, z_num, pair_cont)
        ew_orig, _ = thomson_ground_state(sites_orig, z_num, pair_watson)
        ec_orig, _ = thomson_ground_state(sites_orig, z_num, pair_cont)

        # Uniform sublattice occupation on first Z sites at d_cd = sqrt(2) d_Bor (Cook-Dallacasa comparison)
        z_sites = fcc_ordered_250[:z_num]
        e_cd_mev = mp.fsum(
            e_cd_sublattice_prefac
            * ev.I_fcc(
                z_sites[i][0] - z_sites[j][0],
                z_sites[i][1] - z_sites[j][1],
                z_sites[i][2] - z_sites[j][2],
            )
            for i in range(z_num)
            for j in range(i + 1, z_num)
        )

        heavy_rows.append(
            {
                "nuclide": nucl,
                "A": a_num,
                "Z": z_num,
                "empirical_coulomb_ref_MeV": s85(ref_mev),
                "thomson_watson_blob_MeV": s85(ew_tet),
                "thomson_watson_blob_rel_err": s85((ew_tet - ref_mev) / ref_mev),
                "thomson_continuum_blob_MeV": s85(ec_tet),
                "thomson_continuum_blob_rel_err": s85((ec_tet - ref_mev) / ref_mev),
                "origin_shell_thomson_watson_blob_MeV": s85(ew_orig),
                "origin_shell_thomson_continuum_blob_MeV": s85(ec_orig),
                "cook_dallacasa_sublattice_unblobbed_MeV": s85(e_cd_mev),
            }
        )

    wb = WitnessBuilder(
        "watson-cserti-fcc-greens-coulomb-probe",
        engine=f"mpmath (workdps={WORK_DPS}, outdps={OUT_DPS})",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps Watson (1939) / Joyce (1998) / Cserti (2000) face-centered cubic (D_3) lattice "
        "Green's function & zero-parameter Thomson electrostatic ground-state Coulomb evaluation "
        "at proton-pinned q_0 (d_Bor = 8 G_q hbar c / m_p, annular holonomy blob q_0^{-2}, "
        "conditional on WatsonFccThomsonBlobCoulombClass)."
    )

    wb.add_data(
        "constants_and_greens_origin",
        {
            "q0_proton": s85(q0),
            "alpha_em_form_b": s85(alpha_em),
            "annular_blob_q0_inv_sq": s85(blob_q_inv_sq),
            "quantum_catalan_G_q": s85(g_q),
            "classical_catalan_G": s85(g_catalan),
            "hbar_c_MeV_fm": s85(hbar_c_mev_fm),
            "m_p_MeV": s85(m_p_mev),
            "m_e_MeV": s85(m_e_mev),
            "u_MeV": s85(u_mev),
            "d_Bor_fm": s85(d_bor_fm),
            "d_Bor_classical_catalan_fm": s85(d_bor_catalan_fm),
            "d_cook_dallacasa_sublattice_fm": s85(d_cd_sublattice_fm),
            "k3_cm_modulus": s85(ev.k3),
            "K_ellipk_k3": s85(ev.K_k3),
            "I_FCC_000": s85(ev.I_exact_000),
            "I_FCC_110": s85(ev.I_exact_110),
            "G_comb_000": s85(g_comb_000),
            "G_comb_110": s85(g_comb_110),
            "R_nn_cserti_resistor": s85(r_nn_cserti),
            "G_tilde_FCC_000_inv_fm": s85(g_tilde_000_inv_fm),
            "G_tilde_FCC_110_inv_fm": s85(g_tilde_110_inv_fm),
            "exact_table_sites_max_coord_16": exact_table_sites,
            "exact_table_poisson_failures_over_Q": exact_poisson_failures,
            "exact_table_asad_axis_mismatches_n_le_8": exact_axis_mismatches,
            "max_12nn_poisson_residual": s85(max_poisson_err),
            "poisson_12nn_residuals": poisson_checks,
            "continuum_asymptotic_ratio_at_12_8_4": s85(continuum_ratio_far),
            "intra_nucleon_em_isospin_shift_MeV": s85(intra_nucleon_em_shift_mev),
        },
    )

    wb.add_data(
        "three_body_and_dd_mirror_coulomb",
        {
            "lean_hypothesis_class": "WatsonFccThomsonBlobCoulombClass",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean",
            "coulomb_3He_3H_AME2020_MeV": s85(split_3h_3he_ame_mev),
            "coulomb_3He_3H_AME2020_unc_MeV": s85(split_3h_3he_unc_mev),
            "coulomb_3He_3H_thomson_continuum_blob_MeV": s85(e_3he_cont_blob_mev),
            "coulomb_3He_3H_thomson_continuum_blob_rel_err": s85(rel_3he_cont),
            "coulomb_3He_3H_thomson_continuum_blob_pull_sigma": s85(pull_3he_cont),
            "coulomb_3He_3H_thomson_watson_blob_MeV": s85(e_3he_watson_blob_mev),
            "coulomb_3He_3H_thomson_watson_blob_rel_err": s85(rel_3he_watson),
            "coulomb_3He_3H_thomson_watson_blob_pull_sigma": s85(pull_3he_watson),
            "dd_mirror_split_AME2020_MeV": s85(dq_dd_ame_mev),
            "dd_mirror_split_AME2020_unc_MeV": s85(dq_dd_unc_mev),
            "dd_mirror_split_thomson_continuum_blob_MeV": s85(e_3he_cont_blob_mev),
            "dd_mirror_split_thomson_continuum_blob_rel_err": s85(rel_dd_cont),
            "dd_mirror_split_thomson_continuum_blob_pull_sigma": s85(pull_dd_cont),
            "dd_mirror_split_thomson_watson_blob_MeV": s85(e_3he_watson_blob_mev),
            "dd_mirror_split_thomson_watson_blob_rel_err": s85(rel_dd_watson),
            "dd_mirror_split_thomson_watson_blob_pull_sigma": s85(pull_dd_watson),
        },
    )

    wb.add_data(
        "mirror_nuclei_systematics_a3_to_a39",
        {
            "n_pairs": len(MIRROR_PAIRS),
            "pairs": mirror_rows,
            "mean_ratio_pred_over_AME_watson": s85(mean_ratio_watson),
            "rms_ratio_pred_over_AME_watson": s85(rms_ratio_watson),
            "mean_abs_rel_err_watson": s85(mean_abs_rel_watson),
            "median_abs_rel_err_watson": s85(median_abs_rel_watson),
            "mean_ratio_pred_over_AME_continuum": s85(mean_ratio_cont),
            "rms_ratio_pred_over_AME_continuum": s85(rms_ratio_cont),
            "mean_abs_rel_err_continuum": s85(mean_abs_rel_cont),
            "median_abs_rel_err_continuum": s85(median_abs_rel_cont),
        },
    )

    wb.add_data("heavy_closed_core_benchmarks", heavy_rows)

    # Strict 85-dps mathematical & physical assertions
    wb.add_assertion(
        "watson_four_gcomb_normalization_exact",
        computed=s85(four * g_comb_000 - ev.I_exact_000),
        expected="0",
        tolerance="1e-95",
        source="4 G_comb(0) == I_FCC(0) exact combinatorial normalization",
    )
    wb.add_assertion(
        "cserti_resistor_return_rnn_one_sixth",
        computed=s85(six * r_nn_cserti),
        expected="1",
        tolerance="1e-95",
        source="Cserti (2000) 6 * R_nn = 6 * 2(G_comb(0) - G_comb(1,1,0)) == 1",
    )
    wb.add_assertion(
        "exact_table_satisfies_12nn_poisson_over_Q",
        computed=str(exact_poisson_failures),
        expected="0",
        tolerance="0",
        source="Rational table (fcc_lattice_green_exact) satisfies 12 G - sum G == 4 delta exactly over Q at every interior site",
    )
    wb.add_assertion(
        "exact_table_matches_asad_axis_recurrence",
        computed=str(exact_axis_mismatches),
        expected="0",
        tolerance="0",
        source="G(2n,0,0), n <= 8, equals Asad (arXiv:1210.4725) eq. 11-12 exactly",
    )
    wb.add_assertion(
        "discrete_12nn_poisson_equation_80dps",
        computed=s85(max_poisson_err),
        expected="0",
        tolerance="1e-78",
        source="12 I_FCC(r) - sum_{e in N_12} I_FCC(r + e) == 4 delta_{r,0} across checked D_3 sites",
    )
    wb.add_assertion(
        "continuum_asymptotic_normalization_at_12_8_4",
        computed=s85(continuum_ratio_far),
        expected="1",
        tolerance="5e-4",
        source="lim_{|r|->inf} r_phys(r) G_tilde_FCC(r) == 1 verified at r = (12, 8, 4)",
    )
    wb.add_assertion(
        "coulomb_3he_3h_continuum_blob_within_1pct",
        computed=s85(abs(rel_3he_cont)),
        expected="0",
        tolerance="0.01",
        source="Zero-fit d_Bor + q_0^{-2} blob continuum Coulomb reproduces 3He-3H within 1% (-0.78%)",
    )
    wb.add_assertion(
        "coulomb_3he_3h_watson_blob_within_1p5pct",
        computed=s85(abs(rel_3he_watson)),
        expected="0",
        tolerance="0.015",
        source="Zero-fit Watson-FCC I_FCC(1,1,0) + q_0^{-2} blob reproduces 3He-3H within 1.5% (+1.29%)",
    )
    wb.add_assertion(
        "mirror_nuclei_median_rel_err_under_6p5pct",
        computed=s85(median_abs_rel_watson),
        expected="0",
        tolerance="0.065",
        source="Zero-parameter Thomson Watson-FCC Coulomb achieves <6.5% median error across A=3..39 mirror pairs",
    )

    wb.save({"q0Anchor": "proton", "q0Value": s85(q0)})

    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    print(
        f"watson_cserti_fcc_greens_coulomb_probe: I_FCC(0)={mp.nstr(ev.I_exact_000, 16)}, "
        f"d_Bor={mp.nstr(d_bor_fm, 10)} fm, "
        f"3He-3H={mp.nstr(e_3he_cont_blob_mev, 6)} MeV ({mp.nstr(rel_3he_cont * mpf(100), 3)}%) / "
        f"Watson {mp.nstr(e_3he_watson_blob_mev, 6)} MeV ({mp.nstr(rel_3he_watson * mpf(100), 3)}%), "
        f"mirror med={mp.nstr(median_abs_rel_watson * mpf(100), 3)}% ({elapsed_ms} ms)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
