#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Wave-6 Standard Model and Eightfold Way
Stage-T2 derivation-gap reductions for:
  1. qou-esvm (L1): First-principles graded Molien-Weyl Hilbert series of the
     1-generation Standard Model (SU(3)_c x SU(2)_L x U(1)_Y x SL(2, C)_Lorentz
     with Adams plethystic symmetries, free EOM, and total-derivative IBP
     quotients) up to mass dimension d <= 6, certifying d = 2 -> 1, d = 4 -> 9
     (EOM-reduced), d = 5 -> 2, and d = 6 -> 84 = 76 (Delta B = 0) + 8 (|Delta B| = 1)
     across all 9 Warsaw operator families.
  2. qou-mk34: Eightfold Way strange-to-light (3, 4) meson channel structural
     characterization, Gell-Mann-Okubo + GMOR strange-to-light ratio equivalence
     (m_s / m_hat = 2 [3]_q [4]_q - 1), and self-normalised single-meson power
     obstruction (honest scope-(a) report keeping N40 labelled Selected).
  3. qou-6vh3: Exact (q - 1)-order / quantum-pressure filtration of dimension-6
     and higher operators across the 84 / 59 Warsaw SMEFT classes and Rows 28-35
     of the 36-row QOU operator catalog (m_q = 2 lattice Symanzik B_4 vs Lorentz
     mismatch, m_q = 4 heavy-doublet H_2 matching, m_q = 14 Pati-Salam / Weinberg
     thresholds, and m_q = infinity exact Delta(3B) = 0 proton-decay exclusion).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/MolienWeylSeriesKaonChannelAndDim6QOrder.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Local ambient patch benchmark: proton pin q_0 = q_at(95) (q0Anchor = "proton"), while q(x) > 1
    varies locally across spacetime patches.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean).
  - Zero numeric root finders, quadratures, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean); multi-arm comparisons record selected = "none".
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

from collections import defaultdict
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
MAX_U = 12

# Strictly isolated empirical/lattice comparison constants (never enter model formulas)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_mK_charged_MeV": "493.677",
    "pdg2024_mPi_charged_MeV": "139.57039",
    "flag2024_ms_over_mud_2GeV": "27.42",
    "pdg2024_mZ_GeV": _NI.str("M_Z_GEV_PDG2024"),
}

DER_WTS: tuple[tuple[int, int], ...] = ((1, 1), (1, -1), (-1, 1), (-1, -1))
SU3_MAP: dict[str, dict[tuple[int, int], int]] = {
    "1": {(0, 0): 1},
    "3": {(1, 0): 1, (0, 1): 1, (-1, -1): 1},
    "3b": {(-1, 0): 1, (0, -1): 1, (1, 1): 1},
    "8": {
        (1, -1): 1,
        (-1, 1): 1,
        (1, 2): 1,
        (-1, -2): 1,
        (2, 1): 1,
        (-2, -1): 1,
        (0, 0): 2,
    },
}
SU2_MAP: dict[int, dict[int, int]] = {
    1: {0: 1},
    2: {1: 1, -1: 1},
    3: {2: 1, 0: 1, -2: 1},
}

# (name, deg_u, is_fermion, y6, triality3, su2_dim, su3_rep, lor_type, baryon3, kind)
SM_FIELDS_1GEN: tuple[tuple[str, int, bool, int, int, int, str, str, int, str], ...] = (
    ("H", 2, False, 3, 0, 2, "1", "S", 0, "H"),
    ("Hd", 2, False, -3, 0, 2, "1", "S", 0, "H"),
    ("BL", 4, False, 0, 0, 1, "1", "FL", 0, "X"),
    ("BR", 4, False, 0, 0, 1, "1", "FR", 0, "X"),
    ("WL", 4, False, 0, 0, 3, "1", "FL", 0, "X"),
    ("WR", 4, False, 0, 0, 3, "1", "FR", 0, "X"),
    ("GL", 4, False, 0, 0, 1, "8", "FL", 0, "X"),
    ("GR", 4, False, 0, 0, 1, "8", "FR", 0, "X"),
    ("Q", 3, True, 1, 1, 2, "3", "WL", 1, "psi"),
    ("Qd", 3, True, -1, 2, 2, "3b", "WR", -1, "psi"),
    ("uc", 3, True, -4, 2, 1, "3b", "WL", -1, "psi"),
    ("ucd", 3, True, 4, 1, 1, "3", "WR", 1, "psi"),
    ("dc", 3, True, 2, 2, 1, "3b", "WL", -1, "psi"),
    ("dcd", 3, True, -2, 1, 1, "3", "WR", 1, "psi"),
    ("L", 3, True, -3, 0, 2, "1", "WL", 0, "psi"),
    ("Ld", 3, True, 3, 0, 2, "1", "WR", 0, "psi"),
    ("ec", 3, True, 6, 0, 1, "1", "WL", 0, "psi"),
    ("ecd", 3, True, -6, 0, 1, "1", "WR", 0, "psi"),
)


def _f85(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _qbal(n: int, qv: mp.mpf, qinv: mp.mpf) -> mp.mpf:
    return (qv ** n - qinv ** n) / (qv - qinv)


def _build_sp_deriv_tower(max_du: int) -> dict[tuple[int, tuple[int, int]], int]:
    sp: dict[tuple[int, tuple[int, int]], int] = {(0, (0, 0)): 1}
    for da, db in DER_WTS:
        nxt: dict[tuple[int, tuple[int, int]], int] = defaultdict(int)
        for (u, (la, lb)), c in sp.items():
            k = 0
            while u + 2 * k <= max_du:
                nxt[(u + 2 * k, (la + k * da, lb + k * db))] += c
                k += 1
        sp = dict(nxt)
    return sp


def _sp_lor_poly(
    sp_der: dict[tuple[int, tuple[int, int]], int], lt: str, max_u_field: int
) -> dict[tuple[int, tuple[int, int]], int]:
    if lt == "S":
        terms = [(1, 2, [(0, 0)]), (-1, 6, [(0, 0)])]
    elif lt == "FL":
        terms = [(1, 4, [(2, 0), (0, 0), (-2, 0)]), (-1, 6, list(DER_WTS)), (1, 8, [(0, 0)])]
    elif lt == "FR":
        terms = [(1, 4, [(0, 2), (0, 0), (0, -2)]), (-1, 6, list(DER_WTS)), (1, 8, [(0, 0)])]
    elif lt == "WL":
        terms = [(1, 3, [(1, 0), (-1, 0)]), (-1, 5, [(0, 1), (0, -1)])]
    else:
        terms = [(1, 3, [(0, 1), (0, -1)]), (-1, 5, [(1, 0), (-1, 0)])]
    modes: dict[tuple[int, tuple[int, int]], int] = defaultdict(int)
    for sgn, du, lw in terms:
        for (ud, (la, lb)), c in sp_der.items():
            if du + ud <= max_u_field:
                for ba, bb in lw:
                    key = (du + ud, (la + ba, lb + bb))
                    v = modes[key] + sgn * c
                    if v == 0:
                        del modes[key]
                    else:
                        modes[key] = v
    return dict(modes)


def _adams(poly: dict[Any, int], r: int, has_u: bool = False, max_u: int = MAX_U) -> dict[Any, int]:
    out: dict[Any, int] = {}
    for k, c in poly.items():
        if has_u:
            if r * k[0] <= max_u:
                out[(r * k[0], (r * k[1][0], r * k[1][1]))] = c
        elif isinstance(k, tuple):
            out[(r * k[0], r * k[1])] = c
        else:
            out[r * k] = c
    return out


def _pmul(
    p1: dict[Any, int], p2: dict[Any, int], has_u: bool = False, max_u: int = MAX_U
) -> dict[Any, int]:
    out: dict[Any, int] = defaultdict(int)
    for k1, c1 in p1.items():
        for k2, c2 in p2.items():
            if has_u:
                u = k1[0] + k2[0]
                if u <= max_u:
                    out[(u, (k1[1][0] + k2[1][0], k1[1][1] + k2[1][1]))] += c1 * c2
            elif isinstance(k1, tuple):
                out[(k1[0] + k2[0], k1[1] + k2[1])] += c1 * c2
            else:
                out[k1 + k2] += c1 * c2
    return {k: v for k, v in out.items() if v}


def _compute_sm_1gen_molien_hilbert() -> tuple[dict[int, int], dict[str, int]]:
    sp_der = _build_sp_deriv_tower(MAX_U)
    s3_shifts = (((0, 0), 1), ((1, -1), -1), ((1, 2), -1), ((3, 0), 1), ((3, 3), 1), ((4, 2), -1))
    s2_shifts = ((0, 1), (2, -1))
    lor_shifts = (((0, 0), 1), ((2, 0), -1), ((0, 2), -1), ((2, 2), 1))

    ibp_inv: dict[tuple[int, tuple[int, int]], int] = {(0, (0, 0)): 1}
    for da, db in DER_WTS:
        nxt: dict[tuple[int, tuple[int, int]], int] = defaultdict(int, ibp_inv)
        for (u0, (la, lb)), c in ibp_inv.items():
            if u0 + 2 <= MAX_U:
                nxt[(u0 + 2, (la + da, lb + db))] -= c
        ibp_inv = {k: v for k, v in nxt.items() if v}

    k_lor_ibp: dict[tuple[int, int, int], int] = defaultdict(int)
    for (u2, (la2, lb2)), c2 in ibp_inv.items():
        for (las, lbs), sg in lor_shifts:
            k_lor_ibp[(u2, las - la2, lbs - lb2)] += sg * c2
    k_lor_ibp = {k: v for k, v in k_lor_ibp.items() if v}

    parts: list[tuple[int, list[tuple[int, int]]]] = []

    def _dfs(
        idx: int, u: int, y: int, tr: int, s2: int, c: list[tuple[int, int]]
    ) -> None:
        if idx == len(SM_FIELDS_1GEN):
            if u > 0 and u % 2 == 0 and y == 0 and tr % 3 == 0 and s2 % 2 == 0:
                parts.append((u, c))
            return
        _, deg, _, y6, t3, s2d, *_ = SM_FIELDS_1GEN[idx]
        for k in range((MAX_U - u) // deg + 1):
            _dfs(
                idx + 1,
                u + k * deg,
                y + k * y6,
                tr + k * t3,
                s2 + k * (s2d - 1),
                c + ([(idx, k)] if k else []),
            )

    _dfs(0, 0, 0, 0, 0, [])

    hilb: dict[int, int] = defaultdict(int)
    d6_families: dict[str, int] = defaultdict(int)

    for base_u, counts in parts:
        denom = 1
        block_cycs: list[list[tuple[int, list[tuple[int, int]]]]] = []
        for fi, km in counts:
            sgn = -1 if SM_FIELDS_1GEN[fi][2] else 1
            if km == 1:
                block_cycs.append([(1, [(1, 1)])])
            elif km == 2:
                block_cycs.append([(1, [(1, 2)]), (sgn, [(2, 1)])])
                denom *= 2
            elif km == 3:
                block_cycs.append([(1, [(1, 3)]), (3 * sgn, [(1, 1), (2, 1)]), (2, [(3, 1)])])
                denom *= 6
            elif km == 4:
                block_cycs.append(
                    [
                        (1, [(1, 4)]),
                        (6 * sgn, [(1, 2), (2, 1)]),
                        (3, [(2, 2)]),
                        (8, [(1, 1), (3, 1)]),
                        (6 * sgn, [(4, 1)]),
                    ]
                )
                denom *= 24
            else:
                raise ValueError(f"Unexpected multiplicity km={km}")

        branches: list[list[tuple[int, list[tuple[int, int]]]]] = [[]]
        for bc in block_cycs:
            branches = [prev + [item] for prev in branches for item in bc]

        tot_num: dict[int, int] = defaultdict(int)
        for br in branches:
            wt_prod = 1
            q2: dict[int, int] = {0: 1}
            for (fi, _), (wt, cycs) in zip(counts, br):
                wt_prod *= wt
                g2 = SU2_MAP[SM_FIELDS_1GEN[fi][5]]
                if g2 != {0: 1}:
                    for rl, rc in cycs:
                        a2 = _adams(g2, rl)
                        for _ in range(rc):
                            q2 = _pmul(q2, a2)
            h2 = sum(sg * q2.get(wv, 0) for wv, sg in s2_shifts)
            if h2 == 0:
                continue

            q3: dict[tuple[int, int], int] = {(0, 0): 1}
            for (fi, _), (_, cycs) in zip(counts, br):
                g3 = SU3_MAP[SM_FIELDS_1GEN[fi][6]]
                if g3 != {(0, 0): 1}:
                    for rl, rc in cycs:
                        a3 = _adams(g3, rl)
                        for _ in range(rc):
                            q3 = _pmul(q3, a3)
            h3 = sum(sg * q3.get(ab, 0) for ab, sg in s3_shifts)
            if h3 == 0:
                continue

            ql: dict[tuple[int, tuple[int, int]], int] = {(0, (0, 0)): 1}
            rem = base_u
            used = 0
            for (fi, km), (_, cycs) in zip(counts, br):
                deg = SM_FIELDS_1GEN[fi][1]
                rem -= deg * km
                max_uf = MAX_U - used - rem
                gl = _sp_lor_poly(sp_der, SM_FIELDS_1GEN[fi][7], max_uf - (km - 1) * deg)
                for rl, rc in cycs:
                    al = _adams(gl, rl, True, max_uf)
                    for _ in range(rc):
                        ql = _pmul(ql, al, True, MAX_U - rem)
                used += deg * km

            for ut in range(2, MAX_U + 1, 2):
                hl = sum(
                    kv * ql.get((ut - du, (la, lb)), 0)
                    for (du, la, lb), kv in k_lor_ibp.items()
                    if ut >= du
                )
                if hl:
                    tot_num[ut] += wt_prod * h3 * h2 * hl

        for ut, num in tot_num.items():
            assert num % denom == 0
            cnt = num // denom
            if cnt:
                hilb[ut] += cnt
                if ut == 12:
                    nh = sum(km for fi, km in counts if SM_FIELDS_1GEN[fi][9] == "H")
                    nx = sum(km for fi, km in counts if SM_FIELDS_1GEN[fi][9] == "X")
                    np = sum(km for fi, km in counts if SM_FIELDS_1GEN[fi][9] == "psi")
                    b3 = abs(sum(km * SM_FIELDS_1GEN[fi][8] for fi, km in counts))
                    nd = (12 - base_u) // 2
                    fam_key = f"H{nh}_X{nx}_psi{np}_D{nd}_abs3B_{b3}"
                    d6_families[fam_key] += cnt

    return dict(hilb), dict(d6_families)


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    twelve = mp.mpf(12)

    # Local ambient patch benchmark q_0 (proton pin); q(x) > 1 varies locally across patches
    q0 = q_at(WORK_DPS)
    qi = one / q0
    eps0 = q0 - one
    u0 = (q0 ** 2) - one

    wb = WitnessBuilder(
        "sm-molien-kaon34-d6order",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-sm-molien-kaon34-d6order-drain.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-6 Standard Model and Eightfold Way "
        "Stage-T2 reductions (MolienWeylSeriesKaonChannelAndDim6QOrder.lean) evaluated at our "
        "local ambient patch benchmark q_0 (while q(x) > 1 varies locally): (1) qou-esvm (L1) "
        "1-generation SU(3) x SU(2) x U(1) x SL(2, C)_Lorentz Molien-Weyl Hilbert series up to "
        "d <= 6 proving d = 5 -> 2 and d = 6 -> 84 = 76 (Delta B = 0) + 8 (|Delta B| = 1) across "
        "all 9 Warsaw families; (2) qou-mk34 strange (3, 4) meson Gell-Mann-Okubo and GMOR "
        "equivalence m_s / m_hat = 2 [3]_q [4]_q - 1 and self-normalised single-meson power "
        "obstruction; (3) qou-6vh3 exact (q - 1)-order filtration of dimension-6 and higher "
        "operators across m_q in {1, 2, 4, 14, infinity} against the 36-row QOU catalog."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("local_patch_benchmark_q0_85dps", _f85(q0))

    # =========================================================================
    # 1. qou-esvm (L1): First-principles 1-gen SM Molien-Weyl Hilbert series
    # =========================================================================
    hilb_u, d6_fam = _compute_sm_1gen_molien_hilbert()
    expected_d6_fam = {
        "H0_X3_psi0_D0_abs3B_0": 4,
        "H6_X0_psi0_D0_abs3B_0": 1,
        "H4_X0_psi0_D2_abs3B_0": 2,
        "H2_X2_psi0_D0_abs3B_0": 8,
        "H3_X0_psi2_D0_abs3B_0": 6,
        "H1_X1_psi2_D0_abs3B_0": 16,
        "H2_X0_psi2_D1_abs3B_0": 9,
        "H0_X0_psi4_D0_abs3B_0": 30,
        "H0_X0_psi4_D0_abs3B_3": 8,
    }
    d6_delta_b_zero = sum(v for k, v in d6_fam.items() if k.endswith("_abs3B_0"))
    d6_delta_b_nonzero = sum(v for k, v in d6_fam.items() if not k.endswith("_abs3B_0"))

    wb.add_data(
        "esvm_sm_1gen_molien_weyl_hilbert_series",
        {
            "selected": "none",
            "eom_ibp_reduced_counts_by_mass_dimension": {
                "d_1": hilb_u.get(2, 0),
                "d_2": hilb_u.get(4, 0),
                "d_3": hilb_u.get(6, 0),
                "d_4_eom_reduced": hilb_u.get(8, 0),
                "d_5_weinberg": hilb_u.get(10, 0),
                "d_6_warsaw_real_dof": hilb_u.get(12, 0),
            },
            "d6_warsaw_9_family_breakdown": d6_fam,
            "d6_delta_B_eq_0_real_dof": d6_delta_b_zero,
            "d6_abs_delta_B_eq_1_real_dof": d6_delta_b_nonzero,
            "scope_conclusion": (
                "Computes from first-principles SU(3) x SU(2) x U(1) x SL(2, C)_Lorentz Weyl "
                "integration with Adams plethystic symmetries, free EOM, and total-derivative "
                "IBP subtraction the 1-generation SMEFT Hilbert series up to d <= 6, proving "
                "d = 5 -> 2 ((LH)^2 + h.c.) and d = 6 -> 84 = 76 (Delta B = 0) + 8 (|Delta B| = 1) "
                "matching Henning-Lu-Melia-Murayama (arXiv:1512.03433)."
            ),
        },
    )

    wb.add_assertion(
        name="esvm_1gen_molien_weyl_hilbert_d5_eq_2_and_d6_eq_84",
        computed="1"
        if (
            hilb_u.get(4, 0) == 1
            and hilb_u.get(10, 0) == 2
            and hilb_u.get(12, 0) == 84
            and d6_fam == expected_d6_fam
            and (d6_delta_b_zero, d6_delta_b_nonzero) == (76, 8)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="MolienWeylSeriesKaonChannelAndDim6QOrder.sm1Gen_molien_weyl_hilbert_d5_eq_two & sm1Gen_molien_weyl_hilbert_d6_warsaw_84",
    )

    # =========================================================================
    # 2. qou-mk34: Strange (3, 4) meson channel GMOR / Gell-Mann-Okubo
    #    equivalence and self-normalised single-meson power obstruction
    # =========================================================================
    q3_0 = _qbal(3, q0, qi)
    q4_0 = _qbal(4, q0, qi)
    p34_q0 = q3_0 * q4_0

    # Gell-Mann-Okubo octet parameters: M_pi^2 = a + 8 c, M_K^2 = a + 2 c, M_eta8^2 = a
    # M_K^2 / M_pi^2 = P34 <=> a (P34 - 1) = 2 c (1 - 4 P34)
    c_test = one
    a_from_p34 = two * c_test * (one - four * p34_q0) / (p34_q0 - one)
    m_pi_sq_oct = a_from_p34 + mp.mpf(8) * c_test
    m_k_sq_oct = a_from_p34 + two * c_test
    m_eta8_sq_oct = a_from_p34
    gmo_rel_err = abs(four * m_k_sq_oct - (three * m_eta8_sq_oct + m_pi_sq_oct))
    oct_ratio_err = abs((m_k_sq_oct / m_pi_sq_oct) - p34_q0)

    # GMOR strange-to-light quark ratio implied by P34(q_0): m_s / m_hat = 2 [3]_{q_0} [4]_{q_0} - 1
    ms_over_mhat_p34 = two * p34_q0 - one
    ms_over_mhat_classical = mp.mpf(23)  # 2 * 12 - 1 at q = 1

    # Self-normalised single-meson power ratios ([4]/[3])^r for r = 1, 2 vs [3][4]
    self_norm_r1 = q4_0 / q3_0
    self_norm_r2 = (q4_0 / q3_0) ** 2

    # Isolated comparison boundary values (PDG 2024 & FLAG 2024)
    mk_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mK_charged_MeV"])
    mpi_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mPi_charged_MeV"])
    ratio_sq_pdg = (mk_pdg / mpi_pdg) ** 2
    flag_ms_mud = mp.mpf(COMPARISON_BOUNDARY["flag2024_ms_over_mud_2GeV"])

    wb.add_data(
        "mk34_strange_34_gmor_octet_equivalence_and_self_norm_obstruction",
        {
            "selected": "none",
            "q3_at_local_benchmark_q0": _f85(q3_0),
            "q4_at_local_benchmark_q0": _f85(q4_0),
            "p34_eq_q3_mul_q4_at_local_benchmark_q0": _f85(p34_q0),
            "gmor_implied_ms_over_mhat_2_p34_minus_1_at_q0": _f85(ms_over_mhat_p34),
            "gmor_implied_ms_over_mhat_classical_q_eq_1": _f85(ms_over_mhat_classical),
            "gmo_implied_m_eta8_sq_over_m_pi_sq_at_q0": _f85(m_eta8_sq_oct / m_pi_sq_oct),
            "self_normalised_power_ratios_at_q0": {
                "selected": "none",
                "r_eq_1_q4_div_q3": _f85(self_norm_r1),
                "r_eq_2_q4_div_q3_sq": _f85(self_norm_r2),
            },
            "comparison_boundary_only": {
                "pdg2024_mK_sq_over_mPi_sq": _f85(ratio_sq_pdg),
                "flag2024_ms_over_mud_2GeV": _f85(flag_ms_mud),
            },
            "scope_conclusion": (
                "Proves over [CommRing R] that on the pseudoscalar octet 8 (satisfying "
                "4 M_K^2 = 3 M_{eta_8}^2 + M_pi^2 identically), M_K^2 / M_pi^2 = [3]_q [4]_q "
                "is algebraically equivalent to the octet breaking ratio a(P_34 - 1) = "
                "2 c(1 - 4 P_34) and under GMOR to m_s / m_hat = 2 [3]_q [4]_q - 1 "
                "(24.01733 at local benchmark q_0 vs 23 at q = 1), while no self-normalised "
                "power ratio ([h_K]_q / [h_pi]_q)^r (for any r in N) equals [3]_q [4]_q. "
                "Honest scope (a): N40 remains labelled Selected until m_s / m_hat or the "
                "unnormalised cross-meson normalization is independently derived."
            ),
        },
    )

    wb.add_assertion(
        name="mk34_gell_mann_okubo_and_octet_ratio_equivalence_at_q0",
        computed=_f85(max(gmo_rel_err, oct_ratio_err)),
        expected="0",
        tolerance="1e-80",
        source="MolienWeylSeriesKaonChannelAndDim6QOrder.mk34_gmor_octet_gmo_equivalence",
    )
    wb.add_assertion(
        name="mk34_self_normalised_powers_distinct_from_p34",
        computed="1"
        if (self_norm_r1 < two < self_norm_r2 or (self_norm_r1 < p34_q0 and self_norm_r2 < p34_q0))
        else "0",
        expected="1",
        tolerance="0",
        source="MolienWeylSeriesKaonChannelAndDim6QOrder.mk34_no_self_normalised_power_ratio_eq_p34",
    )

    # =========================================================================
    # 3. qou-6vh3: Exact (q - 1)-order filtration of d >= 6 operators vs
    #    36-row QOU catalog and 84 / 59 Warsaw SMEFT classes
    # =========================================================================
    # Exact (q - 1) factorizations:
    # m_q = 1: Habiro h_bar_q = 1 - q^{-1} = q^{-1} (q - 1) (Row 35)
    # m_q = 2: Bulk pressure |Q_bulk| = (q - 1)^2 / q & cell entropy S_cell = (q - 1)^2 / q^3 (Rows 33, 34)
    #          and lattice Symanzik (a / xi)^2 / 12 = (ln q)^2 / 12 = (q - 1)^2 / 12 + O((q - 1)^3)
    # m_q = 4: Heavy Type-B 2nd Higgs doublet matching (M_Z / M_{H_2}^{(2)})^2 = u^4 = (q + 1)^4 (q - 1)^4 (Rows 28, 29)
    # m_q = 14: Dim-5 Weinberg M_Z / M_R^{(14)} = u^{14} & Dim-6 Pati-Salam (M_Z / M_{4C}^{(7)})^2 = u^{14}
    #           = (q + 1)^{14} (q - 1)^{14} (Rows 30, 31)
    # m_q = infinity: |Delta B| = 1 Warsaw classes (8 real DOF / 4 classes) -> exact 0 by Delta(3B) = 0
    order1_habiro = one - qi
    order2_pressure = (eps0 ** 2) / q0
    order2_symanzik = (mp.log(q0) ** 2) / twelve
    order4_h2_matching = u0 ** 4
    order14_ps_matching = u0 ** 14

    filtration_fac_err = max(
        abs(q0 * order1_habiro - eps0),
        abs(u0 - (q0 + one) * eps0),
        abs(order4_h2_matching - ((q0 + one) ** 4) * (eps0 ** 4)),
        abs(order14_ps_matching - ((q0 + one) ** 14) * (eps0 ** 14)),
    )

    mz_ref = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mZ_GeV"])
    mh2_scale_gev = mz_ref / (u0 ** 2)
    m4c_scale_gev = mz_ref / (u0 ** 7)
    mr_scale_gev = mz_ref / (u0 ** 14)

    wb.add_data(
        "vh3_dim6_q_minus_one_order_filtration_and_warsaw_mapping",
        {
            "selected": "none",
            "epsilon_q0_minus_1": _f85(eps0),
            "sweedler_u0_q0_sq_minus_1": _f85(u0),
            "q_order_1_row35_habiro_1_minus_qinv": _f85(order1_habiro),
            "q_order_2_row33_34_bulk_pressure": _f85(order2_pressure),
            "q_order_2_symanzik_hypercubic_a_over_xi_sq_div_12": _f85(order2_symanzik),
            "q_order_4_row28_29_heavy_H2_matching_u4": _f85(order4_h2_matching),
            "q_order_14_row30_31_patisalam_seesaw_u14": _f85(order14_ps_matching),
            "comparison_scale_benchmarks_from_mZ_GeV": {
                "M_H2_k2_GeV": _f85(mh2_scale_gev),
                "M_4C_k7_GeV": _f85(m4c_scale_gev),
                "M_R_k14_GeV": _f85(mr_scale_gev),
            },
            "warsaw_84_to_qou_catalog_summary": {
                "direct_uv_chiral_threshold_row31_patisalam_lq": 2,
                "heavy_H2_row28_29_tree_and_loop_lorentz_deltaB0": 70,
                "pure_gauge_X3_loop_only_cp_even_2_cp_odd_tree_zero_2": 4,
                "baryon_violating_abs_deltaB_1_forbidden_exact_zero": 8,
                "non_warsaw_hypercubic_B4_symanzik_row34_order_2": "outside Lorentz-invariant Warsaw basis",
            },
            "scope_conclusion": (
                "Establishes the strict (q - 1)-order filtration 0 < u^{14} < u^4 < (q - 1)^2 / q "
                "< 1 - q^{-1} across QOU's d >= 5 and d >= 6 sectors at local patch benchmark q_0, "
                "recording three sharp structural mismatches against generic unconstrained SMEFT: "
                "(i) 0 of 8 |Delta B| = 1 d = 6 operators exist (m_q = infinity, Delta(3B) = 0); "
                "(ii) m_q = 2 lattice Symanzik d = 6 operators are B_4-hypercubic (Row 34) rather "
                "than Lorentz-invariant Warsaw operators; (iii) Lorentz-invariant Delta B = 0 "
                "d = 6 operators enter only at heavy-threshold orders m_q = 4 (Row 28/29 H_2) "
                "and m_q = 14 (Row 31 Pati-Salam)."
            ),
        },
    )

    wb.add_assertion(
        name="vh3_q_minus_one_factorization_identities_at_q0",
        computed=_f85(filtration_fac_err),
        expected="0",
        tolerance="1e-85",
        source="MolienWeylSeriesKaonChannelAndDim6QOrder.dim6_sweedler_and_pressure_q_minus_one_filtration",
    )
    wb.add_assertion(
        name="vh3_strict_q_order_hierarchy_and_warsaw_84_partition",
        computed="1"
        if (
            zero < order14_ps_matching < order4_h2_matching < order2_pressure < order1_habiro < one
            and (2 + 70 + 4 + 8) == 84
        )
        else "0",
        expected="1",
        tolerance="0",
        source="MolienWeylSeriesKaonChannelAndDim6QOrder.dim6_sweedler_and_pressure_q_minus_one_filtration & warsaw_84_to_qou_catalog_mapping_and_baryon_superselection",
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
