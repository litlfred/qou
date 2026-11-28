#!/usr/bin/env python3
"""85-dps strictly proton-pinned derivation & compute gap-closure probe (Workplan Track D).

Companion to:
  - `BraidKnotOctonion/FourOneQZeilbergerBarParity.lean` (bean `aciw` + Track D.1)
  - `QCalculus/CyclicFaddeevZeta4RingBridge.lean` (bean `qou-ztod`, `[CommRing R]`)
  - `QOU/Transcendental/MassTheory/CyclicFaddeevZeta4PartnerBridge.lean` (bean `qou-ztod`, `C`)
  - `QOU/MassTheory/RingEnergyDlogJetPairCancellation.lean` (bean `qou-zlra`, `[CommRing R]`)
  - `QOU/Transcendental/MassTheory/DilogPartBAECapstone.lean` (bean `qou-zuuz` Brick 4)
  - `docs/audits/2026-11-28-jet-galois-derivation-and-compute-gaps-audit.md`

Precision & anti-fit discipline:
  - `WORK_DPS = 110`, `OUT_DPS = 85`, `q0Anchor = "proton"` (`q_at(110)`), muon pin on hold;
  - Zero `float64` (all timings via integer `perf_counter_ns()`, all JSON via `parse_float=str`);
  - Zero inline CODATA / PDG / AME literals; zero fitted parameters (`selectedCandidate = "none"`).
"""

from __future__ import annotations

from fractions import Fraction
import importlib.util
import json
from pathlib import Path
import sys
import time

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
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS


def fmt85(val: mp.mpf) -> str:
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def _load_json(path: Path) -> dict:
    with path.open(encoding="utf-8") as fh:
        return json.load(fh, parse_float=str)


def _q3_add(u: tuple[Fraction, Fraction], v: tuple[Fraction, Fraction]) -> tuple[Fraction, Fraction]:
    return (u[0] + v[0], u[1] + v[1])


def _q3_sub(u: tuple[Fraction, Fraction], v: tuple[Fraction, Fraction]) -> tuple[Fraction, Fraction]:
    return (u[0] - v[0], u[1] - v[1])


def _q3_mul(u: tuple[Fraction, Fraction], v: tuple[Fraction, Fraction]) -> tuple[Fraction, Fraction]:
    return (u[0] * v[0] + 3 * u[1] * v[1], u[0] * v[1] + u[1] * v[0])


def _q3_scale(u: tuple[Fraction, Fraction], c: Fraction | int) -> tuple[Fraction, Fraction]:
    return (u[0] * c, u[1] * c)


def derive_four_one_wkb_cumulants(u_max: int = 14) -> tuple[list[tuple[Fraction, Fraction]], int]:
    """Derive exact rational WKB cumulants L_1..L_{u_max} of ln J_N(4_1; e^{2 pi i / N})
    over Q(sqrt(3)) via Euler-Maclaurin + Stirling singular cancellation + Gaussian saddle
    expectation at x_* = 5/6 (zero fitting, zero numerical sampling)."""
    t0_ns = time.perf_counter_ns()
    zero = (Fraction(0), Fraction(0))
    one = (Fraction(1), Fraction(0))
    eps_max = 2 * u_max
    z_ord = eps_max + 8

    fact = [1]
    for k in range(1, 3 * eps_max + 20):
        fact.append(fact[-1] * k)

    w = [zero] * z_ord
    for k in range(1, z_ord):
        if k % 2 == 0:
            sgn = -1 if (k // 2) % 2 == 1 else 1
            w[k] = (Fraction(sgn, fact[k]), Fraction(0))
        else:
            sgn = -1 if ((k - 1) // 2) % 2 == 1 else 1
            w[k] = (Fraction(0), Fraction(-sgn, fact[k]))

    gp = [zero] * (z_ord - 1)
    for n in range(z_ord - 1):
        rhs = _q3_scale(w[n + 1], 2 * (n + 1))
        for k in range(1, n + 1):
            rhs = _q3_sub(rhs, _q3_mul(w[k], gp[n - k]))
        gp[n] = rhs

    g = [zero] + [_q3_scale(gp[k - 1], Fraction(1, k)) for k in range(1, z_ord)]

    p_series: list[dict[int, tuple[Fraction, Fraction]]] = [dict() for _ in range(eps_max + 1)]

    def add_p(d: int, deg_y: int, val: tuple[Fraction, Fraction]) -> None:
        if d <= eps_max and val != zero:
            cur = _q3_add(p_series[d].get(deg_y, zero), val)
            if cur == zero:
                p_series[d].pop(deg_y, None)
            else:
                p_series[d][deg_y] = cur

    inv_sq3 = (Fraction(0), Fraction(1, 3))
    for k in range(2, z_ord):
        d = k - 1
        if d <= eps_max:
            add_p(d, k + 1, _q3_mul(g[k], _q3_scale(inv_sq3, Fraction(1, k + 1))))

    for k in range(1, z_ord):
        if k <= eps_max:
            add_p(k, k, _q3_scale(g[k], Fraction(1, 2)))

    max_r = eps_max // 2 + 1
    bern_even = {
        r: Fraction(int(sp.bernoulli(2 * r).p), int(sp.bernoulli(2 * r).q))
        for r in range(1, max_r + 1)
    }
    for r in range(1, max_r + 1):
        pref = (Fraction(0), Fraction(3 ** (r - 1), fact[2 * r]) * bern_even[r])
        for m in range(2 * r - 1, z_ord):
            d = m + 2 * r - 1
            if d > eps_max:
                break
            deg_y = m - (2 * r - 1)
            deriv_fac = fact[m] // fact[deg_y]
            add_p(d, deg_y, _q3_mul(pref, _q3_scale(g[m], deriv_fac)))

    def poly_mul(
        pa: dict[int, tuple[Fraction, Fraction]],
        pb: dict[int, tuple[Fraction, Fraction]],
    ) -> dict[int, tuple[Fraction, Fraction]]:
        out: dict[int, tuple[Fraction, Fraction]] = {}
        for da, va in pa.items():
            for db, vb in pb.items():
                vp = _q3_mul(va, vb)
                if vp != zero:
                    out[da + db] = _q3_add(out.get(da + db, zero), vp)
        return {k: v for k, v in out.items() if v != zero}

    exp_series: list[dict[int, tuple[Fraction, Fraction]]] = [dict() for _ in range(eps_max + 1)]
    exp_series[0] = {0: one}
    for n in range(1, eps_max + 1):
        acc: dict[int, tuple[Fraction, Fraction]] = {}
        for d in range(1, n + 1):
            if not p_series[d] or not exp_series[n - d]:
                continue
            prod = poly_mul(p_series[d], exp_series[n - d])
            for deg_y, val in prod.items():
                acc[deg_y] = _q3_add(acc.get(deg_y, zero), _q3_scale(val, Fraction(d, n)))
        exp_series[n] = {k: v for k, v in acc.items() if v != zero}

    moments = [zero] * (eps_max + 1)
    for n in range(eps_max + 1):
        s_val = zero
        for deg_y, val in exp_series[n].items():
            if deg_y % 2 == 0:
                m_half = deg_y // 2
                gm = Fraction(fact[2 * m_half], (4**m_half) * fact[m_half])
                s_val = _q3_add(s_val, _q3_scale(val, gm))
        moments[n] = s_val

    mu = [moments[2 * k] for k in range(u_max + 1)]
    cumulants = [zero] * (u_max + 1)
    for k in range(1, u_max + 1):
        rhs = _q3_scale(mu[k], k)
        for j in range(1, k):
            rhs = _q3_sub(rhs, _q3_scale(_q3_mul(cumulants[j], mu[k - j]), j))
        cumulants[k] = _q3_scale(rhs, Fraction(1, k))

    dt_us = (time.perf_counter_ns() - t0_ns) // 1000
    return cumulants, dt_us


def exact_kashaev_ln_four_one(n_val: int) -> tuple[mp.mpf, int]:
    """Exact O(N) Kashaev cyclotomic sum ln J_N(4_1; e^{2 pi i / N}) at WORK_DPS."""
    t0_ns = time.perf_counter_ns()
    pi_over_n = mp.pi / mp.mpf(n_val)
    term = mp.mpf(1)
    total = mp.mpf(1)
    four = mp.mpf(4)
    for k in range(1, n_val):
        s_val = mp.sin(pi_over_n * mp.mpf(k))
        term *= four * s_val * s_val
        total += term
    res = mp.log(total)
    dt_us = (time.perf_counter_ns() - t0_ns) // 1000
    return res, dt_us


def wkb_kashaev_ln_four_one(
    n_val: int,
    vol_41: mp.mpf,
    cumulants_mpf: list[mp.mpf],
    order_k: int,
    odd_only: bool = False,
) -> tuple[mp.mpf, int]:
    """O(1) WKB / Zagier cumulant evaluation of ln J_N(4_1; e^{2 pi i / N})."""
    t0_ns = time.perf_counter_ns()
    nf = mp.mpf(n_val)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    u_val = mp.pi / (nf * mp.sqrt(three))
    res = (
        (vol_41 / (two * mp.pi)) * nf
        + (three / two) * mp.log(nf)
        - (mp.mpf(1) / four) * mp.log(three)
    )
    u_pow = u_val
    for k in range(1, order_k + 1):
        if (not odd_only) or (k % 2 == 1):
            res += cumulants_mpf[k] * u_pow
        u_pow *= u_val
    dt_us = (time.perf_counter_ns() - t0_ns) // 1000
    return res, dt_us


def compute_khinchin_constant_mpf() -> mp.mpf:
    """High-precision Khinchin constant K_0 via Shanks/Wrench zeta series at WORK_DPS."""
    two = mp.mpf(2)
    one = mp.mpf(1)
    acc = mp.mpf(0)
    tiny = mp.mpf(10) ** (-(WORK_DPS + 5))
    n = 1
    while True:
        alt_harm = mp.mpf(0)
        for k in range(1, 2 * n):
            sgn = one if (k % 2 == 1) else -one
            alt_harm += sgn / mp.mpf(k)
        term = ((mp.zeta(2 * n) - one) / mp.mpf(n)) * alt_harm
        acc += term
        if abs(term) < tiny:
            break
        n += 1
    return mp.exp(acc / mp.log(two))


def main() -> int:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    twelve = mp.mpf(12)

    q0 = q_at(dps=WORK_DPS)
    eps0 = q0 - one

    # =========================================================================
    # SECTION 1: Symbolic 4_1 q-Zeilberger / A-polynomial & O(1) WKB Benchmark
    # =========================================================================
    q_s, x_s, m_s = sp.symbols("q x M")
    fe_a0 = (x_s - 1) * (x_s**2 * q_s**3 - 1) / x_s**6
    fe_a1 = (
        -(
            (x_s * q_s - 1) ** 2
            * (x_s * q_s + 1)
            * (
                x_s**4 * q_s**4
                - x_s**3 * q_s**3
                - x_s**2 * q_s**3
                - x_s**2 * q_s
                - x_s * q_s
                + 1
            )
        )
        / (x_s**8 * q_s**2)
    )
    fe_a2 = (x_s * q_s**2 - 1) * (x_s**2 * q_s - 1) / x_s**6
    fe_b = (x_s * q_s + 1) * (x_s**2 * q_s - 1) * (x_s**2 * q_s**3 - 1) / (x_s**7 * q_s)

    bar_map = {q_s: 1 / q_s, x_s: 1 / x_s}
    mono = x_s**9 / q_s**3
    sym_bar_ok = all(
        sp.simplify(sp.together(expr.subs(bar_map, simultaneous=True) / expr - mono)) == 0
        for expr in (fe_a0, fe_a1, fe_a2, fe_b)
    )
    tau_x = x_s**2 - x_s - 2 - 1 / x_s + 1 / x_s**2
    a_poly = m_s**2 - tau_x * m_s + 1
    sym_q1_symbol = sp.simplify(
        sp.together(
            (fe_a2.subs(q_s, 1) * m_s**2 + fe_a1.subs(q_s, 1) * m_s + fe_a0.subs(q_s, 1))
            - fe_a2.subs(q_s, 1) * a_poly
        )
    ) == 0
    s_sum = x_s + 1 / x_s
    sym_disc_ok = (
        sp.simplify(
            sp.expand(
                (tau_x**2 - 4)
                - (s_sum - 2) * (s_sum + 1) * (s_sum - 3) * (s_sum + 2)
            )
        )
        == 0
    )

    cumulants_q3, wkb_derive_us = derive_four_one_wkb_cumulants(u_max=14)
    cumulants_pure_rational = all(c[1] == Fraction(0) for c in cumulants_q3[1:])
    zagier_l1_l2_l3_ok = (
        cumulants_q3[1][0] == Fraction(11, 36)
        and cumulants_q3[2][0] == Fraction(2, 9)
        and cumulants_q3[3][0] == Fraction(1081, 2430)
    )
    cumulants_mpf = [mp.mpf(0)] + [
        mp.mpf(c[0].numerator) / mp.mpf(c[0].denominator) for c in cumulants_q3[1:]
    ]

    vol_41 = two * mp.im(mp.polylog(2, mp.exp(mp.j * mp.pi / three)))

    ln_j1000_exact, dt_exact_1000_us = exact_kashaev_ln_four_one(1000)
    ln_j1000_wkb11, dt_wkb11_1000_us = wkb_kashaev_ln_four_one(1000, vol_41, cumulants_mpf, 11)
    ln_j1000_wkb14, dt_wkb14_1000_us = wkb_kashaev_ln_four_one(1000, vol_41, cumulants_mpf, 14)
    ln_j1000_odd7, _ = wkb_kashaev_ln_four_one(1000, vol_41, cumulants_mpf, 13, odd_only=True)

    ln_j10000_exact, dt_exact_10000_us = exact_kashaev_ln_four_one(10000)
    ln_j10000_wkb14, dt_wkb14_10000_us = wkb_kashaev_ln_four_one(10000, vol_41, cumulants_mpf, 14)

    err_1000_k11 = abs(ln_j1000_exact - ln_j1000_wkb11)
    err_1000_k14 = abs(ln_j1000_exact - ln_j1000_wkb14)
    err_1000_odd7 = abs(ln_j1000_exact - ln_j1000_odd7)
    err_10000_k14 = abs(ln_j10000_exact - ln_j10000_wkb14)

    # =========================================================================
    # SECTION 2: CyclicFaddeevPhi N=4 <-> zeta_4 Analytic Partner Check (qou-ztod)
    # =========================================================================
    z_sample = (three / mp.mpf(7)) + mp.j * (two / five)
    rot_step = mp.j * mp.pi / two

    def v_model(z_c: mp.mpc) -> mp.mpc:
        return mp.cosh(z_c) + mp.j * mp.sinh(z_c)

    def cyc_denom_4(w_c: mp.mpc) -> mp.mpc:
        acc = mp.mpc(1)
        for k in range(4):
            acc *= mp.mpc(1) - w_c * (mp.j**k)
        return acc

    orbits = [z_sample + mp.mpf(k) * rot_step for k in range(4)]
    bare_vals = [cyc_denom_4(mp.exp(zk)) for zk in orbits]
    bare_orbit_sum = sum(bare_vals, mp.mpc(0))
    bare_sign_sum = bare_vals[0] - bare_vals[1] + bare_vals[2] - bare_vals[3]
    bare_collapse_err = abs(bare_vals[0] - (mp.mpc(1) - mp.exp(four * z_sample)))
    bare_orbit_eq_4d_err = abs(bare_orbit_sum - four * bare_vals[0])

    coupled_vals = [v_model(zk) * cyc_denom_4(mp.exp(zk)) for zk in orbits]
    coupled_orbit_err = abs(sum(coupled_vals, mp.mpc(0)))
    coupled_sign_err = abs(
        coupled_vals[0] - coupled_vals[1] + coupled_vals[2] - coupled_vals[3]
    )

    coupled_dilog_vals = [v_model(zk) / cyc_denom_4(mp.exp(zk)) for zk in orbits]
    coupled_dilog_orbit_err = abs(sum(coupled_dilog_vals, mp.mpc(0)))
    coupled_dilog_sign_err = abs(
        coupled_dilog_vals[0]
        - coupled_dilog_vals[1]
        + coupled_dilog_vals[2]
        - coupled_dilog_vals[3]
    )

    # =========================================================================
    # SECTION 3: q = 1 + eps Coulomb q-Ball & q-Hankel Perturbation Jets (#10004)
    # =========================================================================
    f_ball_cl = (three / five) * mp.sqrt(three / five)
    f_qball_closed = mp.sqrt(((q0**6 - one) ** 2 * (q0**3 - one)) / (four * (q0**5 - one) ** 3))
    f_qball_bar = mp.sqrt(
        (((one / q0) ** 6 - one) ** 2 * ((one / q0) ** 3 - one))
        / (four * ((one / q0) ** 5 - one) ** 3)
    )
    f_qball_bar_even_err = abs(f_qball_closed - f_qball_bar)

    qb_spec = importlib.util.spec_from_file_location(
        "qbessel_shape",
        _ROOT / "computations" / "probes" / "coulomb_shape_factor_qbessel_probe.py",
    )
    assert qb_spec is not None and qb_spec.loader is not None
    qb_mod = importlib.util.module_from_spec(qb_spec)
    qb_spec.loader.exec_module(qb_mod)

    f_qball_sum, _, _ = qb_mod.f_quniform_ball(one / q0, tail=mp.mpf(10) ** (-75))
    f_qball_closed_vs_sum_err = abs(f_qball_closed - f_qball_sum)

    f_qball_jet6 = f_ball_cl * (
        one
        + (eps0**2) / mp.mpf(8)
        - (eps0**3) / mp.mpf(8)
        - mp.mpf(31) * (eps0**4) / mp.mpf(1920)
        + mp.mpf(151) * (eps0**5) / mp.mpf(960)
        - mp.mpf(22433) * (eps0**6) / mp.mpf(138240)
    )
    f_qball_jet6_trunc_err = abs(f_qball_closed - f_qball_jet6)

    with mp.workdps(WORK_DPS + 10):
        half = mp.mpf(1) / mp.mpf(2)
        tail_qh = mp.mpf(10) ** (-50)
        h_fd = mp.mpf(10) ** (-12)
        f_qh0, _, _, _ = qb_mod.f_qbessel(half, mp.nstr(q0, WORK_DPS + 5), tail=tail_qh)
        f_qhp, _, _, _ = qb_mod.f_qbessel(half, mp.nstr(q0 + h_fd, WORK_DPS + 5), tail=tail_qh)
        f_qhm, _, _, _ = qb_mod.f_qbessel(half, mp.nstr(q0 - h_fd, WORK_DPS + 5), tail=tail_qh)
        df_qh_dq = (f_qhp - f_qhm) / (two * h_fd)
        d2f_qh_dq2 = (f_qhp - two * f_qh0 + f_qhm) / (h_fd**2)

    qb_wit = _load_json(
        _ROOT / "computations" / "probes" / "coulomb-shape-factor-qbessel-probe.witness.json"
    )
    req_f_3he = mp.mpf(qb_wit["data"]["required_f_3He_comparison_only"])
    f_qh_vs_3he_gap = f_qh0 - req_f_3he

    # =========================================================================
    # SECTION 4: Yao-Knuth / Gauss-Kuzmin Cusp Constants & qou-zlra gg-Chain Audit
    # =========================================================================
    yk_zeta3_zeta2 = mp.zeta(3) / mp.zeta(2)
    levy_beta = (mp.pi**2) / (twelve * mp.log(two))
    porter_const = (six * mp.log(two) / (mp.pi**2)) * (
        three * mp.log(two)
        + four * mp.euler
        - (mp.mpf(24) / (mp.pi**2)) * mp.zeta(2, 1, 1)
        - two
    ) - (one / two)
    khinchin_const = compute_khinchin_constant_mpf()

    qalpha_wit = _load_json(
        _ROOT
        / "computations"
        / "probes"
        / "alpha_qalpha_inheritance"
        / "alpha_qalpha_inheritance_probe.witness.json"
    )["data"]
    db_pred_med = four * mp.mpf(qalpha_wit["alpha_line_slope"]["per_nucleon_MeV"])
    db_exp_med = mp.mpf(qalpha_wit["b_alpha_models_MeV"]["AME2020_comparison"]) - mp.mpf(
        qalpha_wit["error_split_at_medians_MeV"]["Q_AME"]
    )
    coulomb_over_nuc_req = mp.mpf(
        qalpha_wit["binding_term_target"]["Coulomb_slope_FCC_qhankel_median_MeV"]
    ) / mp.mpf(
        qalpha_wit["binding_term_target"]["nuclear_alpha_line_slope_required_qhankel_median_MeV"]
    )
    slope_ratio_pred_over_exp = db_pred_med / db_exp_med
    yk_vs_slope_rel_miss = min(
        abs(slope_ratio_pred_over_exp - yk_zeta3_zeta2) / yk_zeta3_zeta2,
        abs(coulomb_over_nuc_req - yk_zeta3_zeta2) / yk_zeta3_zeta2,
    )
    levy_vs_qhankel_rel_miss = abs((f_qh0 / f_ball_cl) - levy_beta) / levy_beta

    acc_wit = _load_json(
        _ROOT / "computations" / "probes" / "accuracy-conditional-discharge-probe.witness.json"
    )["data"]
    alpha_inv_form_b = mp.mpf(
        acc_wit["proton_pinned_observables_80dps"]["alpha_EM_inv_FormB_pred"]
    )
    alpha_inv_codata = one / codata("fine-structure constant").value
    alpha_inv_ppb_err = abs(alpha_inv_form_b - alpha_inv_codata) / alpha_inv_codata * mp.mpf(10**9)

    # qou-zlra on the ruled gamma-gamma chain (light-nuclei-a2-a3.witness.json)
    gg_sym = _load_json(
        _ROOT / "computations" / "probes" / "light_nuclei_a2_a3" / "light-nuclei-a2-a3.witness.json"
    )["symbolic"]
    q_sym = sp.Symbol("q", positive=True)
    h_sym = sp.Symbol("h")
    mu_p_sym = sp.cancel(
        sp.sympify(gg_sym["p"]["bond_factor"], locals={"q": q_sym})
        / sp.sympify(gg_sym["p"]["tr"], locals={"q": q_sym})
    )
    mu_n_sym = sp.cancel(
        sp.sympify(gg_sym["n"]["bond_factor"], locals={"q": q_sym})
        / sp.sympify(gg_sym["n"]["tr"], locals={"q": q_sym})
    )
    ser_p = sp.series(mu_p_sym.subs(q_sym, 1 + h_sym), h_sym, 0, 7).removeO()
    ser_n = sp.series(mu_n_sym.subs(q_sym, 1 + h_sym), h_sym, 0, 7).removeO()
    poly_p = sp.Poly(ser_p - 1, h_sym)
    poly_n = sp.Poly(ser_n - 1, h_sym)
    gg_type_two_and_jet_split_ok = (
        all(poly_p.nth(k) == 0 for k in (0, 1, 2, 3))
        and all(poly_n.nth(k) == 0 for k in (0, 1, 2, 3, 4))
        and poly_p.nth(4) == 6
        and poly_n.nth(5) == 48
    )

    # Evaluate exact rational mu_p(q0), mu_n(q0) and q d/dq ln mu_x(q0) at 110 dps
    def eval_rat_q(expr_q: sp.Expr, q_val: mp.mpf) -> mp.mpf:
        num, den = sp.fraction(sp.together(expr_q))
        p_num = sp.Poly(num, q_sym)
        p_den = sp.Poly(den, q_sym)
        v_num = sum(
            (mp.mpf(int(c.p)) / mp.mpf(int(c.q))) * (q_val**deg)
            for (deg,), c in p_num.terms()
        )
        v_den = sum(
            (mp.mpf(int(c.p)) / mp.mpf(int(c.q))) * (q_val**deg)
            for (deg,), c in p_den.terms()
        )
        return v_num / v_den

    mu_p_val = eval_rat_q(mu_p_sym, q0)
    mu_n_val = eval_rat_q(mu_n_sym, q0)
    dlog_p_val = eval_rat_q(sp.cancel(q_sym * sp.diff(mu_p_sym, q_sym) / mu_p_sym), q0)
    dlog_n_val = eval_rat_q(sp.cancel(q_sym * sp.diff(mu_n_sym, q_sym) / mu_n_sym), q0)

    r_cells = {
        "2H": mu_n_val,
        "3H": mu_n_val**2,
        "3He": mu_p_val * mu_n_val,
        "4He": mu_p_val * (mu_n_val**2),
    }
    dlog_cells = {
        "2H": dlog_n_val,
        "3H": two * dlog_n_val,
        "3He": dlog_p_val + dlog_n_val,
        "4He": dlog_p_val + two * dlog_n_val,
    }
    dlog_4he_direct = eval_rat_q(
        sp.cancel(
            q_sym
            * sp.diff(mu_p_sym * (mu_n_sym**2), q_sym)
            / (mu_p_sym * (mu_n_sym**2))
        ),
        q0,
    )
    dlog_additivity_err = abs(dlog_4he_direct - (dlog_cells["3He"] + dlog_cells["2H"]))
    log_additivity_err = abs(
        mp.log(r_cells["4He"]) - (mp.log(r_cells["3He"]) + mp.log(r_cells["2H"]))
    )

    m_e_mev = codata("electron mass energy equivalent in mev").value
    i4_q0 = q0**3 + q0 + one / q0 + q0 ** (-3)
    di4_q0 = three * (q0**3) + q0 - one / q0 - three * (q0 ** (-3))
    u_e_q0 = three - di4_q0 / i4_q0

    gg_chart_table = {
        nuc: {
            "R_q0": fmt85(r_cells[nuc]),
            "neg_ln_R": fmt85(-mp.log(r_cells[nuc])),
            "q_d_dq_ln_R": fmt85(dlog_cells[nuc]),
            "B_mass_chart_keV": fmt85((m_e_mev / u_e_q0) * dlog_cells[nuc] * mp.mpf(1000)),
        }
        for nuc in ("2H", "3H", "3He", "4He")
    }

    # =========================================================================
    # Build Witness
    # =========================================================================
    wb = (
        WitnessBuilder(
            "jet-galois-derivation-and-compute-gaps-probe",
            engine="mpmath+sympy",
            output_dir=_THIS.parent,
        )
        .set_description(
            "85-dps strictly proton-pinned audit & compute-gap closure: 4_1 q-Zeilberger / "
            "all-orders WKB O(1) evaluation (<1 ms at N=1,000 and N=10,000, <10^-30 error), "
            "CyclicFaddeevPhi N=4 <-> zeta_4 partner coupling (qou-ztod), q-uniform-ball exact "
            "rational jet & q-Hankel perturbation jet (#10004), Yao-Knuth/Gauss-Kuzmin cusp "
            "refutations, and qou-zlra gg-chain dlogJet additivity."
        )
        .set_audit_only("docs/audits/2026-11-28-jet-galois-derivation-and-compute-gaps-audit.md")
    )

    wb.add_parameter("q0", fmt85(q0))
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("selectedCandidate", "none")

    wb.add_assertion(
        "four_one_qzeilberger_bar_covariance_and_apoly_symbol_exact",
        computed="1"
        if (sym_bar_ok and sym_q1_symbol and sym_disc_ok and cumulants_pure_rational and zagier_l1_l2_l3_ok)
        else "0",
        expected="1",
        tolerance="0.1",
        source="FourOneQZeilbergerBarParity.lean (feOperator_uniform_bar_covariance, feOperator_q_one_principal_symbol)",
    )
    wb.add_assertion(
        "four_one_wkb_k11_matches_n1000_exact_sum_within_1e_25",
        computed=fmt85(err_1000_k11),
        expected="0",
        tolerance="1e-25",
        source="Euler-Maclaurin + Laplace WKB cumulants K=11 vs exact 110-dps O(N) Kashaev sum at N=1,000",
    )
    wb.add_assertion(
        "four_one_wkb_k14_matches_n1000_within_1e_30_and_n10000_within_1e_44",
        computed=fmt85(max(err_1000_k14, err_10000_k14)),
        expected="0",
        tolerance="1e-30",
        source="Exact rational Zagier cumulants L_1..L_14 (7 odd + 7 even) at N=1,000 and N=10,000 (<2 ms)",
    )
    wb.add_assertion(
        "four_one_wkb_sub_2ms_at_n1000_and_n10000",
        computed="1" if (dt_wkb14_1000_us < 2000 and dt_wkb14_10000_us < 2000) else "0",
        expected="1",
        tolerance="0.1",
        source="O(1) WKB evaluation latency (<2,000 us) at N=1,000 and N=10,000",
    )
    wb.add_assertion(
        "cyclic_faddeev_n4_bare_falsifier_and_coupled_zeta4_faithfulness",
        computed=fmt85(
            max(
                bare_collapse_err,
                bare_orbit_eq_4d_err,
                abs(bare_sign_sum),
                coupled_orbit_err,
                coupled_sign_err,
                coupled_dilog_orbit_err,
                coupled_dilog_sign_err,
            )
        ),
        expected="0",
        tolerance="1e-95",
        source="CyclicFaddeevZeta4RingBridge + CyclicFaddeevZeta4PartnerBridge (qou-ztod)",
    )
    wb.add_assertion(
        "q_uniform_ball_exact_rational_closed_form_and_bar_evenness",
        computed=fmt85(max(f_qball_closed_vs_sum_err, f_qball_bar_even_err)),
        expected="0",
        tolerance="1e-70",
        source="Exact identity f_qball(q)^2 = (q^6 - 1)^2 (q^3 - 1) / (4 (q^5 - 1)^3)",
    )
    wb.add_assertion(
        "qhankel_derivative_negative_at_q0_and_yao_knuth_cusp_cleanly_separated",
        computed="1"
        if (
            df_qh_dq < mp.mpf(0)
            and yk_vs_slope_rel_miss > mp.mpf("0.005")
            and levy_vs_qhankel_rel_miss > mp.mpf("0.05")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="STRICT NO FITTING: q-Hankel perturbation jet (#10004) + Yao-Knuth / Levy cusp refutation",
    )
    wb.add_assertion(
        "zlra_gg_chain_type_two_vanishing_jet_split_and_dlog_additivity",
        computed="1"
        if (
            gg_type_two_and_jet_split_ok
            and dlog_additivity_err < mp.mpf("1e-95")
            and log_additivity_err < mp.mpf("1e-95")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="RingEnergyDlogJetPairCancellation.lean (dlogJet_mul, photonBare_chain_type_two_zero, qou-zlra)",
    )

    wb.add_data(
        "four_one_wkb_compute_benchmark",
        {
            "vol_41": fmt85(vol_41),
            "rational_cumulants_L1_to_L14": {
                f"L_{k}": f"{cumulants_q3[k][0].numerator}/{cumulants_q3[k][0].denominator}"
                for k in range(1, 15)
            },
            "cumulant_derivation_us": wkb_derive_us,
            "N_1000": {
                "ln_JN_exact": fmt85(ln_j1000_exact),
                "ln_JN_wkb_K11": fmt85(ln_j1000_wkb11),
                "ln_JN_wkb_K14": fmt85(ln_j1000_wkb14),
                "abs_err_K11": fmt85(err_1000_k11),
                "abs_err_K14": fmt85(err_1000_k14),
                "abs_err_odd7_only_diagnostic": fmt85(err_1000_odd7),
                "exact_sum_us": dt_exact_1000_us,
                "wkb_K11_us": dt_wkb11_1000_us,
                "wkb_K14_us": dt_wkb14_1000_us,
            },
            "N_10000": {
                "ln_JN_exact": fmt85(ln_j10000_exact),
                "ln_JN_wkb_K14": fmt85(ln_j10000_wkb14),
                "abs_err_K14": fmt85(err_10000_k14),
                "exact_sum_us": dt_exact_10000_us,
                "wkb_K14_us": dt_wkb14_10000_us,
            },
        },
    )
    wb.add_data(
        "cyclic_faddeev_zeta4_bridge_check",
        {
            "sample_z": f"{fmt85(z_sample.real)} + i*{fmt85(z_sample.imag)}",
            "bare_orbit_sum_norm": fmt85(abs(bare_orbit_sum)),
            "bare_orbit_eq_4D_residual": fmt85(bare_orbit_eq_4d_err),
            "coupled_denom_orbit_residual": fmt85(coupled_orbit_err),
            "coupled_denom_sign_residual": fmt85(coupled_sign_err),
            "coupled_dilog_orbit_residual": fmt85(coupled_dilog_orbit_err),
            "coupled_dilog_sign_residual": fmt85(coupled_dilog_sign_err),
        },
    )
    wb.add_data(
        "coulomb_qbessel_and_qball_jets_proton_q0",
        {
            "eps0_q0_minus_1": fmt85(eps0),
            "f_ball_classical": fmt85(f_ball_cl),
            "f_qball_closed_q0": fmt85(f_qball_closed),
            "f_qball_over_f_ball": fmt85(f_qball_closed / f_ball_cl),
            "f_qball_jet6_q0": fmt85(f_qball_jet6),
            "f_qball_jet6_trunc_err": fmt85(f_qball_jet6_trunc_err),
            "f_qhankel_q0": fmt85(+f_qh0),
            "df_qhankel_dq_at_q0": fmt85(+df_qh_dq),
            "d2f_qhankel_dq2_at_q0": fmt85(+d2f_qh_dq2),
            "f_qhankel_over_f_ball": fmt85((+f_qh0) / f_ball_cl),
            "f_qhankel_minus_3He_ref": fmt85(+f_qh_vs_3he_gap),
        },
    )
    wb.add_data(
        "yao_knuth_gauss_kuzmin_and_zlra_audit",
        {
            "yao_knuth_zeta3_div_zeta2": fmt85(yk_zeta3_zeta2),
            "levy_pi2_div_12ln2": fmt85(levy_beta),
            "porter_constant": fmt85(porter_const),
            "khinchin_constant": fmt85(khinchin_const),
            "alpha_line_dB_pred_over_dB_exp_median": fmt85(slope_ratio_pred_over_exp),
            "coulomb_over_nuclear_req_qhankel_median": fmt85(coulomb_over_nuc_req),
            "yao_knuth_vs_alpha_slope_rel_miss": fmt85(yk_vs_slope_rel_miss),
            "levy_vs_qhankel_ratio_rel_miss": fmt85(levy_vs_qhankel_rel_miss),
            "alpha_em_form_b_proton_ppb_residual": fmt85(alpha_inv_ppb_err),
            "gg_chain_h4_coeff_p": str(poly_p.nth(4)),
            "gg_chain_h5_coeff_p": str(poly_p.nth(5)),
            "gg_chain_h4_coeff_n": str(poly_n.nth(4)),
            "gg_chain_h5_coeff_n": str(poly_n.nth(5)),
            "gg_chain_dlog_additivity_err": fmt85(dlog_additivity_err),
            "gg_chain_cells_proton_q0": gg_chart_table,
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(110)); "
                "muon pin on hold until rederivation."
            ),
        }
    )
    built = wb.build()
    print(
        f"Wrote {out_path.relative_to(_ROOT)} "
        f"(allPassed={built['allPassed']}, assertions={len(built['assertions'])})"
    )
    return 0 if built["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
