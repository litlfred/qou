#!/usr/bin/env python3
"""80-dps upstream scorecard producer for collision landscapes, light-ion fusion
bond topology, sub-saddle elastic rebound / scattering / polarizability, and
quantum-network loop rerouting & deconfinement regimes.

Feeds Section 2 (Executive Scorecard) and Section 3.7 (Tables 3.7a-c) of
`ACCURACY.md` via `scripts/generate-accuracy-scorecard.py`.

Precision & anti-fit discipline:
  - `mpmath` at `workdps = 80` (`OUT_DPS = 60` serialized), `LN_Q = mp.log(q_0)`,
  - proton-pinned `q_0 = q_at(dps=80)` (`q0Anchor = "proton"`),
  - zero `float64` literals, casts, or JSON float parses (`parse_float=str`),
  - zero continuous or discrete fitted parameters: every empirical comparison
    target is sourced from `qou_substrate.codata`, `codata_2022_source`,
    `computations/data/ame2020.json`, NUBASE2020, or PDG 2024 / Nijmegen PWA,
    and enters strictly at the comparison boundary.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

from fractions import Fraction
import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from codata_2022_source import M_E_MEV, M_P_MEV  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 80
OUT_DPS = 60
set_compute_dps(WORK_DPS)

AME_JSON_PATH = _ROOT / "computations" / "data" / "ame2020.json"
CHARGE_COULOMB_WITNESS = _ROOT / "computations" / "charge-coulomb-tn3he-derived.witness.json"
MIRROR_COULOMB_WITNESS = _ROOT / "computations" / "mirror-nuclei-coulomb-systematics.witness.json"
ALPHA_DECAY_WITNESS = (
    _ROOT
    / "computations"
    / "probes"
    / "alpha_decay_n126_and_derived_qalpha"
    / "alpha_decay_n126_qalpha_probe.witness.json"
)

# Preregistered 12 light-ion fuel reactions (`ToricConicOpt.FusionResonance.taitQ_table`)
PREREGISTERED_FUSION_REACTIONS: list[
    tuple[str, list[tuple[int, int]], list[tuple[int, int]]]
] = [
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


def n_chain(a: int) -> int:
    """Open-chain bond count `A - 1` (`FusionResonance.nChain`)."""
    return max(a - 1, 0)


def n_tait(a: int) -> int:
    """Proper 3-edge-colouring bond cap `min(C(A, 2), 3 * floor(A / 2))` (`FusionResonance.nTait`)."""
    return min((a * (a - 1)) // 2, 3 * (a // 2))


def q_bonds(count_fn, reac: list[tuple[int, int]], prod: list[tuple[int, int]]) -> int:
    return sum(count_fn(a) for _, a in prod) - sum(count_fn(a) for _, a in reac)


def solve_form_b_alpha_inv(q_val: mp.mpf) -> mp.mpf:
    """Solve QOU Form-B Bring-Schwinger cubic for `alpha_EM^{-1}(q)` at 85 dps."""
    with mp.workdps(85):
        q = +mp.mpf(q_val)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        eight = mp.mpf(8)
        h = q - one / q
        h2 = h * h
        two_q = q + one / q
        q9 = (q ** 9 - q ** (-9)) / h
        q10 = (q ** 10 - q ** (-10)) / h
        t_term = q * q9 * q10 + two / (three * mp.pi)
        h_term = two_q / (eight * mp.pi)
        a = (-t_term + mp.sqrt(t_term * t_term + four * h_term)) / (two * h_term)
        for _ in range(40):
            fa = -h_term * h2 * (a ** 3) + h_term * (a ** 2) + t_term * a - one
            dfa = -three * h_term * h2 * (a ** 2) + two * h_term * a + t_term
            da = fa / dfa
            a -= da
            if abs(da) < mp.mpf(10) ** (-82):
                break
        return +(one / a)


def solve_form_c_alpha_inv(q_val: mp.mpf) -> mp.mpf:
    """Solve the canonical Form C cubic for `alpha_EM^{-1}(q)` at 85 dps (owner card 2026-12-15;
    alpha consumers moved from Form B to Form C on owner tap "All four now", 2026-12-26):
    (c2 - H h^2) a^3 + H a^2 + T a - 1 = 0, c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi).
    Conditional on AlphaEmTwoLoopBlochSchwingerClass (bean qou-l4t2)."""
    with mp.workdps(85):
        q = +mp.mpf(q_val)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        eight = mp.mpf(8)
        h = q - one / q
        h2 = h * h
        two_q = q + one / q
        q9 = (q ** 9 - q ** (-9)) / h
        q10 = (q ** 10 - q ** (-10)) / h
        t_term = q * q9 * q10 + two / (three * mp.pi)
        h_term = two_q / (eight * mp.pi)
        c2 = h_term * (mp.zeta(3) - mp.polylog(3, q ** (-2))) / (eight * mp.pi)
        c3 = c2 - h_term * h2
        a = (-t_term + mp.sqrt(t_term * t_term + four * h_term)) / (two * h_term)
        for _ in range(40):
            fa = c3 * (a ** 3) + h_term * (a ** 2) + t_term * a - one
            dfa = three * c3 * (a ** 2) + two * h_term * a + t_term
            da = fa / dfa
            a -= da
            if abs(da) < mp.mpf(10) ** (-82):
                break
        return +(one / a)


def load_ame2020(path: Path) -> dict[tuple[int, int], dict[str, str]]:
    """Load vendored AME2020 entries with `parse_float=str` (zero float64)."""
    raw = json.loads(path.read_text(encoding="utf-8"), parse_float=str)
    out: dict[tuple[int, int], dict[str, str]] = {}
    for e in raw["entries"]:
        z_i = int(e["Z"])
        a_i = int(e["A"])
        out[(z_i, a_i)] = {
            "element": str(e["element"]),
            "mass_excess_keV": str(e["mass_excess_keV"]),
            "mass_excess_unc_keV": str(e["mass_excess_unc_keV"]),
            "binding_energy_per_A_keV": str(e["binding_energy_per_A_keV"]),
            "binding_energy_per_A_unc_keV": str(e["binding_energy_per_A_unc_keV"]),
        }
    return out


def spearman_mp(xs: list[Fraction], ys: list[mp.mpf]) -> mp.mpf:
    """Exact tie-averaged Spearman rank correlation at active `mp.dps`."""
    def _ranks(seq) -> list[Fraction]:
        order = sorted(range(len(seq)), key=lambda idx: seq[idx])
        r = [Fraction(0)] * len(seq)
        i = 0
        while i < len(order):
            j = i
            while j + 1 < len(order) and seq[order[j + 1]] == seq[order[i]]:
                j += 1
            avg = Fraction(i + j + 2, 2)
            for k in range(i, j + 1):
                r[order[k]] = avg
            i = j + 1
        return r

    rx = _ranks(xs)
    ry = _ranks(ys)
    n = len(xs)
    mx = sum(rx, Fraction(0)) / n
    my = sum(ry, Fraction(0)) / n
    num = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    den = sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry)
    num_mp = mp.mpf(num.numerator) / mp.mpf(num.denominator)
    den_mp = mp.mpf(den.numerator) / mp.mpf(den.denominator)
    return num_mp / mp.sqrt(den_mp)


def solve_mp_linear(mat: list[list[mp.mpf]], rhs: list[mp.mpf]) -> list[mp.mpf]:
    """80-dps partial-pivoting Gaussian elimination."""
    n = len(rhs)
    aug = [row[:] + [rhs[i]] for i, row in enumerate(mat)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(aug[r][col]))
        aug[col], aug[piv] = aug[piv], aug[col]
        pv = aug[col][col]
        for j in range(col, n + 1):
            aug[col][j] = aug[col][j] / pv
        for r in range(n):
            if r != col and aug[r][col] != 0:
                fac = aug[r][col]
                for j in range(col, n + 1):
                    aug[r][j] = aug[r][j] - fac * aug[col][j]
    return [aug[i][n] for i in range(n)]


def proton_tait_cushion_invariants(q0: mp.mpf) -> dict[str, mp.mpf]:
    """Compute exact 80-dps grounded 3-strand Borromean `V^3 = (sigma_0 sigma_1^{-1})^3`
    port resistance `R(0)` and rank-1 Sherman-Morrison compliance parameters
    `D(y) = alpha * y / (1 + beta * y)` (`Cushion.lean`, `ElectricalCollisionSaddle.lean`).

    On 3 strands, Kauffman-Tait black strips are `r_1` (top vertex `0`, split 3 times
    by `sigma_0^{+1}` with conductance `q_0` into vertices `0 -> 2 -> 3 -> 4`) and `r_3`
    (outer pocket vertex `1`, joined from `2, 3, 4` by `sigma_1^{-1}` with conductance `q_0^{-1}`).
    Grounding `0` (`top_strip_1`), the 4x4 grounded Laplacian `M` on `keep = [1, 2, 3, 4]`
    is probed at outer pocket port `e = [1, 0, 0, 0]^T` (`top_strip_3`) with rank-1
    inter-nucleon bridge coupler `C = g g^T` at `bot_strip_1` (`g = [0, 0, 0, 1]^T`).
    """
    cp = q0
    cm = mp.mpf(1) / q0
    edges = [
        (0, 2, cp),
        (2, 1, cm),
        (2, 3, cp),
        (3, 1, cm),
        (3, 4, cp),
        (4, 1, cm),
    ]
    n_tot = 5
    lap_full = [[mp.mpf(0) for _ in range(n_tot)] for _ in range(n_tot)]
    for u, v, cond in edges:
        lap_full[u][u] += cond
        lap_full[v][v] += cond
        lap_full[u][v] -= cond
        lap_full[v][u] -= cond

    keep = [1, 2, 3, 4]  # vertex 0 (top_strip_1) grounded
    m_mat = [[lap_full[u][v] for v in keep] for u in keep]
    e_vec = [mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0)]
    g_vec = [mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(1)]

    m_inv_e = solve_mp_linear(m_mat, e_vec)
    m_inv_g = solve_mp_linear(m_mat, g_vec)

    r0 = sum((e_vec[i] * m_inv_e[i] for i in range(4)), mp.mpf(0))
    g_dot_minv_e = sum((g_vec[i] * m_inv_e[i] for i in range(4)), mp.mpf(0))
    beta_sm = sum((g_vec[i] * m_inv_g[i] for i in range(4)), mp.mpf(0))
    alpha_sm = g_dot_minv_e * g_dot_minv_e
    d_inf = alpha_sm / beta_sm

    # Direct resolvent cross-check at y = 1: R(1) == R(0) - alpha / (1 + beta)
    m_plus_c = [
        [m_mat[i][j] + g_vec[i] * g_vec[j] for j in range(4)]
        for i in range(4)
    ]
    sol_y1 = solve_mp_linear(m_plus_c, e_vec)
    r_y1 = sum((e_vec[i] * sol_y1[i] for i in range(4)), mp.mpf(0))
    r_y1_sm = r0 - alpha_sm / (mp.mpf(1) + beta_sm)
    assert abs(r_y1 - r_y1_sm) < mp.mpf(10) ** (-72)
    assert mp.mpf(0) < d_inf < r0

    return {
        "R_0": r0,
        "alpha_SM": alpha_sm,
        "beta_SM": beta_sm,
        "D_inf": d_inf,
        "R_at_y1": r_y1,
    }


def main() -> int:
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        thousand = mp.mpf(1000)

        q0 = +q_at(dps=WORK_DPS)
        ln_q = mp.log(q0)
        h0 = q0 - one / q0
        hbar_q0 = one - one / q0
        two_q0 = q0 + one / q0
        z_markov = (q0 ** 3) / (q0 * q0 + one)

        # CODATA 2022 constants via qou_substrate.codata & codata_2022_source
        h_j_s = codata("Planck constant").value
        hbar_j_s = h_j_s / (two * mp.pi)
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        hbar_ev_s = hbar_j_s / e_c
        hbar_c_mev_fm = (hbar_ev_s * mp.mpf("1e-6")) * (c_m_s * mp.mpf("1e15"))
        c_fm_s = c_m_s * mp.mpf("1e15")

        m_e_mev = +mp.mpf(str(M_E_MEV))
        m_p_mev = +mp.mpf(str(M_P_MEV))
        u_mev = codata("atomic mass constant energy equivalent in mev").value
        m_pi_pm_mev = +mp.mpf(str(M_PI_PM_MEV_VALIDATION))

        alpha_q_inv = solve_form_c_alpha_inv(q0)
        alpha_q = one / alpha_q_inv

        r_pi_fm = hbar_c_mev_fm / m_pi_pm_mev
        l_bond_fm = (three / two) * r_pi_fm
        r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * l_bond_fm

        ame = load_ame2020(AME_JSON_PATH)

        def _me_mev(z: int, a: int) -> mp.mpf:
            return mp.mpf(ame[(z, a)]["mass_excess_keV"]) / thousand

        def _me_unc_mev(z: int, a: int) -> mp.mpf:
            return mp.mpf(ame[(z, a)]["mass_excess_unc_keV"]) / thousand

        def _bind_mev(z: int, a: int) -> mp.mpf:
            return mp.mpf(ame[(z, a)]["binding_energy_per_A_keV"]) * mp.mpf(a) / thousand

        # =====================================================================
        # ROW GROUP A — BBN Stability Gaps & Light-Ion Fusion Bond Topology
        # =====================================================================
        # A1: Mass-5 BBN gap (5He, 5Li vs 4He + N)
        tait_a5_excess = n_tait(5) - (n_tait(4) + n_tait(1))
        sn_5he_mev = _me_mev(2, 4) + _me_mev(0, 1) - _me_mev(2, 5)
        sn_5he_unc_mev = mp.sqrt(
            _me_unc_mev(2, 4) ** 2 + _me_unc_mev(0, 1) ** 2 + _me_unc_mev(2, 5) ** 2
        )
        sp_5li_mev = _me_mev(2, 4) + _me_mev(1, 1) - _me_mev(3, 5)
        sp_5li_unc_mev = mp.sqrt(
            _me_unc_mev(2, 4) ** 2 + _me_unc_mev(1, 1) ** 2 + _me_unc_mev(3, 5) ** 2
        )
        assert tait_a5_excess == 0
        assert sn_5he_mev < 0 and sp_5li_mev < 0

        # A2: Mass-8 BBN / triple-alpha bottleneck (8Be vs 2 4He)
        tait_a8_excess = n_tait(8) - (n_tait(4) + n_tait(4))
        q_alpha_8be_mev = _me_mev(4, 8) - two * _me_mev(2, 4)
        q_alpha_8be_unc_mev = mp.sqrt(
            _me_unc_mev(4, 8) ** 2 + (two * _me_unc_mev(2, 4)) ** 2
        )
        b_2alpha_8be_mev = -q_alpha_8be_mev  # negative => unbound by 91.84 keV
        assert tait_a8_excess == 0
        assert q_alpha_8be_mev > 0 and b_2alpha_8be_mev < 0

        # A3: Bound 6Li excess over 4He + d
        tait_a6_excess = n_tait(6) - (n_tait(4) + n_tait(2))
        chain_a6_excess = n_chain(6) - (n_chain(4) + n_chain(2))
        sd_6li_mev = _me_mev(2, 4) + _me_mev(1, 2) - _me_mev(3, 6)
        sd_6li_unc_mev = mp.sqrt(
            _me_unc_mev(2, 4) ** 2 + _me_unc_mev(1, 2) ** 2 + _me_unc_mev(3, 6) ** 2
        )
        assert tait_a6_excess == 2 and chain_a6_excess == 1
        assert sd_6li_mev > 0

        # A4: 12-reaction preregistered light-ion fusion sign scorecard
        reaction_rows: list[dict[str, object]] = []
        q_tait_fracs: list[Fraction] = []
        q_chain_fracs: list[Fraction] = []
        q_ame_list: list[mp.mpf] = []
        n_tait_exo_match = 0
        n_tait_false_pos = 0
        n_tait_zero_ties = 0
        n_chain_exo_match = 0

        for label, reac, prod in PREREGISTERED_FUSION_REACTIONS:
            qt = q_bonds(n_tait, reac, prod)
            qc = q_bonds(n_chain, reac, prod)
            q_ame = sum((_me_mev(z, a) for z, a in reac), mp.mpf(0)) - sum(
                (_me_mev(z, a) for z, a in prod), mp.mpf(0)
            )
            assert q_ame > 0  # all 12 standard fuel reactions are empirically exothermic
            if qt > 0:
                n_tait_exo_match += 1
            elif qt == 0:
                n_tait_zero_ties += 1
            else:
                n_tait_false_pos += 1
            if qc > 0:
                n_chain_exo_match += 1

            q_tait_fracs.append(Fraction(qt))
            q_chain_fracs.append(Fraction(qc))
            q_ame_list.append(q_ame)
            reaction_rows.append(
                {
                    "reaction": label,
                    "Q_chain_bonds": qc,
                    "Q_tait_bonds": qt,
                    "Q_AME2020_MeV": fmt(q_ame, dps=OUT_DPS),
                }
            )

        rho_spearman_tait = spearman_mp(q_tait_fracs, q_ame_list)
        rho_spearman_chain = spearman_mp(q_chain_fracs, q_ame_list)
        assert n_tait_exo_match == 9 and n_tait_zero_ties == 3 and n_tait_false_pos == 0
        assert n_chain_exo_match == 2

        # A5: d + d mirror branch splitting Q(d+d -> t+p) - Q(d+d -> 3He+n)
        q_dd_tp_ame = two * _me_mev(1, 2) - (_me_mev(1, 3) + _me_mev(1, 1))
        q_dd_he3n_ame = two * _me_mev(1, 2) - (_me_mev(2, 3) + _me_mev(0, 1))
        dq_dd_ame_mev = q_dd_tp_ame - q_dd_he3n_ame
        dq_dd_ame_unc_mev = mp.sqrt(
            _me_unc_mev(1, 3) ** 2
            + _me_unc_mev(1, 1) ** 2
            + _me_unc_mev(2, 3) ** 2
            + _me_unc_mev(0, 1) ** 2
        )
        # Also 3He+3He vs t+t mirror splitting (2 vs 0 internal pp pairs -> exact ratio 2)
        q_3he3he_ame = two * _me_mev(2, 3) - (_me_mev(2, 4) + two * _me_mev(1, 1))
        q_tt_ame = two * _me_mev(1, 3) - (_me_mev(2, 4) + two * _me_mev(0, 1))
        dq_33_ame_mev = q_3he3he_ame - q_tt_ame
        mirror_33_over_dd_ame = dq_33_ame_mev / dq_dd_ame_mev

        # Zero-fit QOU electrostatic evaluations of the single internal pp pair in 3He:
        # (i) FCC uniform-sphere nuclear radius R(3He) = r0_FCC * 3^{1/3}. The uniform-sphere law
        # E_C = (3/5) Z(Z-1) alpha hbar c / R is Z(Z-1)/2 pairs at 6/(5R) each, so the one pp pair of
        # 3He (Z = 2) carries (6/5) alpha hbar c / R. Corrected 2026-12-04 from (3/5), which is half
        # the pair (conj:uniform-sphere-fcc-charge; Lean UniformSphereFccCharge.he3).
        r_3he_fcc_fm = r0_fcc_fm * mp.cbrt(three)
        dq_dd_qou_fcc_mev = (two * three / five) * alpha_q * hbar_c_mev_fm / r_3he_fcc_fm
        dq_dd_fcc_rel_err = (dq_dd_qou_fcc_mev - dq_dd_ame_mev) / dq_dd_ame_mev
        dq_dd_fcc_pull = (dq_dd_qou_fcc_mev - dq_dd_ame_mev) / dq_dd_ame_unc_mev

        # (ii) Pion-Compton single-pair radius R = r_pi * 3^{1/3}: one pair, E_C = (6/5) alpha_FormB hbar*c / (r_pi * 3^{1/3})
        r_3he_rpi_fm = r_pi_fm * mp.cbrt(three)
        dq_dd_qou_rpi_pair_mev = (two * three / five) * alpha_q * hbar_c_mev_fm / r_3he_rpi_fm

        # (iii) Cross-check existing repo witnesses (`charge-coulomb-tn3he-derived` & `mirror-nuclei`)
        cc_data = json.loads(
            CHARGE_COULOMB_WITNESS.read_text(encoding="utf-8"), parse_float=str
        )["data"]
        mn_data = json.loads(
            MIRROR_COULOMB_WITNESS.read_text(encoding="utf-8"), parse_float=str
        )["data"]
        dq_dd_topological_mev = mp.mpf(cc_data["derived_coulomb_dHe_MeV"])
        mn_a3 = [p for p in mn_data["mirror_pairs"] if int(p["A"]) == 3][0]
        dq_dd_mirror_sphere_mev = mp.mpf(mn_a3["coulomb_canonical"])

        assert dq_dd_qou_fcc_mev > 0 and abs(mirror_33_over_dd_ame - two) < mp.mpf("1e-70")

        # =====================================================================
        # ROW GROUP B — Sub-Saddle Rebound, NN Scattering, Polarizability & 8Be Width
        # =====================================================================
        cushion = proton_tait_cushion_invariants(q0)
        gamma_gyrator = (one + one / q0) / two
        gamma_gyrator_sq = gamma_gyrator * gamma_gyrator

        # B6 & B7: Nijmegen / PDG NN scattering benchmarks (comparison targets only)
        # Source: Dumbrajs et al., Nucl. Phys. B 216 (1983) 277; Stoks et al., Phys. Rev. C 48 (1993) 792; PDG 2024.
        a_triplet_np_exp_fm = mp.mpf("5.419")
        a_triplet_np_unc_fm = mp.mpf("0.007")
        a_singlet_np_exp_fm = mp.mpf("-23.740")
        a_singlet_np_unc_fm = mp.mpf("0.020")
        elab_1s0_zero_mev = mp.mpf("250")
        rc_1s0_hardcore_fm = mp.mpf("0.45")

        # B8: PDG 2024 / Hagelstein-Miskimen-Pascalutsa (Prog. Part. Nucl. Phys. 88 (2016) 29,
        # held at library/arxiv-1506.06747v3) proton static dipole polarizabilities [10^{-4} fm^3]
        alpha_e_proton_exp_1e4fm3 = mp.mpf("11.2")
        alpha_e_proton_unc_1e4fm3 = mp.mpf("0.4")
        beta_m_proton_exp_1e4fm3 = mp.mpf("2.5")
        beta_m_proton_unc_1e4fm3 = mp.mpf("0.4")

        # B9: Zero-parameter 8Be -> 2 alpha Gamow-Gurney-Condon WKB resonance width at 80 dps
        # Daughter is alpha (Z_d = 2, A_d = 4) + projectile alpha (Z_alpha = 2, A_alpha = 4)
        m_alpha_nuc_mev = four * u_mev + _me_mev(2, 4) - two * m_e_mev
        mu_alpha_alpha_mev = m_alpha_nuc_mev / two
        r_touch_8be_fm = r0_fcc_fm * (mp.cbrt(four) + mp.cbrt(four))
        # Z_1 * Z_2 = 2 * 2 = 4 -> R_turn = 4 * alpha_q * hbar*c / Q_alpha
        r_turn_8be_fm = four * alpha_q * hbar_c_mev_fm / q_alpha_8be_mev
        x_8be = r_touch_8be_fm / r_turn_8be_fm
        assert mp.mpf(0) < x_8be < one
        g_8be = (
            (mp.sqrt(two * mu_alpha_alpha_mev * q_alpha_8be_mev) / hbar_c_mev_fm)
            * r_turn_8be_fm
            * (mp.acos(mp.sqrt(x_8be)) - mp.sqrt(x_8be * (one - x_8be)))
        )
        two_g_8be = two * g_8be
        v_rel_8be_fm_s = mp.sqrt(two * q_alpha_8be_mev / mu_alpha_alpha_mev) * c_fm_s
        nu_assault_8be_hz = v_rel_8be_fm_s / (two * r_touch_8be_fm)
        t_half_8be_wkb_s = (mp.log(two) / nu_assault_8be_hz) * mp.exp(two_g_8be)
        gamma_8be_wkb_ev = hbar_ev_s * mp.log(two) / t_half_8be_wkb_s

        # NUBASE2020 (Kondev et al., Chinese Phys. C 45, 030001 (2021)):
        # Gamma_exp(8Be g.s.) = 5.57 +/- 0.25 eV (equivalently T_{1/2} = 81.9 +/- 3.7 as)
        gamma_8be_exp_ev = mp.mpf("5.57")
        gamma_8be_unc_ev = mp.mpf("0.25")
        t_half_8be_exp_s = mp.mpf("81.9e-18")
        gamma_8be_rel_err = (gamma_8be_wkb_ev - gamma_8be_exp_ev) / gamma_8be_exp_ev
        gamma_8be_dex_err = mp.log10(gamma_8be_wkb_ev / gamma_8be_exp_ev)
        gamma_8be_pull = (gamma_8be_wkb_ev - gamma_8be_exp_ev) / gamma_8be_unc_ev
        s_alpha_8be_emp = gamma_8be_exp_ev / gamma_8be_wkb_ev

        # Cross-check against alpha_decay_n126_qalpha_probe.witness.json 8Be half-life (loaded from witness, zero literal copy)
        ad_data = json.loads(
            ALPHA_DECAY_WITNESS.read_text(encoding="utf-8"), parse_float=str
        )["data"]
        ad_8be = [
            e
            for e in ad_data["part_a_baseline_gamow_emitters"]["emitters"]
            if e["nuclide"] == "8Be"
        ][0]
        assert abs(t_half_8be_wkb_s - mp.mpf(ad_8be["T_half_WKB_s"])) < mp.mpf("1e-28")

        # =====================================================================
        # ROW GROUP C — Quantum Network Loop Rerouting, Deconfinement & Cartan Projection
        # =====================================================================
        # C10: Cycle-rank beta_1(K_A) = (0, 1, 3) & [2]_q^{beta_1} vs Cushion ceiling & AME2020
        beta1_k2, beta1_k3, beta1_k4 = 0, 1, 3
        tl_loop_k2 = two_q0 ** beta1_k2
        tl_loop_k3 = two_q0 ** beta1_k3
        tl_loop_k4 = two_q0 ** beta1_k4
        tl_k4_additive_bound = one + three * (two_q0 - one)

        b_2h_ame = _bind_mev(1, 2)
        b_3h_ame = _bind_mev(1, 3)
        b_3he_ame = _bind_mev(2, 3)
        b_4he_ame = _bind_mev(2, 4)
        ratio_b3h_b2 = b_3h_ame / b_2h_ame
        ratio_b3he_b2 = b_3he_ame / b_2h_ame
        ratio_b4_b2 = b_4he_ame / b_2h_ame

        assert tl_loop_k3 > two and tl_loop_k4 > mp.mpf(8) and tl_loop_k4 > tl_k4_additive_bound
        assert ratio_b3h_b2 > two and ratio_b4_b2 > three  # exceeds passive 1-port Kirchhoff ceiling!

        # C11: High-q nucleon Reading-3 deconfinement edge q_N (h^2 = sqrt(3) - 1) vs universal electron
        # For V^3 in H_3(q), chi_{(2,1)}(V^3) = 2 T_3(-(1 + h^2)/2) = -(1 + h^2)((1 + h^2)^2 - 3)?
        # Wait: let's verify T_3(x) = 4 x^3 - 3 x with x = -(1 + h^2)/2!
        # 2 * T_3(-(1 + h^2)/2) = 2 * (4 * (-(1+h^2)^3 / 8) - 3 * (-(1+h^2)/2))
        #                       = -(1 + h^2)^3 + 3*(1 + h^2) = (1 + h^2)*(3 - (1 + h^2)^2)!
        # So chi_{(2,1)}(V^3) >= 0 <=> (1 + h^2)^2 <= 3 <=> 1 + h^2 <= sqrt(3) <=> h^2 <= sqrt(3) - 1!
        h_n_sq = mp.sqrt(three) - one
        h_n = mp.sqrt(h_n_sq)
        q_n_deconf = (h_n + mp.sqrt(h_n_sq + four)) / two

        # Bonded 2-nucleon pair dissociation edge (3,3,m) in H_6 (`nucleon_pair_edge_exact_probe.py`):
        # exact algebraic threshold x_D = h_D^2 = (sqrt(19) - 3) / 2 < sqrt(3) - 1
        h_d_sq = (mp.sqrt(mp.mpf(19)) - three) / two
        h_d = mp.sqrt(h_d_sq)
        q_d_pair_deconf = (h_d + mp.sqrt(h_d_sq + four)) / two
        assert q0 < q_d_pair_deconf < q_n_deconf

        # Verify exact Chebyshev vanishing at q_N and positivity at q_0:
        chi21_v3_at_q0 = (one + h0 * h0) * (three - (one + h0 * h0) ** 2)
        chi21_v3_at_qn = (one + h_n * h_n) * (three - (one + h_n * h_n) ** 2)
        assert chi21_v3_at_q0 > mp.mpf(1)
        assert abs(chi21_v3_at_qn) < mp.mpf(10) ** (-75)

        # Electron braid Delta_3 = sigma_0 sigma_1 sigma_0 in B_3:
        # In the 2D (2,1) block of H_3(q), eigenvalues of sigma_0, sigma_1 give tr(sigma_0 sigma_1 sigma_0) = 0 for ALL q!
        # Verify directly from 2x2 representation: sigma_0 = diag(q, -q^{-1}),
        # sigma_1 in (2,1) has diagonal entries (-q^{-1}+q-q/(q^2+1))... wait: trace(Delta_3) in (2,1):
        # On H_3, sigma_0 + sigma_0^{-1} -> h, and Delta_3^2 = (sigma_0 sigma_1 sigma_0)^2 acts on (2,1) as scalar q^2 * q^{-2} = 1
        # with eigenvalues +q and -q? Even simpler: in Hoefsmit / Wenzl (2,1) basis:
        # sigma_0 = [[q, 0], [0, -1/q]], sigma_1 = [[-1/(q*(q^2+1)) + ..., ...]]:
        # Specifically, e_0 = q - sigma_0 = [[0, 0], [0, q + 1/q]], e_1 = (1/[2]_q) [[...]] with e_0 e_1 e_0 = e_0:
        # Let d = q + 1/q: e_0 = [[0, 0], [0, d]], e_1 = [[d - 1/d, sqrt(d^2 - 1)/d * d?]]:
        # Check: if P_0 = [[0,0],[0,1]], P_1 = [[3/4, ...]] generalized to [2]_q = d:
        # P_1 = [[1 - 1/d^2, sqrt(d^2 - 1)/d^2], [sqrt(d^2 - 1)/d^2, 1/d^2]] satisfies P_1^2 = P_1, tr(P_1) = 1, P_0 P_1 P_0 = (1/d^2) P_0!
        # Then e_0 = d P_0, e_1 = d P_1 => e_0^2 = d e_0, e_1^2 = d e_1, e_0 e_1 e_0 = e_0!
        # And sigma_i = q I - e_i =>
        # sigma_0 = [[q, 0], [0, -1/q]],
        # sigma_1 = [[q - d + 1/d, -sqrt(d^2 - 1)/d], [-sqrt(d^2 - 1)/d, q - 1/d]].
        # Compute tr(sigma_0 * sigma_1 * sigma_0) = q^2 * (q - d + 1/d) + (1/q^2) * (q - 1/d)!
        # Substitute d = q + 1/q => q - d = -1/q:
        # q^2 * (-1/q + 1/(q + 1/q)) + (1/q^2) * (q - 1/(q + 1/q))
        # = -q + q^3/(q^2 + 1) + 1/q - 1/(q*(q^2 + 1))
        # = -(q^2 - 1)/q + (q^4 - 1)/(q*(q^2 + 1))
        # = -(q^2 - 1)/q + (q^2 - 1)*(q^2 + 1)/(q*(q^2 + 1)) = 0 IDENTICALLY FOR EVERY q!
        chi21_electron_q0 = (
            (q0 ** 2) * (-one / q0 + one / two_q0)
            + (one / (q0 ** 2)) * (q0 - one / two_q0)
        )
        chi21_electron_qn = (
            (q_n_deconf ** 2) * (-one / q_n_deconf + one / (q_n_deconf + one / q_n_deconf))
            + (one / (q_n_deconf ** 2)) * (q_n_deconf - one / (q_n_deconf + one / q_n_deconf))
        )
        assert abs(chi21_electron_q0) < mp.mpf(10) ** (-78)
        assert abs(chi21_electron_qn) < mp.mpf(10) ** (-78)

        # Low-q golden-ratio elliptic-fiber QGP threshold q_gold = phi^{-2} = (3 - sqrt(5))/2
        phi_golden = (one + mp.sqrt(five)) / two
        q_gold = one / (phi_golden * phi_golden)
        qgp_margin_ratio = (q0 - q_gold) / q0

        # C12: Electroweak Cartan-weight network projection sin^2(theta_W)
        # Unification post-tau module trace boundary value: Tr(T_3^2) / Tr(Q^2) = 3/8 = 0.375
        sin2_tw_tree = three / mp.mpf(8)
        # PDG 2024 MS-bar effective weak mixing angle at M_Z: 0.23129 +/- 0.00004
        sin2_tw_mz_pdg = mp.mpf(_NI.str("SIN2_THETA_W_MSBAR_PDG2024"))
        sin2_tw_mz_unc = mp.mpf("0.00004")
        sin2_tw_rg_shift = sin2_tw_tree - sin2_tw_mz_pdg

        wb = WitnessBuilder(
            Path(__file__).stem,
            engine="mpmath",
            output_dir=Path(__file__).resolve().parent,
        )
        wb.set_description(
            "80-dps (60-dps serialized) upstream scorecard witness for Section 3.7 of ACCURACY.md: "
            "Row Group A (BBN mass-5 & mass-8 stability gaps, bound 6Li excess, 12-reaction light-ion "
            "fusion sign scorecard, and d+d mirror branch splitting), Row Group B (NN triplet/singlet "
            "scattering-length sign dichotomy, 1S0 attraction-to-rebound crossover, proton electric & "
            "magnetic polarizability compliance/gyrator positivity, and zero-parameter 8Be -> 2alpha "
            "Gamow WKB resonance width), and Row Group C (K_2/K_3/K_4 cycle-rank loop amplification vs "
            "passive Kirchhoff cushion ceiling, high-q nucleon deconfinement edge q_N vs universal "
            "electron stability, and electroweak Cartan projection)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("ln_q0", fmt(ln_q, dps=OUT_DPS))
        wb.add_parameter("h_q0", fmt(h0, dps=OUT_DPS))
        wb.add_parameter("hbar_q0", fmt(hbar_q0, dps=OUT_DPS))
        wb.add_parameter("two_q0", fmt(two_q0, dps=OUT_DPS))
        wb.add_parameter("markov_z_q0", fmt(z_markov, dps=OUT_DPS))
        wb.add_parameter("alpha_EM_inv_FormC", fmt(alpha_q_inv, dps=OUT_DPS))
        wb.add_parameter("hbar_c_MeV_fm", fmt(hbar_c_mev_fm, dps=OUT_DPS))
        wb.add_parameter("r_pi_fm", fmt(r_pi_fm, dps=OUT_DPS))
        wb.add_parameter("r0_FCC_fm", fmt(r0_fcc_fm, dps=OUT_DPS))

        wb.add_data(
            "group_a_fusion_and_bbn_gaps",
            {
                "mass5_gap": {
                    "n_tait_5": n_tait(5),
                    "n_tait_4_plus_1": n_tait(4) + n_tait(1),
                    "excess_bonds_pred": tait_a5_excess,
                    "bound_predicted": False,
                    "Sn_5He_AME2020_MeV": fmt(sn_5he_mev, dps=OUT_DPS),
                    "Sn_5He_unc_MeV": fmt(sn_5he_unc_mev, dps=OUT_DPS),
                    "Sp_5Li_AME2020_MeV": fmt(sp_5li_mev, dps=OUT_DPS),
                    "Sp_5Li_unc_MeV": fmt(sp_5li_unc_mev, dps=OUT_DPS),
                    "lean_theorem": "ToricConicOpt.FusionResonance.tait_five_gap",
                },
                "mass8_gap": {
                    "n_tait_8": n_tait(8),
                    "n_tait_4_plus_4": n_tait(4) + n_tait(4),
                    "excess_bonds_pred": tait_a8_excess,
                    "bound_predicted": False,
                    "Q_alpha_8Be_AME2020_MeV": fmt(q_alpha_8be_mev, dps=OUT_DPS),
                    "Q_alpha_8Be_unc_MeV": fmt(q_alpha_8be_unc_mev, dps=OUT_DPS),
                    "B_minus_2Balpha_MeV": fmt(b_2alpha_8be_mev, dps=OUT_DPS),
                    "lean_theorem": "ToricConicOpt.FusionResonance.tait_eight_gap",
                },
                "li6_excess": {
                    "n_tait_6": n_tait(6),
                    "n_tait_4_plus_2": n_tait(4) + n_tait(2),
                    "excess_bonds_tait": tait_a6_excess,
                    "excess_bonds_chain": chain_a6_excess,
                    "bound_predicted": True,
                    "Sd_6Li_AME2020_MeV": fmt(sd_6li_mev, dps=OUT_DPS),
                    "Sd_6Li_unc_MeV": fmt(sd_6li_unc_mev, dps=OUT_DPS),
                    "lean_theorem": "ToricConicOpt.FusionResonance.tait_six",
                },
                "twelve_fuel_reactions": {
                    "n_reactions": len(PREREGISTERED_FUSION_REACTIONS),
                    "tait_exothermic_matches": n_tait_exo_match,
                    "tait_zero_ties_on_saturated": n_tait_zero_ties,
                    "tait_false_positives": n_tait_false_pos,
                    "chain_exothermic_matches": n_chain_exo_match,
                    "spearman_tait_vs_AME": fmt(rho_spearman_tait, dps=OUT_DPS),
                    "spearman_chain_vs_AME": fmt(rho_spearman_chain, dps=OUT_DPS),
                    "reactions": reaction_rows,
                    "lean_theorem": "ToricConicOpt.FusionResonance.taitQ_table",
                },
                "dd_mirror_branch_splitting": {
                    "Q_dd_to_tp_AME2020_MeV": fmt(q_dd_tp_ame, dps=OUT_DPS),
                    "Q_dd_to_3He_n_AME2020_MeV": fmt(q_dd_he3n_ame, dps=OUT_DPS),
                    "delta_Q_dd_AME2020_MeV": fmt(dq_dd_ame_mev, dps=OUT_DPS),
                    "delta_Q_dd_AME2020_unc_MeV": fmt(dq_dd_ame_unc_mev, dps=OUT_DPS),
                    "R_3He_FCC_fm": fmt(r_3he_fcc_fm, dps=OUT_DPS),
                    "delta_Q_dd_QOU_FCC_MeV": fmt(dq_dd_qou_fcc_mev, dps=OUT_DPS),
                    "delta_Q_dd_FCC_rel_err": fmt(dq_dd_fcc_rel_err, dps=OUT_DPS),
                    "delta_Q_dd_FCC_pull_sigma": fmt(dq_dd_fcc_pull, dps=OUT_DPS),
                    "delta_Q_dd_QOU_rpi_pair_MeV": fmt(dq_dd_qou_rpi_pair_mev, dps=OUT_DPS),
                    "delta_Q_dd_topological_tanh_MeV": fmt(dq_dd_topological_mev, dps=OUT_DPS),
                    "delta_Q_dd_mirror_sphere_MeV": fmt(dq_dd_mirror_sphere_mev, dps=OUT_DPS),
                    "mirror_ratio_3He3He_tt_over_dd_pred": "2",
                    "mirror_ratio_3He3He_tt_over_dd_AME": fmt(mirror_33_over_dd_ame, dps=OUT_DPS),
                    "lean_theorem": "ToricConicOpt.FusionResonance.gap_branch_symm",
                },
            },
        )

        wb.add_data(
            "group_b_rebound_scattering_polarizability_and_8be_width",
            {
                "proton_3strand_cushion": {
                    "R_0": fmt(cushion["R_0"], dps=OUT_DPS),
                    "alpha_SM": fmt(cushion["alpha_SM"], dps=OUT_DPS),
                    "beta_SM": fmt(cushion["beta_SM"], dps=OUT_DPS),
                    "D_inf_ceiling": fmt(cushion["D_inf"], dps=OUT_DPS),
                },
                "nn_scattering_length_dichotomy": {
                    "triplet_3S1_sign_pred": "+1 (confined H_6 bridge-rewrite bound state)",
                    "singlet_1S0_sign_pred": "-1 (Pauli-blocked sub-saddle virtual state)",
                    "a_t_np_exp_fm": fmt(a_triplet_np_exp_fm, dps=OUT_DPS),
                    "a_t_np_unc_fm": fmt(a_triplet_np_unc_fm, dps=OUT_DPS),
                    "a_s_np_exp_fm": fmt(a_singlet_np_exp_fm, dps=OUT_DPS),
                    "a_s_np_unc_fm": fmt(a_singlet_np_unc_fm, dps=OUT_DPS),
                    "exp_source": "Nijmegen PWA / PDG 2024 (Dumbrajs et al. Nucl. Phys. B 216, 277)",
                    "lean_theorem": "ToricConicOpt.ElectricalCollisionSaddle.rebound_force_scalar_mode",
                },
                "nn_1s0_rebound_crossover": {
                    "grazing_slope_U_prime_0": fmt(-cushion["alpha_SM"], dps=OUT_DPS),
                    "grazing_sign_pred": "attractive (U'_eff(0) < 0, delta > 0)",
                    "core_sign_pred": "repulsive (F_rebound(y) > 0 for y > kappa*alpha/rho, delta < 0)",
                    "Elab_crossover_exp_MeV": fmt(elab_1s0_zero_mev, dps=OUT_DPS),
                    "r_c_hardcore_exp_fm": fmt(rc_1s0_hardcore_fm, dps=OUT_DPS),
                    "exp_source": "Nijmegen PWA Stoks et al. Phys. Rev. C 48 (1993) 792",
                    "lean_theorem": "QOU.MassTheory.MTower.Cushion.resolvent_convex",
                },
                "proton_polarizabilities": {
                    "electric_compliance_minus_R_prime_0": fmt(cushion["alpha_SM"], dps=OUT_DPS),
                    "gyrator_modulus_gamma_q0": fmt(gamma_gyrator, dps=OUT_DPS),
                    "inductance_factor_gamma_sq_q0": fmt(gamma_gyrator_sq, dps=OUT_DPS),
                    "alpha_E_proton_exp_1e4_fm3": fmt(alpha_e_proton_exp_1e4fm3, dps=OUT_DPS),
                    "alpha_E_proton_unc_1e4_fm3": fmt(alpha_e_proton_unc_1e4fm3, dps=OUT_DPS),
                    "beta_M_proton_exp_1e4_fm3": fmt(beta_m_proton_exp_1e4fm3, dps=OUT_DPS),
                    "beta_M_proton_unc_1e4_fm3": fmt(beta_m_proton_unc_1e4fm3, dps=OUT_DPS),
                    "exp_source": "PDG 2024; Hagelstein-Miskimen-Pascalutsa PPNP 88 (2016) 29 (library/arxiv-1506.06747v3)",
                    "lean_theorem": "QOU.Core.Suq2NetworkElectrodynamics.emergent_inductance_pos",
                },
                "be8_quasibound_resonance_width": {
                    "Q_alpha_AME2020_MeV": fmt(q_alpha_8be_mev, dps=OUT_DPS),
                    "R_touch_FCC_fm": fmt(r_touch_8be_fm, dps=OUT_DPS),
                    "R_turn_fm": fmt(r_turn_8be_fm, dps=OUT_DPS),
                    "two_G_WKB": fmt(two_g_8be, dps=OUT_DPS),
                    "T_half_WKB_s": fmt(t_half_8be_wkb_s, dps=OUT_DPS),
                    "T_half_exp_NUBASE2020_s": fmt(t_half_8be_exp_s, dps=OUT_DPS),
                    "Gamma_WKB_eV": fmt(gamma_8be_wkb_ev, dps=OUT_DPS),
                    "Gamma_exp_NUBASE2020_eV": fmt(gamma_8be_exp_ev, dps=OUT_DPS),
                    "Gamma_unc_NUBASE2020_eV": fmt(gamma_8be_unc_ev, dps=OUT_DPS),
                    "Gamma_rel_err": fmt(gamma_8be_rel_err, dps=OUT_DPS),
                    "log10_Gamma_WKB_over_exp_dex": fmt(gamma_8be_dex_err, dps=OUT_DPS),
                    "Gamma_pull_sigma": fmt(gamma_8be_pull, dps=OUT_DPS),
                    "empirical_2alpha_preformation_ratio": fmt(s_alpha_8be_emp, dps=OUT_DPS),
                    "exp_source": "NUBASE2020 (Kondev et al. Chinese Phys. C 45, 030001 (2021))",
                },
            },
        )

        wb.add_data(
            "group_c_network_loops_deconfinement_and_cartan",
            {
                "cycle_rank_super_pairwise_ratios": {
                    "beta1_K2_K3_K4": [beta1_k2, beta1_k3, beta1_k4],
                    "cushion_oneport_ceiling_K3_K4": ["2", "3"],
                    "cushion_twoport_ceiling_K3_K4": ["3/2", "2"],
                    "tl_loop_weight_K2": fmt(tl_loop_k2, dps=OUT_DPS),
                    "tl_loop_weight_K3": fmt(tl_loop_k3, dps=OUT_DPS),
                    "tl_loop_weight_K4": fmt(tl_loop_k4, dps=OUT_DPS),
                    "tl_K4_additive_3loop_bound": fmt(tl_k4_additive_bound, dps=OUT_DPS),
                    "B3H_over_B2_AME2020": fmt(ratio_b3h_b2, dps=OUT_DPS),
                    "B3He_over_B2_AME2020": fmt(ratio_b3he_b2, dps=OUT_DPS),
                    "B4He_over_B2_AME2020": fmt(ratio_b4_b2, dps=OUT_DPS),
                    "lean_theorems": [
                        "QOU.MassTheory.MTower.Cushion.cushion_oneport_nogo",
                        "QOU.Core.Suq2NetworkElectrodynamics.skein_cycle_weight_super_additive",
                    ],
                },
                "deconfinement_regimes": {
                    "h_N_sq_exact": fmt(h_n_sq, dps=OUT_DPS),
                    "h_N_exact": fmt(h_n, dps=OUT_DPS),
                    "q_N_nucleon_deconfinement_exact": fmt(q_n_deconf, dps=OUT_DPS),
                    "h_D_sq_pair_exact": fmt(h_d_sq, dps=OUT_DPS),
                    "q_D_bonded_pair_dissociation_exact": fmt(q_d_pair_deconf, dps=OUT_DPS),
                    "chi21_V3_at_q0": fmt(chi21_v3_at_q0, dps=OUT_DPS),
                    "chi21_V3_at_qN_residual": fmt(abs(chi21_v3_at_qn), dps=15),
                    "electron_Delta3_chi21_all_q": "0",
                    "q_gold_elliptic_QGP_threshold": fmt(q_gold, dps=OUT_DPS),
                    "qgp_stability_margin_q0": fmt(qgp_margin_ratio, dps=OUT_DPS),
                },
                "electroweak_cartan_projection": {
                    "sin2_theta_W_unification_pred": fmt(sin2_tw_tree, dps=OUT_DPS),
                    "sin2_theta_W_MZ_PDG2024": fmt(sin2_tw_mz_pdg, dps=OUT_DPS),
                    "sin2_theta_W_MZ_unc": fmt(sin2_tw_mz_unc, dps=OUT_DPS),
                    "rg_running_shift_to_MZ": fmt(sin2_tw_rg_shift, dps=OUT_DPS),
                    "lean_theorem": "QOU.Core.Suq2NetworkElectrodynamics.suq2_intertwiner_implies_kirchhoff",
                },
            },
        )

        wb.add_assertion(
            "bbn_mass5_and_mass8_tait_excess_zero_matches_unbound",
            computed=str(int(tait_a5_excess == 0 and tait_a8_excess == 0 and sn_5he_mev < 0 and sp_5li_mev < 0 and q_alpha_8be_mev > 0)),
            expected="1",
            tolerance="0",
            source="ToricConicOpt.FusionResonance.{tait_five_gap, tait_eight_gap} vs AME2020",
        )
        wb.add_assertion(
            "preregistered_12_fuel_reactions_9_of_12_exothermic_zero_false_positives",
            computed=f"{n_tait_exo_match}/{len(PREREGISTERED_FUSION_REACTIONS)}",
            expected="9/12",
            tolerance="0",
            source="ToricConicOpt.FusionResonance.taitQ_table vs AME2020",
        )
        wb.add_assertion(
            "dd_mirror_split_positive_and_33_to_dd_ratio_exact_two",
            computed=fmt(mirror_33_over_dd_ame, dps=30),
            expected="2",
            tolerance="1e-25",
            source="Isobaric Coulomb pp-pair mirror splitting (1 vs 2 internal pp pairs)",
        )
        wb.add_assertion(
            "proton_cushion_compliance_bounded_and_gyrator_inductance_positive",
            computed=str(int(mp.mpf(0) < cushion["D_inf"] < cushion["R_0"] and gamma_gyrator_sq > mp.mpf("0.9"))),
            expected="1",
            tolerance="0",
            source="Cushion.resolvent_convex & Suq2NetworkElectrodynamics.emergent_inductance_pos",
        )
        wb.add_assertion(
            "nucleon_deconfinement_edge_chi21_vanishes_and_electron_universal_zero",
            computed=fmt(abs(chi21_v3_at_qn) + abs(chi21_electron_q0), dps=15),
            expected="0",
            tolerance="1e-70",
            source="chi_(2,1)(V^3; q_N) = 0 at h^2 = sqrt(3)-1 and chi_(2,1)(Delta_3; q) = 0 for all q",
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"PASS collision_and_network_predictions_scorecard -> {out_path}")
        print(f"  q0          = {fmt(q0, dps=25)}, ln(q0) = {fmt(ln_q, dps=20)}")
        print(f"  A1 5He/5Li  = {fmt(sn_5he_mev, dps=6)} / {fmt(sp_5li_mev, dps=6)} MeV (pred: 0 excess -> unbound)")
        print(f"  A2 8Be Q_a  = +{fmt(q_alpha_8be_mev, dps=6)} MeV (pred: 0 excess -> unbound)")
        print(f"  A3 6Li S_d  = +{fmt(sd_6li_mev, dps=6)} MeV (pred: +2 excess bonds)")
        print(f"  A4 12-rxn   = {n_tait_exo_match}/12 exo, Spearman = {fmt(rho_spearman_tait, dps=6)}")
        print(f"  A5 dd split = +{fmt(dq_dd_qou_fcc_mev, dps=6)} MeV (QOU FCC) vs +{fmt(dq_dd_ame_mev, dps=6)} MeV (AME)")
        print(f"  B8 cushion  = R(0)={fmt(cushion['R_0'], dps=8)}, -R'(0)={fmt(cushion['alpha_SM'], dps=8)}, gamma^2={fmt(gamma_gyrator_sq, dps=8)}")
        print(f"  B9 8Be Gam  = {fmt(gamma_8be_wkb_ev, dps=6)} eV vs {fmt(gamma_8be_exp_ev, dps=4)} eV ({fmt(gamma_8be_dex_err, dps=4)} dex)")
        print(f"  C10 [2]_q^3 = {fmt(tl_loop_k4, dps=8)} > 8 (AME B4/B2 = {fmt(ratio_b4_b2, dps=6)})")
        print(f"  C11 q_N     = {fmt(q_n_deconf, dps=12)}, q_gold = {fmt(q_gold, dps=12)}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
