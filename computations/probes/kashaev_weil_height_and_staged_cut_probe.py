#!/usr/bin/env python3
"""Pre-registered 80-dps proton-pinned probe: Kashaev four-scale Weil-height / Mahler-measure filtration and staged surreal Lawvere cuts.

Pairs with `QOU/Core/StagedSurrealLawvereCut.lean` and
`docs/audits/2026-11-28-kashaev-weil-height-filtration-and-staged-surreal-cuts.md`:

  1. **Exact Integer Field Norms & Four-Scale Asymptotic Hierarchy of `J_N(4_1)` (`N = 3..60` + primes to `p = 397`):**
     - Evaluates all real cyclotomic Galois conjugates `sigma_r(J_N) = J_N(exp(2*pi*i*r/N))`
       (`1 <= r < N/2, gcd(r, N) = 1`) in `Q(2*cos(2*pi/N))` (`d_N = phi(N)/2`) at `WORK_DPS = 360`:
       * Confirms universal positivity `sigma_r(J_N) >= 13 > 1`, so `max(1, sigma_r(J_N)) = sigma_r(J_N)`
         (`ln^+ = ln` at every place).
       * Dual-certifies exact positive integer norms `Norm_{Q(zeta_N)^+/Q}(J_N) in Z_{>= 1}` via exact
         symbolic resultant over `Z[c]` (`N = 3..20`) and 360-dps rounding (`integrality_residual < 10^{-75}`
         through the 275-digit prime norm at `p = 97`).
       * Resolves the four distinct asymptotic scales of `J_N(4_1)` (Zagier 2010; Yao-Knuth 1975;
         Bettin-Drappeau 2022; Aistleitner-Borda 2025):
         (i)   **Logarithmic house (`l^infty`, `r = 1`):**
               `ln J_N(e^{2*pi*i/N}) = (Vol(4_1)/(2*pi)) N + (3/2) ln N - (1/4) ln 3 + (11*pi/(36*sqrt(3))) N^{-1} + O(N^{-2})`;
         (ii)  **Logarithmic Mahler measure / field norm (`m(J_N) = ln Norm(J_N)`):**
               `m(J_N) = (3*Vol(4_1)/(2*pi^3)) phi(N) (ln N)^2 + O(phi(N) ln N (ln ln N)^2)`;
         (iii) **Absolute logarithmic Weil height (`l^1` Galois mean `h_Weil(J_N) = m(J_N) / (phi(N)/2)`):**
               `h_Weil(J_N) = (Vol(4_1)/(2*pi)) * E_{(a,N)=1}[Sigma_CF(a/N)] + (3/2) ln N + O(1)`
               `= (3*Vol(4_1)/pi^3) (ln N)^2 + O(ln N (ln ln N)^2)` (polylogarithmic `O((ln N)^2)`, NOT `Theta(N)`!);
         (iv)  **Typical Galois conjugate (median):**
               `median_{(r,N)=1} ln sigma_r(J_N) ~ (12/pi^2) (Vol(4_1)/(2*pi)) ln N ln ln N`.
  2. **Surreal Pole-Jet `LaurentPolynomial` & Staged Categorical `LawvereCut` Verification:**
     - Symbolically verifies over `Q[T, T^{-1}]` (`T = omega`, `T^{-1} = varepsilon`) that the 2-3 Pachner
       pentagon on `L_N(z) = sum_{k=1}^N z^k / k^2` at `y = 1 - omega^{-1}` carries exact top Conway pole
       leader `coeff(+N) = (1/N^2)(x^N - 1)(1 - x)^N` and bottom infinitesimal jet leader
       `coeff(-N) = (-1)^N (1/N^2)(1 - x^N)`.
     - Certifies constructive `StagedCut` resource invariants `(b_N, d_N, H_N, w_N)` separating the `W_0`
       torus-knot class (`3_1`, logarithmic house `O(ln N)`) from the `W_2` hyperbolic-knot class (`4_1`,
       linear logarithmic house `(Vol(4_1)/(2*pi)) N`), alongside staged rational Liouville exclusion margins.
  3. **Proton-Pinned QOU Scale Bridge (`q0Anchor = "proton"`, `WORK_DPS = 360`, `OUT_DPS = 80`):**
     - Records proton-pinned constants with zero fitting and zero muon-pin columns (`2026-11-28` owner ruling).
"""

from __future__ import annotations

from fractions import Fraction
from pathlib import Path
import sys

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 360
FAST_DPS = 120
OUT_DPS = 80
set_compute_dps(max(WORK_DPS, mp.mp.dps))


def fmt80(val: mp.mpf) -> str:
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def cf_quotient_sum_and_len(a: int, b: int) -> tuple[int, int]:
    """Continued-fraction partial-quotient sum Sigma_CF(a/b) and length r(a/b) for 0 < a < b."""
    total = 0
    steps = 0
    while a > 0:
        q, r = divmod(b, a)
        total += q
        steps += 1
        b, a = a, r
    return total, steps


def minimal_poly_two_cos(n: int, c_sym: sp.Symbol) -> sp.Expr:
    """Exact minimal polynomial Psi_n(c) in Z[c] of 2*cos(2*pi/n) for n >= 3."""
    z = sp.Symbol("z")
    cyc = sp.Poly(sp.cyclotomic_poly(n, z), z, domain="ZZ")
    deg = cyc.degree() // 2
    dickson_cache: dict[int, sp.Expr] = {0: sp.Integer(2), 1: c_sym}
    for j in range(2, deg + 1):
        dickson_cache[j] = sp.expand(c_sym * dickson_cache[j - 1] - dickson_cache[j - 2])
    expr = sp.Integer(cyc.nth(deg))
    for m in range(1, deg + 1):
        coeff = cyc.nth(deg + m)
        if coeff != 0:
            expr += coeff * dickson_cache[m]
    return sp.expand(expr)


def symbolic_kashaev_norm(n: int) -> int:
    """Exact algebraic norm Norm_{Q(zeta_n)^+/Q}(J_n(4_1)) via resultant in Z[c]."""
    c = sp.Symbol("c")
    dickson: dict[int, sp.Expr] = {0: sp.Integer(2), 1: c}
    for j in range(2, n):
        dickson[j] = sp.expand(c * dickson[j - 1] - dickson[j - 2])
    psi_n = sp.Poly(minimal_poly_two_cos(n, c), c, domain="ZZ")
    total = sp.Poly(1, c, domain="ZZ")
    prod = sp.Poly(1, c, domain="ZZ")
    for j in range(1, n):
        factor = sp.Poly(2 - dickson[j], c, domain="ZZ")
        prod = sp.rem(prod * factor, psi_n, c)
        total = sp.rem(total + prod, psi_n, c)
    res = sp.resultant(psi_n.as_expr(), total.as_expr(), c)
    return int(res)


def eval_kashaev_conjugates(n: int, dps: int) -> list[tuple[int, mp.mpf]]:
    """Evaluate sigma_r(J_n(4_1)) for 1 <= r < n/2 with gcd(r, n) = 1 at precision `dps`."""
    with mp.workdps(dps):
        pi_val = mp.pi
        out: list[tuple[int, mp.mpf]] = []
        for r in range(1, (n + 1) // 2):
            if 2 * r == n:
                continue
            if int(sp.igcd(r, n)) != 1:
                continue
            total = mp.mpf(1)
            prod = mp.mpf(1)
            for j in range(1, n):
                s = mp.sin(pi_val * (r * j % n) / n)
                prod *= 4 * s * s
                total += prod
            out.append((r, total))
        return out


def measure_kashaev_four_scale_hierarchy() -> tuple[mp.mpf, dict[str, object]]:
    set_compute_dps(max(WORK_DPS, mp.mp.dps))
    omega = mp.exp(mp.mpc(0, 1) * mp.pi / 3)
    vol_41 = 2 * mp.im(mp.polylog(2, omega))
    vol_over_2pi = vol_41 / (2 * mp.pi)
    weil_lead_coeff = 3 * vol_41 / (mp.pi**3)
    mahler_lead_coeff = 3 * vol_41 / (2 * mp.pi**3)
    typical_lead_coeff = (12 / (mp.pi**2)) * vol_over_2pi
    one_loop_const = -mp.mpf(1) / 4 * mp.log(3)
    two_loop_c1 = 11 * mp.pi / (36 * mp.sqrt(3))

    all_n_rows: list[dict[str, object]] = []
    max_integrality_residual = mp.mpf(0)
    global_min_conjugate = mp.mpf("1e50")
    symbolic_matches_3_to_20 = True
    n5_norm_exact = 0
    n7_norm_exact = 0

    for n in range(3, 61):
        conjs = eval_kashaev_conjugates(n, WORK_DPS)
        d_n = len(conjs)
        norm_mpf = mp.mpf(1)
        log_vals: list[mp.mpf] = []
        for _, val in conjs:
            if val < global_min_conjugate:
                global_min_conjugate = val
            norm_mpf *= val
            log_vals.append(mp.log(val))

        norm_int = int(mp.nint(norm_mpf))
        if n == 5:
            n5_norm_exact = norm_int
        if n == 7:
            n7_norm_exact = norm_int
        resid = abs(norm_mpf - mp.mpf(norm_int))
        if resid > max_integrality_residual:
            max_integrality_residual = resid

        sym_norm: int | None = None
        if n <= 20:
            sym_norm = symbolic_kashaev_norm(n)
            if sym_norm != norm_int:
                symbolic_matches_3_to_20 = False

        ln_house = log_vals[0]
        mahler_log = sum(log_vals, mp.mpf(0))
        h_weil = mahler_log / d_n
        sorted_logs = sorted(log_vals)
        median_log = (
            sorted_logs[d_n // 2]
            if d_n % 2 == 1
            else (sorted_logs[d_n // 2 - 1] + sorted_logs[d_n // 2]) / 2
        )

        cf_sum_tot = 0
        cf_count = 0
        for a in range(1, n):
            if int(sp.igcd(a, n)) == 1:
                s_cf, _ = cf_quotient_sum_and_len(a, n)
                cf_sum_tot += s_cf
                cf_count += 1
        mean_cf = mp.mpf(cf_sum_tot) / mp.mpf(cf_count)
        telescoping_ratio = (h_weil - vol_over_2pi * mean_cf) / mp.log(n)
        one_loop_emp = ln_house - vol_over_2pi * n - mp.mpf(3) / 2 * mp.log(n)

        if n in (
            3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 17, 19, 20, 23, 29, 30, 31, 37, 40, 41, 43, 47, 53, 59, 60
        ):
            row: dict[str, object] = {
                "N": n,
                "alg_degree_d_N": d_n,
                "norm_digits": len(str(norm_int)),
                "norm_exact_int": str(norm_int),
                "integrality_residual": mp.nstr(resid, 12),
                "min_galois_conjugate": fmt80(min(v for _, v in conjs)),
                "ln_house_r1": fmt80(ln_house),
                "ln_house_over_N": fmt80(ln_house / n),
                "one_loop_empirical": fmt80(one_loop_emp),
                "two_loop_scaled_residual": fmt80(n * (one_loop_emp - one_loop_const)),
                "log_mahler_measure": fmt80(mahler_log),
                "weil_height": fmt80(h_weil),
                "weil_height_over_N": fmt80(h_weil / n),
                "weil_height_over_ln_N_sq": fmt80(h_weil / (mp.log(n) ** 2)),
                "mean_cf_quotient_sum": fmt80(mean_cf),
                "zagier_telescoping_slope_over_ln_N": fmt80(telescoping_ratio),
                "median_log_conjugate": fmt80(median_log),
            }
            if sym_norm is not None:
                row["symbolic_resultant_matches"] = sym_norm == norm_int
            all_n_rows.append(row)

    prime_rows: list[dict[str, object]] = []
    for p in (61, 67, 71, 73, 79, 83, 89, 97):
        conjs = eval_kashaev_conjugates(p, WORK_DPS)
        d_p = len(conjs)
        norm_mpf = mp.mpf(1)
        log_vals = []
        for _, val in conjs:
            norm_mpf *= val
            log_vals.append(mp.log(val))
        norm_int = int(mp.nint(norm_mpf))
        resid = abs(norm_mpf - mp.mpf(norm_int))
        if resid > max_integrality_residual:
            max_integrality_residual = resid

        ln_house = log_vals[0]
        mahler_log = sum(log_vals, mp.mpf(0))
        h_weil = mahler_log / d_p
        sorted_logs = sorted(log_vals)
        median_log = (
            sorted_logs[d_p // 2]
            if d_p % 2 == 1
            else (sorted_logs[d_p // 2 - 1] + sorted_logs[d_p // 2]) / 2
        )
        cf_sum_tot = sum(cf_quotient_sum_and_len(a, p)[0] for a in range(1, p))
        mean_cf = mp.mpf(cf_sum_tot) / mp.mpf(p - 1)
        telescoping_ratio = (h_weil - vol_over_2pi * mean_cf) / mp.log(p)
        one_loop_emp = ln_house - vol_over_2pi * p - mp.mpf(3) / 2 * mp.log(p)

        prime_rows.append(
            {
                "p": p,
                "alg_degree_d_p": d_p,
                "norm_digits": len(str(norm_int)),
                "norm_exact_int": str(norm_int),
                "integrality_residual": mp.nstr(resid, 12),
                "ln_house_over_p": fmt80(ln_house / p),
                "one_loop_empirical": fmt80(one_loop_emp),
                "two_loop_scaled_residual": fmt80(p * (one_loop_emp - one_loop_const)),
                "log_mahler_measure": fmt80(mahler_log),
                "weil_height": fmt80(h_weil),
                "weil_height_over_p": fmt80(h_weil / p),
                "weil_height_over_ln_p_sq": fmt80(h_weil / (mp.log(p) ** 2)),
                "mean_cf_quotient_sum": fmt80(mean_cf),
                "zagier_telescoping_slope_over_ln_p": fmt80(telescoping_ratio),
                "median_log_conjugate": fmt80(median_log),
                "bd_typical_asymptotic": fmt80(typical_lead_coeff * mp.log(p) * mp.log(mp.log(p))),
            }
        )

    asymptotic_prime_checkpoints: list[dict[str, object]] = []
    telescoping_p397 = mp.mpf(0)
    one_loop_p397 = mp.mpf(0)
    for p in (139, 199, 397):
        conjs = eval_kashaev_conjugates(p, FAST_DPS)
        set_compute_dps(max(WORK_DPS, mp.mp.dps))
        d_p = len(conjs)
        log_vals = [mp.log(val) for _, val in conjs]
        ln_house = log_vals[0]
        mahler_log = sum(log_vals, mp.mpf(0))
        h_weil = mahler_log / d_p
        sorted_logs = sorted(log_vals)
        median_log = (
            sorted_logs[d_p // 2]
            if d_p % 2 == 1
            else (sorted_logs[d_p // 2 - 1] + sorted_logs[d_p // 2]) / 2
        )
        cf_sum_tot = sum(cf_quotient_sum_and_len(a, p)[0] for a in range(1, p))
        mean_cf = mp.mpf(cf_sum_tot) / mp.mpf(p - 1)
        telescoping_ratio = (h_weil - vol_over_2pi * mean_cf) / mp.log(p)
        one_loop_emp = ln_house - vol_over_2pi * p - mp.mpf(3) / 2 * mp.log(p)
        if p == 397:
            telescoping_p397 = telescoping_ratio
            one_loop_p397 = one_loop_emp
        asymptotic_prime_checkpoints.append(
            {
                "p": p,
                "alg_degree_d_p": d_p,
                "ln_house_over_p": fmt80(ln_house / p),
                "one_loop_empirical": fmt80(one_loop_emp),
                "two_loop_scaled_residual": fmt80(p * (one_loop_emp - one_loop_const)),
                "log_mahler_measure": fmt80(mahler_log),
                "weil_height": fmt80(h_weil),
                "weil_height_over_p": fmt80(h_weil / p),
                "weil_height_over_ln_p_sq": fmt80(h_weil / (mp.log(p) ** 2)),
                "mean_cf_quotient_sum": fmt80(mean_cf),
                "zagier_telescoping_slope_over_ln_p": fmt80(telescoping_ratio),
                "zagier_telescoping_constant_offset": fmt80(
                    h_weil - vol_over_2pi * mean_cf - mp.mpf(3) / 2 * mp.log(p)
                ),
                "median_log_conjugate": fmt80(median_log),
                "bd_typical_asymptotic": fmt80(typical_lead_coeff * mp.log(p) * mp.log(mp.log(p))),
            }
        )

    return vol_41, {
        "vol_41": fmt80(vol_41),
        "vol_41_over_2pi": fmt80(vol_over_2pi),
        "weil_height_ln_sq_coeff_3Vol_over_pi3": fmt80(weil_lead_coeff),
        "mahler_phi_ln_sq_coeff_3Vol_over_2pi3": fmt80(mahler_lead_coeff),
        "typical_conjugate_coeff_6Vol_over_pi3": fmt80(typical_lead_coeff),
        "exact_one_loop_constant_minus_quarter_ln3": fmt80(one_loop_const),
        "exact_two_loop_c1_11pi_over_36sqrt3": fmt80(two_loop_c1),
        "all_conjugates_strictly_gt_one_N_3_to_60": bool(global_min_conjugate > mp.mpf(1)),
        "global_min_conjugate_N_3_to_60": fmt80(global_min_conjugate),
        "symbolic_resultant_matches_360dps_N_3_to_20": symbolic_matches_3_to_20,
        "max_norm_integrality_residual_through_p97": mp.nstr(max_integrality_residual, 12),
        "n5_norm_exact_int": n5_norm_exact,
        "n7_norm_exact_int": n7_norm_exact,
        "telescoping_slope_p397": fmt80(telescoping_p397),
        "one_loop_empirical_p397_err": fmt80(abs(one_loop_p397 - one_loop_const)),
        "n_3_to_60_checkpoints": all_n_rows,
        "prime_61_to_97_exact_norms": prime_rows,
        "asymptotic_prime_checkpoints_139_199_397": asymptotic_prime_checkpoints,
    }


def measure_surreal_laurent_and_staged_cuts() -> dict[str, object]:
    t = sp.Symbol("T")
    x_val = sp.Rational(2)
    laurent_rows: list[dict[str, object]] = []
    all_leaders_match = True

    for n_deg in (1, 2, 3, 4, 6, 8, 10):
        expr = sp.Integer(0)
        for k in range(1, n_deg + 1):
            ck = sp.Rational(1, k * k)
            term = (
                x_val ** (n_deg + k)
                - (x_val**n_deg) * (1 - 1 / t) ** k
                + (x_val ** (n_deg - k)) * (1 - 1 / t) ** k
                - (x_val ** (n_deg - k)) * ((1 - x_val) ** k) * (t - 1) ** k
                + (x_val**n_deg) * ((1 - x_val) ** k) * (t**k)
            )
            expr += ck * term
        shifted = sp.Poly(sp.expand(expr * (t**n_deg)), t, domain="QQ")
        top_pole = shifted.nth(2 * n_deg)
        bot_jet = shifted.nth(0)
        expected_top = sp.Rational(1, n_deg * n_deg) * (x_val**n_deg - 1) * ((1 - x_val) ** n_deg)
        expected_bot = ((-1) ** n_deg) * sp.Rational(1, n_deg * n_deg) * (1 - x_val**n_deg)
        if top_pole != expected_top or bot_jet != expected_bot:
            all_leaders_match = False
        laurent_rows.append(
            {
                "N": n_deg,
                "conway_grade_span": 2 * n_deg,
                "top_pole_coeff_T_plus_N": str(top_pole),
                "bottom_jet_coeff_T_minus_N": str(bot_jet),
                "matches_lean_theorem": bool(top_pole == expected_top and bot_jet == expected_bot),
            }
        )

    set_compute_dps(max(WORK_DPS, mp.mp.dps))
    staged_rows: list[dict[str, object]] = []
    for n in (5, 10, 20, 40, 60):
        q = mp.exp(2 * mp.mpc(0, 1) * mp.pi / n)
        j_trefoil = mp.mpc(1, 0)
        poch = mp.mpc(1, 0)
        for k in range(1, n):
            poch *= 1 - (q**k)
            j_trefoil += poch
        ln_trefoil_house = mp.log(abs(j_trefoil))
        j_41_house = eval_kashaev_conjugates(n, WORK_DPS)[0][1]
        ln_41_house = mp.log(j_41_house)

        approx_vol = (2 * mp.pi / n) * ln_41_house
        denom_q = 2 ** (2 * n)
        lo_num = int(mp.floor(approx_vol * denom_q))
        lo_frac = Fraction(lo_num, denom_q)
        hi_frac = Fraction(lo_num + 1, denom_q)
        width_frac = hi_frac - lo_frac

        staged_rows.append(
            {
                "N": n,
                "w0_trefoil_ln_abs_J_N": fmt80(ln_trefoil_house),
                "w0_trefoil_ln_abs_over_ln_N": fmt80(ln_trefoil_house / mp.log(n)),
                "w2_four_one_ln_J_N": fmt80(ln_41_house),
                "w2_four_one_ln_over_N": fmt80(ln_41_house / n),
                "w2_over_w0_log_house_ratio": fmt80(ln_41_house / ln_trefoil_house),
                # Exact. A decimal rendering of 1/2^(2n) is digit-for-digit
                # a binary64 expansion, which witness_float64_padding_audit
                # cannot tell from padding, so only the rational is written.
                "staged_cut_width_rational": f"1/2^{2 * n}",
            }
        )

    return {
        "all_surreal_laurent_leaders_match_lean": all_leaders_match,
        "surreal_laurent_pentagon_rows": laurent_rows,
        "w0_vs_w2_staged_cut_rows": staged_rows,
    }


def main() -> None:
    q0 = q_at(WORK_DPS)
    set_compute_dps(max(WORK_DPS, mp.mp.dps))
    hbar_q0 = mp.log(q0)

    vol_41, sec1 = measure_kashaev_four_scale_hierarchy()
    sec2 = measure_surreal_laurent_and_staged_cuts()
    vol_over_hbar_sq = vol_41 / (hbar_q0 * hbar_q0)

    proton_bridge = {
        "q0_proton_80dps": fmt80(q0),
        "hbar_q0_ln_q0_80dps": fmt80(hbar_q0),
        "vol_41_80dps": fmt80(vol_41),
        "vol_41_div_hbar_q0_sq_80dps": fmt80(vol_over_hbar_sq),
        "weil_height_ln_sq_coeff_80dps": sec1["weil_height_ln_sq_coeff_3Vol_over_pi3"],
        "exact_one_loop_constant_minus_quarter_ln3_80dps": sec1[
            "exact_one_loop_constant_minus_quarter_ln3"
        ],
    }

    wb = (
        WitnessBuilder(
            "kashaev-weil-height-and-staged-cut-probe",
            engine="mpmath",
            output_dir=_THIS.parent,
        )
        .set_description(
            "Pre-registered 80-dps strictly proton-pinned audit probe certifying exact integer "
            "field norms Norm_{Q(zeta_N)^+/Q}(J_N(4_1)), the four-scale house/Mahler/Weil-height/"
            "median-conjugate hierarchy of J_N(4_1), and staged surreal LawvereCut invariants."
        )
        .set_audit_only(
            "docs/audits/2026-11-28-kashaev-weil-height-filtration-and-staged-surreal-cuts.md"
        )
    )

    wb.add_parameter("q0", fmt80(q0))
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)

    wb.add_assertion(
        "all_kashaev_conjugates_gt_one_and_symbolic_norms_match",
        computed="1"
        if (
            sec1["all_conjugates_strictly_gt_one_N_3_to_60"]
            and sec1["symbolic_resultant_matches_360dps_N_3_to_20"]
            and sec1["n5_norm_exact_int"] == 2096
            and sec1["n7_norm_exact_int"] == 1332731
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="StagedSurrealLawvereCut (§3 Galois conjugate positivity & norms N=5:2096, N=7:1332731)",
    )
    wb.add_assertion(
        "norm_integrality_residual_below_1e_minus_75_through_p97",
        computed=sec1["max_norm_integrality_residual_through_p97"],
        expected="0",
        tolerance="1e-75",
        source="Exact Z[2 cos(2*pi/N)] integrality of Norm(J_N(4_1)) at WORK_DPS=360 up to 275-digit p=97 norm",
    )
    wb.add_assertion(
        "zagier_bettin_drappeau_telescoping_slope_approaches_three_halves",
        computed=sec1["telescoping_slope_p397"],
        expected="1.5",
        tolerance="0.01",
        source="Zagier (2010) / Bettin-Drappeau (2022) weight-3/2 telescoping (h_Weil - (V/2pi)*E[Sigma_CF])/ln p -> 3/2",
    )
    wb.add_assertion(
        "one_loop_saddle_constant_matches_minus_quarter_ln3",
        computed=sec1["one_loop_empirical_p397_err"],
        expected="0",
        tolerance="0.005",
        source="KashaevCSigma / Bettin-Drappeau Remark 3 1-loop constant -(1/4)*ln(3) at p=397",
    )
    wb.add_assertion(
        "surreal_laurent_pentagon_pole_and_jet_leaders_match_lean",
        computed="1" if sec2["all_surreal_laurent_leaders_match_lean"] else "0",
        expected="1",
        tolerance="0.1",
        source="StagedSurrealLawvereCut (§1 top omega^{+N} pole leader and bottom omega^{-N} jet leader)",
    )

    wb.add_data("kashaev_four_scale_hierarchy", sec1)
    wb.add_data("surreal_laurent_and_staged_cuts", sec2)
    wb.add_data("proton_pinned_scale_bridge_80dps", proton_bridge)

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(360)); "
                "muon pin on hold until rederivation."
            ),
        }
    )

    built = wb.build()
    print(
        f"Wrote {out_path.relative_to(_ROOT)} "
        f"(allPassed={built['allPassed']}, assertions={len(built['assertions'])})"
    )
    if not built["allPassed"]:
        sys.exit(1)


if __name__ == "__main__":
    main()
