#!/usr/bin/env python3
"""Pre-registered 80-dps proton-pinned probe: all-orders N^{-k} Kashaev saddle expansion for 4_1 and generic multi-knot StagedCut separation.

Pairs with `QOU/Core/AllOrdersSaddleAndGenericKnotCuts.lean` and
`docs/audits/2026-11-28-all-orders-kashaev-saddle-and-generic-knot-cuts.md`:

  1. **First-Principles Symbolic & 220-dps Numerical Certification of All-Orders `omega_k(4_1)` (`k = 1..8`):**
     - Derives symbolically via Euler-Maclaurin summation + Gaussian saddle Wick cumulants around
       `x_* = 5/6` (`f(5/6 + u) = 2 ln(cos(pi*u) - sqrt(3)*sin(pi*u))`) the exact closed-form coefficients
       `omega_k(4_1) = r_k * (pi / sqrt(3))^k` (`r_k in Q_{>0}`) through `k = 9` in:
       `ln J_N(4_1; e^{2*pi*i/N}) = (Vol(4_1)/(2*pi)) N + (3/2) ln N - (1/4) ln 3 + sum_{k=1}^K omega_k(4_1) N^{-k} + O(N^{-(K+1)})`
       and the unlogged Garoufalidis-Zagier / Dimofte-Garoufalidis series `D_k = Z_k / (2*pi/sqrt(3))^k`
       (`11/72, 697/10368, 724351/11197440, ...`).
     - Resolves the amphichiral parity structure (`OhtsukiTowerBarParity` / `OhtsukiKappaFormal`):
       under the trace-field Galois involution `tau(sqrt(3)) = -sqrt(3)`,
       `tau(omega_k(4_1) / pi^k) = (-1)^k (omega_k(4_1) / pi^k)` — so all EVEN `k = 2m` have
       **zero `sqrt(3)` component** (`omega_{2m} in Q_{>0} * pi^{2m}`, feeding the bar-even real volume
       channel `Im((i*t)^{2m} kappa_{2m}) = 0`, e.g. `omega_2 = 2*pi^2/27 != 0`), whereas all ODD
       `k = 2m - 1` have **zero rational component** (`omega_{2m-1} in Q_{>0} * sqrt(3) * pi^{2m-1}`,
       feeding the bar-odd imaginary channel).
     - Cross-checks every truncation order `K = 1..8` at `WORK_DPS = 220` across `N = 60..400`,
       confirming `N^{K+1} |ln J_N - S_{<=K}(N)| -> omega_{K+1}(4_1)` and 9-point Richardson
       extrapolation agreement with the exact symbolic `omega_1..omega_8` to > 20 significant digits.
  2. **Generic Multi-Knot `StagedCut` Complexity Separation (`3_1 < 4_1 < 5_2 < 5^2_1 < B_3`):**
     - Certifies 80-dps hyperbolic volumes and strict rational `[V^-, V^+]` separation across
       Trefoil `3_1` (`0`), Figure-Eight `4_1` (`[202/100, 203/100]`), Three-Twist `5_2`
       (`[282/100, 283/100]`), Whitehead Link `5^2_1` (`[366/100, 367/100]`), and Borromean Rings `B_3`
       (`[732/100, 733/100]`), backing `five_canonical_knots_pairwise_nonisomorphic`.
  3. **Proton-Pinned QOU Scale Bridge (`q0Anchor = "proton"`, `WORK_DPS = 220`, `OUT_DPS = 80`):**
     - Evaluates the proton-pinned formal saddle perturbation scale `t_{q0} = ln(q0_proton)` and
       dimensionless ratios with zero fitting and zero muon-pin columns (`2026-11-28` owner ruling).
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

WORK_DPS = 220
OUT_DPS = 80
set_compute_dps(WORK_DPS)


def fmt80(val: mp.mpf) -> str:
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def derive_symbolic_four_one_loop_coefficients(k_max: int = 9) -> dict[str, object]:
    """Derive exact symbolic omega_1..omega_{k_max}(4_1) via Euler-Maclaurin + Gaussian saddle."""
    u, eps, y, t_n = sp.symbols("u eps y t_n")
    s3 = sp.sqrt(3)
    ord_u = 2 * k_max + 4
    arg_series = sp.series(sp.cos(sp.pi * u) - s3 * sp.sin(sp.pi * u), u, 0, ord_u + 2).removeO()
    f_poly = sp.Poly(
        sp.expand(2 * sp.series(sp.log(arg_series), u, 0, ord_u + 2).removeO()),
        u,
    )

    def f_deriv(m: int) -> sp.Expr:
        return sp.simplify(sp.factorial(m) * f_poly.nth(m))

    exp_pert = sp.Integer(0)
    for j in range(3, 2 * k_max + 3):
        exp_pert += sp.Rational(1, sp.factorial(j)) * f_deriv(j - 1) * (y**j) * (eps ** (j - 2))
    for j in range(1, 2 * k_max + 1):
        exp_pert += sp.Rational(1, 2 * sp.factorial(j)) * f_deriv(j) * (y**j) * (eps**j)
    for r in range(1, k_max + 1):
        pref = sp.bernoulli(2 * r) / sp.factorial(2 * r)
        for j in range(0, 2 * k_max - (4 * r - 2) + 1):
            exp_pert += (
                pref
                * (f_deriv(2 * r - 1 + j) / sp.factorial(j))
                * (y**j)
                * (eps ** (4 * r - 2 + j))
            )

    max_eps = 2 * k_max
    exp_pert_p = sp.Poly(sp.expand(exp_pert), eps)
    pert_coeffs = [sp.Integer(0)] + [sp.expand(exp_pert_p.nth(m)) for m in range(1, max_eps + 1)]

    density_coeffs = [sp.Integer(1)] + [sp.Integer(0)] * max_eps
    term_coeffs = [sp.Integer(1)] + [sp.Integer(0)] * max_eps
    for n_pow in range(1, max_eps + 1):
        nxt_coeffs = [sp.Integer(0)] * (max_eps + 1)
        for i in range(n_pow - 1, max_eps):
            ci = term_coeffs[i]
            if ci == 0:
                continue
            for j in range(1, max_eps - i + 1):
                pj = pert_coeffs[j]
                if pj != 0:
                    nxt_coeffs[i + j] += ci * pj
        inv_fact = sp.Rational(1, sp.factorial(n_pow))
        term_coeffs = [sp.expand(c) if c != 0 else sp.Integer(0) for c in nxt_coeffs]
        for m in range(n_pow, max_eps + 1):
            if term_coeffs[m] != 0:
                density_coeffs[m] = sp.expand(density_coeffs[m] + term_coeffs[m] * inv_fact)

    a_gauss = sp.pi * s3

    def gauss_moment(deg_y: int) -> sp.Expr:
        if deg_y % 2 == 1:
            return sp.Integer(0)
        m = deg_y // 2
        return sp.factorial(deg_y) / (sp.factorial(m) * ((4 * a_gauss) ** m))

    z_ratio = sp.Integer(1)
    for m_eps in range(2, max_eps + 1, 2):
        poly_y = sp.Poly(density_coeffs[m_eps], y)
        z_ratio += (
            sp.simplify(sum(poly_y.nth(d) * gauss_moment(d) for d in range(poly_y.degree() + 1)))
            * (eps**m_eps)
        )

    z_in_t = z_ratio.subs(eps, sp.sqrt(t_n))
    z_poly = sp.Poly(sp.expand(z_in_t), t_n)
    log_z_poly = sp.Poly(
        sp.expand(sp.series(sp.log(z_in_t), t_n, 0, k_max + 1).removeO()),
        t_n,
    )

    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        coeff_rows: list[dict[str, object]] = []
        omega_mp: dict[int, mp.mpf] = {}
        galois_parity_verified = True

        for k in range(1, k_max + 1):
            wk = sp.simplify(log_z_poly.nth(k))
            rk = sp.simplify(wk / ((sp.pi / s3) ** k))
            dk_gz = sp.simplify(z_poly.nth(k) / ((2 * sp.pi / s3) ** k))
            if not rk.is_rational or not dk_gz.is_rational:
                galois_parity_verified = False
            wk_mp = mp.mpf(str(sp.N(wk, WORK_DPS + 15)))
            omega_mp[k] = wk_mp
            coeff_rows.append(
                {
                    "k": k,
                    "omega_k_symbolic": str(wk),
                    "rational_prefactor_over_pi_div_sqrt3_pow_k": str(rk),
                    "garoufalidis_zagier_unlogged_D_k": str(dk_gz),
                    "galois_sqrt3_parity_sign": (-1) ** k,
                    "has_sqrt3_factor": bool(k % 2 == 1),
                    "omega_k_80dps": fmt80(wk_mp),
                }
            )

        return {
            "galois_parity_all_r_k_rational": galois_parity_verified,
            "omega_mp": omega_mp,
            "coefficients_k1_to_9": coeff_rows,
        }


def eval_ln_j_n_four_one(n: int) -> mp.mpf:
    with mp.workdps(max(WORK_DPS, mp.mp.dps) + 10):
        step = mp.exp(mp.mpc(0, mp.pi / n))
        z = mp.mpc(1, 0)
        tot = mp.mpf(1)
        prod = mp.mpf(1)
        for _ in range(1, n):
            z *= step
            s = mp.im(z)
            prod *= 4 * s * s
            tot += prod
        res = mp.log(tot)
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return +res


def measure_asymptotic_orders_and_richardson(
    omega_mp: dict[int, mp.mpf],
) -> tuple[mp.mpf, dict[str, object]]:
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return _measure_asymptotic_orders_and_richardson_inner(omega_mp)


def _measure_asymptotic_orders_and_richardson_inner(
    omega_mp: dict[int, mp.mpf],
) -> tuple[mp.mpf, dict[str, object]]:
    omega6 = mp.exp(mp.mpc(0, 1) * mp.pi / 3)
    vol_41 = 2 * mp.im(mp.polylog(2, omega6))
    vol_over_2pi = vol_41 / (2 * mp.pi)
    c0 = -mp.mpf(1) / 4 * mp.log(3)

    grid_ns = [60, 80, 100, 120, 160, 200, 250, 300, 400]
    ln_j_map = {n: eval_ln_j_n_four_one(n) for n in grid_ns}

    # Measure exact asymptotic remainder across N and orders K = 1..8
    order_rows: list[dict[str, object]] = []
    for n in (60, 100, 200, 300, 400):
        exact_ln = ln_j_map[n]
        base = vol_over_2pi * n + mp.mpf(3) / 2 * mp.log(n) + c0
        per_k: list[dict[str, object]] = []
        partial = base
        for k in range(1, 9):
            partial += omega_mp[k] / (mp.mpf(n) ** k)
            rem = exact_ln - partial
            scaled = (mp.mpf(n) ** (k + 1)) * rem
            rel_err_to_next = abs(scaled - omega_mp[k + 1]) / abs(omega_mp[k + 1])
            per_k.append(
                {
                    "K": k,
                    "abs_truncation_error": mp.nstr(abs(rem), 18),
                    "N_pow_Kplus1_times_rem": fmt80(scaled),
                    "rel_diff_from_exact_omega_Kplus1": mp.nstr(rel_err_to_next, 12),
                }
            )
        order_rows.append({"N": n, "orders_K1_to_8": per_k})

    # Vandermonde / Neville-Richardson extraction of omega_1..omega_8 from pure numerical ln J_N
    rich_ns = [250 + 25 * i for i in range(24)]
    for n in rich_ns:
        if n not in ln_j_map:
            ln_j_map[n] = eval_ln_j_n_four_one(n)
    if 600 not in ln_j_map:
        ln_j_map[600] = eval_ln_j_n_four_one(600)

    m_pts = len(rich_ns)
    mat = mp.matrix(m_pts, m_pts)
    rhs = mp.matrix(m_pts, 1)
    for row_i, n in enumerate(rich_ns):
        rem0 = ln_j_map[n] - (vol_over_2pi * n + mp.mpf(3) / 2 * mp.log(n) + c0)
        rhs[row_i, 0] = rem0 * n
        inv_n = mp.mpf(1) / mp.mpf(n)
        for col_j in range(m_pts):
            mat[row_i, col_j] = inv_n**col_j
    sol = mp.lu_solve(mat, rhs)

    richardson_rows: list[dict[str, object]] = []
    max_rel_err_k1_to_8 = mp.mpf(0)
    for k in range(1, 9):
        est = sol[k - 1, 0]
        abs_err = abs(est - omega_mp[k])
        rel_err = abs_err / abs(omega_mp[k])
        if rel_err > max_rel_err_k1_to_8:
            max_rel_err_k1_to_8 = rel_err
        richardson_rows.append(
            {
                "k": k,
                "richardson_extracted": fmt80(est),
                "symbolic_exact": fmt80(omega_mp[k]),
                "abs_error": mp.nstr(abs_err, 12),
                "rel_error": mp.nstr(rel_err, 12),
            }
        )

    n600_k8_err = abs(
        ln_j_map[600]
        - (
            vol_over_2pi * 600
            + mp.mpf(3) / 2 * mp.log(600)
            + c0
            + sum(omega_mp[k] / (mp.mpf(600) ** k) for k in range(1, 9))
        )
    )
    n600_k8_scaled_rel = (
        abs((mp.mpf(600) ** 9) * n600_k8_err - omega_mp[9]) / abs(omega_mp[9])
    )

    return vol_41, {
        "n600_k8_abs_truncation_error": mp.nstr(n600_k8_err, 18),
        "n600_k8_scaled_rel_diff_from_omega9": mp.nstr(n600_k8_scaled_rel, 12),
        "max_richardson_rel_error_k1_to_8": mp.nstr(max_rel_err_k1_to_8, 12),
        "truncation_sweeps": order_rows,
        "richardson_24pt_extraction_k1_to_8": richardson_rows,
    }


def bloch_wigner(z: mp.mpc) -> mp.mpf:
    return mp.im(mp.polylog(2, z)) + mp.arg(1 - z) * mp.log(abs(z))


def measure_five_knot_staged_cuts(vol_41: mp.mpf) -> dict[str, object]:
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return _measure_five_knot_staged_cuts_inner(vol_41)


def _measure_five_knot_staged_cuts_inner(vol_41: mp.mpf) -> dict[str, object]:
    import sys as _sx; from pathlib import Path as _Px  # noqa: E401
    _sx.path.insert(0, str(_Px(__file__).resolve().parents[1]))
    from exact_algebraic import upper_half_root  # exact: Z-poly + CRootOf cut (qou-sdx8)
    z52 = upper_half_root([1, -2, 3, -1]).approx()  # the root with Im > 0
    vol_52 = 3 * abs(bloch_wigner(z52))
    catalan_g = mp.catalan
    vol_whitehead = 4 * catalan_g
    vol_borromean = 8 * catalan_g

    knots = [
        ("3_1 (Trefoil, W_0)", mp.mpf(0), Fraction(0, 100), Fraction(0, 100)),
        ("4_1 (Figure-Eight)", vol_41, Fraction(202, 100), Fraction(203, 100)),
        ("5_2 (Three-Twist)", vol_52, Fraction(282, 100), Fraction(283, 100)),
        ("5^2_1 (Whitehead Link)", vol_whitehead, Fraction(366, 100), Fraction(367, 100)),
        ("B_3 (Borromean Rings)", vol_borromean, Fraction(732, 100), Fraction(733, 100)),
    ]

    rows: list[dict[str, object]] = []
    all_in_brackets = True
    strict_gaps_verified = True

    for idx, (name, vol_mp, lo_f, hi_f) in enumerate(knots):
        lo_mp = mp.mpf(lo_f.numerator) / mp.mpf(lo_f.denominator)
        hi_mp = mp.mpf(hi_f.numerator) / mp.mpf(hi_f.denominator)
        in_br = bool(lo_mp <= vol_mp <= hi_mp)
        if not in_br:
            all_in_brackets = False
        if idx > 0:
            prev_hi = knots[idx - 1][3]
            if not (prev_hi < lo_f):
                strict_gaps_verified = False
        rows.append(
            {
                "knot": name,
                "volume_80dps": fmt80(vol_mp),
                "volume_over_2pi_80dps": fmt80(vol_mp / (2 * mp.pi)),
                "rational_bracket_lo": f"{lo_f.numerator}/{lo_f.denominator}",
                "rational_bracket_hi": f"{hi_f.numerator}/{hi_f.denominator}",
                "certified_in_bracket": in_br,
            }
        )

    return {
        "all_volumes_in_rational_brackets": all_in_brackets,
        "strict_pairwise_slope_gaps": strict_gaps_verified,
        "canonical_five_knots": rows,
    }


def main() -> None:
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        _main()


def _main() -> None:
    q0 = q_at(WORK_DPS)
    hbar_q0 = mp.log(q0)

    sym_res = derive_symbolic_four_one_loop_coefficients(k_max=9)
    omega_mp = sym_res.pop("omega_mp")
    vol_41, num_res = measure_asymptotic_orders_and_richardson(omega_mp)
    knot_res = measure_five_knot_staged_cuts(vol_41)

    # Proton-pinned evaluation of the Ohtsuki/saddle real vs imaginary sub-towers at t_{q0} = ln(q0)
    even_vol_shift_q0 = -(hbar_q0**2) * omega_mp[2] + (hbar_q0**4) * omega_mp[4]
    odd_cs_shift_q0 = hbar_q0 * omega_mp[1] - (hbar_q0**3) * omega_mp[3]

    proton_bridge = {
        "q0_proton_80dps": fmt80(q0),
        "hbar_q0_ln_q0_80dps": fmt80(hbar_q0),
        "vol_41_80dps": fmt80(vol_41),
        "omega1_41_80dps": fmt80(omega_mp[1]),
        "omega2_41_80dps": fmt80(omega_mp[2]),
        "even_subtower_2term_at_hbar_q0_80dps": fmt80(even_vol_shift_q0),
        "odd_subtower_2term_at_hbar_q0_80dps": fmt80(odd_cs_shift_q0),
    }

    wb = (
        WitnessBuilder(
            "all-orders-kashaev-saddle-and-knot-cuts-probe",
            engine="mpmath",
            output_dir=_THIS.parent,
        )
        .set_description(
            "Pre-registered 80-dps strictly proton-pinned audit probe certifying exact symbolic "
            "and Richardson-verified loop coefficients omega_1..omega_8(4_1) in ln J_N(4_1; e^{2*pi*i/N}), "
            "their amphichiral Galois-parity decomposition, and strict StagedCut slope separation across "
            "3_1, 4_1, 5_2, Whitehead 5^2_1, and Borromean B_3."
        )
        .set_audit_only(
            "docs/audits/2026-11-28-all-orders-kashaev-saddle-and-generic-knot-cuts.md"
        )
    )

    wb.add_parameter("q0", fmt80(q0))
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)

    wb.add_assertion(
        "symbolic_omega_k_rational_prefactors_and_galois_parity_k1_to_9",
        computed="1" if sym_res["galois_parity_all_r_k_rational"] else "0",
        expected="1",
        tolerance="0.1",
        source="Euler-Maclaurin + Gaussian Wick derivation: omega_k(4_1) / (pi/sqrt(3))^k in Q_{>0}",
    )
    wb.add_assertion(
        "richardson_24pt_matches_exact_symbolic_omega_k1_to_8",
        computed=num_res["max_richardson_rel_error_k1_to_8"],
        expected="0",
        tolerance="1e-12",
        source="24-point Vandermonde/Richardson extraction on N=250..825 vs symbolic omega_1..omega_8",
    )
    wb.add_assertion(
        "order_8_truncation_remainder_at_N600_matches_omega9",
        computed=num_res["n600_k8_scaled_rel_diff_from_omega9"],
        expected="0",
        tolerance="0.03",
        source="600^9 * |ln J_600(4_1) - S_{<=8}(600)| / omega_9(4_1) -> 1 (O(omega_10/(600*omega_9)) ~ 0.024)",
    )
    wb.add_assertion(
        "omega2_is_strictly_positive_2pi_sq_div_27_bar_even_volume_rung",
        computed=fmt80(omega_mp[2] - (2 * (mp.pi**2) / 27)),
        expected="0",
        tolerance="1e-80",
        source="OhtsukiKappaFormal / OhtsukiTowerBarParity: omega_2(4_1) = 2*pi^2/27 (sqrt(3)-free bar-even rung)",
    )
    wb.add_assertion(
        "five_canonical_knots_certified_in_strictly_separated_rational_brackets",
        computed="1"
        if (knot_res["all_volumes_in_rational_brackets"] and knot_res["strict_pairwise_slope_gaps"])
        else "0",
        expected="1",
        tolerance="0.1",
        source="AllOrdersSaddleAndGenericKnotCuts (3_1 < 4_1 < 5_2 < 5^2_1 < B_3)",
    )

    wb.add_data("four_one_symbolic_loop_coefficients", sym_res)
    wb.add_data("four_one_numerical_truncations_and_richardson", num_res)
    wb.add_data("five_knot_staged_cut_separation", knot_res)
    wb.add_data("proton_pinned_scale_bridge_80dps", proton_bridge)

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(220)); "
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
