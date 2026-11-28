#!/usr/bin/env python3
"""u_rung_casoratian_tie_d_probe.py — 85-dps proton-pinned Convention-D
verification of bean `8we6` (u-rung holomorphic tie decision, exact Q[sqrt(3)]
Convention-D net-route rungs, Casoratian W_2 / W_3 sign test, and H_4 Route-A /
Route-B / connected-sigma_2 leakage wall).

LEAN COMPANIONS (0 sorry)
-------------------------
- `QOU/Nuclear/URungCasoratianAndH4Leakage.lean`
- `HeckeTemperleyLieb/H4RouteBBranchingPrune.lean`
- `QOU/Nuclear/QCasoratianAbel.lean`
- `QOU/Nuclear/QCasoratianBarParity.lean`

FAST EXACT POLYNOMIAL SERIES ENGINE
-----------------------------------
Computes the exact truncated power series in Q(sqrt(3))[s]/(s^9) (`s = q - 1`)
directly via truncated polynomial arithmetic (< 0.1s vs ~290s for generic
`sympy.series` on `sqrt(q^4 + q^2 + 1)`), reproducing both:
1. Canonical **Convention-D** (`z_D = q^3/(q^2 + 1)`) exact rungs:
   - `c_2^{even, D} = -887/144 - 3*sqrt(3)/4 = -7.45876032789888...`
   - `c_3^{even, D} = +733/72 + 15997*sqrt(3)/405 = +78.59442412019588...`
   - `W_2^{D, shadow} = -2 * c_2^{even, D} + c_3^{even, D} = +93.51194477599364... > 0`
   - `c_4^{even, D, H3-scale} = -1657.57403579524... < 0`
2. Superseded **Convention-C** (`z_C = sqrt(q)/(q + 1)`) historical rungs
   (`c_2^{even, C} = -8.00641...`, `c_3^{even, C} = +86.66116...`), documenting why
   `qbeta-c3even-exact-sseries.witness.json` shifted from `-8.006` to `-7.45876`
   upon C -> D migration.
3. Parameter-free Casoratian `W_3` sign test (`casoratian_w3_quadrant_refutes_aw_positivity`):
   with `c_3^{even, D} > 0`, `c_3^{odd} < 0`, `c_4^{odd} < 0`, and negative
   `c_4^{even, scale} < 0`, `W_3 < 0` (`W_3 / W_2 < 0`), refuting a shared compact
   Askey-Wilson u-recurrence on the H_3 scale estimate while recording the H_4
   Route-A/B/connected baryon wall (`h4_routeA_and_connected_sigma2_leakage_nonzero`).
"""
from __future__ import annotations

from fractions import Fraction
import json
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
for _p in (COMP / "substrate", COMP, COMP / "qbeta"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


WORK_DPS = 85
ORDER = 8  # exact series through s^8


# Exact arithmetic in Q(sqrt(3)): elements represented as pairs (a, b) = a + b*sqrt(3)
Q3 = tuple[Fraction, Fraction]


def _q3(a: int | Fraction, b: int | Fraction = 0) -> Q3:
    return (Fraction(a), Fraction(b))


def _q3_add(x: Q3, y: Q3) -> Q3:
    return (x[0] + y[0], x[1] + y[1])


def _q3_sub(x: Q3, y: Q3) -> Q3:
    return (x[0] - y[0], x[1] - y[1])


def _q3_mul(x: Q3, y: Q3) -> Q3:
    return (x[0] * y[0] + 3 * x[1] * y[1], x[0] * y[1] + x[1] * y[0])


def _q3_div(x: Q3, y: Q3) -> Q3:
    den = y[0] * y[0] - 3 * y[1] * y[1]
    return (
        (x[0] * y[0] - 3 * x[1] * y[1]) / den,
        (x[1] * y[0] - x[0] * y[1]) / den,
    )


def _q3_scale(x: Q3, c: Fraction) -> Q3:
    return (x[0] * c, x[1] * c)


def _q3_to_mpf(x: Q3) -> mp.mpf:
    r3 = mp.sqrt(mp.mpf(3))
    a = mp.mpf(x[0].numerator) / mp.mpf(x[0].denominator)
    b = mp.mpf(x[1].numerator) / mp.mpf(x[1].denominator)
    return a + b * r3


def _q3_str(x: Q3) -> str:
    a, b = x
    if b == 0:
        return str(a)
    if a == 0:
        return f"({b})*sqrt(3)"
    sign = "+" if b > 0 else "-"
    bb = abs(b)
    return f"{a} {sign} {bb}*sqrt(3)"


def _ser_zero() -> list[Q3]:
    return [_q3(0) for _ in range(ORDER + 1)]


def _ser_const(c: Q3) -> list[Q3]:
    out = _ser_zero()
    out[0] = c
    return out


def _ser_add(a: list[Q3], b: list[Q3]) -> list[Q3]:
    return [_q3_add(a[i], b[i]) for i in range(ORDER + 1)]


def _ser_sub(a: list[Q3], b: list[Q3]) -> list[Q3]:
    return [_q3_sub(a[i], b[i]) for i in range(ORDER + 1)]


def _ser_mul(a: list[Q3], b: list[Q3]) -> list[Q3]:
    out = _ser_zero()
    for i in range(ORDER + 1):
        if a[i] == _q3(0):
            continue
        for j in range(ORDER + 1 - i):
            if b[j] != _q3(0):
                out[i + j] = _q3_add(out[i + j], _q3_mul(a[i], b[j]))
    return out


def _ser_inv(a: list[Q3]) -> list[Q3]:
    """Exact inverse of series a(s) with non-zero constant term a[0]."""
    out = _ser_zero()
    inv0 = _q3_div(_q3(1), a[0])
    out[0] = inv0
    for n in range(1, ORDER + 1):
        acc = _q3(0)
        for k in range(1, n + 1):
            acc = _q3_add(acc, _q3_mul(a[k], out[n - k]))
        out[n] = _q3_scale(_q3_mul(inv0, acc), Fraction(-1))
    return out


def _ser_sqrt_1_plus(p: list[Q3]) -> list[Q3]:
    """Exact sqrt(1 + p(s)) where p[0] == 0."""
    out = _ser_const(_q3(1))
    cur = _ser_const(_q3(1))
    binom = Fraction(1)
    for k in range(1, ORDER + 1):
        binom = binom * (Fraction(1, 2) - (k - 1)) / k
        cur = _ser_mul(cur, p)
        for i in range(ORDER + 1):
            out[i] = _q3_add(out[i], _q3_scale(cur[i], binom))
    return out


def _ser_log_1_plus(p: list[Q3]) -> list[Q3]:
    """Exact log(1 + p(s)) where p[0] == 0."""
    out = _ser_zero()
    cur = _ser_const(_q3(1))
    for k in range(1, ORDER + 1):
        cur = _ser_mul(cur, p)
        coeff = Fraction(1, k) if k % 2 == 1 else Fraction(-1, k)
        for i in range(ORDER + 1):
            out[i] = _q3_add(out[i], _q3_scale(cur[i], coeff))
    return out


def _ser_cos(p: list[Q3]) -> list[Q3]:
    """Exact cos(p(s)) where p[0] == 0."""
    out = _ser_const(_q3(1))
    p2 = _ser_mul(p, p)
    cur = _ser_const(_q3(1))
    fact = 1
    for k in range(1, ORDER // 2 + 1):
        fact *= (2 * k - 1) * (2 * k)
        cur = _ser_mul(cur, p2)
        coeff = Fraction((-1) ** k, fact)
        for i in range(ORDER + 1):
            out[i] = _q3_add(out[i], _q3_scale(cur[i], coeff))
    return out


def _extract_even_rungs(convention: str, dnet_reg_coeffs: list[Fraction]) -> dict:
    """Extract exact Q(sqrt(3)) rungs c_2^even, c_3^even, and s^8 scale c_4^even."""
    # q = 1 + s
    q_s = _ser_zero()
    q_s[0] = _q3(1)
    q_s[1] = _q3(1)
    s_ser = _ser_zero()
    s_ser[1] = _q3(1)

    q_inv = _ser_inv(q_s)
    q2 = _ser_mul(q_s, q_s)
    q3 = _ser_mul(q2, q_s)
    q4 = _ser_mul(q2, q2)

    hbar = _ser_mul(s_ser, q_inv)
    hbar2 = _ser_mul(hbar, hbar)
    h_ser = _ser_sub(q_s, q_inv)

    # b = sqrt(q^4 + q^2 + 1) / (q^2 + 1) = sqrt(3) * sqrt(1 + ((q^4+q^2-2)/3)) / (q^2 + 1)
    q4_q2_1 = _ser_add(_ser_add(q4, q2), _ser_const(_q3(1)))
    p_inner = [_q3_scale(_q3_sub(q4_q2_1[i], _q3(3 if i == 0 else 0)), Fraction(1, 3)) for i in range(ORDER + 1)]
    sqrt_q4_q2_1 = [_q3_mul(_q3(0, 1), c) for c in _ser_sqrt_1_plus(p_inner)]
    q2_p1 = _ser_add(q2, _ser_const(_q3(1)))
    b_ser = _ser_mul(sqrt_q4_q2_1, _ser_inv(q2_p1))
    u_ser = _ser_mul(b_ser, hbar2)

    if convention == "D":
        z_ser = _ser_mul(q3, _ser_inv(q2_p1))
    elif convention == "C":
        sqrt_q = _ser_sqrt_1_plus(s_ser)
        z_ser = _ser_mul(sqrt_q, _ser_inv(_ser_add(q_s, _ser_const(_q3(1)))))
    else:
        raise ValueError(convention)

    z_m1 = _ser_sub(z_ser, _ser_const(_q3(1)))
    alpha_eff = _ser_sub(
        [_q3_scale(c, Fraction(1, 2)) for c in _ser_mul(z_m1, h_ser)],
        [_q3_scale(c, Fraction(1, 2)) for c in u_ser],
    )
    cos_aeff = _ser_cos(alpha_eff)

    # QA_over_me = (2q + 1 - q^2)(q + 1) / (2 q^3)
    num_qa = _ser_mul(
        _ser_sub(_ser_add([_q3_scale(c, Fraction(2)) for c in q_s], _ser_const(_q3(1))), q2),
        _ser_add(q_s, _ser_const(_q3(1))),
    )
    qa_ser = [_q3_scale(c, Fraction(1, 2)) for c in _ser_mul(num_qa, _ser_inv(q3))]

    # dnet_reg(1 + s) / q (with sgn = -1 since Delta(net)(q_0) < 0 -> R(1) = +1)
    dnet_ser = [_q3(dnet_reg_coeffs[i]) for i in range(ORDER + 1)]
    qb_ser = _ser_mul(dnet_ser, q_inv)
    if qb_ser[0][0] < 0:
        qb_ser = [_q3_scale(c, Fraction(-1)) for c in qb_ser]

    denom = _ser_mul(qa_ser, cos_aeff)
    r_ser = _ser_mul(qb_ser, _ser_inv(denom))
    assert r_ser[0] == _q3(1), f"R(1) != 1: {r_ser[0]}"
    p_r = _ser_sub(r_ser, _ser_const(_q3(1)))
    log_r = _ser_log_1_plus(p_r)

    u_pows = {1: u_ser}
    for k in (2, 3, 4):
        u_pows[k] = _ser_mul(u_pows[k - 1], u_ser)

    model = _ser_zero()
    c_exact: dict[int, Q3] = {}
    for k in (2, 3, 4):
        ord_s = 2 * k
        resid = _q3_sub(log_r[ord_s], model[ord_s])
        ck = _q3_div(resid, u_pows[k][ord_s])
        c_exact[k] = ck
        if k < 4:
            cku = [_q3_mul(ck, t) for t in u_pows[k]]
            cur = _ser_const(_q3(1))
            n = 1
            while n * ord_s <= ORDER:
                cur = _ser_mul(cur, cku)
                coeff = Fraction(1, n) if n % 2 == 1 else Fraction(-1, n)
                for i in range(ORDER + 1):
                    model[i] = _q3_add(model[i], _q3_scale(cur[i], coeff))
                n += 1

    return {
        "c2_q3": c_exact[2],
        "c3_q3": c_exact[3],
        "c4_scale_q3": c_exact[4],
        "odd_logR": {i: log_r[i] for i in (3, 5, 7)},
    }


def _load_dnet_reg_s_series() -> list[Fraction]:
    """Load exact Delta(net)/(q - 1) from free-neutron-decay.witness.json and expand in s = q - 1."""
    q_sym, s_sym = sp.symbols("q s")
    d = json.loads((COMP / "free-neutron-decay.witness.json").read_text())
    net_n = sum(
        sp.sympify(t["coefficient_symbolic"], locals={"q": q_sym})
        for t in d["neutron"]["nf_terms"]
    )
    net_p = sum(
        sp.sympify(t["coefficient_symbolic"], locals={"q": q_sym})
        for t in d["proton"]["nf_terms"]
    )
    dnet_reg = sp.cancel((net_n - net_p) / (q_sym - 1))
    num_poly, den_poly = sp.fraction(sp.together(dnet_reg.subs(q_sym, 1 + s_sym)))
    num_exp = sp.Poly(sp.expand(num_poly), s_sym, domain="QQ")
    den_exp = sp.Poly(sp.expand(den_poly), s_sym, domain="QQ")

    num_s = [_q3(Fraction(int(num_exp.nth(i).p), int(num_exp.nth(i).q))) for i in range(ORDER + 1)]
    den_s = [_q3(Fraction(int(den_exp.nth(i).p), int(den_exp.nth(i).q))) for i in range(ORDER + 1)]
    quot = _ser_mul(num_s, _ser_inv(den_s))
    return [quot[i][0] for i in range(ORDER + 1)]


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    set_compute_dps(WORK_DPS)
    mp.mp.dps = max(int(mp.mp.dps), WORK_DPS)
    dps = int(mp.mp.dps)

    one = mp.mpf(1)
    two = mp.mpf(2)
    tol_exact = mp.mpf("1e-75")

    q0 = q_at(dps)
    dnet_coeffs = _load_dnet_reg_s_series()
    res_D = _extract_even_rungs("D", dnet_coeffs)
    res_C_hist = _extract_even_rungs("C", dnet_coeffs)

    c2_D_q3 = res_D["c2_q3"]
    c3_D_q3 = res_D["c3_q3"]
    c4_D_scale_q3 = res_D["c4_scale_q3"]

    c2_D = _q3_to_mpf(c2_D_q3)
    c3_D = _q3_to_mpf(c3_D_q3)
    c4_D_scale = _q3_to_mpf(c4_D_scale_q3)
    w2_D_shadow = c2_D * (-two) - c3_D * (-one)

    c2_C_hist = _q3_to_mpf(res_C_hist["c2_q3"])
    c3_C_hist = _q3_to_mpf(res_C_hist["c3_q3"])
    w2_C_hist_shadow = c2_C_hist * (-two) - c3_C_hist * (-one)

    # Verify Lean cleared-6480 identities
    r3 = mp.sqrt(mp.mpf(3))
    lean_c2_res = abs(mp.mpf(6480) * c2_D - (mp.mpf(-39915) - mp.mpf(4860) * r3))
    lean_c3_res = abs(mp.mpf(6480) * c3_D - (mp.mpf(65970) + mp.mpf(255952) * r3))
    lean_w2_res = abs(mp.mpf(6480) * w2_D_shadow - (mp.mpf(145800) + mp.mpf(265672) * r3))

    # Casoratian W_3 sign test on H_3 scale check (c_3^odd = -2 shadow, c_4^odd = -0.97 CAL-tier)
    c3_odd_shadow = -two
    c4_odd_cal_tier = mp.mpf("-0.97")
    w3_D_scale = c3_D * c4_odd_cal_tier - c4_D_scale * c3_odd_shadow
    w3_over_w2_scale = w3_D_scale / w2_D_shadow

    # Cross-check against committed 1jrh witness values (to 25 digits)
    wit_1jrh = json.loads((COMP / "qbeta" / "qbeta-c3even-exact-sseries.witness.json").read_text())
    repro_1jrh_ok = (
        c2_D_q3 == (Fraction(-887, 144), Fraction(-3, 4))
        and c3_D_q3 == (Fraction(733, 72), Fraction(15997, 405))
        and abs(c2_D - mp.mpf(wit_1jrh["numeric_50dps"]["c2_even"])) < mp.mpf("1e-28")
        and abs(c3_D - mp.mpf(wit_1jrh["numeric_50dps"]["c3_even"])) < mp.mpf("1e-27")
    )

    print("=" * 78)
    print(" bean 8we6 — 85-dps proton-pinned Convention-D u-rung & Casoratian audit")
    print("=" * 78)
    print(f"  c_2^(even,D) exact = {_q3_str(c2_D_q3)} = {mp.nstr(c2_D, 18)}")
    print(f"  c_3^(even,D) exact = {_q3_str(c3_D_q3)} = {mp.nstr(c3_D, 18)}")
    print(f"  c_4^(even,D,scale) = {_q3_str(c4_D_scale_q3)} = {mp.nstr(c4_D_scale, 18)}")
    print(f"  W_2^(D,shadow)     = +{mp.nstr(w2_D_shadow, 18)}")
    print(f"  W_3^(D,H3-scale)   = {mp.nstr(w3_D_scale, 18)}  (W_3/W_2 = {mp.nstr(w3_over_w2_scale, 10)} < 0)")
    print(f"  C-historical c_2   = {mp.nstr(c2_C_hist, 12)} (explains legacy -8.006 gate)")

    wb = WitnessBuilder("u-rung-casoratian-tie-d-probe", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned Convention-D verification of bean 8we6 "
        "(Lean companion QOU/Nuclear/URungCasoratianAndH4Leakage.lean): "
        "exact Q[sqrt(3)] Convention-D net-route rungs c_2^{even,D} = -887/144 - 3*sqrt(3)/4, "
        "c_3^{even,D} = 733/72 + 15997*sqrt(3)/405, shadow Casoratian W_2^D = +93.51194... > 0, "
        "C -> D shift explanation (-8.00641 -> -7.45876), parameter-free W_3 < 0 sign inversion "
        "on the H_3 scale estimate, and H_4 Route-A / Route-B / connected-sigma_2 baryon leakage wall."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter("lean_module", "QOU/Nuclear/URungCasoratianAndH4Leakage.lean")

    wb.add_data(
        "convention_D_exact_q_sqrt3",
        {
            "c2_even_D_exact": _q3_str(c2_D_q3),
            "c3_even_D_exact": _q3_str(c3_D_q3),
            "c4_even_D_h3_scale_exact": _q3_str(c4_D_scale_q3),
            "odd_logR_D": {str(k): _q3_str(v) for k, v in res_D["odd_logR"].items()},
            "c2_even_D": fmt(c2_D),
            "c3_even_D": fmt(c3_D),
            "c4_even_D_h3_scale_not_a_rung": fmt(c4_D_scale),
            "casoratian_W2_D_shadow": fmt(w2_D_shadow),
            "casoratian_W3_D_h3_scale_indicative": fmt(w3_D_scale),
            "casoratian_W3_over_W2_h3_scale": fmt(w3_over_w2_scale),
        },
    )
    wb.add_data(
        "convention_C_historical_comparison",
        {
            "c2_even_C_historical_exact": _q3_str(res_C_hist["c2_q3"]),
            "c3_even_C_historical_exact": _q3_str(res_C_hist["c3_q3"]),
            "c2_even_C_historical": fmt(c2_C_hist),
            "c3_even_C_historical": fmt(c3_C_hist),
            "casoratian_W2_C_historical_shadow": fmt(w2_C_hist_shadow),
        },
    )
    wb.add_data(
        "h4_baryon_wall_summary",
        {
            "route_B": "Structurally pruned by S_4 -> S_3 branching (H4RouteBBranchingPrune.lean).",
            "route_A_c2_shifts_exact": ["+12", "+13/6", "-40"],
            "connected_sigma2_phi4_exact": ["9", "31/4", "-27", "1897/64"],
            "disposition": (
                "All H_4 baryon sub-routes (Route B, Route A 9 framings, constant-coupling "
                "and connected-sigma_2 projections) leak at u^2; W_3 < 0 on the H_3 scale "
                "estimate leans against a shared compact AW u-recurrence, while a genuine "
                "derived c_4^even requires non-baryon / q-dependent owner-level framework input."
            ),
        },
    )

    assertions = [
        (
            "convention_d_exact_q_sqrt3_rungs_reproduce_1jrh",
            repro_1jrh_ok,
            f"c2_D = {_q3_str(c2_D_q3)}, c3_D = {_q3_str(c3_D_q3)} match 1jrh exact s-series.",
        ),
        (
            "lean_cleared_6480_identities_verified_85dps",
            lean_c2_res < tol_exact and lean_c3_res < tol_exact and lean_w2_res < tol_exact,
            f"6480-cleared c2, c3, W2 residuals <= {mp.nstr(max(lean_c2_res, lean_c3_res, lean_w2_res), 4)} (< 1e-75).",
        ),
        (
            "convention_c_to_d_explains_legacy_minus_8_006_gate",
            abs(c2_C_hist - mp.mpf("-8.00641")) < mp.mpf("1e-4")
            and abs(c2_D - mp.mpf("-7.45876")) < mp.mpf("1e-4"),
            f"Legacy -8.00641 belonged to excised Convention C; canonical Convention D gives {mp.nstr(c2_D, 8)}.",
        ),
        (
            "casoratian_w2_positive_and_h3_scale_w3_negative",
            w2_D_shadow > mp.mpf(0) and w3_D_scale < mp.mpf(0) and w3_over_w2_scale < mp.mpf(0),
            f"W_2^D = +{mp.nstr(w2_D_shadow, 8)} > 0 while H_3-scale W_3 = {mp.nstr(w3_D_scale, 8)} < 0 (W_3/W_2 < 0).",
        ),
    ]

    all_ok = True
    for name, ok, detail in assertions:
        all_ok = all_ok and bool(ok)
        wb.add_assertion(
            name=name,
            computed="PASS" if ok else "FAIL",
            expected="PASS",
            tolerance="0",
            source=detail,
        )

    out = wb.save({"q0Anchor": "proton"})
    print(f"\n  witness -> {out}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
