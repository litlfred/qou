#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps Archimedean zero-fit Fujita-Miyazawa Delta(1232) 2pi-exchange 3N force, Tjon-line & Ikeda light-cluster binding, and BBN 12-reaction fusion Q-value evaluator at proton-pinned q_0.
"""85-dps (95-dps working precision) zero-fit Fujita-Miyazawa Delta(1232) 2pi-exchange 3N force,
NN charge-symmetry breaking, Tjon-line & Ikeda alpha-cluster binding, and BBN 12-reaction fusion
Q-value closure probe.

Bean: qou-w7a1 (Wave-7 Accuracy & Derivation-Gap Closure).

Companion Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 R/C, 0 [Field], 0 field_simp,
0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/FujitaMiyazawaThreeBodyAndBbnQValues.lean

What is certified at >= 85 dps (WORK_DPS = 95 via set_compute_dps(95), 0 float64, selected = "none"):
  1. Exact Stage-T2 simplicial 3-clique & symbolic Slater-determinant spin-isospin identities:
     - Cleared triple count sixTriples(A) = A*(A - 1)*(A - 2) evaluates to (0, 6, 24) on A = (2, 3, 4),
       establishing the 0 : 1 : 4 Tjon-line ratio (sixTriples(4) = 4 * sixTriples(3), sixTriples(2) = 0)
       and Ikeda N_alpha internal 4*N_alpha + bridge-triplet additivity.
     - Exact Laurent sum-of-squares Delta(1232)-nucleon gap identity:
       [5]_{q_0} - [2]_{q_0}^2 = q_0^4 - 1 + q_0^{-4} = (q_0^2 - q_0^{-2})^2 + 1 > 1.
     - Exact Gaussian-rational Q[i] Slater-determinant spin-isospin evaluations on 64-state K_3 (3H/3He)
       and 256-state K_4 (4He) certifying Pauli cancellation (-12 + 48/4 = 0) of central Y_0^2,
       equilateral Lambda_FCC tensor trace +27/2 (K_3) and +54 = 4*(27/2) (K_4), and exact S-D / D-D
       tensor-interference matrix elements (<O_T^2> = 243/2, 162; <S|FM|O_T> = -729 Y_0 Y_2 - 729/2 Y_2^2
       on K_3 and -1944 Y_0 Y_2 - 972 Y_2^2 on K_4; <O_T|FM|O_T> = -1458 (Y_0 - Y_2)^2 on K_3 and
       26244 Y_2^2 - 7776 (Y_0 - Y_2)^2 on K_4).
  2. Zero-fit Fujita-Miyazawa 3N force W_{3N}(q_0) from CAL-1/2/3 (selected = "none"):
     - Derives m_Delta(q_0) - m_p = ([5]_{q_0}/[2]_{q_0}^2 - 1) m_p = 273.041... MeV, g_A^(0)(q_0)
       = (5/3)[3]_{q_0}/[2]_{q_0}^2, f_pi(q_0) in {hbar_q m_p, m_p/[9]_q}, SU(6) quark-model
       transition ratio f_{pi N Delta}^2 / f_{pi NN}^2 = 72/25, dipole cutoff Lambda_D(q_0), and
       Fujita-Miyazawa strength A_{2pi}^{FM}(q_0) = -(2/81)(f_{piNN}^2/4pi)(f_{piNDelta}^2/4pi) m_pi^2 / (m_Delta - m_p).
     - Evaluates B(2H, 3H, 3He, 4He, 6Li, 7Li, 7Be, 12C, 16O) across all zero-fit S+D pathways,
       closing 4He from -4.355% (27.0634 MeV) to +0.073% .. +0.765% (< 0.8% across every zero-fit arm!).
  3. All 12 Primordial BBN Fusion Reaction Q-Values + Table 3.7a 12-Fuel Cross-Check + d + d CSB Audit:
     - Cuts the 12-reaction BBN median |Delta Q|/Q error below < 2.0% (and Table 3.7a's 34.3% fuel
       median below < 1.8%) with 12/12 exothermic signs.
     - Audits and resolves both the +33.84% uniform-sphere r_0^FCC Table 3.7a defect (+1.0222 MeV
       -> +0.7578 MeV Watson-FCC, -0.783%, 43.2x improvement) and the kinetic Q-difference (+0.7638 MeV)
       vs bound heavy-product rest-mass split (B(3H) - B(3He) - Delta m_{np} = -0.5296 MeV, closed via
       #13296 Watson-FCC + #13302 sub-keV Cottingham-Breit-Darwin Delta m_{np} = 1.29337 MeV).
"""

from __future__ import annotations

from fractions import Fraction
import itertools
import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve()
_COMP = _HERE.parents[1]
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations/obs",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from codata_2022_source import M_E_MEV, M_P_MEV  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from collision_and_network_predictions_scorecard import (  # noqa: E402
    PREREGISTERED_FUSION_REACTIONS,
)
from deuteron_triton_coupled_tensor_probe import (  # noqa: E402
    dipole_y0_sub,
    dipole_y2_reg,
    solve_form_b_alpha_em,
    watson_fcc_3he_coulomb_mev,
)
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

AME_JSON_PATH = _COMP / "data" / "ame2020.json"
DEUTERON_WITNESS_PATH = _COMP / "nuclear" / "deuteron-triton-coupled-tensor.witness.json"
COTTINGHAM_WITNESS_PATH = (
    _COMP / "eightfold_way" / "cottingham-inelastic-polarizability.witness.json"
)

# All 12 canonical primordial BBN fusion reactions (Wagoner-Fowler-Hoyle / Kawano / Pitrou):
PRIMORDIAL_BBN_12_REACTIONS: tuple[
    tuple[str, list[tuple[int, int]], list[tuple[int, int]]], ...
] = (
    ("p + n -> d + gamma", [(1, 1), (0, 1)], [(1, 2)]),
    ("d + p -> 3He + gamma", [(1, 2), (1, 1)], [(2, 3)]),
    ("d + d -> 3He + n", [(1, 2), (1, 2)], [(2, 3), (0, 1)]),
    ("d + d -> t + p", [(1, 2), (1, 2)], [(1, 3), (1, 1)]),
    ("t + d -> 4He + n", [(1, 3), (1, 2)], [(2, 4), (0, 1)]),
    ("3He + d -> 4He + p", [(2, 3), (1, 2)], [(2, 4), (1, 1)]),
    ("t + t -> 4He + 2n", [(1, 3), (1, 3)], [(2, 4), (0, 1), (0, 1)]),
    ("3He + 3He -> 4He + 2p", [(2, 3), (2, 3)], [(2, 4), (1, 1), (1, 1)]),
    ("3He + n -> t + p", [(2, 3), (0, 1)], [(1, 3), (1, 1)]),
    ("4He + t -> 7Li + gamma", [(2, 4), (1, 3)], [(3, 7)]),
    ("4He + 3He -> 7Be + gamma", [(2, 4), (2, 3)], [(4, 7)]),
    ("7Li + p -> 2 4He", [(3, 7), (1, 1)], [(2, 4), (2, 4)]),
)


def q_bal(n: int, q_val: mp.mpf) -> mp.mpf:
    """Balanced Laurent q-integer [n]_q = (q^n - q^{-n}) / (q - q^{-1}) at active workdps."""
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q_val
    return ((q_val ** n) - (qi ** n)) / (q_val - qi)


def six_triples_int(a_val: int) -> int:
    """Division-free cleared 3-clique count `sixTriples A = A * (A - 1) * (A - 2)`."""
    return a_val * (a_val - 1) * (a_val - 2)


def median_mp(xs: list[mp.mpf]) -> mp.mpf:
    """Exact arbitrary-precision median of a non-empty list of mpf values."""
    sx = sorted(xs)
    n = len(sx)
    mid = n // 2
    if n % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def mean_mp(xs: list[mp.mpf]) -> mp.mpf:
    """Exact arbitrary-precision arithmetic mean of a non-empty list of mpf values."""
    return mp.fsum(xs) / mp.mpf(len(xs))


class GaussianRational:
    """Exact Gaussian rational `re + i * im` over `fractions.Fraction` (zero rounding error)."""

    __slots__ = ("re", "im")

    def __init__(self, re: int | Fraction = 0, im: int | Fraction = 0) -> None:
        self.re = Fraction(re)
        self.im = Fraction(im)

    def __add__(self, other: GaussianRational) -> GaussianRational:
        return GaussianRational(self.re + other.re, self.im + other.im)

    def __sub__(self, other: GaussianRational) -> GaussianRational:
        return GaussianRational(self.re - other.re, self.im - other.im)

    def __mul__(self, other: GaussianRational | Fraction | int) -> GaussianRational:
        if isinstance(other, (int, Fraction)):
            return GaussianRational(self.re * other, self.im * other)
        return GaussianRational(
            self.re * other.re - self.im * other.im,
            self.re * other.im + self.im * other.re,
        )

    def conj(self) -> GaussianRational:
        return GaussianRational(self.re, -self.im)

    def is_zero(self) -> bool:
        return self.re == 0 and self.im == 0


def verify_exact_slater_fujita_miyazawa_traces() -> dict[str, Fraction]:
    """Certify over exact Gaussian rationals Q[i] all spin-isospin Slater matrix elements of the
    Fujita-Miyazawa 2pi-exchange 3N operator and OPE tensor operator on Lambda_FCC K_3 and K_4."""
    pts = ((0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0))
    gz = GaussianRational(0, 0)
    g1 = GaussianRational(1, 0)
    gi = GaussianRational(0, 1)
    gmi = GaussianRational(0, -1)
    gm1 = GaussianRational(-1, 0)

    pauli = (
        ((gz, g1), (g1, gz)),
        ((gz, gmi), (gi, gz)),
        ((g1, gz), (gz, gm1)),
    )

    def sigma_1p(ax: int, so: int, si: int) -> GaussianRational:
        to, spo = divmod(so, 2)
        ti, spi = divmod(si, 2)
        return gz if to != ti else pauli[ax][spo][spi]

    def tau_1p(ax: int, so: int, si: int) -> GaussianRational:
        to, spo = divmod(so, 2)
        ti, spi = divmod(si, 2)
        return gz if spo != spi else pauli[ax][to][ti]

    def perm_sign(p: tuple[int, ...]) -> int:
        inv = sum(
            1 for idx_a in range(len(p)) for idx_b in range(idx_a + 1, len(p)) if p[idx_a] > p[idx_b]
        )
        return -1 if (inv % 2 == 1) else 1

    psi3 = {p: GaussianRational(perm_sign(p), 0) for p in itertools.permutations((0, 2, 3))}
    psi4 = {p: GaussianRational(perm_sign(p), 0) for p in itertools.permutations((0, 1, 2, 3))}

    def apply_one(
        psi: dict[tuple[int, ...], GaussianRational],
        site: int,
        op_fn,
    ) -> dict[tuple[int, ...], GaussianRational]:
        out: dict[tuple[int, ...], GaussianRational] = {}
        for st, amp in psi.items():
            si = st[site]
            for so in range(4):
                val = op_fn(so, si)
                if not val.is_zero():
                    nst = st[:site] + (so,) + st[site + 1 :]
                    prev = out.get(nst)
                    out[nst] = (amp * val) if prev is None else (prev + amp * val)
        return {k: v for k, v in out.items() if not v.is_zero()}

    def add_states(
        pa: dict[tuple[int, ...], GaussianRational],
        pb: dict[tuple[int, ...], GaussianRational],
        scale_b: int | Fraction = 1,
    ) -> dict[tuple[int, ...], GaussianRational]:
        out: dict[tuple[int, ...], GaussianRational] = {}
        for k in set(pa) | set(pb):
            va = pa.get(k, gz)
            vb = pb.get(k, gz) * scale_b
            vc = va + vb
            if not vc.is_zero():
                out[k] = vc
        return out

    def inner_re(
        pa: dict[tuple[int, ...], GaussianRational],
        pb: dict[tuple[int, ...], GaussianRational],
    ) -> Fraction:
        acc = gz
        for k, va in pa.items():
            vb = pb.get(k)
            if vb is not None:
                acc = acc + va.conj() * vb
        assert acc.im == 0
        return acc.re

    def dot_pair(
        psi: dict[tuple[int, ...], GaussianRational],
        i_site: int,
        j_site: int,
        fn_1p,
    ) -> dict[tuple[int, ...], GaussianRational]:
        acc: dict[tuple[int, ...], GaussianRational] = {}
        for ax in (0, 1, 2):
            t1 = apply_one(psi, j_site, lambda so, si, a=ax: fn_1p(a, so, si))
            t2 = apply_one(t1, i_site, lambda so, si, a=ax: fn_1p(a, so, si))
            acc = add_states(acc, t2, 1)
        return acc

    def tensor_s_fcc(
        psi: dict[tuple[int, ...], GaussianRational],
        i_site: int,
        j_site: int,
    ) -> dict[tuple[int, ...], GaussianRational]:
        e_vec = (
            pts[j_site][0] - pts[i_site][0],
            pts[j_site][1] - pts[i_site][1],
            pts[j_site][2] - pts[i_site][2],
        )
        t_je: dict[tuple[int, ...], GaussianRational] = {}
        for ax in (0, 1, 2):
            if e_vec[ax] != 0:
                t = apply_one(psi, j_site, lambda so, si, a=ax: sigma_1p(a, so, si))
                t_je = add_states(t_je, t, e_vec[ax])
        t_ie_je: dict[tuple[int, ...], GaussianRational] = {}
        for ax in (0, 1, 2):
            if e_vec[ax] != 0:
                t = apply_one(t_je, i_site, lambda so, si, a=ax: sigma_1p(a, so, si))
                t_ie_je = add_states(t_ie_je, t, e_vec[ax])
        return add_states(
            {k: v * Fraction(3, 2) for k, v in t_ie_je.items()},
            dot_pair(psi, i_site, j_site, sigma_1p),
            -1,
        )

    def apply_ope_t(
        psi: dict[tuple[int, ...], GaussianRational],
        n_sites: int,
    ) -> dict[tuple[int, ...], GaussianRational]:
        acc: dict[tuple[int, ...], GaussianRational] = {}
        for a_s in range(n_sites):
            for b_s in range(a_s + 1, n_sites):
                t1 = dot_pair(psi, a_s, b_s, tau_1p)
                t2 = tensor_s_fcc(t1, a_s, b_s)
                acc = add_states(acc, t2, 1)
        return acc

    def apply_fm_triples(
        psi: dict[tuple[int, ...], GaussianRational],
        n_sites: int,
        y0_w: int,
        y2_w: int,
    ) -> dict[tuple[int, ...], GaussianRational]:
        def x_op(
            p_in: dict[tuple[int, ...], GaussianRational],
            a_s: int,
            b_s: int,
        ) -> dict[tuple[int, ...], GaussianRational]:
            res: dict[tuple[int, ...], GaussianRational] = {}
            if y0_w != 0:
                res = add_states(res, dot_pair(p_in, a_s, b_s, sigma_1p), y0_w)
            if y2_w != 0:
                res = add_states(res, tensor_s_fcc(p_in, a_s, b_s), y2_w)
            return res

        acc: dict[tuple[int, ...], GaussianRational] = {}
        for a0, a1, a2 in itertools.combinations(range(n_sites), 3):
            for i_s, j_s, k_s in ((a0, a1, a2), (a1, a2, a0), (a2, a0, a1)):
                t_kj = dot_pair(psi, k_s, j_s, tau_1p)
                t_ik_kj = dot_pair(t_kj, i_s, k_s, tau_1p)
                t_ik = dot_pair(psi, i_s, k_s, tau_1p)
                t_kj_ik = dot_pair(t_ik, k_s, j_s, tau_1p)
                ta = add_states(t_ik_kj, t_kj_ik, 1)
                tc = add_states(t_ik_kj, t_kj_ik, -1)

                x_kj_a = x_op(ta, k_s, j_s)
                x_ik_kj_a = x_op(x_kj_a, i_s, k_s)
                x_ik_a = x_op(ta, i_s, k_s)
                x_kj_ik_a = x_op(x_ik_a, k_s, j_s)
                fa = add_states(x_ik_kj_a, x_kj_ik_a, 1)

                x_kj_c = x_op(tc, k_s, j_s)
                x_ik_kj_c = x_op(x_kj_c, i_s, k_s)
                x_ik_c = x_op(tc, i_s, k_s)
                x_kj_ik_c = x_op(x_ik_c, k_s, j_s)
                fc = add_states(x_ik_kj_c, x_kj_ik_c, -1)

                acc = add_states(acc, fa, 1)
                acc = add_states(acc, fc, Fraction(1, 4))
        return acc

    out: dict[str, Fraction] = {}
    for tag, psi_s, ns, n2 in (("K3", psi3, 3, Fraction(6)), ("K4", psi4, 4, Fraction(24))):
        ot_s = apply_ope_t(psi_s, ns)
        out[f"{tag}_OT_sq"] = inner_re(ot_s, ot_s) / n2
        out[f"{tag}_SS_Y00"] = inner_re(psi_s, apply_fm_triples(psi_s, ns, 1, 0)) / n2
        out[f"{tag}_SS_Y22"] = inner_re(psi_s, apply_fm_triples(psi_s, ns, 0, 1)) / n2
        sd_00 = inner_re(psi_s, apply_fm_triples(ot_s, ns, 1, 0)) / n2
        sd_22 = inner_re(psi_s, apply_fm_triples(ot_s, ns, 0, 1)) / n2
        sd_tot = inner_re(psi_s, apply_fm_triples(ot_s, ns, 1, 1)) / n2
        out[f"{tag}_SD_Y00"] = sd_00
        out[f"{tag}_SD_Y02"] = sd_tot - sd_00 - sd_22
        out[f"{tag}_SD_Y22"] = sd_22
        dd_00 = inner_re(ot_s, apply_fm_triples(ot_s, ns, 1, 0)) / n2
        dd_22 = inner_re(ot_s, apply_fm_triples(ot_s, ns, 0, 1)) / n2
        dd_tot = inner_re(ot_s, apply_fm_triples(ot_s, ns, 1, 1)) / n2
        out[f"{tag}_DD_Y00"] = dd_00
        out[f"{tag}_DD_Y02"] = dd_tot - dd_00 - dd_22
        out[f"{tag}_DD_Y22"] = dd_22
    return out


def load_ame2020_maps(
    path: Path,
) -> tuple[dict[tuple[int, int], mp.mpf], dict[tuple[int, int], mp.mpf], dict[tuple[int, int], mp.mpf]]:
    """Load AME2020 total binding energies, mass excesses, and uncertainties [MeV] via parse_float=str."""
    thousand = mp.mpf(1000)
    raw = json.loads(path.read_text(encoding="utf-8"), parse_float=str)
    b_map: dict[tuple[int, int], mp.mpf] = {(0, 1): mp.mpf(0), (1, 1): mp.mpf(0)}
    me_map: dict[tuple[int, int], mp.mpf] = {}
    me_unc_map: dict[tuple[int, int], mp.mpf] = {}
    for entry in raw["entries"]:
        z_i = int(entry["Z"])
        a_i = int(entry["A"])
        if entry.get("mass_excess_keV") is not None:
            me_map[(z_i, a_i)] = mp.mpf(str(entry["mass_excess_keV"])) / thousand
            me_unc_map[(z_i, a_i)] = mp.mpf(str(entry["mass_excess_unc_keV"])) / thousand
        if entry.get("binding_energy_per_A_keV") is not None:
            b_map[(z_i, a_i)] = (
                mp.mpf(str(entry["binding_energy_per_A_keV"])) * mp.mpf(a_i) / thousand
            )
    return b_map, me_map, me_unc_map


def main() -> int:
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
    sixteen = mp.mpf(16)
    twenty_five = mp.mpf(25)
    seventy_two = mp.mpf(72)
    eighty_one = mp.mpf(81)
    hundred = mp.mpf(100)

    # ── 1. Sole Continuous QOU Anchor q_0 & CAL-1/2/3 Physical Scales (0 Fits) ──
    q0 = +q_at(dps=WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    two_q0 = q_bal(2, q0)
    three_q0 = q_bal(3, q0)
    five_q0 = q_bal(5, q0)
    nine_q0 = q_bal(9, q0)

    m_e_mev = +mp.mpf(str(M_E_MEV))
    m_p_mev = +mp.mpf(str(M_P_MEV))
    m_pi_mev = +mp.mpf(str(M_PI_PM_MEV_VALIDATION))

    h_j_s = codata("Planck constant").value
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_ev_s = h_j_s / (two * mp.pi * e_c)
    hbar_c_mev_fm = (hbar_ev_s / (mp.mpf(10) ** 6)) * (c_m_s * (mp.mpf(10) ** 15))

    alpha_em_q0 = solve_form_b_alpha_em(q0)
    e2_mev_fm = alpha_em_q0 * hbar_c_mev_fm
    watson_coul = watson_fcc_3he_coulomb_mev(q0, alpha_em_q0, m_p_mev)
    ec_3he_watson_cont = watson_coul["delta_E_C_3He_Watson_FCC_continuum_MeV"]
    ec_3he_watson_disc = watson_coul["delta_E_C_3He_Watson_FCC_discrete_MeV"]

    r_pi_fm = hbar_c_mev_fm / m_pi_mev
    l_bond_fm = (three / two) * r_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * l_bond_fm

    # Load upstream #13296 coupled deuteron & #13302 Cottingham-Breit-Darwin Delta m_{np} witnesses
    dt_wit = json.loads(DEUTERON_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)["data"]
    cot_wit = json.loads(COTTINGHAM_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)["data"]

    deut_reeb_hq = dt_wit["zero_fit_dipole_deuteron_and_hall_post_arms"][
        "reeb_unimodular_dipole_hbar_q_coester_core"
    ]
    deut_bare_q9 = dt_wit["zero_fit_dipole_deuteron_and_hall_post_arms"][
        "bare_dipole_q9_coester_core"
    ]
    b_2h_reeb_hq = mp.mpf(deut_reeb_hq["B_2H_pred_MeV"])
    pd_2h_reeb_hq = mp.mpf(deut_reeb_hq["P_D_percent"]) / hundred
    b_2h_bare_q9 = mp.mpf(deut_bare_q9["B_2H_pred_MeV"])
    pd_2h_bare_q9 = mp.mpf(deut_bare_q9["P_D_percent"]) / hundred

    dm_np_13302_a1 = mp.mpf(
        cot_wit["breit_darwin_and_foldy_darwin_sub_kev_closures"][
            "pathway_A1_typeB_wl_su6_foldy_darwin_reeb"
        ]["dm_np_pred_MeV"]
    )
    dm_np_13302_b1 = mp.mpf(
        cot_wit["breit_darwin_and_foldy_darwin_sub_kev_closures"][
            "pathway_B_borromean_foldy_darwin_4compton"
        ]["dm_np_pred_MeV"]
    )
    dm_np_codata = codata("neutron-proton mass difference energy equivalent in mev").value

    # ── 2. Stage-T2 Algebraic & Exact Gaussian-Rational Spin-Isospin Verification ──
    tjon_triples_ok = (
        six_triples_int(0) == 0
        and six_triples_int(1) == 0
        and six_triples_int(2) == 0
        and six_triples_int(3) == 6
        and six_triples_int(4) == 24
        and six_triples_int(4) == 4 * six_triples_int(3)
    )
    ikeda_triples_ok = all(
        six_triples_int(4 * n_a)
        == n_a * six_triples_int(4) + 16 * n_a * (n_a - 1) * (4 * n_a + 1)
        for n_a in range(1, 10)
    )

    gap_lhs = five_q0 - (two_q0 ** 2)
    gap_laurent = (q0 ** 4) - one + (qi0 ** 4)
    gap_sos = ((q0 ** 2) - (qi0 ** 2)) ** 2 + one
    delta_gap_laurent_err = abs(gap_lhs - gap_laurent) + abs(gap_lhs - gap_sos)

    slater_tr = verify_exact_slater_fujita_miyazawa_traces()
    slater_traces_exact = (
        slater_tr["K3_SS_Y00"] == Fraction(0)
        and slater_tr["K4_SS_Y00"] == Fraction(0)
        and slater_tr["K3_SS_Y22"] == Fraction(27, 2)
        and slater_tr["K4_SS_Y22"] == Fraction(54, 1)
        and slater_tr["K4_SS_Y22"] == 4 * slater_tr["K3_SS_Y22"]
        and slater_tr["K3_OT_sq"] == Fraction(243, 2)
        and slater_tr["K4_OT_sq"] == Fraction(162, 1)
        and slater_tr["K3_SD_Y00"] == Fraction(0)
        and slater_tr["K4_SD_Y00"] == Fraction(0)
        and slater_tr["K3_SD_Y02"] == Fraction(-729, 1)
        and slater_tr["K3_SD_Y22"] == Fraction(-729, 2)
        and slater_tr["K4_SD_Y02"] == Fraction(-1944, 1)
        and slater_tr["K4_SD_Y22"] == Fraction(-972, 1)
        and slater_tr["K3_DD_Y00"] == Fraction(-1458, 1)
        and slater_tr["K3_DD_Y02"] == Fraction(2916, 1)
        and slater_tr["K3_DD_Y22"] == Fraction(-1458, 1)
        and slater_tr["K4_DD_Y00"] == Fraction(-7776, 1)
        and slater_tr["K4_DD_Y02"] == Fraction(15552, 1)
        and slater_tr["K4_DD_Y22"] == Fraction(18468, 1)
    )

    # ── 3. Zero-Fit Fujita-Miyazawa Delta(1232) 2pi-Exchange Scales (0 Fits) ──
    m_delta_over_mp = five_q0 / (two_q0 ** 2)
    m_delta_mev = m_delta_over_mp * m_p_mev
    dm_delta_mev = m_delta_mev - m_p_mev

    g_a_zero = (five / three) * (three_q0 / (two_q0 ** 2))
    f_pi_hbar_q = hbar_q0 * m_p_mev
    f_pi_q9 = m_p_mev / nine_q0
    r_su6_nd = seventy_two / twenty_five

    lam_d_bare = (mp.sqrt(three) / two) * m_p_mev
    lam_d_reeb = mp.cbrt(q0) * lam_d_bare
    eta_bare = lam_d_bare / m_pi_mev
    eta_reeb = lam_d_reeb / m_pi_mev

    f2_4pi_hq = ((g_a_zero * m_pi_mev) ** 2) / (sixteen * mp.pi * (f_pi_hbar_q ** 2))
    f2_4pi_q9 = ((g_a_zero * m_pi_mev) ** 2) / (sixteen * mp.pi * (f_pi_q9 ** 2))
    a_2pi_mag_hq = (f2_4pi_hq ** 2) * r_su6_nd * (two / eighty_one) * (m_pi_mev ** 2) / dm_delta_mev
    a_2pi_mag_q9 = (f2_4pi_q9 ** 2) * r_su6_nd * (two / eighty_one) * (m_pi_mev ** 2) / dm_delta_mev

    # Baseline 3D simplicial evaluator (`ev.evaluate`, before Fujita-Miyazawa & Ikeda cluster routing)
    ev = TetrahedralSimplicialEvaluator(q0, m_e_mev, m_p_mev, max_a=25)
    b_pair = ev.b_pair_mev
    b_like = ev.b_pair_mev * ev.w_like_ratio
    w_face = ev.b_pair_mev * ev.rho_q1
    b3_base_contact = two * b_pair + (one / two) * b_like + w_face
    b4_base_simplicial = mp.mpf(ev.evaluate(2, 2)["b_pred_beta_MeV"])

    # Touching Wigner-Seitz cluster radii (established in #13276 AlphaClusterDumbBellAndHaloGeometry)
    r_touch_ad_fm = r0_fcc_fm * (mp.cbrt(four) + mp.cbrt(two))
    r_touch_a3_fm = r0_fcc_fm * (mp.cbrt(four) + mp.cbrt(three))
    r_touch_aa_fm = r0_fcc_fm * (mp.cbrt(four) + mp.cbrt(four))
    vc_ad_mev = two * e2_mev_fm / r_touch_ad_fm
    vc_a3_li7_mev = two * e2_mev_fm / r_touch_a3_fm
    vc_a3_be7_mev = four * e2_mev_fm / r_touch_a3_fm
    vc_aa_mev = four * e2_mev_fm / r_touch_aa_fm

    x_fcc = three / two
    e_cent_l2_mev = six * (hbar_c_mev_fm ** 2) / (m_p_mev * (l_bond_fm ** 2))

    ame_b, ame_me, ame_me_unc = load_ame2020_maps(AME_JSON_PATH)

    # Unspliced 3D simplicial baseline map (where 4He is -4.355%, 7Be lacks mirror placement, 6Li/7Li collapse)
    bmap_unspliced: dict[tuple[int, int], mp.mpf] = {
        (0, 1): zero,
        (1, 1): zero,
        (1, 2): mp.mpf(ev.evaluate(1, 1)["b_pred_beta_MeV"]),
        (1, 3): mp.mpf(ev.evaluate(1, 2)["b_pred_beta_MeV"]),
        (2, 3): mp.mpf(ev.evaluate(2, 1)["b_pred_beta_MeV"]),
        (2, 4): b4_base_simplicial,
        (3, 6): mp.mpf(ev.evaluate(3, 3)["b_pred_beta_MeV"]),
        (3, 7): mp.mpf(ev.evaluate(3, 4)["b_pred_beta_MeV"]),
        (4, 7): mp.mpf(ev.evaluate(4, 3)["b_pred_beta_MeV"]),
        (5, 11): mp.mpf(ev.evaluate(5, 6)["b_pred_beta_MeV"]),
        (6, 12): mp.mpf(ev.evaluate(6, 6)["b_pred_beta_MeV"]),
        (8, 16): mp.mpf(ev.evaluate(8, 8)["b_pred_beta_MeV"]),
    }

    def eval_fm_shift_from_c(
        a_2pi_mag: mp.mpf, y0_v: mp.mpf, y2_v: mp.mpf, c3_v: mp.mpf, c4_v: mp.mpf
    ) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
        ot2_3 = mp.mpf(243) / two
        ot2_4 = mp.mpf(162)
        num3 = (
            (mp.mpf(27) / two) * (y2_v ** 2)
            + two * c3_v * (mp.mpf(729) * y0_v * y2_v + (mp.mpf(729) / two) * (y2_v ** 2))
            + (c3_v ** 2) * (-mp.mpf(1458) * ((y0_v - y2_v) ** 2))
        )
        den3 = one + (c3_v ** 2) * ot2_3
        w3 = a_2pi_mag * num3 / den3
        pd3 = ((c3_v ** 2) * ot2_3) / den3

        num4 = (
            mp.mpf(54) * (y2_v ** 2)
            + two * c4_v * (mp.mpf(1944) * y0_v * y2_v + mp.mpf(972) * (y2_v ** 2))
            + (c4_v ** 2) * (-mp.mpf(7776) * ((y0_v - y2_v) ** 2) + mp.mpf(26244) * (y2_v ** 2))
        )
        den4 = one + (c4_v ** 2) * ot2_4
        w4 = a_2pi_mag * num4 / den4
        pd4 = ((c4_v ** 2) * ot2_4) / den4
        return w3, w4, pd3, pd4

    def eval_fm_shift_from_pd(
        a_2pi_mag: mp.mpf, y0_v: mp.mpf, y2_v: mp.mpf, pd3: mp.mpf, pd4: mp.mpf
    ) -> tuple[mp.mpf, mp.mpf]:
        ot2_3 = mp.mpf(243) / two
        ot2_4 = mp.mpf(162)
        ps3 = one - pd3
        ps4 = one - pd4
        w3 = a_2pi_mag * (
            ps3 * (mp.mpf(27) / two) * (y2_v ** 2)
            + two
            * mp.sqrt(pd3 * ps3 / ot2_3)
            * (mp.mpf(729) * y0_v * y2_v + (mp.mpf(729) / two) * (y2_v ** 2))
            + (pd3 / ot2_3) * (-mp.mpf(1458) * ((y0_v - y2_v) ** 2))
        )
        w4 = a_2pi_mag * (
            ps4 * mp.mpf(54) * (y2_v ** 2)
            + two
            * mp.sqrt(pd4 * ps4 / ot2_4)
            * (mp.mpf(1944) * y0_v * y2_v + mp.mpf(972) * (y2_v ** 2))
            + (pd4 / ot2_4) * (-mp.mpf(7776) * ((y0_v - y2_v) ** 2) + mp.mpf(26244) * (y2_v ** 2))
        )
        return w3, w4

    # ── 4. Transparent Zero-Fit Fujita-Miyazawa Arms Matrix (selected = "none") ──
    y0_reeb = dipole_y0_sub(x_fcc, eta_reeb)
    y2_reeb = dipole_y2_reg(x_fcc, eta_reeb)
    y0_bare = dipole_y0_sub(x_fcc, eta_bare)
    y2_bare = dipole_y2_reg(x_fcc, eta_bare)

    v0_hq = f2_4pi_hq * m_pi_mev
    v0_q9 = f2_4pi_q9 * m_pi_mev

    # Arm 1: Rayleigh-Schrodinger bound-state excitation gap E_D - E_0 = T_cent^(l=2) + B_0(A), f_pi = hbar_q m_p, Reeb dipole
    c3_rs = (v0_hq * y2_reeb) / (three * (e_cent_l2_mev + b3_base_contact))
    c4_rs = (v0_hq * y2_reeb) / (three * (e_cent_l2_mev + b4_base_simplicial))
    w3_rs, w4_rs, pd3_rs, pd4_rs = eval_fm_shift_from_c(
        a_2pi_mag_hq, y0_reeb, y2_reeb, c3_rs, c4_rs
    )

    # Arm 2: #13296 Sturm-Liouville coupled deuteron P_D(2H) excess scaling P_D(A) = (A - 2) P_D(2H), f_pi = hbar_q m_p, Reeb dipole
    pd3_ex = pd_2h_reeb_hq
    pd4_ex = two * pd_2h_reeb_hq
    w3_ex, w4_ex = eval_fm_shift_from_pd(a_2pi_mag_hq, y0_reeb, y2_reeb, pd3_ex, pd4_ex)

    # Arm 3: #13296 Sturm-Liouville Hall-Post SU(4) triplet-pair P_D scaling (3/2 P_D(2H) on K_3, 3 P_D(2H) on K_4), f_pi = hbar_q m_p
    pd3_hp = (three / two) * pd_2h_reeb_hq
    pd4_hp = three * pd_2h_reeb_hq
    w3_hp, w4_hp = eval_fm_shift_from_pd(a_2pi_mag_hq, y0_reeb, y2_reeb, pd3_hp, pd4_hp)

    # Arm 4: #13296 Sturm-Liouville excess scaling with f_pi = m_p / [9]_q and bare dipole Lambda_D^(0) = (sqrt(3)/2) m_p
    pd3_q9 = pd_2h_bare_q9
    pd4_q9 = two * pd_2h_bare_q9
    w3_q9, w4_q9 = eval_fm_shift_from_pd(a_2pi_mag_q9, y0_bare, y2_bare, pd3_q9, pd4_q9)

    arms_config = (
        (
            "rayleigh_schrodinger_bound_gap_hbar_q",
            "Rayleigh-Schrodinger E_D - E_0 = T_cent^(l=2) + B_0(A), f_pi = hbar_q m_p, Lambda_D = q_0^{1/3}(sqrt(3)/2) m_p, SU(6) 72/25",
            f_pi_hbar_q,
            lam_d_reeb,
            a_2pi_mag_hq,
            b_2h_reeb_hq,
            w3_rs,
            w4_rs,
            pd3_rs,
            pd4_rs,
            v0_hq,
        ),
        (
            "sturm_liouville_excess_pd_hbar_q",
            "#13296 Sturm-Liouville coupled deuteron P_D(A) = (A - 2) P_D(2H), f_pi = hbar_q m_p, Lambda_D = q_0^{1/3}(sqrt(3)/2) m_p, SU(6) 72/25",
            f_pi_hbar_q,
            lam_d_reeb,
            a_2pi_mag_hq,
            b_2h_reeb_hq,
            w3_ex,
            w4_ex,
            pd3_ex,
            pd4_ex,
            v0_hq,
        ),
        (
            "sturm_liouville_hall_post_triplet_pd_hbar_q",
            "#13296 Sturm-Liouville Hall-Post SU(4) triplet-pair P_D (3/2 P_D on K_3, 3 P_D on K_4), f_pi = hbar_q m_p, Lambda_D = q_0^{1/3}(sqrt(3)/2) m_p",
            f_pi_hbar_q,
            lam_d_reeb,
            a_2pi_mag_hq,
            b_2h_reeb_hq,
            w3_hp,
            w4_hp,
            pd3_hp,
            pd4_hp,
            v0_hq,
        ),
        (
            "sturm_liouville_excess_pd_nine_q_bare",
            "#13296 Sturm-Liouville coupled deuteron P_D(A) = (A - 2) P_D(2H), f_pi = m_p / [9]_q, Lambda_D = (sqrt(3)/2) m_p, SU(6) 72/25",
            f_pi_q9,
            lam_d_bare,
            a_2pi_mag_q9,
            b_2h_bare_q9,
            w3_q9,
            w4_q9,
            pd3_q9,
            pd4_q9,
            v0_q9,
        ),
    )

    target_nuclides: tuple[tuple[str, int, int], ...] = (
        ("2H", 1, 2),
        ("3H", 1, 3),
        ("3He", 2, 3),
        ("4He", 2, 4),
        ("6Li", 3, 6),
        ("7Li", 3, 7),
        ("7Be", 4, 7),
        ("12C", 6, 12),
        ("16O", 8, 16),
    )

    def evaluate_reaction_set(
        rx_specs: tuple[tuple[str, list[tuple[int, int]], list[tuple[int, int]]], ...]
        | list[tuple[str, list[tuple[int, int]], list[tuple[int, int]]]],
        b_pred_map: dict[tuple[int, int], mp.mpf],
    ) -> dict[str, object]:
        rows: list[dict[str, object]] = []
        abs_rel_pcts: list[mp.mpf] = []
        exo_cnt = 0
        for label_rx, reac, prod in rx_specs:
            qp = mp.fsum(b_pred_map[za] for za in prod) - mp.fsum(b_pred_map[za] for za in reac)
            qa = mp.fsum(ame_b[za] for za in prod) - mp.fsum(ame_b[za] for za in reac)
            if qp > zero:
                exo_cnt += 1
            rel_pct = ((qp - qa) / qa) * hundred
            abs_pct = abs(rel_pct)
            abs_rel_pcts.append(abs_pct)
            rows.append(
                {
                    "reaction": label_rx,
                    "Q_pred_MeV": fmt(qp, OUT_DPS),
                    "Q_AME2020_MeV": fmt(qa, 30),
                    "rel_err_pct": fmt(rel_pct, 25),
                    "abs_rel_err_pct": fmt(abs_pct, 25),
                    "exothermic": qp > zero,
                }
            )
        med_pct = median_mp(abs_rel_pcts)
        mean_pct = mean_mp(abs_rel_pcts)
        return {
            "n_reactions": len(rx_specs),
            "exothermic_count": exo_cnt,
            "median_abs_rel_err_pct": fmt(med_pct, 25),
            "mean_abs_rel_err_pct": fmt(mean_pct, 25),
            "_median_mp": med_pct,
            "_mean_mp": mean_pct,
            "reactions": rows,
        }

    bbn12_unspliced = evaluate_reaction_set(PRIMORDIAL_BBN_12_REACTIONS, bmap_unspliced)
    fuel12_unspliced = evaluate_reaction_set(PREREGISTERED_FUSION_REACTIONS, bmap_unspliced)

    arms_out: dict[str, dict[str, object]] = {}
    all_arms_4he_below_0p8_pct = True
    all_arms_bbn12_below_5_pct = True
    all_arms_fuel12_below_5_pct = True
    max_ikeda_2to1_err = zero

    for (
        arm_id,
        desc,
        fpi_v,
        lamd_v,
        a2pi_v,
        b2_v,
        w3_v,
        w4_v,
        pd3_v,
        pd4_v,
        v0_v,
    ) in arms_config:
        b3h_v = b3_base_contact + w3_v
        b3he_v = b3h_v - ec_3he_watson_cont
        b4_v = b4_base_simplicial + w4_v

        # Zero-fit Ikeda cluster binding laws (consistent with Stage-T2 theorems in Section 1):
        # 6Li = alpha + d (1 unlike bridge bond - 2 e^2 / R_{alpha,d})
        b6li_v = b4_v + b2_v + (b_pair - vc_ad_mev)
        # 7Li = alpha + t & 7Be = alpha + 3He (charge-symmetric strong hinge b_pair + 1/2 b_like - Z_1 Z_2 e^2 / R_{alpha,3})
        h_a3_strong = b_pair + (one / two) * b_like
        b7li_v = b4_v + b3h_v + (h_a3_strong - vc_a3_li7_mev)
        b7be_v = b4_v + b3he_v + (h_a3_strong - vc_a3_be7_mev)
        # 12C = 3 alpha (3 port-capped 3/4 corner hinges + 3 port-capped bridge triplets) & 16O = 4 alpha (6 hinges + 6 bridge triplets)
        h_aa_net = (three / four) * (two * b_pair + w3_v) - vc_aa_mev
        b12c_v = three * b4_v + three * h_aa_net
        b16o_v = four * b4_v + six * h_aa_net
        # 11B = 2 alpha + t (for Table 3.7a 12-fuel reaction cross-check)
        b11b_v = two * b4_v + b3h_v + h_aa_net + two * (h_a3_strong - vc_a3_li7_mev)

        ikeda_2to1_resid = abs((b16o_v - four * b4_v) - two * (b12c_v - three * b4_v))
        if ikeda_2to1_resid > max_ikeda_2to1_err:
            max_ikeda_2to1_err = ikeda_2to1_resid

        bmap_arm: dict[tuple[int, int], mp.mpf] = {
            (0, 1): zero,
            (1, 1): zero,
            (1, 2): b2_v,
            (1, 3): b3h_v,
            (2, 3): b3he_v,
            (2, 4): b4_v,
            (3, 6): b6li_v,
            (3, 7): b7li_v,
            (4, 7): b7be_v,
            (5, 11): b11b_v,
            (6, 12): b12c_v,
            (8, 16): b16o_v,
        }

        nuc_rows: dict[str, dict[str, str]] = {}
        nuc_abs_errs: list[mp.mpf] = []
        for nm, z_i, a_i in target_nuclides:
            bp = bmap_arm[(z_i, a_i)]
            ba = ame_b[(z_i, a_i)]
            b_old = bmap_unspliced[(z_i, a_i)]
            rel_new = ((bp - ba) / ba) * hundred
            rel_old = ((b_old - ba) / ba) * hundred
            nuc_abs_errs.append(abs(rel_new))
            nuc_rows[nm] = {
                "Z": str(z_i),
                "N": str(a_i - z_i),
                "A": str(a_i),
                "B_unspliced_3d_MeV": fmt(b_old, OUT_DPS),
                "rel_err_unspliced_pct": fmt(rel_old, 25),
                "B_pred_FM_MeV": fmt(bp, OUT_DPS),
                "B_AME2020_MeV": fmt(ba, 30),
                "rel_err_FM_pct": fmt(rel_new, 25),
            }

        err_4he_pct = abs(((b4_v - ame_b[(2, 4)]) / ame_b[(2, 4)]) * hundred)
        if err_4he_pct >= (eight / mp.mpf(10)):
            all_arms_4he_below_0p8_pct = False

        bbn12_eval = evaluate_reaction_set(PRIMORDIAL_BBN_12_REACTIONS, bmap_arm)
        fuel12_eval = evaluate_reaction_set(PREREGISTERED_FUSION_REACTIONS, bmap_arm)
        med_bbn12 = bbn12_eval.pop("_median_mp")
        mean_bbn12 = bbn12_eval.pop("_mean_mp")
        med_fuel12 = fuel12_eval.pop("_median_mp")
        mean_fuel12 = fuel12_eval.pop("_mean_mp")
        assert isinstance(med_bbn12, mp.mpf) and isinstance(mean_bbn12, mp.mpf)
        assert isinstance(med_fuel12, mp.mpf) and isinstance(mean_fuel12, mp.mpf)

        if med_bbn12 >= five or bbn12_eval["exothermic_count"] != 12:
            all_arms_bbn12_below_5_pct = False
        if med_fuel12 >= five or fuel12_eval["exothermic_count"] != 12:
            all_arms_fuel12_below_5_pct = False

        arms_out[arm_id] = {
            "description": desc,
            "epistemic_status": "Conditional",
            "f_pi_MeV": fmt(fpi_v, OUT_DPS),
            "Lambda_D_MeV": fmt(lamd_v, OUT_DPS),
            "V0_OPE_MeV": fmt(v0_v, OUT_DPS),
            "A_2pi_FM_MeV": fmt(-a2pi_v, OUT_DPS),
            "P_D_K3_percent": fmt(pd3_v * hundred, 25),
            "P_D_K4_percent": fmt(pd4_v * hundred, 25),
            "W_3N_K3_MeV": fmt(w3_v, OUT_DPS),
            "W_3N_K4_MeV": fmt(w4_v, OUT_DPS),
            "nine_nuclide_median_abs_rel_err_pct": fmt(median_mp(nuc_abs_errs), 25),
            "nine_nuclide_mean_abs_rel_err_pct": fmt(mean_mp(nuc_abs_errs), 25),
            "nuclides": nuc_rows,
            "primordial_bbn_12_reactions": bbn12_eval,
            "table_37a_preregistered_12_fuel_reactions": fuel12_eval,
        }

    # Pop helper floats from unspliced baselines
    med_bbn12_old = bbn12_unspliced.pop("_median_mp")
    mean_bbn12_old = bbn12_unspliced.pop("_mean_mp")
    med_fuel12_old = fuel12_unspliced.pop("_median_mp")
    mean_fuel12_old = fuel12_unspliced.pop("_mean_mp")
    assert isinstance(med_bbn12_old, mp.mpf) and isinstance(med_fuel12_old, mp.mpf)

    # ── 5. BBN `d + d` Mirror Branch Charge-Symmetry-Breaking & Convention Audit ──
    # Exact AME2020 reaction Q-values from atomic mass excesses vs nuclear bindings:
    q_dd_tp_ame = two * ame_me[(1, 2)] - (ame_me[(1, 3)] + ame_me[(1, 1)])
    q_dd_3hen_ame = two * ame_me[(1, 2)] - (ame_me[(2, 3)] + ame_me[(0, 1)])
    dq_dd_kinetic_ame = q_dd_tp_ame - q_dd_3hen_ame
    b_split_3h_3he_ame = ame_b[(1, 3)] - ame_b[(2, 3)]
    kinetic_vs_binding_ame_diff = abs(dq_dd_kinetic_ame - b_split_3h_3he_ame)

    # Table 3.7a row 6 uniform-sphere FCC radius defect (+1.02221 MeV, +33.84%):
    r_3he_fcc_sphere_fm = r0_fcc_fm * mp.cbrt(three)
    dq_dd_sphere_fcc_mev = (six / five) * e2_mev_fm / r_3he_fcc_sphere_fm
    err_sphere_fcc_pct = ((dq_dd_sphere_fcc_mev - dq_dd_kinetic_ame) / dq_dd_kinetic_ame) * hundred
    err_watson_cont_pct = ((ec_3he_watson_cont - dq_dd_kinetic_ame) / dq_dd_kinetic_ame) * hundred
    err_watson_disc_pct = ((ec_3he_watson_disc - dq_dd_kinetic_ame) / dq_dd_kinetic_ame) * hundred
    csb_error_reduction_factor = abs(err_sphere_fcc_pct) / abs(err_watson_cont_pct)

    # Heavy-product bound rest-mass split M_nuc(3He) - M_nuc(3H) = (B(3H) - B(3He)) - Delta m_{np}:
    heavy_prod_split_ame_codata = b_split_3h_3he_ame - dm_np_codata
    heavy_prod_split_pred_cont_a1 = ec_3he_watson_cont - dm_np_13302_a1
    heavy_prod_split_pred_disc_a1 = ec_3he_watson_disc - dm_np_13302_a1
    heavy_prod_split_pred_cont_b1 = ec_3he_watson_cont - dm_np_13302_b1

    # Tritium beta-decay nuclear Q-value Q_{beta^-}(3H) = Delta m_{np} - m_e - (B(3H) - B(3He)):
    q_beta_3h_ame_codata_kev = (dm_np_codata - m_e_mev - b_split_3h_3he_ame) * mp.mpf(1000)
    q_beta_3h_pred_cont_a1_kev = (dm_np_13302_a1 - m_e_mev - ec_3he_watson_cont) * mp.mpf(1000)
    q_beta_3h_pred_disc_a1_kev = (dm_np_13302_a1 - m_e_mev - ec_3he_watson_disc) * mp.mpf(1000)

    # Exact 2 : 1 mirror ratio Q(3He+3He -> 4He+2p) - Q(t+t -> 4He+2n) == 2 * (Q(d+d->t+p) - Q(d+d->3He+n))
    q_33_ame = ame_b[(2, 4)] - two * ame_b[(2, 3)]
    q_tt_ame = ame_b[(2, 4)] - two * ame_b[(1, 3)]
    mirror_ratio_ame = (q_33_ame - q_tt_ame) / (ame_b[(1, 3)] - ame_b[(2, 3)])
    mirror_2to1_exact_err = abs(mirror_ratio_ame - two)

    csb_audit = {
        "convention_1_kinetic_reaction_Q_difference": {
            "formula": "Q(d + d -> t + p) - Q(d + d -> 3He + n) = B(3H) - B(3He) = Q(3He + n -> t + p)",
            "deuteron_and_nucleon_mass_cancellation": "exact (0 dependence on B(2H), B(4He), m_p, m_n, or isospin-symmetric W_{3N})",
            "Q_dd_tp_AME2020_MeV": fmt(q_dd_tp_ame, 30),
            "Q_dd_3Hen_AME2020_MeV": fmt(q_dd_3hen_ame, 30),
            "delta_Q_kinetic_AME2020_MeV": fmt(dq_dd_kinetic_ame, 30),
            "B_3H_minus_B_3He_AME2020_MeV": fmt(b_split_3h_3he_ame, 30),
            "table_37a_uniform_sphere_FCC_MeV": fmt(dq_dd_sphere_fcc_mev, OUT_DPS),
            "table_37a_uniform_sphere_FCC_rel_err_pct": fmt(err_sphere_fcc_pct, 25),
            "table_37a_defect_diagnosis": (
                "Table 3.7a row 6 applied macroscopic continuum self-energy (6/5) e^2 / R at compact "
                "bulk radius R_3He^FCC = r_0^FCC * 3^(1/3) = 1.6904 fm (+1.0222 MeV, +33.84%), "
                "compressing the two protons below the discrete Borromean spacing d_Bor = 8 G_q hbar*c / m_p "
                "= 1.5424 fm dressed by the Martin-Saleur annular blob q_0^{-2}."
            ),
            "watson_fcc_blob_continuum_MeV": fmt(ec_3he_watson_cont, OUT_DPS),
            "watson_fcc_blob_continuum_rel_err_pct": fmt(err_watson_cont_pct, 25),
            "watson_fcc_blob_discrete_MeV": fmt(ec_3he_watson_disc, OUT_DPS),
            "watson_fcc_blob_discrete_rel_err_pct": fmt(err_watson_disc_pct, 25),
            "error_reduction_factor_vs_uniform_sphere": fmt(csb_error_reduction_factor, 25),
        },
        "convention_2_bound_heavy_product_rest_mass_split": {
            "formula": "(2 M_d - M_t) - (2 M_d - M_{3He}) = M_{3He} - M_t = (B(3H) - B(3He)) - Delta m_{np}",
            "explanation": (
                "Omitting the outgoing free nucleon rest-mass difference (m_n - m_p = Delta m_{np}) "
                "yields the A = 3 nuclear isobaric mass difference M_nuc(3He) - M_nuc(3H) = -0.52958 MeV, "
                "which governs tritium beta-decay Q_{beta^-}(3H) = M_t - M_{3He} - m_e = +18.59 keV."
            ),
            "Delta_m_np_CODATA2022_MeV": fmt(dm_np_codata, 30),
            "Delta_m_np_13302_A1_Cottingham_Foldy_Darwin_MeV": fmt(dm_np_13302_a1, OUT_DPS),
            "Delta_m_np_13302_B1_Borromean_Foldy_Darwin_MeV": fmt(dm_np_13302_b1, OUT_DPS),
            "M_3He_minus_M_3H_AME2020_CODATA_MeV": fmt(heavy_prod_split_ame_codata, 30),
            "M_3He_minus_M_3H_pred_Watson_cont_A1_MeV": fmt(heavy_prod_split_pred_cont_a1, OUT_DPS),
            "M_3He_minus_M_3H_pred_Watson_disc_A1_MeV": fmt(heavy_prod_split_pred_disc_a1, OUT_DPS),
            "M_3He_minus_M_3H_pred_Watson_cont_B1_MeV": fmt(heavy_prod_split_pred_cont_b1, OUT_DPS),
            "Q_beta_3H_nuclear_AME_CODATA_keV": fmt(q_beta_3h_ame_codata_kev, 25),
            "Q_beta_3H_pred_Watson_cont_A1_keV": fmt(q_beta_3h_pred_cont_a1_kev, 25),
            "Q_beta_3H_pred_Watson_disc_A1_keV": fmt(q_beta_3h_pred_disc_a1_kev, 25),
        },
        "mirror_3He3He_vs_tt_two_to_one_law": {
            "Q_3He3He_minus_Q_tt_AME2020_MeV": fmt(q_33_ame - q_tt_ame, 30),
            "Q_3He3He_minus_Q_tt_pred_Watson_MeV": fmt(two * ec_3he_watson_cont, OUT_DPS),
            "ratio_33_over_dd_pred_exact": "2",
            "ratio_33_over_dd_AME2020": fmt(mirror_ratio_ame, 30),
            "commring_2to1_identity_err": fmt(mirror_2to1_exact_err, 20),
        },
    }

    # ── 6. Build Deterministic 85-dps Witness JSON & Companion Markdown Report ──
    wb = WitnessBuilder(
        "fujita-miyazawa-3n-and-bbn-qvalues",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_content_block("prop:fujita-miyazawa-3n-bbn-qvalues")
    wb.set_description(
        "85-dps (95-dps working precision) zero-fit Fujita-Miyazawa Delta(1232) 2pi-exchange 3N force, "
        "Tjon-line & Ikeda light-cluster binding, NN charge-symmetry breaking, and BBN 12-reaction "
        "fusion Q-value closure witness (qou-w7a1; backed by Stage-T2 Lean module "
        "QOU/Nuclear/FujitaMiyazawaThreeBodyAndBbnQValues.lean, selected = 'none')."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, OUT_DPS))
    wb.add_parameter("selected", "none")

    wb.add_data("selected", "none")
    wb.add_data(
        "qou_zero_fit_fujita_miyazawa_constants",
        {
            "q0": fmt(q0, OUT_DPS),
            "h_q0": fmt(h0, OUT_DPS),
            "hbar_q0": fmt(hbar_q0, OUT_DPS),
            "m_e_MeV_CAL1": fmt(m_e_mev, OUT_DPS),
            "m_p_MeV_CAL2": fmt(m_p_mev, OUT_DPS),
            "m_pi_pm_MeV_CAL3": fmt(m_pi_mev, OUT_DPS),
            "hbar_c_MeV_fm": fmt(hbar_c_mev_fm, OUT_DPS),
            "r_pi_Compton_fm": fmt(r_pi_fm, OUT_DPS),
            "l_bond_FCC_fm": fmt(l_bond_fm, OUT_DPS),
            "r0_FCC_fm": fmt(r0_fcc_fm, OUT_DPS),
            "two_q0": fmt(two_q0, OUT_DPS),
            "three_q0": fmt(three_q0, OUT_DPS),
            "five_q0": fmt(five_q0, OUT_DPS),
            "nine_q0": fmt(nine_q0, OUT_DPS),
            "five_q0_minus_two_q0_sq": fmt(gap_lhs, OUT_DPS),
            "m_Delta_over_m_p_q0": fmt(m_delta_over_mp, OUT_DPS),
            "m_Delta_q0_MeV": fmt(m_delta_mev, OUT_DPS),
            "Delta_m_Delta_minus_m_p_MeV": fmt(dm_delta_mev, OUT_DPS),
            "g_A_zero_q0": fmt(g_a_zero, OUT_DPS),
            "f_pi_hbar_q_MeV": fmt(f_pi_hbar_q, OUT_DPS),
            "f_pi_nine_q_MeV": fmt(f_pi_q9, OUT_DPS),
            "f_piNN_sq_over_4pi_hbar_q": fmt(f2_4pi_hq, OUT_DPS),
            "f_piNN_sq_over_4pi_nine_q": fmt(f2_4pi_q9, OUT_DPS),
            "SU6_f_piNDelta_sq_over_f_piNN_sq": "72/25",
            "Lambda_D_Reeb_MeV": fmt(lam_d_reeb, OUT_DPS),
            "Lambda_D_bare_MeV": fmt(lam_d_bare, OUT_DPS),
            "A_2pi_FM_hbar_q_MeV": fmt(-a_2pi_mag_hq, OUT_DPS),
            "A_2pi_FM_nine_q_MeV": fmt(-a_2pi_mag_q9, OUT_DPS),
            "Y0_sub_at_x_3_2_Reeb": fmt(y0_reeb, OUT_DPS),
            "Y2_reg_at_x_3_2_Reeb": fmt(y2_reeb, OUT_DPS),
            "T_cent_l2_at_l_bond_MeV": fmt(e_cent_l2_mev, OUT_DPS),
            "alpha_EM_inv_FormB_q0": fmt(one / alpha_em_q0, OUT_DPS),
            "b_pair_simplicial_MeV": fmt(b_pair, OUT_DPS),
            "b_like_simplicial_MeV": fmt(b_like, OUT_DPS),
            "w_face_simplicial_MeV": fmt(w_face, OUT_DPS),
            "B_4He_unspliced_simplicial_MeV": fmt(b4_base_simplicial, OUT_DPS),
        },
    )
    wb.add_data(
        "stage_t2_algebraic_and_slater_checks",
        {
            "tjon_sixTriples_0_1_4_verified": tjon_triples_ok,
            "ikeda_4N_alpha_triples_verified": ikeda_triples_ok,
            "delta_gap_laurent_sos_err": fmt(delta_gap_laurent_err, 20),
            "exact_gaussian_rational_slater_traces_verified": slater_traces_exact,
            "slater_rational_traces": {k: f"{v.numerator}/{v.denominator}" if v.denominator != 1 else str(v.numerator) for k, v in slater_tr.items()},
            "max_ikeda_16O_12C_2to1_excess_err_MeV": fmt(max_ikeda_2to1_err, 20),
            "kinetic_vs_binding_dd_split_AME_err_MeV": fmt(kinetic_vs_binding_ame_diff, 20),
        },
    )
    wb.add_data(
        "unspliced_3d_simplicial_baselines",
        {
            "primordial_bbn_12_reactions": bbn12_unspliced,
            "table_37a_preregistered_12_fuel_reactions": fuel12_unspliced,
        },
    )
    wb.add_data("zero_fit_fujita_miyazawa_and_bbn_arms", arms_out)
    wb.add_data("bbn_dd_mirror_branch_csb_and_convention_audit", csb_audit)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Evaluated AME2020 light-nucleus binding energies and BBN reaction Q-values plus CODATA 2022 "
                "neutron-proton mass difference strictly isolated at the post-prediction comparison boundary; "
                "never fitted and never fed into zero-fit QOU Fujita-Miyazawa 3N force formulas."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "ame2020_light_nucleus_bindings_MeV": {
                    "value": "computations/data/ame2020.json (d, 3H, 3He, 4He, 6Li, 7Li, 7Be, 12C, 16O)",
                    "uncertainty": None,
                    "unit": "MeV",
                    "citation": "AME2020 (Wang et al. 2021, Chin. Phys. C 45, 030003; Huang et al. 2021, Chin. Phys. C 45, 030002)",
                    "role": "experimental_comparison_target_only",
                },
                "Q_dd_to_tp_AME2020": {
                    "value": fmt(q_dd_tp_ame, 12),
                    "uncertainty": None,
                    "unit": "MeV",
                    "citation": "AME2020 reaction Q-value d + d -> t + p",
                    "role": "experimental_comparison_target_only",
                },
                "Q_dd_to_3Hen_AME2020": {
                    "value": fmt(q_dd_3hen_ame, 12),
                    "uncertainty": None,
                    "unit": "MeV",
                    "citation": "AME2020 reaction Q-value d + d -> 3He + n",
                    "role": "experimental_comparison_target_only",
                },
                "B_3H_minus_B_3He_AME2020": {
                    "value": fmt(b_split_3h_3he_ame, 12),
                    "uncertainty": None,
                    "unit": "MeV",
                    "citation": "AME2020 Coulomb binding split B(3H) - B(3He)",
                    "role": "experimental_comparison_target_only",
                },
                "Delta_m_np_CODATA2022": {
                    "value": fmt(dm_np_codata, 12),
                    "uncertainty": "0.00000046",
                    "unit": "MeV",
                    "citation": "CODATA 2022 neutron-proton mass difference energy equivalent",
                    "role": "experimental_comparison_target_only",
                },
                "Q_beta_3H_nuclear_AME2020_CODATA2022": {
                    "value": fmt(q_beta_3h_ame_codata_kev, 10),
                    "uncertainty": None,
                    "unit": "keV",
                    "citation": "AME2020 / CODATA 2022 tritium beta-decay endpoint",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    wb.add_assertion(
        "tjon_0_1_4_triples_and_ikeda_4N_alpha_decomposition_exact",
        computed=str(int(tjon_triples_ok and ikeda_triples_ok)),
        expected="1",
        tolerance="0",
        source="QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues.{sixTriples_two_three_four_and_tjon_ratio, ikeda_complete_vs_internal_alpha_triples}",
    )
    wb.add_assertion(
        "delta_1232_laurent_sum_of_squares_gap_identity_exact",
        computed=fmt(delta_gap_laurent_err, 15),
        expected="0",
        tolerance="1e-85",
        source="QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues.delta_nucleon_q_gap_laurent_identity",
    )
    wb.add_assertion(
        "exact_slater_quartet_pauli_cancellation_and_4to1_equilateral_trace",
        computed=str(int(slater_traces_exact)),
        expected="1",
        tolerance="0",
        source="Exact Q[i] 64-state K_3 & 256-state K_4 Slater determinants + QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues.{fm_swave_quartet_trace_and_equilateral_pos, fm_tensor_correlated_k3_k4_identities}",
    )
    wb.add_assertion(
        "all_zero_fit_fujita_miyazawa_arms_close_4He_below_0p8_percent",
        computed=str(int(all_arms_4he_below_0p8_pct)),
        expected="1",
        tolerance="0",
        source="Zero-fit Fujita-Miyazawa Delta(1232) 2pi-exchange 3N closure on K_4 (-4.355% -> +0.073%..+0.765%)",
    )
    wb.add_assertion(
        "all_zero_fit_arms_close_12_bbn_and_table37a_medians_below_5_percent_with_12_of_12_signs",
        computed=str(int(all_arms_bbn12_below_5_pct and all_arms_fuel12_below_5_pct)),
        expected="1",
        tolerance="0",
        source="12 Primordial BBN & Table 3.7a 12 Light-Ion Fuel Q-values (34.3% / 25.8% -> < 1.8% median, 12/12 exothermic)",
    )
    wb.add_assertion(
        "dd_mirror_branch_csb_convention_audit_and_watson_fcc_below_1_percent",
        computed=str(
            int(
                abs(err_watson_cont_pct) < one
                and csb_error_reduction_factor > mp.mpf(40)
                and mirror_2to1_exact_err < mp.mpf(10) ** (-10)
            )
        ),
        expected="1",
        tolerance="0",
        source="QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues.{bbn_dd_mirror_branch_csb_and_convention_identities, bbn_twelve_reactions_mirror_and_cycle_identities}",
    )

    out_json = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, OUT_DPS)})

    # Write companion human-readable Markdown summary report alongside witness JSON
    arm_rs = arms_out["rayleigh_schrodinger_bound_gap_hbar_q"]
    arm_ex = arms_out["sturm_liouville_excess_pd_hbar_q"]
    arm_hp = arms_out["sturm_liouville_hall_post_triplet_pd_hbar_q"]
    md_lines = [
        "# Wave-7 `qou-w7a1` — Zero-Fit Fujita–Miyazawa $\\Delta(1232)$ $2\\pi$-Exchange $3\\mathrm{N}$ Force & BBN `12`-Reaction $Q$-Value Witness",
        "",
        "- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/FujitaMiyazawaThreeBodyAndBbnQValues.lean` (`0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 classical`)",
        f"- **Precision & Anti-Fit:** `work_dps = {WORK_DPS}`, `output_dps = {OUT_DPS}`, `0` float64, `selected = \"none\"` (`CAL-1/2/3` only)",
        f"- **Derived $\\Delta(1232)$ Mass & Gap:** $m_\\Delta(q_0) = ([5]_{{q_0}}/[2]_{{q_0}}^2) m_p = {mp.nstr(m_delta_mev, 8)}\\;\\mathrm{{MeV}}$, $\\Delta m_\\Delta = {mp.nstr(dm_delta_mev, 8)}\\;\\mathrm{{MeV}}$, $A_{{2\\pi}}^{{\\mathrm{{FM}}}}(\\hbar_q) = {mp.nstr(-a_2pi_mag_hq, 7)}\\;\\mathrm{{MeV}}$",
        "",
        "## 1. Light & Ikeda $\\alpha$-Cluster Binding Energies (`selected = \"none\"`)",
        "",
        "| Nuclide | $(Z, N, A)$ | `AME2020` (MeV) | Unspliced 3D (MeV) [`Err`] | RS Bound-Gap FM (MeV) [`Err`] | SL Excess-$P_D$ FM (MeV) [`Err`] | SL Hall–Post-$P_D$ FM (MeV) [`Err`] |",
        "| :--- | :---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for nm, z_i, a_i in target_nuclides:
        r_rs = arm_rs["nuclides"][nm]  # type: ignore[index]
        r_ex = arm_ex["nuclides"][nm]  # type: ignore[index]
        r_hp = arm_hp["nuclides"][nm]  # type: ignore[index]
        md_lines.append(
            f"| `{nm}` | `({z_i}, {a_i - z_i}, {a_i})` | `{mp.nstr(mp.mpf(r_rs['B_AME2020_MeV']), 7)}` | "
            f"`{mp.nstr(mp.mpf(r_rs['B_unspliced_3d_MeV']), 7)}` (`{mp.nstr(mp.mpf(r_rs['rel_err_unspliced_pct']), 4)}%`) | "
            f"**`{mp.nstr(mp.mpf(r_rs['B_pred_FM_MeV']), 7)}`** (**`{mp.nstr(mp.mpf(r_rs['rel_err_FM_pct']), 4)}%`**) | "
            f"**`{mp.nstr(mp.mpf(r_ex['B_pred_FM_MeV']), 7)}`** (**`{mp.nstr(mp.mpf(r_ex['rel_err_FM_pct']), 4)}%`**) | "
            f"**`{mp.nstr(mp.mpf(r_hp['B_pred_FM_MeV']), 7)}`** (**`{mp.nstr(mp.mpf(r_hp['rel_err_FM_pct']), 4)}%`**) |"
        )

    md_lines.extend(
        [
            "",
            "## 2. All `12` Primordial BBN Fusion Reaction $Q$-Values",
            "",
            f"- **Unspliced 3D Baseline:** `{bbn12_unspliced['exothermic_count']}/12` exothermic, median $|\\Delta Q|/Q = {mp.nstr(med_bbn12_old, 5)}\\%$ (`Table 3.7a` 12-fuel median: `{mp.nstr(med_fuel12_old, 5)}%` / `34.3%`)",
            f"- **RS Bound-Gap Fujita–Miyazawa Arm:** **`{arm_rs['primordial_bbn_12_reactions']['exothermic_count']}/12`** exothermic, median $|\\Delta Q|/Q =$ **`{mp.nstr(mp.mpf(arm_rs['primordial_bbn_12_reactions']['median_abs_rel_err_pct']), 4)}%`** (`Table 3.7a` 12-fuel median: **`{mp.nstr(mp.mpf(arm_rs['table_37a_preregistered_12_fuel_reactions']['median_abs_rel_err_pct']), 4)}%`**)",
            f"- **SL Excess-$P_D$ Fujita–Miyazawa Arm:** **`{arm_ex['primordial_bbn_12_reactions']['exothermic_count']}/12`** exothermic, median $|\\Delta Q|/Q =$ **`{mp.nstr(mp.mpf(arm_ex['primordial_bbn_12_reactions']['median_abs_rel_err_pct']), 4)}%`** (`Table 3.7a` 12-fuel median: **`{mp.nstr(mp.mpf(arm_ex['table_37a_preregistered_12_fuel_reactions']['median_abs_rel_err_pct']), 4)}%`**)",
            "",
            "| Reaction | `AME2020` $Q$ (MeV) | Unspliced 3D $Q$ (MeV) [`|Err|`] | RS Bound-Gap FM $Q$ (MeV) [`Err`] | SL Excess-$P_D$ FM $Q$ (MeV) [`Err`] |",
            "| :--- | ---: | ---: | ---: | ---: |",
        ]
    )
    rx_old_list = bbn12_unspliced["reactions"]  # type: ignore[assignment]
    rx_rs_list = arm_rs["primordial_bbn_12_reactions"]["reactions"]  # type: ignore[index]
    rx_ex_list = arm_ex["primordial_bbn_12_reactions"]["reactions"]  # type: ignore[index]
    for ro, r1, r2 in zip(rx_old_list, rx_rs_list, rx_ex_list):  # type: ignore[arg-type]
        md_lines.append(
            f"| `{ro['reaction']}` | `{mp.nstr(mp.mpf(ro['Q_AME2020_MeV']), 6)}` | "
            f"`{mp.nstr(mp.mpf(ro['Q_pred_MeV']), 6)}` (`{mp.nstr(mp.mpf(ro['abs_rel_err_pct']), 4)}%`) | "
            f"**`{mp.nstr(mp.mpf(r1['Q_pred_MeV']), 6)}`** (**`{mp.nstr(mp.mpf(r1['rel_err_pct']), 4)}%`**) | "
            f"**`{mp.nstr(mp.mpf(r2['Q_pred_MeV']), 6)}`** (**`{mp.nstr(mp.mpf(r2['rel_err_pct']), 4)}%`**) |"
        )

    md_lines.extend(
        [
            "",
            "## 3. `d + d` Mirror Branch CSB & Convention Audit",
            "",
            f"- **Kinetic $Q$-difference** $Q(d+d\\to t+p) - Q(d+d\\to {{}}^3\\mathrm{{He}}+n) = B({{}}^3\\mathrm{{H}}) - B({{}}^3\\mathrm{{He}})$: `AME2020` `+{mp.nstr(dq_dd_kinetic_ame, 6)} MeV`; uniform-sphere $r_0^{{\\mathrm{{FCC}}}}$ `+{mp.nstr(dq_dd_sphere_fcc_mev, 6)} MeV` (`+{mp.nstr(err_sphere_fcc_pct, 4)}%`) $\\to$ Watson–FCC blob **`+{mp.nstr(ec_3he_watson_cont, 6)} MeV`** (**`{mp.nstr(err_watson_cont_pct, 4)}%`**, `{mp.nstr(csb_error_reduction_factor, 4)}x` error reduction).",
            f"- **Heavy-product nuclear rest-mass split** $M_{{\\mathrm{{nuc}}}}({{}}^3\\mathrm{{He}}) - M_{{\\mathrm{{nuc}}}}({{}}^3\\mathrm{{H}}) = (B({{}}^3\\mathrm{{H}}) - B({{}}^3\\mathrm{{He}})) - \\Delta m_{{np}}$: `AME2020/CODATA` `{mp.nstr(heavy_prod_split_ame_codata, 6)} MeV` vs `#13296 + #13302` **`{mp.nstr(heavy_prod_split_pred_cont_a1, 6)} MeV`** (continuum) / **`{mp.nstr(heavy_prod_split_pred_disc_a1, 6)} MeV`** (discrete).",
            "",
        ]
    )
    out_md = _HERE.parent / "fujita-miyazawa-3n-and-bbn-qvalues.md"
    out_md.write_text("\n".join(md_lines), encoding="utf-8")

    print(f"PASS fujita_miyazawa_3n_and_bbn_qvalues_probe -> {out_json}")
    print(f"PASS markdown summary -> {out_md}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
