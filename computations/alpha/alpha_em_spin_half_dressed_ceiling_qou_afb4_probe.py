#!/usr/bin/env python3
"""85-dps & Exact Integer Cl(A4*) Witness for the Spin-1/2 Dressed Ceiling (`qou-afb4`).

Companion to `QOU.StandardModel.SpinHalfDressedCeilingAndA4StarBridge` and
`docs/audits/2026-12-30-alpha-spin-half-dressed-ceiling-qou-afb4.md`.

Certifies (with zero raw float64, zero numpy, zero fitted parameters):
  1. Exact 5-generator `Cl(A4*)` Clifford algebra (`g_a g_b + g_b g_a = 2 G_{ab}`
     with `G_{aa} = 1`, `G_{ab} = -1/4` for `a != b`, `sum_{a=0}^4 g_a = 0`) in exact
     rational arithmetic (`fractions.Fraction`).
  2. Exact planar 4-step rhombus collapse `R_Q = -(2+2c)(Q_g Q_{-h})`, scaled-idempotent
     law `R_Q^2 = (4c^2 - 4) R_Q`, double-wound rhombus trace `+225/2048`, 5-step pentagon
     trace `-19/128`, and length-8 maximal-trace figure-8 walk trace `+75/256`.
  3. Exhaustive 100% exact integer `Cl(A4*)` walk-sign certification across ALL 113,600
     closed non-backtracking walks of lengths `L = 4, 5, 6, 7, 8` on `A4*`:
       - L = 4:     80 /     80 (100%) have tr < 0 (w > 0), exact sum = -75/2
       - L = 5:    240 /    240 (100%) have tr < 0 (w > 0), exact sum = -285/8
       - L = 6:   2160 /   2160 (100%) have tr < 0 (w > 0), exact sum = -2175/4
       - L = 7:  10080 /  10080 (100%) have tr < 0 (w > 0), exact sum = -26775/32
       - L <= 7: 12560 /  12560 (100%) strictly positive fermion loop weights!
       - L = 8:  74400 w > 0 (-547875/64) vs 26640 w < 0 (+172275/128), max tr = +75/256.
  4. 85-dps `A4*` physical gap `delta_f(q_0)`, `cornerRowSum` tight bracket `(6.611, 6.613)`,
     and cumulative positive-vs-negative loop weight dominance ratios (`63.5x` from `L <= 7`
     alone, `69.9x` through `L = 8`) at BOTH `q_proton` and `q_muon`.
  5. 85-dps dressed-ceiling & sublinear curvature audit for Form A, Form B, Form C, the `+h^2`
     rival, and the `A4*` `#21626` Monte Carlo benchmarks (`2(4 pi kappa)/C_0 > 11`).
"""

from __future__ import annotations

import sys
from fractions import Fraction
from pathlib import Path

from mpmath import mp

_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(_ROOT / "computations"))
sys.path.insert(0, str(_ROOT / "computations" / "substrate"))
sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

from q_parameter import q_at, q_muon_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, q0_comparison  # noqa: E402

COMPUTE_DPS = 85
REPORT_PATH = "docs/audits/2026-12-30-alpha-spin-half-dressed-ceiling-qou-afb4.md"
WITNESS_PATH = (
    _ROOT
    / "computations"
    / "alpha"
    / "alpha-em-spin-half-dressed-ceiling-qou-afb4-probe.witness.json"
)


def _build_exact_clifford_a4star() -> tuple[
    list[list[list[tuple[int, int]]]], list[int], bool
]:
    """Construct exact integer left-multiplication matrices for 4*P_d in Cl(A4*)."""
    g2 = [[Fraction(2) if a == b else Fraction(-1, 2) for b in range(4)] for a in range(4)]

    def mul_gen_basis(a: int, mask: int) -> dict[int, Fraction]:
        bits = [j for j in range(4) if (mask >> j) & 1]
        if not bits:
            return {1 << a: Fraction(1)}
        j = bits[0]
        rest = mask ^ (1 << j)
        if a < j:
            return {mask | (1 << a): Fraction(1)}
        if a == j:
            return {rest: Fraction(1)}
        out: dict[int, Fraction] = {rest: g2[a][j]}
        sub = mul_gen_basis(a, rest)
        for m2, c2 in sub.items():
            nm = m2 | (1 << j)
            out[nm] = out.get(nm, Fraction(0)) - c2
        return out

    gen_mat: list[list[list[Fraction]]] = []
    for a in range(4):
        mat = [[Fraction(0)] * 16 for _ in range(16)]
        for col in range(16):
            for row, val in mul_gen_basis(a, col).items():
                mat[row][col] = val
        gen_mat.append(mat)
    m4 = [
        [
            -(gen_mat[0][r][c] + gen_mat[1][r][c] + gen_mat[2][r][c] + gen_mat[3][r][c])
            for c in range(16)
        ]
        for r in range(16)
    ]
    gen_mat.append(m4)

    def mmul(
        lhs: list[list[Fraction]], rhs: list[list[Fraction]]
    ) -> list[list[Fraction]]:
        return [
            [sum(lhs[i][k] * rhs[k][j] for k in range(16)) for j in range(16)]
            for i in range(16)
        ]

    # Verify all 25 Clifford anticommutation relations exactly over Q
    relations_ok = True
    for a in range(5):
        for b in range(5):
            ab = mmul(gen_mat[a], gen_mat[b])
            ba = mmul(gen_mat[b], gen_mat[a])
            target = Fraction(2) if a == b else Fraction(-1, 2)
            for i in range(16):
                for j in range(16):
                    expected = target if i == j else Fraction(0)
                    if ab[i][j] + ba[i][j] != expected:
                        relations_ok = False

    # Exact trace vector normalized so tr(1) = 4; tr4_int = 4 * tr_vec is pure int
    tr_vec = [Fraction(0)] * 16
    tr_vec[0] = Fraction(4)
    for a in range(4):
        for b in range(a + 1, 4):
            tr_vec[(1 << a) | (1 << b)] = Fraction(-1)
    tr_vec[15] = Fraction(1, 4)
    tr4_int = [int(4 * x) for x in tr_vec]

    # 4 * P_d = 2 * (1 + s * g_d) has exact integer entries
    p4_sp: list[list[list[tuple[int, int]]]] = []
    for s in (1, -1):
        for a in range(5):
            sp_mat: list[list[tuple[int, int]]] = []
            for r in range(16):
                row_entries: list[tuple[int, int]] = []
                for c in range(16):
                    val_frac = 2 * ((1 if r == c else 0) + s * gen_mat[a][r][c])
                    assert val_frac.denominator == 1
                    ival = int(val_frac)
                    if ival != 0:
                        row_entries.append((c, ival))
                sp_mat.append(row_entries)
            p4_sp.append(sp_mat)

    return p4_sp, tr4_int, relations_ok


def _apply_sp(sp_mat: list[list[tuple[int, int]]], vec: list[int]) -> list[int]:
    return [sum(val * vec[c] for c, val in row) for row in sp_mat]


def _exact_walk_tr(
    p4_sp: list[list[list[tuple[int, int]]]], tr4_int: list[int], dirs: list[int]
) -> Fraction:
    vec = [1] + [0] * 15
    for d in dirs:
        vec = _apply_sp(p4_sp[d], vec)
    num = sum(tr4_int[i] * vec[i] for i in range(16))
    return Fraction(num, 4 * (4 ** len(dirs)))


def _enumerate_exact_a4star_walks(
    p4_sp: list[list[list[tuple[int, int]]]], tr4_int: list[int], length: int
) -> dict[str, object]:
    """Exhaustive exact integer certification of all closed non-backtracking walks of length L."""
    step = [
        (1, 0, 0, 0),
        (0, 1, 0, 0),
        (0, 0, 1, 0),
        (0, 0, 0, 1),
        (-1, -1, -1, -1),
        (-1, 0, 0, 0),
        (0, -1, 0, 0),
        (0, 0, -1, 0),
        (0, 0, 0, -1),
        (1, 1, 1, 1),
    ]
    opp = [5, 6, 7, 8, 9, 0, 1, 2, 3, 4]
    e0 = [1] + [0] * 15
    neg_cnt = 0
    zero_cnt = 0
    pos_cnt = 0
    min_num: int | None = None
    max_num: int | None = None
    sum_neg_num = 0
    sum_pos_num = 0
    denom = 4 * (4 ** length)

    def dfs(depth: int, pos: tuple[int, int, int, int], last_d: int, vec: list[int]) -> None:
        nonlocal neg_cnt, zero_cnt, pos_cnt, min_num, max_num, sum_neg_num, sum_pos_num
        rem = length - depth
        if rem == 0:
            if pos == (0, 0, 0, 0) and last_d != 5:
                num = sum(tr4_int[i] * vec[i] for i in range(16))
                if num < 0:
                    neg_cnt += 1
                    sum_neg_num += num
                elif num > 0:
                    pos_cnt += 1
                    sum_pos_num += num
                else:
                    zero_cnt += 1
                if min_num is None or num < min_num:
                    min_num = num
                if max_num is None or num > max_num:
                    max_num = num
            return
        coords = sorted((pos[0], pos[1], pos[2], pos[3], 0))
        med = coords[2]
        dist = (
            abs(coords[0] - med)
            + abs(coords[1] - med)
            + abs(coords[3] - med)
            + abs(coords[4] - med)
        )
        if dist > rem:
            return
        for d in range(10):
            if d == opp[last_d]:
                continue
            if depth == length - 1 and d == 5:
                continue
            sd = step[d]
            npos = (pos[0] + sd[0], pos[1] + sd[1], pos[2] + sd[2], pos[3] + sd[3])
            dfs(depth + 1, npos, d, _apply_sp(p4_sp[d], vec))

    # Fix first step = 0 and multiply by 10 via exact S_5 x {+-1} symmetry of A4*
    dfs(1, (1, 0, 0, 0), 0, _apply_sp(p4_sp[0], e0))
    return {
        "length": length,
        "totalWalks": 10 * (neg_cnt + zero_cnt + pos_cnt),
        "positiveLoopWeightCount": 10 * neg_cnt,
        "zeroTraceCount": 10 * zero_cnt,
        "negativeLoopWeightCount": 10 * pos_cnt,
        "minTraceExact": str(Fraction(min_num, denom)) if min_num is not None else "0",
        "maxTraceExact": str(Fraction(max_num, denom)) if max_num is not None else "0",
        "sumNegTraceExact": Fraction(10 * sum_neg_num, denom),
        "sumPosTraceExact": Fraction(10 * sum_pos_num, denom),
    }


def _q_int(n: int, q: mp.mpf) -> mp.mpf:
    return (q ** n - q ** (-n)) / (q - 1 / q)


def _solve_cubic_near(base_b: mp.mpf, h_q: mp.mpf, const_term: mp.mpf, x0: mp.mpf) -> mp.mpf:
    """Solve x^3 - base_b*x^2 - h_q*x + const_term = 0 to 85-dps precision by Newton iteration."""
    x = x0
    for _ in range(12):
        f_val = x ** 3 - base_b * x ** 2 - h_q * x + const_term
        df_val = 3 * x ** 2 - 2 * base_b * x - h_q
        x = x - f_val / df_val
    return x


def _compute_pin_summary(
    q: mp.mpf, walk_stats: dict[int, dict[str, object]]
) -> dict[str, mp.mpf]:
    m_gap = 2 * (q + 1 / q - 2)
    m_s = mp.sqrt(mp.mpf(4) / 5 * m_gap)
    delta_f = 5 + mp.mpf(5) / 4 * m_s
    row_sum = 1 + 4 * mp.sqrt(mp.mpf(3) / 8) + 4 * mp.sqrt(mp.mpf(5) / 8)

    w_pos_le7 = mp.mpf(0)
    for length in (4, 5, 6, 7):
        s_neg: Fraction = walk_stats[length]["sumNegTraceExact"]  # type: ignore[assignment]
        w_pos_le7 += (mp.mpf(-s_neg.numerator) / s_neg.denominator) / (
            length * (delta_f ** length)
        )
    s_neg8: Fraction = walk_stats[8]["sumNegTraceExact"]  # type: ignore[assignment]
    s_pos8: Fraction = walk_stats[8]["sumPosTraceExact"]  # type: ignore[assignment]
    w_pos_8 = (mp.mpf(-s_neg8.numerator) / s_neg8.denominator) / (8 * (delta_f ** 8))
    w_neg_8 = (mp.mpf(s_pos8.numerator) / s_pos8.denominator) / (8 * (delta_f ** 8))
    w_pos_le8 = w_pos_le7 + w_pos_8

    # Form A, Form B, +h^2 rival, and Form B sublinear curvature ratio 2*h^2/H_q
    h_bar = q - 1 / q
    h_q = _q_int(2, q) / (8 * mp.pi)
    base_b = q * _q_int(9, q) * _q_int(10, q) + 2 / (3 * mp.pi)
    a_form_a = (base_b + mp.sqrt(base_b ** 2 + 4 * h_q)) / 2
    a_form_b = _solve_cubic_near(base_b, h_q, h_q * h_bar ** 2, a_form_a)
    a_plus_h2 = _solve_cubic_near(base_b, h_q, -h_q * h_bar ** 2, a_form_a)
    sublinear_ratio_form_b = (2 * h_bar ** 2) / h_q

    return {
        "q": q,
        "M_gap": m_gap,
        "m_s": m_s,
        "delta_f": delta_f,
        "row_sum": row_sum,
        "W_pos_le7": w_pos_le7,
        "W_pos_8": w_pos_8,
        "W_neg_8": w_neg_8,
        "W_pos_le8": w_pos_le8,
        "ratio_le7_vs_neg8": w_pos_le7 / w_neg_8,
        "ratio_le8_vs_neg8": w_pos_le8 / w_neg_8,
        "H_q": h_q,
        "h_sq": h_bar ** 2,
        "A_form_a": a_form_a,
        "A_form_b": a_form_b,
        "A_plus_h2": a_plus_h2,
        "sublinear_ratio_form_b": sublinear_ratio_form_b,
    }


def main() -> int:
    set_compute_dps(COMPUTE_DPS)

    p4_sp, tr4_int, relations_ok = _build_exact_clifford_a4star()
    tr_rhombus = _exact_walk_tr(p4_sp, tr4_int, [0, 1, 5, 6])
    tr_pentagon = _exact_walk_tr(p4_sp, tr4_int, [0, 1, 2, 3, 4])
    tr_double_rhombus = _exact_walk_tr(p4_sp, tr4_int, [0, 1, 5, 6, 0, 1, 5, 6])
    tr_w8_max = _exact_walk_tr(p4_sp, tr4_int, [0, 0, 9, 5, 4, 4, 5, 9])

    walk_stats: dict[int, dict[str, object]] = {}
    for length in range(4, 9):
        walk_stats[length] = _enumerate_exact_a4star_walks(p4_sp, tr4_int, length)

    total_le7 = sum(int(walk_stats[L]["totalWalks"]) for L in (4, 5, 6, 7))  # type: ignore[arg-type]
    pos_le7 = sum(int(walk_stats[L]["positiveLoopWeightCount"]) for L in (4, 5, 6, 7))  # type: ignore[arg-type]
    neg_le7 = sum(int(walk_stats[L]["negativeLoopWeightCount"]) for L in (4, 5, 6, 7))  # type: ignore[arg-type]
    zero_le7 = sum(int(walk_stats[L]["zeroTraceCount"]) for L in (4, 5, 6, 7))  # type: ignore[arg-type]

    q_p = q_at(COMPUTE_DPS)
    q_m = q_muon_at(COMPUTE_DPS)
    res_p = _compute_pin_summary(q_p, walk_stats)
    res_m = _compute_pin_summary(q_m, walk_stats)

    # Benchmark comparison against PR #21626 A4* Monte Carlo table (rational ratios from audit)
    # t = 918/10000, C0 = 4426/10000, X_nu/X = 9812/10000, P/X = 9801/10000
    t_mc = mp.mpf(918) / 10000
    c0_a4 = mp.mpf(4426) / 10000
    kappa_xnu_mc = (1 - mp.mpf(9812) / 10000) / t_mc
    kappa_p_mc = (1 - mp.mpf(9801) / 10000) / t_mc
    sublinear_ratio_a4_xnu = (2 * (4 * mp.pi * kappa_xnu_mc)) / c0_a4
    sublinear_ratio_a4_p = (2 * (4 * mp.pi * kappa_p_mc)) / c0_a4

    wb = WitnessBuilder(
        name="alpha-em-spin-half-dressed-ceiling-qou-afb4-probe",
        engine="mpmath",
        output_dir=WITNESS_PATH.parent,
    )
    wb.set_description(
        "Spin-1/2 Dressed One-Loop Ceiling (qou-afb4), A4* Clifford Sign Anatomy, "
        "and Dynamical -h^2 Loop-Sign Bridge"
    )
    wb.set_audit_only(REPORT_PATH)
    wb.set_output_dps(52)

    wb.add_assertion(
        name="cl_a4star_5_generator_relations_exact",
        computed="1" if relations_ok else "0",
        expected="1",
        tolerance="0",
        source="Exact Q arithmetic: 25/25 Cl(A4*) anticommutation pairs verified",
    )
    wb.add_assertion(
        name="exact_rhombus_pentagon_and_l8_sign_flip_traces",
        computed=(
            "1"
            if (
                tr_rhombus == Fraction(-15, 32)
                and tr_pentagon == Fraction(-19, 128)
                and tr_double_rhombus == Fraction(225, 2048)
                and tr_w8_max == Fraction(75, 256)
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source="rhombus=-15/32, pentagon=-19/128, double_rhombus=+225/2048, w8_max=+75/256",
    )
    wb.add_assertion(
        name="exhaustive_a4star_le7_100pct_positive_loop_weights",
        computed=str(pos_le7),
        expected="12560",
        tolerance="0",
        source=f"All {pos_le7}/{total_le7} walks (L=4..7) have tr<0 (w>0); neg={neg_le7}, zero={zero_le7}",
    )
    wb.add_assertion(
        name="exhaustive_a4star_l8_first_negative_sector_quantified",
        computed=(
            "1"
            if (
                walk_stats[8]["totalWalks"] == 101040
                and walk_stats[8]["positiveLoopWeightCount"] == 74400
                and walk_stats[8]["negativeLoopWeightCount"] == 26640
                and walk_stats[8]["sumNegTraceExact"] == Fraction(-547875, 64)
                and walk_stats[8]["sumPosTraceExact"] == Fraction(172275, 128)
                and walk_stats[8]["maxTraceExact"] == "75/256"
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source="L=8: 74400 w>0 (-547875/64) vs 26640 w<0 (+172275/128), max_tr=+75/256",
    )
    wb.add_assertion(
        name="a4star_corner_row_sum_exceeds_physical_gap_at_q0",
        computed=(
            "1"
            if (
                mp.mpf(6611) / 1000 < res_p["row_sum"] < mp.mpf(6613) / 1000
                and res_p["delta_f"] < mp.mpf(5166) / 1000
                and res_m["delta_f"] < mp.mpf(5166) / 1000
                and res_p["delta_f"] < res_p["row_sum"]
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=f"delta_f(q_p)={fmt(res_p['delta_f'], 18)} < row_sum={fmt(res_p['row_sum'], 18)}",
    )
    wb.add_assertion(
        name="a4star_short_loop_positive_dominance_over_l8_negative_sector",
        computed=(
            "1"
            if (
                res_p["ratio_le7_vs_neg8"] > 63
                and res_p["ratio_le8_vs_neg8"] > 69
                and res_m["ratio_le7_vs_neg8"] > 63
                and res_m["ratio_le8_vs_neg8"] > 69
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=(
            f"W_pos(L<=7)/W_neg(L=8)={fmt(res_p['ratio_le7_vs_neg8'], 12)}, "
            f"W_pos(L<=8)/W_neg(L=8)={fmt(res_p['ratio_le8_vs_neg8'], 12)}"
        ),
    )
    wb.add_assertion(
        name="dynamical_neg_h2_ordering_and_form_b_sublinear_curvature",
        computed=(
            "1"
            if (
                res_p["A_form_b"] < res_p["A_form_a"] < res_p["A_plus_h2"]
                and res_m["A_form_b"] < res_m["A_form_a"] < res_m["A_plus_h2"]
                and res_p["sublinear_ratio_form_b"] > 1
                and res_m["sublinear_ratio_form_b"] > 1
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=(
            f"FormB={fmt(res_p['A_form_b'], 15)} < FormA={fmt(res_p['A_form_a'], 15)} "
            f"< PlusH2={fmt(res_p['A_plus_h2'], 15)}; 2*h^2/H_q={fmt(res_p['sublinear_ratio_form_b'], 12)}"
        ),
    )
    wb.add_assertion(
        name="a4star_mc_21626_sublinear_curvature_threshold_cleared",
        computed="1" if (sublinear_ratio_a4_xnu > 11 and sublinear_ratio_a4_p > 12) else "0",
        expected="1",
        tolerance="0",
        source=(
            f"2*(4*pi*kappa_Xnu)/C0={fmt(sublinear_ratio_a4_xnu, 10)}, "
            f"2*(4*pi*kappa_P)/C0={fmt(sublinear_ratio_a4_p, 10)}"
        ),
    )

    wb.add_data(
        "q0Comparison",
        {
            "delta_f": q0_comparison(
                muon=res_m["delta_f"],
                proton=res_p["delta_f"],
                reason="A4* Wilson spin-1/2 gap delta_f(q_0) at proton vs muon pin",
                dps=52,
            ),
            "W_pos_le7_over_W_neg_8": q0_comparison(
                muon=res_m["ratio_le7_vs_neg8"],
                proton=res_p["ratio_le7_vs_neg8"],
                reason="A4* positive (L<=7) to negative (L=8) loop weight ratio at proton vs muon pin",
                dps=52,
            ),
            "FormB_sublinear_ratio_2h2_over_Hq": q0_comparison(
                muon=res_m["sublinear_ratio_form_b"],
                proton=res_p["sublinear_ratio_form_b"],
                reason="Form B unit-invariant sublinear curvature ratio 2*h^2/H_q at proton vs muon pin",
                dps=52,
            ),
        },
    )
    wb.add_data(
        "a4starBenchmarks",
        {
            "delta_f_proton": fmt(res_p["delta_f"], 52),
            "delta_f_muon": fmt(res_m["delta_f"], 52),
            "cornerRowSum": fmt(res_p["row_sum"], 52),
            "W_pos_le7_proton": fmt(res_p["W_pos_le7"], 52),
            "W_pos_8_proton": fmt(res_p["W_pos_8"], 52),
            "W_neg_8_proton": fmt(res_p["W_neg_8"], 52),
            "ratio_le7_vs_neg8_proton": fmt(res_p["ratio_le7_vs_neg8"], 52),
            "ratio_le8_vs_neg8_proton": fmt(res_p["ratio_le8_vs_neg8"], 52),
            "FormA_proton": fmt(res_p["A_form_a"], 52),
            "FormB_proton": fmt(res_p["A_form_b"], 52),
            "PlusH2_proton": fmt(res_p["A_plus_h2"], 52),
            "sublinear_ratio_form_b_proton": fmt(res_p["sublinear_ratio_form_b"], 52),
            "sublinear_ratio_a4_mc_21626_Xnu": fmt(sublinear_ratio_a4_xnu, 52),
            "sublinear_ratio_a4_mc_21626_P": fmt(sublinear_ratio_a4_p, 52),
        },
    )
    wb.add_data(
        "exactWalkSummary",
        {
            str(L): {
                "totalWalks": walk_stats[L]["totalWalks"],
                "positiveLoopWeightCount": walk_stats[L]["positiveLoopWeightCount"],
                "zeroTraceCount": walk_stats[L]["zeroTraceCount"],
                "negativeLoopWeightCount": walk_stats[L]["negativeLoopWeightCount"],
                "minTraceExact": walk_stats[L]["minTraceExact"],
                "maxTraceExact": walk_stats[L]["maxTraceExact"],
                "sumNegTraceExact": str(walk_stats[L]["sumNegTraceExact"]),
                "sumPosTraceExact": str(walk_stats[L]["sumPosTraceExact"]),
            }
            for L in range(4, 9)
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "comparison",
            "q0Values": {"proton": fmt(q_p, 52), "muon": fmt(q_m, 52)},
            "q0AnchorReason": "evaluates both canonical proton and muon q0 pins via q0_comparison",
        }
    )
    witness_obj = wb.build()
    print(f"Wrote witness to {out_path} (allPassed={witness_obj['allPassed']})")
    return 0 if witness_obj["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
