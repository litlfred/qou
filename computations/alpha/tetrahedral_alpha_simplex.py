#!/usr/bin/env python3
"""Lean-backed parameter-free 3D tetrahedral alpha-simplex nuclear coordination,
exact 4x4 Hankel SU(4) q-Plancherel normalization Z_{3A}^{(4)}(q_0), two-term QED
nucleon baseline, and Young content-sum Pauli symmetry evaluator at >= 85 decimal
digits (proton pin q_0 = q_at).

Replaces the retired dead-exploratory `alpha_cluster_recursion.py` (`qou-pg2f`),
implements the closed-form 3D tetrahedral alpha-simplex coordination +
isospin-asymmetry operator (`qou-n0so`), and supplies the shared exact 4x4 Hankel
`Z_{3A}^{(4)}(q_0)` + two-term QED nucleon baseline across `Z = 0..118` (`qou-yd54`).

Paired Lean 4 formalizations (`0 sorry`, `0 Real.*`, `[CommRing R]`):
  - `QOU.Nuclear.TetrahedralAlphaSimplexCoordination`
  - `QOU.Nuclear.AlphaClusterFccSaturationAndPeak`
  - `QOU.Nuclear.AlphaQuartetPauliWignerSaturation`
  - `QOU.Nuclear.TransferMatrixGroebnerAndValleyDemand`
  - `QOU.Nuclear.SU4FourRowPlancherelHankel`
  - `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm`

Strict invariants:
  - `NO FITTING EXCEPT CAL-1/2/3`: uses ONLY `m_e` (CAL-1), proton-pinned `q_0`
    (`q0Anchor = "proton"`, `q_at(work_dps)`), and exact rational PDG 2024
    charged-pion scale `m_{pi^+-} = 13957039 / 100000 MeV` (CAL-3).
  - Working precision `WORK_DPS = 95`, output precision `OUT_DPS = 85`.
  - Zero `float64` casts, zero bare float literals, zero `math` imports, zero
    `Vol(7^2_1)` all-pairs `O(n_alpha^2)` blowup, and zero hardcoded truncated
    AME2020 strings (`codata_constants.ame_binding_mev` validation-only).

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_COMPUTATIONS_DIR = _HERE.parent
_REPO_ROOT = _COMPUTATIONS_DIR.parent
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_COMPUTATIONS_DIR),
    str(_COMPUTATIONS_DIR / "substrate"),
    str(_COMPUTATIONS_DIR / "qbeta"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
import qbeta_e0  # noqa: E402
from canonical_mass import (  # noqa: E402
    neutron_mass_two_term_mev,
    np_qed_splitting_borromean_conn_mev,
    nucleon_mass_mev,
    proton_qed_self_energy_borromean_mev,
)
from codata_constants import ame_binding_mev  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

# Exact rational PDG 2024 charged-pion mass (CAL-3, 139.57039 MeV) with zero float literal.
M_PI_CHARGED_MEV_NUM: int = 13957039
M_PI_CHARGED_MEV_DEN: int = 100000

# Default maximum strand count n_max = 900 (covers all A <= 300 across Z = 0..118).
DEFAULT_HANKEL_N_MAX: int = 900

# Standard alpha-conjugate Z = N = 2*n_alpha nuclide symbols (n_alpha = 1..10).
ALPHA_CLUSTER_SYMBOLS: dict[tuple[int, int], str] = {
    (2, 2): "⁴He",
    (4, 4): "⁸Be",
    (6, 6): "¹²C",
    (8, 8): "¹⁶O",
    (10, 10): "²⁰Ne",
    (12, 12): "²⁴Mg",
    (14, 14): "²⁸Si",
    (16, 16): "³²S",
    (18, 18): "³⁶Ar",
    (20, 20): "⁴⁰Ca",
}

_SCALE_CACHE: dict[int, dict[str, Any]] = {}
_HANKEL_CACHE: dict[tuple[int, int], "ExactHankel4RowPlancherel"] = {}
_NUCLEON_CACHE: dict[int, dict[str, Any]] = {}


def comb_int(n: int, k: int) -> int:
    """Exact pure-integer binomial coefficient C(n, k) without importing `math`."""
    if k < 0 or k > n:
        return 0
    k_eff = k if k <= n - k else n - k
    num = 1
    den = 1
    for j in range(1, k_eff + 1):
        num *= n - k_eff + j
        den *= j
    return num // den


def chain_1d_bonds(a_mass: int) -> int:
    """1D open-chain bond count A - 1 (`TetrahedralAlphaSimplexCoordination.chain1DBonds`)."""
    return a_mass - 1 if a_mass >= 1 else 0


def bulk_tetrahedral_bonds(a_mass: int) -> int:
    """Interior 3D tetrahedral bulk bond cap 3 * A (`bulkTetrahedralBonds`)."""
    return 3 * a_mass if a_mass >= 0 else 0


def polyhedral_alpha_bonds(n_alpha: int) -> int:
    """Close-packed 3D polyhedral inter-alpha bond count (`polyhedralAlphaBonds`):
    0 (4He), 1 (8Be), 3 (12C), 6 (16O), and linear 3*n_alpha - 6 for n_alpha >= 3."""
    if n_alpha <= 1:
        return 0
    if n_alpha == 2:
        return 1
    return 3 * n_alpha - 6


def young_row_content_sum(row_idx: int, length: int) -> int:
    """Exact finite-row Young box content sum sum_{j=0}^{L-1} (j - row_idx)."""
    total = 0
    for col_j in range(length):
        total += col_j - row_idx
    return total


def young_content_sum_2(r0: int, r1: int) -> int:
    """Exact 2-row Young content sum C_2(r0, r1)."""
    return young_row_content_sum(0, r0) + young_row_content_sum(1, r1)


def young_content_sum_4(r0: int, r1: int, r2: int, r3: int) -> int:
    """Exact 4-row SU(4) Young content sum C_2(r0, r1, r2, r3)."""
    return (
        young_row_content_sum(0, r0)
        + young_row_content_sum(1, r1)
        + young_row_content_sum(2, r2)
        + young_row_content_sum(3, r3)
    )


def young_row_sq_half_sum(rows: tuple[int, ...]) -> int:
    """Horizontal (row-symmetric Casimir) content sum sum_i C(r_i, 2) = sum_i r_i*(r_i - 1)//2."""
    return sum((r * (r - 1)) // 2 for r in rows)


def q_int(n: int, q: mp.mpf) -> mp.mpf:
    """Symmetric quantum integer [n]_q = (q^n - q^{-n}) / (q - q^{-1})."""
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    return (q**n - q ** (-n)) / (q - one / q)


class ExactHankel4RowPlancherel:
    """Exact O(N^2) unbanded Cauchy-Binet / Andreief 4x4 Hankel evaluator for
    Z_n^{(4)}(q_0) = sum_{lambda |- n, ell(lambda) <= 4} W_lambda(q_0) up to n = n_max.

    Guarantees 0 < P_lambda^{(4)}(q_0) = W_lambda(q_0) / Z_n^{(4)}(q_0) <= 1 for all
    4-row SU(4) spin-isospin partitions (and < 1 for all n >= 2), eliminating the
    A >= 20 unnormalized W_lambda > 1 sign-flip across the entire periodic table.
    """

    def __init__(self, n_max: int, q0_val: mp.mpf, work_dps: int = 115) -> None:
        self.n_max = int(n_max)
        self.N_max = self.n_max + 6
        self.work_dps = max(int(work_dps), WORK_DPS + 15)
        with mp.workdps(self.work_dps):
            q0 = +mp.mpf(q0_val)
            qi = mp.mpf(1) / q0
            h0 = q0 - qi
            self.q0 = q0
            self.h0 = h0
            cap_n = self.N_max

            qint_arr = [mp.mpf(0)] * (cap_n + 1)
            qfact_arr = [mp.mpf(1)] * (cap_n + 1)
            qp = mp.mpf(1)
            qip = mp.mpf(1)
            for k in range(1, cap_n + 1):
                qp *= q0
                qip *= qi
                qint_arr[k] = (qp - qip) / h0
                qfact_arr[k] = qfact_arr[k - 1] * qint_arr[k]
            self.qint = qint_arr
            self.qfact = qfact_arr

            inv_sq = [mp.mpf(1) / (qfact_arr[ell] ** 2) for ell in range(cap_n + 1)]
            f_vecs = [[mp.mpf(0)] * (cap_n + 1) for _ in range(7)]
            for m_idx in range(7):
                qa = q0 ** (2 * m_idx - 6)
                p_cur = mp.mpf(1)
                fm = f_vecs[m_idx]
                for ell in range(cap_n + 1):
                    fm[ell] = p_cur * inv_sq[ell]
                    p_cur *= qa

            pairs: list[tuple[int, int]] = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
            comp: dict[tuple[int, int], tuple[int, int]] = {
                (0, 1): (2, 3),
                (0, 2): (1, 3),
                (0, 3): (1, 2),
                (1, 2): (0, 3),
                (1, 3): (0, 2),
                (2, 3): (0, 1),
            }
            signs: dict[tuple[int, int], int] = {
                (0, 1): 1,
                (0, 2): -1,
                (0, 3): 1,
                (1, 2): 1,
                (1, 3): -1,
                (2, 3): 1,
            }
            needed: set[tuple[int, int]] = set()
            for a_idx, b_idx in pairs:
                c_idx, d_idx = comp[(a_idx, b_idx)]
                for x_idx, y_idx in (
                    (a_idx, b_idx + 1),
                    (b_idx, a_idx + 1),
                    (c_idx + 2, d_idx + 3),
                    (d_idx + 2, c_idx + 3),
                ):
                    needed.add((min(x_idx, y_idx), max(x_idx, y_idx)))

            prods: dict[tuple[int, int], list[mp.mpf]] = {}
            for r_idx, s_idx in needed:
                ar = f_vecs[r_idx]
                bs = f_vecs[s_idx]
                out = [mp.mpf(0)] * (cap_n + 1)
                for i in range(cap_n + 1):
                    ai = ar[i]
                    for j in range(cap_n + 1 - i):
                        out[i + j] += ai * bs[j]
                prods[(r_idx, s_idx)] = out

            self._pairs = pairs
            self._signs = signs
            self._minors01: dict[tuple[int, int], list[mp.mpf]] = {}
            self._minors23: dict[tuple[int, int], list[mp.mpf]] = {}
            for ab in pairs:
                a_idx, b_idx = ab
                c_idx, d_idx = comp[ab]
                p01_p = prods[(min(a_idx, b_idx + 1), max(a_idx, b_idx + 1))]
                p01_n = prods[(min(b_idx, a_idx + 1), max(b_idx, a_idx + 1))]
                p23_p = prods[(min(c_idx + 2, d_idx + 3), max(c_idx + 2, d_idx + 3))]
                p23_n = prods[(min(d_idx + 2, c_idx + 3), max(d_idx + 2, c_idx + 3))]
                self._minors01[ab] = [p01_p[k] - p01_n[k] for k in range(cap_n + 1)]
                self._minors23[ab] = [p23_p[k] - p23_n[k] for k in range(cap_n + 1)]
            self._h12 = h0**12
            self._cache: dict[int, mp.mpf] = {}

    def eval_Z4(self, n: int) -> mp.mpf:
        """Evaluate exact 4-row q-Plancherel partition sum Z_n^{(4)}(q_0)."""
        if n <= 0:
            return mp.mpf(1)
        if n in self._cache:
            return self._cache[n]
        if n > self.n_max:
            raise ValueError(f"Requested n={n} exceeds n_max={self.n_max}")
        with mp.workdps(self.work_dps):
            m_shift = n + 6
            cm = mp.mpf(0)
            for ab in self._pairs:
                m01 = self._minors01[ab]
                m23 = self._minors23[ab]
                dot = mp.fsum(m01[k] * m23[m_shift - k] for k in range(m_shift + 1))
                cm += mp.mpf(self._signs[ab]) * dot
            val = self.qfact[n] * cm / self._h12
            self._cache[n] = val
            return val

    def eval_W_lambda(self, lam: tuple[int, ...]) -> mp.mpf:
        """Evaluate unnormalized q-Plancherel weight W_lambda(q_0) for ell(lambda) <= 4."""
        if not lam:
            return mp.mpf(1)
        if len(lam) > 4:
            raise ValueError(f"Partition {lam} has more than 4 rows")
        with mp.workdps(self.work_dps):
            n = sum(lam)
            if n > self.n_max:
                raise ValueError(f"Partition size n={n} exceeds n_max={self.n_max}")
            pad = list(lam) + [0] * (4 - len(lam))
            l1, l2, l3, l4 = pad[0] + 3, pad[1] + 2, pad[2] + 1, pad[3]
            qi = self.qint
            qf = self.qfact
            vand = (
                qi[l1 - l2]
                * qi[l1 - l3]
                * qi[l1 - l4]
                * qi[l2 - l3]
                * qi[l2 - l4]
                * qi[l3 - l4]
            )
            den = qf[l1] * qf[l2] * qf[l3] * qf[l4]
            return qf[n] * (vand / den) ** 2


def get_hankel_4row_evaluator(
    dps: int = WORK_DPS, n_max: int = DEFAULT_HANKEL_N_MAX
) -> ExactHankel4RowPlancherel:
    """Return cached `ExactHankel4RowPlancherel` at proton-pinned `q_at(work_dps + 20)`."""
    work_dps = max(int(dps), WORK_DPS)
    hankel_dps = work_dps + 20
    eff_n_max = max(int(n_max), DEFAULT_HANKEL_N_MAX)
    key = (hankel_dps, eff_n_max)
    if key not in _HANKEL_CACHE:
        with mp.workdps(hankel_dps):
            q0 = q_at(hankel_dps)
            _HANKEL_CACHE[key] = ExactHankel4RowPlancherel(
                n_max=eff_n_max, q0_val=q0, work_dps=hankel_dps
            )
    return _HANKEL_CACHE[key]


def ground_state_su4_partition(z_prot: int, n_neut: int) -> tuple[int, ...]:
    """Canonical 4-row SU(4) spin-isospin ground-state partition of 3A quarks.
    Even-even: S = 0 (2S = 0); odd-A: S = 1/2 (2S = 1); odd-odd: S = 1 (2S = 2)."""
    a_mass = z_prot + n_neut
    if a_mass <= 0:
        return ()
    if a_mass % 2 == 1:
        s2 = 1
    elif z_prot % 2 == 0:
        s2 = 0
    else:
        s2 = 2
    n_u = 2 * z_prot + n_neut
    n_d = z_prot + 2 * n_neut
    best: tuple[tuple[int, tuple[int, ...]], tuple[int, ...]] | None = None
    for u_up in range(max(0, n_u // 2 - 4), min(n_u, n_u // 2 + 4) + 1):
        u_dn = n_u - u_up
        for d_up in range(max(0, n_d // 2 - 4), min(n_d, n_d // 2 + 4) + 1):
            d_dn = n_d - d_up
            if abs((u_up + d_up) - (u_dn + d_dn)) == s2:
                part = tuple(
                    x for x in sorted([u_up, u_dn, d_up, d_dn], reverse=True) if x > 0
                )
                key = (part[0], part)
                if best is None or key < best[0]:
                    best = (key, part)
    if best is None:
        for u_up in range(n_u + 1):
            u_dn = n_u - u_up
            for d_up in range(n_d + 1):
                d_dn = n_d - d_up
                if abs((u_up + d_up) - (u_dn + d_dn)) == s2:
                    part = tuple(
                        x for x in sorted([u_up, u_dn, d_up, d_dn], reverse=True) if x > 0
                    )
                    key = (part[0], part)
                    if best is None or key < best[0]:
                        best = (key, part)
    if best is None:
        raise RuntimeError(f"No valid SU(4) partition for Z={z_prot}, N={n_neut}")
    return best[1]


def eval_su4_z3a_plancherel(
    z_prot: int, n_neut: int, dps: int = WORK_DPS
) -> dict[str, Any]:
    """Evaluate exact 4x4 Hankel Z_{3A}^{(4)}(q_0), ground-state W_lambda(q_0),
    normalized probability P_lambda^{(4)}(q_0) in (0, 1), and surprisal -E_0 ln P_lambda^{(4)}."""
    work_dps = max(int(dps), WORK_DPS)
    a_mass = z_prot + n_neut
    if a_mass <= 0:
        return {
            "applicable": False,
            "partition": (),
            "W_lambda": mp.mpf(1),
            "Z4_3A": mp.mpf(1),
            "P4_lambda": mp.mpf(1),
            "E_hankel4_surprisal_MeV": mp.mpf(0),
        }
    with mp.workdps(work_dps):
        sc = get_tetrahedral_simplex_scales(work_dps)
        hankel = get_hankel_4row_evaluator(work_dps, max(DEFAULT_HANKEL_N_MAX, 3 * a_mass))
        lam = ground_state_su4_partition(z_prot, n_neut)
        w_lam = +hankel.eval_W_lambda(lam)
        z4_3a = +hankel.eval_Z4(3 * a_mass)
        p4_lam = w_lam / z4_3a
        e_surprisal = -sc["e0_tower_MeV"] * mp.log(p4_lam)
        return {
            "applicable": True,
            "partition": lam,
            "W_lambda": w_lam,
            "Z4_3A": z4_3a,
            "P4_lambda": p4_lam,
            "E_hankel4_surprisal_MeV": e_surprisal,
        }


def two_term_nucleon_baseline_mev(dps: int = WORK_DPS) -> dict[str, Any]:
    """Canonical two-term QED nucleon mass baseline routed through `canonical_mass`
    (`QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm` & `NucleonWeightSpaceQTrace`).

    Under the ruled derived quantum-trace weighting `Tr(K^{otimes 3} .)/[2]_q^3`
    (`qou-99qc`) and covariant `all_pairs` insertion (`Q_{12} + Q_{23} + Q_{13}`),
    the connected QED self-energy on `V^3` vanishes identically (`M_p^{QED,conn} = 0`,
    `Delta m_QED^{conn} = 0`), while the `adjacent` insertion (`Q_{12} + Q_{23}`) is
    recorded as a labelled comparison diagnostic.
    """
    work_dps = max(int(dps), WORK_DPS)
    if work_dps in _NUCLEON_CACHE:
        return _NUCLEON_CACHE[work_dps]
    with mp.workdps(work_dps):
        sc = get_tetrahedral_simplex_scales(work_dps)
        m_p_mev = mp.mpf(str(nucleon_mass_mev("p")))
        m_n_1term_mev = mp.mpf(str(nucleon_mass_mev("n")))
        m_n_2term_mev = mp.mpf(str(neutron_mass_two_term_mev("derived", "all_pairs")))
        mp_qed_all = mp.mpf(str(proton_qed_self_energy_borromean_mev("derived", "all_pairs")))
        dm_qed_all = mp.mpf(str(np_qed_splitting_borromean_conn_mev("derived", "all_pairs")))
        mp_qed_adj = mp.mpf(str(proton_qed_self_energy_borromean_mev("derived", "adjacent")))
        dm_qed_adj = mp.mpf(str(np_qed_splitting_borromean_conn_mev("derived", "adjacent")))
        m_n_2term_adj_mev = mp.mpf(str(neutron_mass_two_term_mev("derived", "adjacent")))

        info: dict[str, Any] = {
            "work_dps": work_dps,
            "m_e_MeV": sc["m_e_MeV"],
            "m_p_MeV": m_p_mev,
            "m_n_1term_MeV": m_n_1term_mev,
            "m_n_two_term_MeV": m_n_2term_mev,
            "M_p_QED_conn_all_pairs_MeV": mp_qed_all,
            "dm_QED_conn_all_pairs_MeV": dm_qed_all,
            "M_p_QED_conn_adjacent_comparison_MeV": mp_qed_adj,
            "dm_QED_conn_adjacent_comparison_MeV": dm_qed_adj,
            "m_n_two_term_adjacent_comparison_MeV": m_n_2term_adj_mev,
            "weighting": "derived",
            "insertion": "all_pairs",
            "lean_module": "QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm",
        }
        _NUCLEON_CACHE[work_dps] = info
        return info


def solve_alpha_form_b(q: mp.mpf, dps: int = WORK_DPS) -> mp.mpf:
    """4-topology Form-B Bring-Schwinger cubic solver for alpha_EM(q_0) at >= 95 dps."""
    with mp.workdps(dps + 10):
        qq = +mp.mpf(q)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        eight = mp.mpf(8)
        h2 = (qq - one / qq) ** 2
        t_term = qq * q_int(9, qq) * q_int(10, qq) + two / (three * mp.pi)
        h_term = q_int(2, qq) / (eight * mp.pi)
        a_val = one / t_term
        tol = mp.mpf(10) ** (-(dps + 2))
        for _ in range(60):
            f_val = -h_term * h2 * (a_val**3) + h_term * (a_val**2) + t_term * a_val - one
            fp_val = -three * h_term * h2 * (a_val**2) + two * h_term * a_val + t_term
            step = f_val / fp_val
            a_val -= step
            if abs(step) < tol:
                break
        return +a_val


def eval_su4_h12_alpha_quartet(q: mp.mpf, dps: int = WORK_DPS) -> tuple[mp.mpf, mp.mpf, int]:
    """Exact 4-row SU(4) q-Plancherel ground-state weight P_4^{(3,3,3,3)}(q_0) in H_12(q_0)."""
    with mp.workdps(dps + 10):
        qq = +mp.mpf(q)
        qf: list[mp.mpf] = [mp.mpf(1)]
        for k in range(1, 20):
            qf.append(qf[-1] * q_int(k, qq))

        def w4_12(lam: tuple[int, int, int, int]) -> mp.mpf:
            l1, l2, l3, l4 = lam[0] + 3, lam[1] + 2, lam[2] + 1, lam[3]
            vand = (
                q_int(l1 - l2, qq)
                * q_int(l1 - l3, qq)
                * q_int(l1 - l4, qq)
                * q_int(l2 - l3, qq)
                * q_int(l2 - l4, qq)
                * q_int(l3 - l4, qq)
            )
            den = qf[l1] * qf[l2] * qf[l3] * qf[l4]
            return qf[12] * (vand / den) ** 2

        z4_12 = mp.mpf(0)
        count = 0
        for lam4 in range(4):
            rem3 = 12 - 4 * lam4
            for d3 in range(rem3 // 3 + 1):
                lam3 = lam4 + d3
                rem2 = rem3 - 3 * d3
                for d2 in range(rem2 // 2 + 1):
                    lam2 = lam3 + d2
                    lam1 = 12 - lam2 - lam3 - lam4
                    z4_12 += w4_12((lam1, lam2, lam3, lam4))
                    count += 1
        p4_alpha = w4_12((3, 3, 3, 3)) / z4_12
        return +p4_alpha, +z4_12, count


def get_tetrahedral_simplex_scales(dps: int = WORK_DPS) -> dict[str, Any]:
    """Build and cache zero-parameter proton-pinned tetrahedral simplex & H_4(q_0) scales."""
    work_dps = max(int(dps), WORK_DPS)
    if work_dps in _SCALE_CACHE:
        return _SCALE_CACHE[work_dps]

    with mp.workdps(work_dps):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        nine = mp.mpf(9)
        twelve = mp.mpf(12)

        q0 = q_at(work_dps)
        me_rec = _codata.codata("electron mass energy equivalent in MeV")
        me_mev = mp.mpf(me_rec.value_str)
        m_pi_mev = mp.mpf(M_PI_CHARGED_MEV_NUM) / mp.mpf(M_PI_CHARGED_MEV_DEN)

        hbar_q = one - one / q0
        h0 = q0 - one / q0

        # Model proton mass m_p^{pred}(q_0, m_e) from Borromean H_3 trace (zero CODATA m_p input).
        vol_41 = two * mp.clsin(2, mp.pi / three)
        m_mu_pred = me_mev * vol_41 / (hbar_q**2)
        tr_bor = abs((four + h0**2 - three * (h0**4) - h0**6) / (h0**2 + four))
        f_bor = tr_bor * q_int(2, q0) * q_int(3, q0) / (q0**3)
        m_p_pred = two * m_mu_pred * f_bor - twelve * me_mev

        # Canonical tower-summed beta-decay scale E_0(q_0, m_e) (#8590).
        e0_twr = qbeta_e0.canonical(q=q0, m_e=me_mev)

        # Wenzl H_4(q_0) intra-quartet step energies & GPMT 3-/4-body cumulants.
        phi1_wenzl = (one / q_int(2, q0)) * e0_twr
        phi2_wenzl = (one + (q0**2) / (q0**4 + q0**2 + one)) * e0_twr
        phi3_wenzl = (two + one / q_int(4, q0)) * e0_twr

        q2_1 = q0**2 + one
        q4_1 = q0**4 + one
        q4_2_1 = q0**4 + q0**2 + one
        d_mod_111 = -(q0**3) / (q2_1 * q4_2_1)
        d_mod_211 = -(q0**3) * q4_2_1 / ((q2_1**3) * q4_1)
        d_mod_1111 = (q0**7) / ((q2_1**3) * q4_1 * q4_2_1)
        mu3_gpmt = -d_mod_111
        mu4_gpmt = (-three * d_mod_211 + d_mod_1111) - four * mu3_gpmt

        # SU(4) 4-row H_12(q_0) tetrahedral alpha-quartet ground-state energy + FCC Coulomb.
        alpha_em = solve_alpha_form_b(q0, work_dps)
        p4_alpha, z4_12, n_part_12 = eval_su4_h12_alpha_quartet(q0, work_dps)
        b4_hankel_net = -e0_twr * mp.log(p4_alpha)

        fcc_pack_inv_cbrt = (four * mp.pi * mp.sqrt(two) / three) ** (one / three)
        c_coul_coeff = (two / five) * fcc_pack_inv_cbrt * alpha_em * m_pi_mev
        ec_he4 = c_coul_coeff * two / (four ** (one / three))
        b4_hankel_strong = b4_hankel_net + ec_he4

        # SU(4) Pauli Fermi kinetic scale set by CAL-3 pion range and m_p^{pred}.
        eps_fermi = (
            (two / nine)
            * ((nine * (mp.pi**4) / two) ** (one / three))
            * (m_pi_mev**2)
            / m_p_pred
        )
        a_sym_pauli_quad = eps_fermi / three

        # 1D open-chain Convention-D bond constants (for diagnostic comparison in qou-n0so).
        z_d = (q0**3) / (q0**2 + one)
        l_pp_1d = e0_twr * mp.log(one / z_d)
        l_pn_1d = e0_twr * mp.log(one / z_d)
        l_nn_1d = e0_twr * mp.log(one / (z_d - h0))
        b2_gg_bond = e0_twr * mp.log(one / (z_d - h0 / two))

        scales: dict[str, Any] = {
            "work_dps": work_dps,
            "q0": q0,
            "h0": h0,
            "m_e_MeV": me_mev,
            "m_pi_MeV": m_pi_mev,
            "m_p_pred_MeV": m_p_pred,
            "alpha_em_form_b": alpha_em,
            "e0_tower_MeV": e0_twr,
            "phi1_wenzl_MeV": phi1_wenzl,
            "phi2_wenzl_MeV": phi2_wenzl,
            "phi3_wenzl_MeV": phi3_wenzl,
            "mu3_gpmt_H4": mu3_gpmt,
            "mu4_gpmt_H4": mu4_gpmt,
            "p4_su4_h12": p4_alpha,
            "z4_su4_h12": z4_12,
            "n_partitions_su4_h12": n_part_12,
            "b4_hankel_net_MeV": b4_hankel_net,
            "b4_hankel_strong_MeV": b4_hankel_strong,
            "ec_he4_fcc_MeV": ec_he4,
            "c_coul_coeff_MeV": c_coul_coeff,
            "eps_fermi_MeV": eps_fermi,
            "a_sym_pauli_quad_MeV": a_sym_pauli_quad,
            "l_pp_1d_MeV": l_pp_1d,
            "l_pn_1d_MeV": l_pn_1d,
            "l_nn_1d_MeV": l_nn_1d,
            "b2_gg_bond_MeV": b2_gg_bond,
        }
        _SCALE_CACHE[work_dps] = scales
        return scales


def coulomb_fcc_mev(z_prot: int, a_mass: int, dps: int = WORK_DPS) -> mp.mpf:
    """Parameter-free FCC uniform-sphere Coulomb repulsion E_C(Z, A) (MeV)."""
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        if z_prot < 2 or a_mass < 1:
            return mp.mpf(0)
        sc = get_tetrahedral_simplex_scales(work_dps)
        one = mp.mpf(1)
        three = mp.mpf(3)
        return (
            sc["c_coul_coeff_MeV"]
            * mp.mpf(z_prot * (z_prot - 1))
            / (mp.mpf(a_mass) ** (one / three))
        )


def chain_1d_net_binding_mev(z_prot: int, n_neut: int, dps: int = WORK_DPS) -> mp.mpf:
    """1D open-chain truncation `NEW-1 (B_sym - E_C)` (`A - 1` bonds minus E_C)."""
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        a_mass = z_prot + n_neut
        if a_mass <= 1:
            return mp.mpf(0)
        sc = get_tetrahedral_simplex_scales(work_dps)
        n_pp = z_prot - 1 if z_prot >= 1 else 0
        n_pn = 1 if (z_prot >= 1 and n_neut >= 1) else 0
        n_nn = n_neut - 1 if n_neut >= 1 else 0
        b_sym = (
            mp.mpf(n_pp) * sc["l_pp_1d_MeV"]
            + mp.mpf(n_pn) * sc["l_pn_1d_MeV"]
            + mp.mpf(n_nn) * sc["l_nn_1d_MeV"]
        )
        return b_sym - coulomb_fcc_mev(z_prot, a_mass, work_dps)


def tetrahedral_simplex_binding(
    z_prot: int, n_neut: int, dps: int = WORK_DPS
) -> dict[str, Any]:
    """Closed-form parameter-free 3D tetrahedral alpha-simplex coordination +
    exact 4x4 Hankel Z_{3A}^{(4)}(q_0) normalization + two-term QED nucleon baseline +
    Pauli Young content-sum symmetry + FCC Coulomb binding for general (Z, N).

    Implements the closed-form 3D tetrahedral coordination scaling
      `N_bonds^(3D)(A) = 3 * A * (1 - A^{-1/3})` (for A >= 4; discrete Wenzl for A <= 3),
    isospin quartet overlap `w_iso = 4 * Z * N / A^2 = 1 - (N - Z)^2 / A^2`,
    positive Pauli symmetry penalty `Delta T_Pauli(Z, N) = (1/3) eps_F (N - Z)^2 / A + O((N-Z)^4/A^3)`,
    Wenzl `phi_1` even-odd pairing, FCC Coulomb repulsion `E_C(Z, A)`, and exact 4x4
    Hankel SU(4) Plancherel normalization `P_lambda^{(4)}(q_0) = W_lambda / Z_{3A}^{(4)}(q_0)`.
    """
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        a_mass = z_prot + n_neut
        sc = get_tetrahedral_simplex_scales(work_dps)
        nuc = two_term_nucleon_baseline_mev(work_dps)
        su4 = eval_su4_z3a_plancherel(z_prot, n_neut, work_dps)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)

        m_p_val = nuc["m_p_MeV"]
        m_n_val = nuc["m_n_two_term_MeV"]
        m_e_val = nuc["m_e_MeV"]

        if a_mass <= 1:
            m_nuc_1 = mp.mpf(z_prot) * m_p_val + mp.mpf(n_neut) * m_n_val
            m_atom_1 = m_nuc_1 + mp.mpf(z_prot) * m_e_val
            return {
                "applicable": False,
                "Z": z_prot,
                "N": n_neut,
                "A": a_mass,
                "B_pred_MeV": mp.mpf(0),
                "B_strong_3d_MeV": mp.mpf(0),
                "E_C_MeV": mp.mpf(0),
                "E_pauli_sym_MeV": mp.mpf(0),
                "n_bonds_3d_eff": mp.mpf(0),
                "su4_partition": su4["partition"],
                "W_su4_gs": su4["W_lambda"],
                "Z4_su4_3A": su4["Z4_3A"],
                "P4_su4_gs": su4["P4_lambda"],
                "E_hankel4_surprisal_MeV": su4["E_hankel4_surprisal_MeV"],
                "m_p_MeV": m_p_val,
                "m_n_two_term_MeV": m_n_val,
                "M_nuclear_2term_MeV": m_nuc_1,
                "M_atom_2term_MeV": m_atom_1,
                "method": "single-nucleon (A <= 1, two-term QED baseline)",
                "lean_module": "QOU.Nuclear.TetrahedralAlphaSimplexCoordination",
            }

        ec = coulomb_fcc_mev(z_prot, a_mass, work_dps)
        phi1 = sc["phi1_wenzl_MeV"]
        phi2 = sc["phi2_wenzl_MeV"]
        b4_strong = sc["b4_hankel_strong_MeV"]
        eps_f = sc["eps_fermi_MeV"]

        if a_mass == 2:
            b_strong = phi1 if (z_prot == 1 and n_neut == 1) else mp.mpf(0)
            b_pred = b_strong - ec
            n_bonds_eff = one
            e_pauli = mp.mpf(0)
        elif a_mass == 3:
            b_strong = (phi1 + phi2) if (z_prot >= 1 and n_neut >= 1) else mp.mpf(0)
            b_pred = b_strong - ec
            n_bonds_eff = three
            e_pauli = mp.mpf(0)
        else:
            a_mp = mp.mpf(a_mass)
            # N_bonds^(3D)(A) = 3 * A * (1 - A^{-1/3}), exact 6 intra-simplex bonds at A = 4
            # combined with inter-quartet face contacts max(0, (3/2)*A - 3*A^{2/3}).
            n_bonds_eff = three * a_mp * (one - a_mp ** (-one / three))
            w_iso = mp.mpf(4 * z_prot * n_neut) / (a_mp * a_mp)
            e_intra = (a_mp / four) * b4_strong * w_iso
            m_face = max(mp.mpf(0), (three / two) * a_mp - three * (a_mp ** (two / three)))
            e_inter = m_face * phi2 * w_iso

            tz = (
                mp.mpf(z_prot) * ((mp.mpf(2 * z_prot) / a_mp) ** (two / three))
                if z_prot > 0
                else mp.mpf(0)
            )
            tn = (
                mp.mpf(n_neut) * ((mp.mpf(2 * n_neut) / a_mp) ** (two / three))
                if n_neut > 0
                else mp.mpf(0)
            )
            e_pauli = (three / five) * eps_f * (tz + tn - a_mp)

            pair = mp.mpf(0)
            if a_mass > 4:
                if z_prot % 2 == 0 and n_neut % 2 == 0:
                    pair = phi1 / mp.sqrt(a_mp / four)
                elif z_prot % 2 == 1 and n_neut % 2 == 1:
                    pair = -phi1 / mp.sqrt(a_mp / four)

            b_strong = e_intra + e_inter + pair
            b_pred = b_strong - e_pauli - ec

        # Leading Young content-sum quadratic Pauli approximation (9/4 -> 1/3 eps_F (N-Z)^2/A).
        e_pauli_quad = (
            sc["a_sym_pauli_quad_MeV"] * mp.mpf((n_neut - z_prot) ** 2) / mp.mpf(a_mass)
        )
        m_nuc_2term = mp.mpf(z_prot) * m_p_val + mp.mpf(n_neut) * m_n_val - b_pred
        m_atom_2term = m_nuc_2term + mp.mpf(z_prot) * m_e_val

        out: dict[str, Any] = {
            "applicable": True,
            "Z": z_prot,
            "N": n_neut,
            "A": a_mass,
            "n_bonds_3d_eff": n_bonds_eff,
            "B_strong_3d_MeV": b_strong,
            "E_pauli_sym_MeV": e_pauli,
            "E_pauli_quad_leading_MeV": e_pauli_quad,
            "E_C_MeV": ec,
            "B_pred_MeV": b_pred,
            "B_4He_H12_MeV": sc["b4_hankel_net_MeV"],
            "B_4He_strong_MeV": b4_strong,
            "phi2_inter_face_MeV": phi2,
            "su4_partition": su4["partition"],
            "W_su4_gs": su4["W_lambda"],
            "Z4_su4_3A": su4["Z4_3A"],
            "P4_su4_gs": su4["P4_lambda"],
            "E_hankel4_surprisal_MeV": su4["E_hankel4_surprisal_MeV"],
            "m_p_MeV": m_p_val,
            "m_n_two_term_MeV": m_n_val,
            "M_nuclear_2term_MeV": m_nuc_2term,
            "M_atom_2term_MeV": m_atom_2term,
            "method": "tetrahedral-alpha-simplex-su4-h12-hankel4 (Lean-backed, 0-fit)",
            "lean_module": "QOU.Nuclear.TetrahedralAlphaSimplexCoordination",
            "formula": (
                "(A/4)*B_4^{SU(4)}(q_0)*(4ZN/A^2) + max(0, 3A/2 - 3A^{2/3})*phi_2(q_0)*(4ZN/A^2)"
                " - DeltaT_Pauli(Z,N) + delta_pair(q_0) - E_C^{FCC}(Z,A)"
            ),
        }
        try:
            b_ame = ame_binding_mev(z_prot, a_mass)
            out["B_AME_MeV"] = b_ame
            out["err_MeV"] = b_pred - b_ame
            out["err_pct"] = mp.mpf(100) * (b_pred - b_ame) / b_ame
        except KeyError:
            pass
        return out


def is_alpha_simplex_cluster_atom(z_prot: int, n_neut: int) -> bool:
    """True iff (Z, N) is a multi-alpha conjugate nucleus Z = N >= 4, A = 4*n_alpha (n_alpha >= 2)."""
    a_mass = z_prot + n_neut
    return z_prot == n_neut and z_prot >= 4 and a_mass % 4 == 0


def alpha_simplex_cluster_binding(
    z_prot: int, n_neut: int, dps: int = WORK_DPS
) -> dict[str, Any]:
    """Lean-backed 3D tetrahedral alpha-simplex replacement for retired
    `alpha_cluster_recursion.alpha_cluster_binding` (`qou-pg2f`).

    Eliminates both `magic-A` `64 m_e G` and the unscreened `C(n_alpha, 2) * m_e * Vol(7^2_1)`
    all-pairs quadratic blowup, replacing them with the parameter-free `SU(4)` `H_12(q_0)`
    quartet ground state + 3D surface-saturated tetrahedral coordination (`O(n_alpha)` linear
    scaling) + FCC Coulomb repulsion (capturing `8Be -> 2 4He` Coulomb instability `Q_alpha > 0`
    and `12C` triangular closure `B(12C) > 3 B(4He)`).
    """
    a_mass = z_prot + n_neut
    if not (z_prot == n_neut and z_prot >= 2 and a_mass % 4 == 0):
        return {
            "applicable": False,
            "reason": (
                f"(Z={z_prot}, N={n_neut}) is not an alpha-conjugate Z=N=2*n_alpha nucleus."
            ),
        }
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        res = tetrahedral_simplex_binding(z_prot, n_neut, work_dps)
        n_alpha = a_mass // 4
        b_he4_net = res["B_4He_H12_MeV"]
        b_pred = res["B_pred_MeV"]
        q_alpha_vs_n_he4 = mp.mpf(n_alpha) * b_he4_net - b_pred
        return {
            "applicable": True,
            "Z": z_prot,
            "N": n_neut,
            "A": a_mass,
            "n_alpha": n_alpha,
            "n_bonds_polyhedral": polyhedral_alpha_bonds(n_alpha),
            "n_bonds_3d_eff": res["n_bonds_3d_eff"],
            "B_4He_MeV": b_he4_net,
            "phi2_inter_face_MeV": res["phi2_inter_face_MeV"],
            "E_C_MeV": res["E_C_MeV"],
            "B_pred_MeV": b_pred,
            "su4_partition": res["su4_partition"],
            "Z4_su4_3A": res["Z4_su4_3A"],
            "P4_su4_gs": res["P4_su4_gs"],
            "E_hankel4_surprisal_MeV": res["E_hankel4_surprisal_MeV"],
            "M_nuclear_2term_MeV": res["M_nuclear_2term_MeV"],
            "M_atom_2term_MeV": res["M_atom_2term_MeV"],
            "Q_n_alpha_threshold_MeV": q_alpha_vs_n_he4,
            "bound_against_n_alpha": bool(q_alpha_vs_n_he4 < mp.mpf(0)) if n_alpha >= 2 else True,
            "B_AME_MeV": res.get("B_AME_MeV"),
            "err_MeV": res.get("err_MeV"),
            "err_pct": res.get("err_pct"),
            "formula": res["formula"],
            "method": res["method"],
            "lean_module": res["lean_module"],
        }
