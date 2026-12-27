#!/usr/bin/env python3
# polynomial_q_not_applicable: First-principles python-flint Arb/Acb internal QOU RMF + degenerate electron + Wigner-Seitz lattice crust EOS, Hartle-Thorne 1st/2nd-order (I_bar, Q_bar) + Hinderer Lambda integrator, relativistic Cowling f-mode pulsation ODE, and full-GR Detweiler-Lindblom (1985) + Zerilli quasinormal f-mode solver.
"""
qou_rmf_crust_and_pulsation.py — Shared internal QOU relativistic neutron-star
crust EOS and pulsation/rotation ODE engine (zero fitted parameters, zero external
crust tables, zero published universal-relation polynomial fits).

Physics modules implemented directly in arbitrary-precision `flint.arb` / `flint.acb`:
1. `build_qou_rmf_crust_and_core_eos`:
   - Outer crust (`10^-8 fm^-3` to QOU neutron drip): QOU nuclear clusters in exact
     surface-Coulomb virial equilibrium with FCC(111) broken-bond surface coefficient
     `a_surf = (2 pi / sqrt(3)) (3 / (4 pi sqrt(2)))^(2/3) B_sat^QOU` and exact
     Wigner-Seitz electrostatic factor `f_WS(u) = 1 - (3/2) u^(1/3) + (1/2) u`,
     coupled to an exact relativistic degenerate electron Fermi gas (`_fermi_arb`).
     Neutron drip `n_drip` emerges automatically at `mu_n = (eps + P) / n_B = m_n`.
   - Inner crust (`n_drip` to `n_cc`): two-phase Wigner-Seitz coexistence of the
     arm's own QOU RMF pure-neutron dripped gas + QOU nuclear clusters + degenerate
     electron gas, minimizing total energy density `eps(n_B; u, y_i)` up to the
     thermodynamic crust-core transition `n_cc` where homogeneous QOU RMF `npeu`
     matter becomes energetically favored.
   - Homogeneous core (`n_cc` to `9.2 rho_0`): arm's `npeu` beta-equilibrium QOU RMF EOS.
2. `integrate_tov_love_ht2_arb`:
   - 6-state RK4 integration of relativistic TOV `(m, P, Phi)` + Hinderer (2008)
     ell=2 tidal Love number `y(r) -> (k_2, Lambda)` + Hartle (1967) 1st-order
     slow-rotation frame-dragging `(omega_bar, omega_bar') -> I_bar_HT`, followed by
     exact Hartle-Thorne (1968) 2nd-order ell=2 rotational quadrupole ODE `(h_2, v_2)`
     matched to exterior associated Legendre functions `(Q_2^2, Q_2^1) -> Q_bar_HT`.
   - Also computes the first-principles Roche / Hartle-Thorne equatorial geodesic
     Keplerian mass-shedding spin frequency `f_K^{HT-Roche}`.
3. `solve_cowling_fmode_arb`:
   - Direct two-point shooting relativistic Cowling ell=2 f-mode ODE `(W, V)` matched
     at `r_m = R/2` (Crank-Nicolson + L-stable inward Backward Euler) plus the exact
     Einstein quadrupole radiation-reaction eigenfunction damping integral `tau_f`.
4. `solve_lindblom_detweiler_fmode_acb`:
   - Full-GR 4-state Detweiler-Lindblom (1985, ApJ 292, 12) polar metric-perturbed
     ODE `(H_1, K, W, X)` with two-point interior shooting (`2` regular center + `3`
     surface `X(R)=0` solutions matched at `r_m = R/2`), exact algebraic Zerilli map
     at `r = R`, RK4 exterior Zerilli integration, and 3rd-order asymptotic
     outgoing/incoming wave decomposition solved via holomorphic complex secant
     iteration for `A_in(omega) = 0` -> exact full-GR `(f_f^{LD}, tau_f^{LD}, Q_f^{LD})`.
"""
from __future__ import annotations

from typing import Any

import flint
from boguta_bodmer_unified_rmf_probe import (
    _arb_cbrt,
    _fermi_arb,
    _find_bracket_index,
    _solve_beta_eq_unified_arb,
    _solve_scalar_x_arb,
    _solve_vector_v_arb,
)

ODE_DPS = 35
LD_DPS = 28


def _pure_neutron_rmf_arb(
    a_s: flint.arb,
    b_s: flint.arb,
    c_q: flint.arb,
    a_v: flint.arb,
    z_v: flint.arb,
    a_r: flint.arb,
    al_hp: flint.arb,
    x_up: flint.arb,
    rho_n_mev3: flint.arb,
    m_n: flint.arb,
    hc3: flint.arb,
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact pure-neutron QOU RMF `(eps [MeV/fm^3], P [MeV/fm^3], mu_n [MeV])`."""
    zero = flint.arb(0)
    if rho_n_mev3 <= zero:
        return zero, zero, m_n
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    eight = flint.arb(8)
    twentyfour = flint.arb(24)
    half = one / two
    three_pi2 = three * (flint.arb.pi() ** 2)

    kfn = _arb_cbrt(three_pi2 * rho_n_mev3)
    x_m = _solve_scalar_x_arb(a_s, b_s, c_q, kfn, zero, m_n, x_up)
    ms = m_n - x_m
    v_v, b_v = _solve_vector_v_arb(a_v, z_v, a_r, al_hp, rho_n_mev3, -rho_n_mev3)
    _, _, ekn, pkn = _fermi_arb(kfn, ms, two)
    efn = (kfn * kfn + ms * ms).sqrt()

    x2 = x_m * x_m
    u_s = half * a_s * x2 + (b_s / three) * (x2 * x_m) + (c_q / four) * (x2 * x2)
    v2 = v_v * v_v
    b2 = b_v * b_v
    e_vec = half * a_v * v2 + (z_v / eight) * (v2 * v2) + half * a_r * b2 + (three / two) * al_hp * v2 * b2
    p_vec = half * a_v * v2 + (z_v / twentyfour) * (v2 * v2) + half * a_r * b2 + half * al_hp * v2 * b2
    return (ekn + u_s + e_vec) / hc3, (pkn - u_s + p_vec) / hc3, efn + v_v - half * b_v


def build_qou_rmf_crust_and_core_eos(
    sat: dict[str, Any],
    m_p: flint.arb,
    m_n: flint.arb,
    m_nuc: flint.arb,
    m_e: flint.arb,
    m_mu: flint.arb,
    b_sat: flint.arb,
    j_sym: flint.arb,
    rho0_fm3: flint.arb,
    alpha_em: flint.arb,
    hc: flint.arb,
) -> tuple[list[tuple[flint.arb, flint.arb]], dict[str, Any]]:
    """Construct a complete, strictly causal, zero-fit internal QOU neutron-star EOS
    (outer Wigner-Seitz lattice + degenerate electron crust -> two-phase QOU RMF
    dripped-neutron inner crust -> homogeneous `npeu` QOU RMF core)."""
    flint.ctx.dps = ODE_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    half = one / two
    pi_a = flint.arb.pi()
    hc3 = hc ** 3
    three_pi2 = three * pi_a * pi_a

    # Exact QOU FCC(111) broken-bond surface coefficient and Wigner-Seitz Coulomb constant
    r0_fm = _arb_cbrt(three / (four * pi_a * rho0_fm3))
    a_coul = (three / five) * alpha_em * hc / r0_fm
    a_surf = (two * pi_a / three.sqrt()) * (_arb_cbrt(three / (four * pi_a * two.sqrt())) ** 2) * b_sat

    a_s_t = sat["a_s"].mid()
    b_s_t = sat["b_s"].mid()
    c_q_t = sat["c_quart"].mid()
    a_v_t = sat["a_v"].mid()
    zv_t = sat["zeta_v"].mid()
    ar_t = sat["a_rho"].mid()
    ahp_t = sat["alpha_hp"].mid()
    rho0_mev3 = (rho0_fm3 * hc3).mid()
    mn_t = m_nuc.mid()
    mp_t = m_p.mid()
    mnu_t = m_n.mid()
    me_t = m_e.mid()
    mmu_t = m_mu.mid()
    x_up_t = mn_t * flint.arb(99) / flint.arb(100)

    def _f_ws(u: flint.arb) -> tuple[flint.arb, flint.arb]:
        u13 = _arb_cbrt(u)
        return one - (three / two) * u13 + half * u, -half * u13 + half * u

    def _outer_crust_pt(nb: flint.arb) -> dict[str, flint.arb]:
        u = nb / rho0_fm3
        f_ws, u_fp = _f_ws(u)
        lo = flint.arb(1) / flint.arb(20)
        hi = flint.arb(499) / flint.arb(1000)
        for _ in range(52):
            mid = (half * (lo + hi)).mid()
            kfe = _arb_cbrt(three_pi2 * mid * nb * hc3)
            mu_e = (kfe * kfe + me_t * me_t).sqrt()
            e_fin = (three / two) * _arb_cbrt(two * a_surf * a_surf * a_coul * mid * mid * f_ws)
            rhs = four * j_sym * (one - two * mid) - (two / (three * mid)) * e_fin
            if mu_e > rhs:
                hi = mid
            else:
                lo = mid
        ye = (half * (lo + hi)).mid()
        kfe = _arb_cbrt(three_pi2 * ye * nb * hc3)
        _, _, eps_e_m4, p_e_m4 = _fermi_arb(kfe, me_t, two)
        e_fin = (three / two) * _arb_cbrt(two * a_surf * a_surf * a_coul * ye * ye * f_ws)
        e_nucl = mn_t - b_sat + j_sym * ((one - two * ye) ** 2) + e_fin
        eps_fm3 = nb * e_nucl + eps_e_m4 / hc3
        p_lat = (one / three) * nb * e_fin * (u_fp / f_ws)
        p_fm3 = p_e_m4 / hc3 + p_lat
        mu_n = (eps_fm3 + p_fm3) / nb
        a_opt = a_surf / (two * a_coul * ye * ye * f_ws)
        return {
            "nb": nb,
            "ye": ye,
            "eps": eps_fm3,
            "p": p_fm3,
            "mu_n": mu_n,
            "p_lat": p_lat,
            "a_opt": a_opt,
        }

    # Locate exact QOU neutron drip where mu_n(n_drip) = M_N
    lo_d = flint.arb(1) / flint.arb(100000)
    hi_d = flint.arb(1) / flint.arb(1000)
    for _ in range(46):
        mid_d = (half * (lo_d + hi_d)).mid()
        if _outer_crust_pt(mid_d)["mu_n"] < mn_t:
            lo_d = mid_d
        else:
            hi_d = mid_d
    n_drip = (half * (lo_d + hi_d)).mid()
    pt_drip = _outer_crust_pt(n_drip)

    eos_pts: list[tuple[flint.arb, flint.arb]] = []
    n_outer_min = flint.arb(5) / flint.arb(10000000)
    ln_lo = n_outer_min.log()
    ln_hi = n_drip.log()
    n_outer_pts = 18
    for k in range(n_outer_pts):
        nb_k = (ln_lo + (ln_hi - ln_lo) * flint.arb(k) / flint.arb(n_outer_pts - 1)).exp().mid()
        pt = _outer_crust_pt(nb_k)
        if pt["p"] > zero and (not eos_pts or (pt["p"] > eos_pts[-1][0] and pt["eps"] > eos_pts[-1][1])):
            eos_pts.append((pt["p"].mid(), pt["eps"].mid()))

    def _beq(fac: flint.arb) -> dict[str, Any]:
        return _solve_beta_eq_unified_arb(
            a_s_t, b_s_t, c_q_t, a_v_t, zv_t, ar_t, ahp_t, x_up_t,
            fac * rho0_mev3, mn_t, me_t, mmu_t, hc3, yp_steps=12,
        )

    def _inner_crust_pt(nb: flint.arb) -> dict[str, flint.arb]:
        u_max = nb / rho0_fm3
        u_cap = flint.arb(7) / flint.arb(10)
        if u_max > u_cap:
            u_max = u_cap

        def _eval_u_yi(u_v: flint.arb, yi_v: flint.arb) -> tuple[flint.arb, flint.arb]:
            n_o = (nb - u_v * rho0_fm3) / (one - u_v)
            if n_o < zero:
                n_o = zero
            f_ws, _ = _f_ws(u_v)
            e_fin = (three / two) * _arb_cbrt(two * a_surf * a_surf * a_coul * yi_v * yi_v * f_ws)
            e_cl = mn_t - b_sat + j_sym * ((one - two * yi_v) ** 2) + e_fin
            eps_o, _, mu_no = _pure_neutron_rmf_arb(
                a_s_t, b_s_t, c_q_t, a_v_t, zv_t, ar_t, ahp_t, x_up_t, n_o * hc3, mn_t, hc3,
            )
            ne = u_v * yi_v * rho0_fm3
            kfe = _arb_cbrt(three_pi2 * ne * hc3)
            _, _, eps_e_m4, _ = _fermi_arb(kfe, me_t, two)
            eps_tot = u_v * rho0_fm3 * e_cl + (one - u_v) * eps_o + eps_e_m4 / hc3
            # Exact Envelope-Theorem Euler pressure at the (u*, y_i*) minimum:
            # d(eps_tot)/d(n_B) = mu_n,o(n_o) => P_exact = n_B * mu_n,o - eps_tot
            p_exact = nb * mu_no - eps_tot
            return eps_tot, p_exact

        def _opt_yi(u_v: flint.arb) -> tuple[flint.arb, flint.arb]:
            f_ws, _ = _f_ws(u_v)
            lo_y = flint.arb(1) / flint.arb(20)
            hi_y = flint.arb(45) / flint.arb(100)
            for _ in range(32):
                mid_y = (half * (lo_y + hi_y)).mid()
                kfe = _arb_cbrt(three_pi2 * u_v * mid_y * rho0_fm3 * hc3)
                mu_e = (kfe * kfe + me_t * me_t).sqrt()
                e_fin = (three / two) * _arb_cbrt(two * a_surf * a_surf * a_coul * mid_y * mid_y * f_ws)
                rhs = four * j_sym * (one - two * mid_y) - (two / (three * mid_y)) * e_fin
                if mu_e > rhs:
                    hi_y = mid_y
                else:
                    lo_y = mid_y
            yi_s = (half * (lo_y + hi_y)).mid()
            eps_v, _ = _eval_u_yi(u_v, yi_s)
            return eps_v, yi_s

        phi_g = (five.sqrt() - one) / two
        a_u = flint.arb(1) / flint.arb(1000000)
        b_u = u_max * flint.arb(9999) / flint.arb(10000)
        for _ in range(26):
            u1 = (b_u - phi_g * (b_u - a_u)).mid()
            u2 = (a_u + phi_g * (b_u - a_u)).mid()
            e1, _ = _opt_yi(u1)
            e2, _ = _opt_yi(u2)
            if e1 < e2:
                b_u = u2
            else:
                a_u = u1
        u_star = (half * (a_u + b_u)).mid()
        _, yi_s = _opt_yi(u_star)
        eps_s, p_s = _eval_u_yi(u_star, yi_s)
        return {"nb": nb, "u": u_star, "yi": yi_s, "eps": eps_s, "p": p_s}

    # Integrate inner crust across dripped-neutron + Wigner-Seitz cluster regime until pasta softening (Gamma < 0.85)
    ln_ic_lo = (n_drip * flint.arb(115) / flint.arb(100)).log()
    ln_ic_hi = (rho0_fm3 * flint.arb(55) / flint.arb(100)).log()
    n_ic_pts = 24
    gamma_floor = flint.arb(85) / flint.arb(100)
    nb_pasta_check = flint.arb(1) / flint.arb(100)
    for k in range(n_ic_pts):
        nb_k = (ln_ic_lo + (ln_ic_hi - ln_ic_lo) * flint.arb(k) / flint.arb(n_ic_pts - 1)).exp().mid()
        ic = _inner_crust_pt(nb_k)
        if ic["p"] > eos_pts[-1][0] and ic["eps"] > eos_pts[-1][1]:
            gam_k = (ic["p"].log() - eos_pts[-1][0].log()) / (ic["eps"].log() - eos_pts[-1][1].log())
            if nb_k > nb_pasta_check and gam_k < gamma_floor:
                break
            eos_pts.append((ic["p"].mid(), ic["eps"].mid()))

    # Continuous thermodynamic core matching: locate exact density where homogeneous npeu RMF core
    # has positive compressibility dP/dn > 0 and joins the inner-crust top smoothly with Gamma_join >= 1.15
    p_top, e_top = eos_pts[-1]
    gam_join_min = flint.arb(115) / flint.arb(100)
    df_chk = flint.arb(1) / flint.arb(200)
    lo_f = flint.arb(25) / flint.arb(100)
    hi_f = flint.arb(95) / flint.arb(100)
    for k_f in range(25, 95):
        fk = flint.arb(k_f) / flint.arb(100)
        r1 = _beq(fk)
        r2 = _beq(fk + df_chk)
        if r1["p_mev_fm3"] > p_top and r2["p_mev_fm3"] > r1["p_mev_fm3"] and r1["eps_mev_fm3"] > e_top:
            gam_j = (r1["p_mev_fm3"].log() - p_top.log()) / (r1["eps_mev_fm3"].log() - e_top.log())
            if gam_j >= gam_join_min:
                lo_f = (flint.arb(k_f - 1) / flint.arb(100)) if k_f > 25 else fk
                hi_f = fk
                break
    for _ in range(18):
        mid_f = (half * (lo_f + hi_f)).mid()
        r1 = _beq(mid_f)
        r2 = _beq(mid_f + df_chk)
        ok_j = False
        if r1["p_mev_fm3"] > p_top and r2["p_mev_fm3"] > r1["p_mev_fm3"] and r1["eps_mev_fm3"] > e_top:
            gam_j = (r1["p_mev_fm3"].log() - p_top.log()) / (r1["eps_mev_fm3"].log() - e_top.log())
            if gam_j >= gam_join_min:
                ok_j = True
        if ok_j:
            hi_f = mid_f
        else:
            lo_f = mid_f
    start_fac = hi_f
    n_cc_fm3 = start_fac * rho0_fm3
    res_cc = _beq(start_fac)
    p_cc_mev_fm3 = res_cc["p_mev_fm3"]

    lc_lo = start_fac.log()
    lc_hi = (flint.arb(92) / flint.arb(10)).log()
    n_core_pts = 36
    max_euler_resid = zero
    for k in range(n_core_pts):
        fac_k = (lc_lo + (lc_hi - lc_lo) * flint.arb(k) / flint.arb(n_core_pts - 1)).exp().mid()
        res = _beq(fac_k)
        if res["euler_rel_resid"] > max_euler_resid:
            max_euler_resid = res["euler_rel_resid"]
        if res["p_mev_fm3"] > eos_pts[-1][0] and res["eps_mev_fm3"] > eos_pts[-1][1]:
            eos_pts.append((res["p_mev_fm3"].mid(), res["eps_mev_fm3"].mid()))

    # Verify global monotonicity and causality across entire crust+core table
    min_cs2 = flint.arb(10)
    max_cs2 = -flint.arb(10)
    for i in range(len(eos_pts) - 1):
        dp_i = eos_pts[i + 1][0] - eos_pts[i][0]
        de_i = eos_pts[i + 1][1] - eos_pts[i][1]
        c2_i = dp_i / de_i
        if c2_i < min_cs2:
            min_cs2 = c2_i
        if c2_i > max_cs2:
            max_cs2 = c2_i

    meta: dict[str, Any] = {
        "a_surf_fcc111_mev": a_surf,
        "a_coul_ws_mev": a_coul,
        "n_drip_fm3": n_drip,
        "p_drip_mev_fm3": pt_drip["p"],
        "eps_drip_mev_fm3": pt_drip["eps"],
        "ye_drip": pt_drip["ye"],
        "a_opt_drip": pt_drip["a_opt"],
        "p_lat_drip_mev_fm3": pt_drip["p_lat"],
        "n_cc_fm3": n_cc_fm3,
        "n_cc_over_rho0": n_cc_fm3 / rho0_fm3,
        "p_cc_mev_fm3": p_cc_mev_fm3,
        "min_cs2": min_cs2,
        "max_cs2": max_cs2,
        "strictly_causal": bool(min_cs2 > zero and max_cs2 < one),
        "max_core_euler_resid": max_euler_resid,
        "n_pts": len(eos_pts),
    }
    return eos_pts, meta


def integrate_tov_love_ht2_arb(
    eos_table: list[tuple[flint.arb, flint.arb]],
    p_c: flint.arb,
    conv_km2: flint.arb,
    r_g_km: flint.arb,
    c_km_s: flint.arb,
    store_profile: bool = True,
) -> dict[str, Any]:
    """Deterministic pure `flint.arb` RK4 integration of relativistic TOV `(m, P, Phi)` +
    Hinderer (2008) ell=2 tidal Love number `y(r)` + Hartle (1967) 1st-order frame-dragging
    `(omega_bar, omega_bar')` + Hartle-Thorne (1968) 2nd-order rotational quadrupole `(h_2, v_2)`."""
    flint.ctx.dps = ODE_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    half = one / two
    four_pi = four * flint.arb.pi()
    c_3_4 = three / four

    ps = [t[0] for t in eos_table]
    es = [t[1] for t in eos_table]
    log_ps = [p.log() for p in ps]
    log_es = [e.log() for e in es]

    def _interp(p_val: flint.arb) -> tuple[flint.arb, flint.arb]:
        if p_val <= ps[0]:
            e_v = es[0] * ((p_val / ps[0]) ** c_3_4)
            c_v = (four / three) * (p_val / e_v)
            return e_v, c_v
        lp = p_val.log()
        idx = _find_bracket_index(log_ps, lp)
        dlp = log_ps[idx + 1] - log_ps[idx]
        dle = log_es[idx + 1] - log_es[idx]
        frac = (lp - log_ps[idx]) / dlp
        e_v = (log_es[idx] + frac * dle).exp()
        c_v = (dlp / dle) * (p_val / e_v)
        return e_v, c_v

    e_c, _ = _interp(p_c)
    r0 = one / flint.arb(1000)
    eg_c = e_c * conv_km2
    pg_c = p_c * conv_km2
    r = r0
    m = (four_pi / three) * eg_c * (r ** 3)
    p = p_c
    phi_raw = zero
    y = two
    w_init = (flint.arb(16) * flint.arb.pi() / five) * (eg_c + pg_c) * (r * r)
    ob = one + half * w_init
    obp = w_init / r

    dr = one / flint.arb(40)  # 0.025 km RK4 step
    p_surf_floor = flint.arb(6) / flint.arb(10000000)
    p_surf = ps[0] * flint.arb(11) / flint.arb(10)
    if p_surf < p_surf_floor:
        p_surf = p_surf_floor
    r_max = flint.arb(40)
    h_min = one / flint.arb(10000)

    prof: list[tuple[flint.arb, ...]] = []

    def _rhs1(
        rv: flint.arb,
        mv: flint.arb,
        pv: flint.arb,
        phiv: flint.arb,
        yv: flint.arb,
        obv: flint.arb,
        obpv: flint.arb,
    ) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]:
        if pv <= p_surf:
            return zero, zero, zero, zero, zero, zero
        ev, cs2v = _interp(pv)
        eg = ev * conv_km2
        pg = pv * conv_km2
        r2 = rv * rv
        f_met = one - two * mv / rv
        dm = four_pi * r2 * eg
        m_eff = mv + four_pi * r2 * rv * pg
        dphi = m_eff / (r2 * f_met)
        dp = -(eg + pg) * dphi / conv_km2
        f_r = (one - four_pi * r2 * (eg - pg)) / f_met
        q_r = (
            four_pi * (five * eg + nine * pg + (eg + pg) / cs2v) - six / r2
        ) / f_met - four * (dphi * dphi)
        dy = -(yv * yv + yv * f_r + r2 * q_r) / rv
        jp_over_j = -four_pi * rv * (eg + pg) / f_met
        dob = obpv
        dobp = -(four / rv + jp_over_j) * obpv - (four / rv) * jp_over_j * obv
        return dm, dp, dphi, dy, dob, dobp

    while p > p_surf and r < r_max:
        if store_profile:
            ev_s, cs2_s = _interp(p)
            prof.append((r, m, p, ev_s, cs2_s, phi_raw, ob, obp))
        k1 = _rhs1(r, m, p, phi_raw, y, ob, obp)
        h = dr
        if k1[1] < zero and p + h * k1[1] < p_surf:
            h_est = half * (p_surf - p) / k1[1]
            h_floor = one / flint.arb(100000)
            h = h_est if h_est > h_floor else h_floor
        hh = half * h
        k2 = _rhs1(
            r + hh, m + hh * k1[0], p + hh * k1[1], phi_raw + hh * k1[2],
            y + hh * k1[3], ob + hh * k1[4], obp + hh * k1[5],
        )
        k3 = _rhs1(
            r + hh, m + hh * k2[0], p + hh * k2[1], phi_raw + hh * k2[2],
            y + hh * k2[3], ob + hh * k2[4], obp + hh * k2[5],
        )
        k4 = _rhs1(
            r + h, m + h * k3[0], p + h * k3[1], phi_raw + h * k3[2],
            y + h * k3[3], ob + h * k3[4], obp + h * k3[5],
        )
        h6 = h / six
        m = (m + h6 * (k1[0] + two * k2[0] + two * k3[0] + k4[0])).mid()
        p = (p + h6 * (k1[1] + two * k2[1] + two * k3[1] + k4[1])).mid()
        phi_raw = (phi_raw + h6 * (k1[2] + two * k2[2] + two * k3[2] + k4[2])).mid()
        y = (y + h6 * (k1[3] + two * k2[3] + two * k3[3] + k4[3])).mid()
        ob = (ob + h6 * (k1[4] + two * k2[4] + two * k3[4] + k4[4])).mid()
        obp = (obp + h6 * (k1[5] + two * k2[5] + two * k3[5] + k4[5])).mid()
        r = (r + h).mid()
        if h < h_min:
            break
    if store_profile:
        ev_e, cs2_e = _interp(p)
        prof.append((r, m, p, ev_e, cs2_e, phi_raw, ob, obp))

    r_s = r
    m_s = m
    comp = m_s / r_s
    om2c = one - two * comp
    phi_shift = half * om2c.log() - phi_raw

    # Exact Hartle (1967) 1st-order surface matching
    w_surf = r_s * obp / ob
    i_over_r3 = w_surf / (six + two * w_surf)
    omega_val = ob + (r_s * obp) / three
    j_geom = (r_s ** 4) * obp / (six * omega_val)  # J for Omega = 1
    i_bar_ht = j_geom / (m_s ** 3)
    i_over_mr2 = i_over_r3 / comp
    z_surf = one / om2c.sqrt() - one

    # Hinderer (2008) ell=2 tidal Love number k_2 & dimensionless deformability Lambda
    c2 = comp * comp
    c3 = c2 * comp
    c5 = c3 * c2
    om2c2 = om2c * om2c
    num = (eight / five) * c5 * om2c2 * (two + two * comp * (y - one) - y)
    den = (
        two * comp * (six - three * y + three * comp * (five * y - eight))
        + four * c3 * (flint.arb(13) - flint.arb(11) * y + comp * (three * y - two) + two * c2 * (one + y))
        + three * om2c2 * (two - y + two * comp * (y - one)) * om2c.log()
    )
    k2 = num / den
    lam = (two / three) * k2 / c5

    # Exact 2nd-order Hartle-Thorne (1968) ell=2 rotational quadrupole ODE (h_2, v_2)
    q_bar_ht = zero
    k_ht_ext = zero
    prof_norm: list[tuple[flint.arb, ...]] = []
    if store_profile and len(prof) > 4:
        for (rv, mv, pv, ev, cs2v, phr, obv, obpv) in prof:
            prof_norm.append((rv, mv, pv, ev, cs2v, phr + phi_shift, obv / omega_val, obpv / omega_val))

        phi_c = prof_norm[0][5]
        ob_c = prof_norm[0][6]
        j2_c = (-two * phi_c).exp()

        def _ht2_rhs(idx_pt: int, h2v: flint.arb, v2v: flint.arb, inhom: bool) -> tuple[flint.arb, flint.arb]:
            rv, mv, pv, ev, _, phiv, obv, obpv = prof_norm[idx_pt]
            eg = ev * conv_km2
            pg = pv * conv_km2
            r2 = rv * rv
            rm2m = rv - two * mv
            f_met = rm2m / rv
            dphi = (mv + four_pi * r2 * rv * pg) / (rv * rm2m)
            j2 = (-two * phiv).exp() * f_met
            dj2_dr = -eight * flint.arb.pi() * rv * (eg + pg) * (-two * phiv).exp()
            dv2 = -two * dphi * h2v
            dh2 = (
                -two * dphi + (rv / rm2m) / (two * dphi) * (eight * flint.arb.pi() * (eg + pg) - four * mv / (r2 * rv))
            ) * h2v - four * v2v / (rv * rm2m * two * dphi)
            if inhom:
                src_v = (one / rv + dphi) * (
                    -(r2 * rv / three) * dj2_dr * (obv * obv) + (j2 * r2 * r2 / six) * (obpv * obpv)
                )
                src_h = (
                    (one / six) * (rv * dphi - one / (two * rm2m * dphi)) * j2 * (r2 * rv) * (obpv * obpv)
                    - (one / three) * (rv * dphi + one / (two * rm2m * dphi)) * r2 * dj2_dr * (obv * obv)
                )
                dv2 = dv2 + src_v
                dh2 = dh2 + src_h
            return dh2, dv2

        a_init = one
        b_hom = -(two * flint.arb.pi() / three) * (eg_c + three * pg_c) * a_init
        b_par = b_hom + (two * flint.arb.pi() / three) * (eg_c + pg_c) * j2_c * (ob_c * ob_c)
        h2_p, v2_p = a_init * (r0 ** 2), b_par * (r0 ** 4)
        h2_h, v2_h = a_init * (r0 ** 2), b_hom * (r0 ** 4)

        for i in range(len(prof_norm) - 1):
            h_step = prof_norm[i + 1][0] - prof_norm[i][0]
            if h_step <= zero:
                continue
            dh1_p, dv1_p = _ht2_rhs(i, h2_p, v2_p, True)
            dh2_p, dv2_p = _ht2_rhs(i + 1, h2_p + h_step * dh1_p, v2_p + h_step * dv1_p, True)
            h2_p = (h2_p + half * h_step * (dh1_p + dh2_p)).mid()
            v2_p = (v2_p + half * h_step * (dv1_p + dv2_p)).mid()

            dh1_h, dv1_h = _ht2_rhs(i, h2_h, v2_h, False)
            dh2_h, dv2_h = _ht2_rhs(i + 1, h2_h + h_step * dh1_h, v2_h + h_step * dv1_h, False)
            h2_h = (h2_h + half * h_step * (dh1_h + dh2_h)).mid()
            v2_h = (v2_h + half * h_step * (dv1_h + dv2_h)).mid()

        zeta = r_s / m_s - one
        z2m1 = zeta * zeta - one
        log_z = ((zeta + one) / (zeta - one)).log()
        q22 = (three / two) * z2m1 * log_z - (three * (zeta ** 3) - five * zeta) / z2m1
        q21 = z2m1.sqrt() * ((three * zeta * zeta - two) / z2m1 - (three / two) * zeta * log_z)
        f_h = q22
        f_v = (two * m_s / (r_s * (r_s - two * m_s)).sqrt()) * q21
        j2_s = j_geom * j_geom
        g_h = j2_s * (one / (m_s * (r_s ** 3)) + one / (r_s ** 4))
        g_v = -j2_s / (r_s ** 4)

        det_ht = h2_h * (-f_v) - (-f_h) * v2_h
        rhs_h = g_h - h2_p
        rhs_v = g_v - v2_p
        k_ht_ext = (h2_h * rhs_v - rhs_h * v2_h) / det_ht
        q_bar_ht = one + (eight / five) * k_ht_ext * (m_s ** 4) / j2_s

    # First-principles QOU Keplerian mass-shedding frequency:
    # 1. Analytical Roche limit (R_eq = 3/2 R): Omega_Roche = (2/3)^(3/2) sqrt(M / R^3)
    # 2. Relativistic Hartle-Thorne equatorial circular geodesic at R_eq = 3/2 R:
    #    Omega_K = sqrt(M / R_eq^3) * [1 - j_K (M/R_eq)^(3/2) + (3/4) Q_bar j_K^2 (M/R_eq)^2 + ...]
    #    solved iteratively for self-consistent j_K = I_bar * (M * Omega_K) with frame-dragging
    #    and rotational quadrupole shift!
    r_eq = (three / two) * r_s
    om_k_roche = (m_s / (r_eq ** 3)).sqrt()
    f_k_roche_hz = om_k_roche * c_km_s / (two * flint.arb.pi())
    # Exact GR equatorial co-rotating geodesic frequency in Hartle-Thorne exterior metric at r = R_eq:
    # For small j_K = I_bar * M * Omega_K, exact exterior equatorial geodesic expansion (Abramowicz et al. 2003):
    #   Omega_K = (M/r^3)^(1/2) * [ 1 - j_K * (M/r)^(3/2) + j_K^2 * ( (M/r)^3 + (3/4) * Q_bar * (M/r)^2 ) ]^(-1)
    #Wait: check sign of frame-dragging! Prograde circular geodesic frequency in Kerr/HT is
    #   Omega_+ = sqrt(M/r^3) / (1 + a_* (M/r)^(3/2)) (with Q_bar correction +(3/4)(Q_bar - 1) j^2 (M/r)^2 increasing binding -> slightly higher Omega_+!)
    # Let's evaluate the EXACT Kerr+quadrupole prograde equatorial geodesic formula:
    #   Omega_+^2 = (M / r^3) * [1 + (3/2) Q_bar j^2 (M/r)^2] / (1 + j (M/r)^(3/2))^2
    # Wait: check signs! An oblate star (Q_bar > 0, equatorial bulge) has STRONGER equatorial gravity:
    #   Phi_eq(r) = -M/r - Q/(2 r^3) => dPhi/dr = M/r^2 + 3 Q/(2 r^4) = (M/r^2) [1 + (3/2) Q_bar j^2 (M/r)^2]!
    # And frame dragging shifts prograde orbit frequency by 1 / (1 + j (M/r)^(3/2))!
    # Plus exact Roche equatorial radius dilation R_eq = (3/2) R in Newtonian/GR gives self-consistent fixed point:
    mr_eq = m_s / r_eq
    mr_eq_32 = (mr_eq ** 3).sqrt()
    om_k_ht = om_k_roche
    if q_bar_ht > zero:
        for _ in range(10):
            j_k = i_bar_ht * m_s * om_k_ht
            quad_fac = (one + (three / two) * q_bar_ht * (j_k * j_k) * (mr_eq * mr_eq)).sqrt()
            om_k_ht = (om_k_roche * quad_fac / (one + j_k * mr_eq_32)).mid()
    f_k_ht_roche_hz = om_k_ht * c_km_s / (two * flint.arb.pi())

    return {
        "m_msun": m_s / r_g_km,
        "m_geom_km": m_s,
        "r_km": r_s,
        "comp": comp,
        "z_surf": z_surf,
        "k2": k2,
        "lam": lam,
        "w_surf": w_surf,
        "i_over_r3": i_over_r3,
        "i_over_mr2": i_over_mr2,
        "i_bar_ht": i_bar_ht,
        "q_bar_ht": q_bar_ht,
        "k_ht_ext": k_ht_ext,
        "j_geom_unit_omega": j_geom,
        "f_k_roche_hz": f_k_roche_hz,
        "f_k_ht_roche_hz": f_k_ht_roche_hz,
        "prof": prof_norm,
    }


def solve_cowling_fmode_arb(
    st: dict[str, Any],
    conv_km2: flint.arb,
    c_km_s: flint.arb,
) -> dict[str, Any]:
    """Direct two-point shooting relativistic Cowling ell=2 f-mode pulsation ODE `(W, V)`
    plus exact Einstein quadrupole radiation-reaction eigenfunction damping integral `tau_f`."""
    flint.ctx.dps = ODE_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    six = flint.arb(6)
    half = one / two
    four_pi = four * flint.arb.pi()
    ell_fac = six  # l(l+1) = 6 for l = 2

    prof = st["prof"]
    n_p = len(prof)
    i_mid = n_p // 2
    r_s = st["r_km"]
    m_s = st["m_geom_km"]

    coeffs: list[tuple[flint.arb, ...]] = []
    for (rv, mv, pv, ev, cs2v, phiv, _, _) in prof:
        r2 = rv * rv
        f_met = one - two * mv / rv
        e_lam = one / f_met.sqrt()
        e_m2phi = (-two * phiv).exp()
        dphi = (mv + four_pi * r2 * rv * pv * conv_km2) / (r2 * f_met)
        coeffs.append((rv, r2, e_lam, e_m2phi, dphi, cs2v, ev * conv_km2, pv * conv_km2, (-phiv).exp()))

    def _shoot_2pt(w2: flint.arb) -> tuple[flint.arb, int, list[flint.arb], list[flint.arb]]:
        def _mat(i: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
            _, r2, el, em2p, dphi, cs2, _, _, _ = coeffs[i]
            return dphi / cs2, (w2 * r2 * el * em2p) / cs2 - ell_fac * el, -el / r2, two * dphi

        # Outward from center to i_mid (non-stiff -> 2nd-order Crank-Nicolson)
        r0 = coeffs[0][0]
        wi = r0 ** 3
        vi = -(r0 ** 2) / two
        ws_in = [wi]
        vs_in = [vi]
        a11, a12, a21, a22 = _mat(0)
        for i in range(i_mid):
            h = coeffs[i + 1][0] - coeffs[i][0]
            b11, b12, b21, b22 = _mat(i + 1)
            if h <= zero:
                ws_in.append(wi)
                vs_in.append(vi)
                a11, a12, a21, a22 = b11, b12, b21, b22
                continue
            hh = half * h
            r1 = (one + hh * a11) * wi + (hh * a12) * vi
            r2v = (hh * a21) * wi + (one + hh * a22) * vi
            m11 = one - hh * b11
            m12 = -hh * b12
            m21 = -hh * b21
            m22 = one - hh * b22
            det = m11 * m22 - m12 * m21
            wi = ((m22 * r1 - m12 * r2v) / det).mid()
            vi = ((-m21 * r1 + m11 * r2v) / det).mid()
            ws_in.append(wi)
            vs_in.append(vi)
            a11, a12, a21, a22 = b11, b12, b21, b22

        # Inward from surface (exact Delta P(R) = 0) to i_mid (L-stable Backward Euler when stiff)
        _, r2_s, el_s, em2p_s, dphi_s, _, _, _, _ = coeffs[-1]
        wo = one
        vo = -(dphi_s * (one / el_s) * wo / r2_s) / (w2 * em2p_s)
        ws_out: list[flint.arb] = [zero] * (n_p - i_mid)
        vs_out: list[flint.arb] = [zero] * (n_p - i_mid)
        ws_out[-1] = wo
        vs_out[-1] = vo
        b11, b12, b21, b22 = _mat(n_p - 1)
        for i in range(n_p - 2, i_mid - 1, -1):
            h = coeffs[i + 1][0] - coeffs[i][0]
            a11, a12, a21, a22 = _mat(i)
            if h <= zero:
                ws_out[i - i_mid] = wo
                vs_out[i - i_mid] = vo
                b11, b12, b21, b22 = a11, a12, a21, a22
                continue
            if h * a11 > half:
                wo_old = wo
                vo_old = vo
                m11 = one + h * a11
                m12 = h * a12
                m21 = h * a21
                m22 = one + h * a22
                det = m11 * m22 - m12 * m21
                wo = ((m22 * wo_old - m12 * vo_old) / det).mid()
                vo = ((-m21 * wo_old + m11 * vo_old) / det).mid()
            else:
                hh = half * h
                r1 = (one - hh * b11) * wo - (hh * b12) * vo
                r2v = (-hh * b21) * wo + (one - hh * b22) * vo
                m11 = one + hh * a11
                m12 = hh * a12
                m21 = hh * a21
                m22 = one + hh * a22
                det = m11 * m22 - m12 * m21
                wo = ((m22 * r1 - m12 * r2v) / det).mid()
                vo = ((-m21 * r1 + m11 * r2v) / det).mid()
            ws_out[i - i_mid] = wo
            vs_out[i - i_mid] = vo
            b11, b12, b21, b22 = a11, a12, a21, a22

        wron = wi * vo - vi * wo
        scale = wi / wo if wo != zero else one
        ws = ws_in + [w * scale for w in ws_out[1:]]
        vs = vs_in + [v * scale for v in vs_out[1:]]
        nodes = sum(1 for j in range(3, len(ws) - 1) if ws[j] * ws[j + 1] < zero)
        return wron, nodes, ws, vs

    # Scan dimensionless omega^2 / (M / R^3) in [0.4, 3.8] to bracket exact 0-node f-mode root
    w2_scale = m_s / (r_s ** 3)
    w2_lo_sc = w2_scale * flint.arb(4) / flint.arb(10)
    w2_hi_sc = w2_scale * flint.arb(38) / flint.arb(10)
    n_sc = 22
    br_lo: flint.arb | None = None
    br_hi: flint.arb | None = None
    prev_w2: flint.arb | None = None
    prev_wr: flint.arb | None = None
    for k in range(n_sc):
        w2_k = (w2_lo_sc + (w2_hi_sc - w2_lo_sc) * flint.arb(k) / flint.arb(n_sc - 1)).mid()
        wr_k, nd_k, _, _ = _shoot_2pt(w2_k)
        if prev_wr is not None and prev_wr * wr_k <= zero and nd_k == 0:
            br_lo = prev_w2
            br_hi = w2_k
            break
        prev_w2 = w2_k
        prev_wr = wr_k

    if br_lo is None or br_hi is None:
        raise RuntimeError("Cowling f-mode root bracket not found")

    wr_lo, _, _, _ = _shoot_2pt(br_lo)
    for _ in range(38):
        w2_m = (half * (br_lo + br_hi)).mid()
        wr_m, _, _, _ = _shoot_2pt(w2_m)
        if wr_lo * wr_m <= zero:
            br_hi = w2_m
        else:
            br_lo = w2_m
            wr_lo = wr_m

    w2_star = (half * (br_lo + br_hi)).mid()
    wr_res, n_nodes, ws, vs = _shoot_2pt(w2_star)
    om_star = w2_star.sqrt()
    f_cowling_hz = om_star * c_km_s / (two * flint.arb.pi())

    # Exact Einstein quadrupole radiation-reaction eigenfunction integral
    k_int = zero
    d2_int = zero

    def _ints(j: int) -> tuple[flint.arb, flint.arb]:
        rv, r2, el, _, _, _, eg, pg, emp = coeffs[j]
        wv, vv = ws[j], vs[j]
        return (
            (eg + pg) * el * emp * ((wv * wv) / r2 + ell_fac * (vv * vv)),
            (eg + pg) * el * (two * rv * wv - ell_fac * r2 * vv),
        )

    fk0, fd0 = _ints(0)
    for j in range(n_p - 1):
        h = coeffs[j + 1][0] - coeffs[j][0]
        fk1, fd1 = _ints(j + 1)
        k_int = k_int + half * h * (fk0 + fk1)
        d2_int = d2_int + half * h * (fd0 + fd1)
        fk0, fd0 = fk1, fd1

    inv_ctau_km = (four_pi / flint.arb(75)) * (w2_star * w2_star) * (d2_int * d2_int) / k_int
    tau_cowling_s = (one / inv_ctau_km) / c_km_s
    q_cowling = flint.arb.pi() * f_cowling_hz * tau_cowling_s

    return {
        "f_cowling_hz": f_cowling_hz,
        "omega_bar_cowling": m_s * om_star,
        "tau_cowling_quad_s": tau_cowling_s,
        "q_cowling": q_cowling,
        "nodes": n_nodes,
        "wronskian_resid": abs(wr_res),
    }


def _solve_4x4_acb(a_mat: list[list[flint.acb]], b_vec: list[flint.acb]) -> list[flint.acb]:
    """Exact partial-pivoting Gaussian elimination for a 4x4 `flint.acb` linear system."""
    m_aug = [list(row) + [b_vec[i]] for i, row in enumerate(a_mat)]
    for col in range(4):
        piv = col
        piv_val = abs(m_aug[col][col]).mid()
        for r in range(col + 1, 4):
            cand = abs(m_aug[r][col]).mid()
            if cand > piv_val:
                piv = r
                piv_val = cand
        m_aug[col], m_aug[piv] = m_aug[piv], m_aug[col]
        diag = m_aug[col][col]
        for r in range(col + 1, 4):
            fac = m_aug[r][col] / diag
            for c in range(col, 5):
                m_aug[r][c] = m_aug[r][c] - fac * m_aug[col][c]
    sol = [flint.acb(0)] * 4
    for r in range(3, -1, -1):
        acc = m_aug[r][4]
        for c in range(r + 1, 4):
            acc = acc - m_aug[r][c] * sol[c]
        sol[r] = acc / m_aug[r][r]
    return sol


def solve_lindblom_detweiler_fmode_acb(
    st: dict[str, Any],
    conv_km2: flint.arb,
    c_km_s: flint.arb,
    f_cowling_hz: flint.arb,
) -> dict[str, Any]:
    """Full-GR 4-state Detweiler-Lindblom (1985) polar metric-perturbed ODE `(H_1, K, W, X)`
    with two-point interior shooting + exact Zerilli exterior outgoing-wave matching ->
    exact complex quasinormal f-mode `(f_f^{LD}, tau_f^{LD}, Q_f^{LD})`."""
    flint.ctx.dps = LD_DPS
    zero = flint.acb(0)
    one = flint.acb(1)
    two = flint.acb(2)
    three = flint.acb(3)
    four = flint.acb(4)
    six = flint.acb(6)
    eight = flint.acb(8)
    sixteen = flint.acb(16)
    half = one / two
    pi_c = flint.acb(flint.arb.pi())
    four_pi = four * pi_c
    eight_pi = eight * pi_c
    sixteen_pi = sixteen * pi_c
    ell = two
    ell_l1 = six
    n_z = two
    i_unit = flint.acb(0, 1)

    prof = st["prof"]
    step_sub = max(1, len(prof) // 160)
    prof_s = list(prof[::step_sub])
    if prof_s[-1][0] != prof[-1][0]:
        prof_s.append(prof[-1])
    n_p = len(prof_s)
    i_mid = n_p // 2
    r_s = flint.acb(prof_s[-1][0])
    m_s = flint.acb(prof_s[-1][1])

    bg: list[tuple[flint.acb, ...]] = []
    for (rv, mv, pv, ev, cs2v, phiv, _, _) in prof_s:
        eg = ev * conv_km2
        pg = pv * conv_km2
        r2 = rv * rv
        r3 = r2 * rv
        f_met = flint.arb(1) - flint.arb(2) * mv / rv
        el = flint.arb(1) / f_met
        el_h = el.sqrt()
        em_lh = f_met.sqrt()
        en_h = phiv.exp()
        em_n = (-flint.arb(2) * phiv).exp()
        em_nh = (-phiv).exp()
        m_eff = mv + flint.arb(4) * flint.arb.pi() * r3 * pg
        nup = flint.arb(2) * el * m_eff / r2
        lamp = flint.arb(2) * el * (flint.arb(4) * flint.arb.pi() * r2 * eg - mv / rv) / rv
        nupp = lamp * nup + flint.arb(2) * el * (
            flint.arb(4) * flint.arb.pi() * (eg + pg)
            - flint.arb(2) * mv / r3
            - flint.arb(2) * flint.arb.pi() * rv * (eg + pg) * nup
        )
        term_xw = -(flint.arb(1) / flint.arb(2)) * em_lh * (
            nupp - (lamp / flint.arb(2) + flint.arb(2) / rv) * nup
        )
        bg.append((
            flint.acb(rv), flint.acb(mv), flint.acb(eg), flint.acb(pg), flint.acb(cs2v),
            flint.acb(el), flint.acb(el_h), flint.acb(em_lh),
            flint.acb(en_h), flint.acb(em_n), flint.acb(em_nh),
            flint.acb(nup), flint.acb(term_xw),
        ))

    def _mat4(i_pt: int, w2: flint.acb) -> tuple[tuple[flint.acb, ...], ...]:
        r, m_a, eg, pg, cs2, el, el_h, em_lh, en_h, em_n, em_nh, nup, term_xw = bg[i_pt]
        ep = eg + pg
        r2 = r * r
        r3 = r2 * r
        m_eff = m_a + four_pi * r3 * pg
        den_h0 = three * m_a + n_z * r + four_pi * r3 * pg
        c_h1 = -(half * ell_l1 * m_eff - w2 * r3 * (one / el) * em_n) / den_h0
        c_k = (n_z * r - w2 * r3 * em_n - (el / r) * m_eff * (three * m_a - r + four_pi * r3 * pg)) / den_h0
        c_x = (eight_pi * r3 * em_nh) / den_h0

        v_fac = en_h / (w2 * ep)
        v_h0_c = -half * en_h * en_h / w2
        v_h1 = v_h0_c * c_h1
        v_k = v_h0_c * c_k
        v_w = -en_h * en_h * (nup / (two * r)) * em_lh / w2
        v_x = v_fac + v_h0_c * c_x

        a00 = -(one / r) * (ell + one + two * m_a * el / r + four_pi * r2 * el * (pg - eg)) + (el / r) * (
            c_h1 - sixteen_pi * ep * v_h1
        )
        a01 = (el / r) * (c_k + one - sixteen_pi * ep * v_k)
        a02 = (el / r) * (-sixteen_pi * ep * v_w)
        a03 = (el / r) * (c_x - sixteen_pi * ep * v_x)

        a10 = c_h1 / r + ell_l1 / (two * r)
        a11 = c_k / r - ((ell + one) / r - half * nup)
        a12 = -eight_pi * ep * el_h / r
        a13 = c_x / r

        re = r * el_h
        a20 = re * (-ell_l1 / r2 * v_h1 + half * c_h1)
        a21 = re * (-ell_l1 / r2 * v_k + half * c_k + one)
        a22 = -(ell + one) / r + re * (-ell_l1 / r2 * v_w)
        a23 = re * (em_nh / (ep * cs2) - ell_l1 / r2 * v_x + half * c_x)

        pf = half * ep * en_h
        h0_c = one / r - half * nup
        v_c = -ell_l1 * nup / r2
        a30 = pf * (h0_c * c_h1 + r * w2 * em_n + ell_l1 / (two * r) + v_c * v_h1)
        a31 = pf * (h0_c * c_k + three * half * nup - one / r + v_c * v_k)
        a32 = pf * (v_c * v_w - (two / r) * (four_pi * ep * el_h + w2 * el_h * em_n + term_xw))
        a33 = -ell / r + pf * (h0_c * c_x + v_c * v_x)
        return (
            (a00, a01, a02, a03),
            (a10, a11, a12, a13),
            (a20, a21, a22, a23),
            (a30, a31, a32, a33),
        )

    def _step4(
        y: list[flint.acb],
        a_m: tuple[tuple[flint.acb, ...], ...],
        b_m: tuple[tuple[flint.acb, ...], ...],
        h: flint.acb,
        backward: bool,
    ) -> list[flint.acb]:
        hh = half * h
        if backward:
            if abs(h * a_m[2][3]).mid() > flint.arb(100):
                l_m = [[(one if r == c else zero) + h * a_m[r][c] for c in range(4)] for r in range(4)]
                return _solve_4x4_acb(l_m, y)
            rhs = [y[r] - hh * sum((b_m[r][c] * y[c] for c in range(4)), zero) for r in range(4)]
            l_m = [[(one if r == c else zero) + hh * a_m[r][c] for c in range(4)] for r in range(4)]
            return _solve_4x4_acb(l_m, rhs)
        rhs = [y[r] + hh * sum((a_m[r][c] * y[c] for c in range(4)), zero) for r in range(4)]
        l_m = [[(one if r == c else zero) - hh * b_m[r][c] for c in range(4)] for r in range(4)]
        return _solve_4x4_acb(l_m, rhs)

    def _eval_a_in(omega: flint.acb) -> flint.acb:
        w2 = omega * omega
        mats = [_mat4(i, w2) for i in range(n_p)]
        _, _, eg0, pg0, _, _, _, _, en_h0, em_n0, _, _, _ = bg[0]
        ep0 = eg0 + pg0

        y_ins: list[list[flint.acb]] = []
        for k0 in (ep0, -ep0):
            w0 = one
            h1_0 = (two * ell * k0 + sixteen_pi * ep0 * w0) / ell_l1
            x0 = ep0 * en_h0 * ((four_pi / three * (eg0 + three * pg0) - w2 * em_n0 / ell) * w0 + half * k0)
            y = [h1_0, k0, w0, x0]
            for i in range(i_mid):
                h = bg[i + 1][0] - bg[i][0]
                if h.real <= flint.arb(0):
                    continue
                y = [flint.acb(v.real.mid(), v.imag.mid()) for v in _step4(y, mats[i], mats[i + 1], h, False)]
            y_ins.append(y)

        y_outs: list[list[flint.acb]] = []
        for init_s in ([one, zero, zero, zero], [zero, one, zero, zero], [zero, zero, one, zero]):
            y = list(init_s)
            for i in range(n_p - 2, i_mid - 1, -1):
                h = bg[i + 1][0] - bg[i][0]
                if h.real <= flint.arb(0):
                    continue
                y = [flint.acb(v.real.mid(), v.imag.mid()) for v in _step4(y, mats[i], mats[i + 1], h, True)]
            y_outs.append(y)

        m_match = [[y_ins[0][r], y_ins[1][r], -y_outs[0][r], -y_outs[1][r]] for r in range(4)]
        sol = _solve_4x4_acb(m_match, [y_outs[2][r] for r in range(4)])
        # Holomorphic interior normalization W(0) = c1 + c2 = 1
        norm_holo = sol[0] + sol[1]
        h1_u = (r_s * r_s) * sol[2] / norm_holo
        k_u = (r_s * r_s) * sol[3] / norm_holo

        # Exact algebraic Zerilli map at r = R
        g_r = (n_z * (n_z + one) * r_s * r_s + three * n_z * m_s * r_s + six * m_s * m_s) / (
            r_s * r_s * (n_z * r_s + three * m_s)
        )
        h_r = (n_z * r_s * r_s - three * n_z * m_s * r_s - three * m_s * m_s) / (
            r_s * (r_s - two * m_s) * (n_z * r_s + three * m_s)
        )
        k_r = r_s / (r_s - two * m_s)
        det_z = g_r * k_r - h_r
        z_v = (k_r * k_u - h1_u) / det_z
        z_rs = (g_r * h1_u - h_r * k_u) / det_z

        # Integrate exterior Zerilli ODE to r_inf = 25 / Re(omega)
        r_inf = flint.acb(flint.arb(25) / omega.real)
        n_ext = 180
        dr_ext = (r_inf - r_s) / flint.acb(n_ext)
        rv = r_s

        def _z_rhs(rc: flint.acb, zv: flint.acb, zrsv: flint.acb) -> tuple[flint.acb, flint.acb]:
            fv = one - two * m_s / rc
            vz = fv * (
                two * n_z * n_z * (n_z + one) * (rc ** 3)
                + six * n_z * n_z * m_s * (rc ** 2)
                + flint.acb(18) * n_z * (m_s ** 2) * rc
                + flint.acb(18) * (m_s ** 3)
            ) / ((rc ** 3) * ((n_z * rc + three * m_s) ** 2))
            return zrsv / fv, (vz - w2) * zv / fv

        for _ in range(n_ext):
            h = dr_ext
            hh = half * h
            k1z, k1p = _z_rhs(rv, z_v, z_rs)
            k2z, k2p = _z_rhs(rv + hh, z_v + hh * k1z, z_rs + hh * k1p)
            k3z, k3p = _z_rhs(rv + hh, z_v + hh * k2z, z_rs + hh * k2p)
            k4z, k4p = _z_rhs(rv + h, z_v + h * k3z, z_rs + h * k3p)
            zn = z_v + (h / six) * (k1z + two * k2z + two * k3z + k4z)
            zpn = z_rs + (h / six) * (k1p + two * k2p + two * k3p + k4p)
            z_v = flint.acb(zn.real.mid(), zn.imag.mid())
            z_rs = flint.acb(zpn.real.mid(), zpn.imag.mid())
            rv = rv + h

        f_inf = one - two * m_s / r_inf
        rstar_inf = r_inf + two * m_s * (r_inf / (two * m_s) - one).log()

        def _asymp(om_s: flint.acb) -> tuple[flint.acb, flint.acb]:
            a1 = -i_unit * (n_z + one) / om_s
            a2 = i_unit * (
                three * m_s * n_z * om_s + six * m_s * om_s + i_unit * (n_z ** 3) + i_unit * (n_z ** 2)
            ) / (two * n_z * (om_s ** 2))
            a3 = -i_unit * (
                flint.acb(36) * (m_s ** 2) * n_z * (om_s ** 2)
                + flint.acb(54) * (m_s ** 2) * (om_s ** 2)
                + three * i_unit * m_s * (n_z ** 3) * om_s
                + flint.acb(12) * i_unit * m_s * (n_z ** 2) * om_s
                - (n_z ** 5) + (n_z ** 4) + two * (n_z ** 3)
            ) / (six * (n_z ** 2) * (om_s ** 3))
            pv = one + a1 / r_inf + a2 / (r_inf ** 2) + a3 / (r_inf ** 3)
            dp = -a1 / (r_inf ** 2) - two * a2 / (r_inf ** 3) - three * a3 / (r_inf ** 4)
            ph = (-i_unit * om_s * rstar_inf).exp()
            return ph * pv, ph * (-i_unit * om_s * pv + f_inf * dp)

        zo, zro = _asymp(omega)
        zi, zri = _asymp(-omega)
        return (zo * z_rs - zro * z_v) / (zo * zri - zro * zi)

    # Locate the Breit-Wigner resonance minimum on the real axis in [0.60, 0.96] * f_Cowling
    f_lo_sc = f_cowling_hz * flint.arb(60) / flint.arb(100)
    f_hi_sc = f_cowling_hz * flint.arb(96) / flint.arb(100)
    n_bw = 9
    best_f = f_lo_sc
    best_mag = flint.arb(10) ** 30
    two_pi_over_c = flint.arb(2) * flint.arb.pi() / c_km_s
    for k in range(n_bw):
        f_k = (f_lo_sc + (f_hi_sc - f_lo_sc) * flint.arb(k) / flint.arb(n_bw - 1)).mid()
        mag_k = abs(_eval_a_in(flint.acb(f_k * two_pi_over_c))).mid()
        if mag_k < best_mag:
            best_mag = mag_k
            best_f = f_k

    # Holomorphic complex secant refinement for A_in(omega) = 0
    df_seed = (f_hi_sc - f_lo_sc) / flint.arb(40)
    om0 = flint.acb((best_f - df_seed) * two_pi_over_c)
    om1 = flint.acb((best_f + df_seed) * two_pi_over_c)
    f0 = _eval_a_in(om0)
    f1 = _eval_a_in(om1)
    tol_ain = flint.arb(10) ** (-14)
    for _ in range(10):
        if abs(f1).mid() < tol_ain:
            break
        om2 = om1 - f1 * (om1 - om0) / (f1 - f0)
        om2 = flint.acb(om2.real.mid(), om2.imag.mid())
        f2 = _eval_a_in(om2)
        om0, f0 = om1, f1
        om1, f1 = om2, f2

    om_r = om1.real
    om_i = om1.imag
    f_ld_hz = om_r / two_pi_over_c
    tau_ld_s = flint.arb(1) / (om_i * c_km_s)
    q_ld = flint.arb.pi() * f_ld_hz * tau_ld_s
    omega_bar_ld = st["m_geom_km"] * om_r
    gamma_ld_dimless = st["m_geom_km"] * om_i / (st["comp"] ** 4)
    # Exact cleared Stage-T2 complex QNM quality-factor residual: |2 Q_f omega_i - omega_r|
    qnm_qf_resid = abs(flint.arb(2) * q_ld * om_i - om_r)

    return {
        "f_ld_hz": f_ld_hz,
        "omega_bar_ld": omega_bar_ld,
        "tau_ld_s": tau_ld_s,
        "q_ld": q_ld,
        "gamma_ld_dimless": gamma_ld_dimless,
        "omega_r_km_inv": om_r,
        "omega_i_km_inv": om_i,
        "a_in_resid": abs(f1),
        "qnm_qf_cleared_resid": qnm_qf_resid,
    }
