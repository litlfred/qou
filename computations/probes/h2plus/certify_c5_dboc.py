#!/usr/bin/env python3
"""C5.3a of the certified H2+ chain (issue 14736): proved intervals for |d_R psi|^2 and |d_theta psi|^2
of the EXACT electronic ground state at rational R, the two pieces of the adiabatic correction that
C5.2 left open:  E_ad = (1/2mu) [ |d_R psi|^2 + |d_theta psi|^2 / R^2 ] + (1/4mu) <T>.

Exact rational arithmetic throughout. Notation as in certify_c5_expect.py: psi~ the rational trial
(normalised), eta its Rayleigh quotient, var the C5.1 variance bound, beta the C5.1 gap, t = beta - eta,
W = var/t^2 >= |d|^2 with psi~ = c psi + d, eps = var/t >= eta - lambda0.

1. The derivative. With x = r/R the electronic Hamiltonian is unitarily T^/R^2 + V^/R, V^ independent
   of R; differentiating the scaled eigenfunction and mapping back gives, at fixed r,
       d_R psi = -(1/R) [ D psi + (H - lambda0)^{-1} Q V psi ],   D = r.grad + 3/2,
   Q the projection off psi. In prolate spheroidal coordinates r.grad = [xi(xi^2-1) d_xi + eta(1-eta^2) d_eta]/w,
   w = xi^2 - eta^2, so D psi~ = e^{-a xi} P_D / w and every integral is a C5.1 log integral or a moment.
2. The response. g~ solves the Galerkin system for (H - e) g = V psi~ off psi~ (a grid-rounded LDL
   only CHOOSES g~). The strong residual rho = |(H - e) g~ - V psi~ - gamma psi~| is enclosed exactly,
   and on the range of Q (Sigma_g, spectrum >= beta) |Q g~ - (H - lambda0)^{-1} Q V psi~| <=
   [rho + |e - lambda0| |g~| + |gamma| |d|] / t.
3. Weighted closeness. D and d_theta carry the weight |r|, so |D d| needs |r grad d|, not just |grad d|.
   With rho0 = (H - lambda0) psi~ = (H - lambda0) d (orthogonal to psi) and zeta = |r| d:
       (H - lambda0) zeta = |r| rho0 + [T, |r|] d,  |[T, |r|] d| <= |d/r| + |grad d| <= 3 |grad d|  (Hardy),
   so |Q zeta| <= s/t and <Q zeta,(H - lambda0) Q zeta> <= s^2/t with s = | |r| rho0 | + 3 |grad d|;
   T <= 2(H + 4) turns that into |grad Q zeta|; the psi-component of zeta is <|r| psi, d>, bounded by
   | |r| psi | |d| with | |r| psi | <= (| |r| psi~ | + |Q zeta|)/(c - |d|). Then
       | |r| grad d | <= |grad zeta| + |d|,   |D d| <= | |r| grad d | + (3/2)|d|,   |d_theta d| <= | |r| grad d |.
   |grad d|^2 <= 4(eps + 4W) and |V d| <= 4 |grad d| (Hardy at each nucleus) as in C5.2.
Cited facts: Hardy's inequality, the hydrogen ground energy, Temple's inequality (as in C5.2).
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c5_residual as C5  # noqa: E402
import certify_c3_lower as C3L  # noqa: E402
from certify_c5_expect import sqrt_up, q, MU  # noqa: E402
from certified_ritz import matrices, xi_moment, eta_moment  # noqa: E402
import certified_exponent as AD  # noqa: E402  (exponent(R) only)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

pmul, padd, sc, dx, de, W = C5.pmul, C5.padd, C5.sc, C5.dx, C5.de, C5.W
XI = {(1, 0): F(1)}


def ii(P, a):
    return sum(c * xi_moment(p, a) * eta_moment(r) for (p, r), c in P.items() if c)


def h_apply(R, a, P):
    """H (e^{-a xi} P) = e^{-a xi} h_apply(P) / w."""
    D1 = padd(dx(P), sc(P, -a))
    Xi = padd(sc(pmul(XI, D1), 2), pmul({(2, 0): F(1), (0, 0): F(-1)}, dx(D1)),
              sc(pmul({(2, 0): F(1), (0, 0): F(-1)}, D1), -a))
    Eta = padd(sc(pmul({(0, 1): F(1)}, de(P)), -2), pmul({(0, 0): F(1), (0, 2): F(-1)}, de(de(P))))
    return padd(sc(padd(Xi, Eta), -2 / R ** 2), sc(pmul(XI, P), -4 / R))


def d_op(a, P):
    """(r.grad + 3/2)(e^{-a xi} P) = e^{-a xi} d_op(P) / w."""
    D1 = padd(dx(P), sc(P, -a))
    return padd(pmul({(3, 0): F(1), (1, 0): F(-1)}, D1), pmul({(0, 1): F(1), (0, 3): F(-1)}, de(P)),
                sc(pmul(W, P), F(3, 2)))


def theta_op(a, P):
    """d_theta (e^{-a xi} P) = s e^{-a xi} theta_op(P) / w, s^2 = (xi^2-1)(1-eta^2)."""
    D1 = padd(dx(P), sc(P, -a))
    return padd(pmul({(0, 1): F(1)}, D1), sc(pmul(XI, de(P)), -1))


S2 = {(2, 0): F(1), (0, 0): F(-1), (2, 2): F(-1), (0, 2): F(1)}           # (xi^2-1)(1-eta^2)


def _arb_linear_solve(rows_mat, rhs_vec, prec=300):
    """Solve a symmetric rational linear system in FLINT Arb at `prec` bits (choice of trial/response vector only;
    all downstream enclosures remain 100% exact/certified)."""
    import flint
    n = len(rhs_vec)
    old_prec = flint.ctx.prec
    flint.ctx.prec = prec
    try:
        A_a = flint.arb_mat(n, n)
        b_a = flint.arb_mat(n, 1)
        for r in range(n):
            rv = rhs_vec[r]
            b_a[r, 0] = flint.arb(rv.numerator) / flint.arb(rv.denominator)
            row = rows_mat[r]
            for c, val in row.items():
                va = flint.arb(val.numerator) / flint.arb(val.denominator)
                A_a[r, c] = va
                if c != r:
                    A_a[c, r] = va
        x_a = A_a.solve(b_a)
        out = []
        for r in range(n):
            m_mid, e_mid = x_a[r, 0].mid().man_exp()
            im, ie = int(m_mid), int(e_mid)
            out.append(F(im) * (F(1 << ie) if ie >= 0 else F(1, 1 << (-ie))))
        return out
    finally:
        flint.ctx.prec = old_prec


def _fast_trial(R, a, I_, J_, shift):
    """Choose the same 2^-80-rounded rational trial vector as C5.trial via 300-bit FLINT Arb inverse iteration."""
    try:
        import flint
    except ImportError:
        return C5.trial(R, a, I_, J_, shift)
    H, S = matrices(R, a, I_, J_)
    n = len(H)
    old_prec = flint.ctx.prec
    flint.ctx.prec = 300
    try:
        M = flint.arb_mat(n, n)
        Sa = flint.arb_mat(n, n)
        for i in range(n):
            for j in range(i, n):
                s_ij = S[i][j]
                m_ij = H[i][j] - shift * s_ij
                sa_ij = flint.arb(s_ij.numerator) / flint.arb(s_ij.denominator)
                ma_ij = flint.arb(m_ij.numerator) / flint.arb(m_ij.denominator)
                Sa[i, j] = sa_ij
                Sa[j, i] = sa_ij
                M[i, j] = ma_ij
                M[j, i] = ma_ij
        x = flint.arb_mat(n, 1)
        x[0, 0] = flint.arb(1)
        for _ in range(5):
            y = M.solve(Sa * x)
            nrm = (y.transpose() * (Sa * y))[0, 0].sqrt()
            x = y / nrm
        vals = []
        for k in range(n):
            m_mid, e_mid = x[k, 0].mid().man_exp()
            im, ie = int(m_mid), int(e_mid)
            fk = F(im) * (F(1 << ie) if ie >= 0 else F(1, 1 << (-ie)))
            vals.append(F(round(fk * (1 << 80)), 1 << 80))
    finally:
        flint.ctx.prec = old_prec
    idx = [(i, j) for i in range(I_ + 1) for j in range(J_ + 1)]
    return {(i, 2 * j): vals[k] for k, (i, j) in enumerate(idx)}


def response(R, a, psi, e, I_, J_, Fw=None):
    """Galerkin g~ for (H - e) g = f off psi~, made exactly S-orthogonal to psi~; f = e^{-a xi} Fw / w,
    by default f = V psi~."""
    H, S = matrices(R, a, I_, J_)
    idx = [(i, j) for i in range(I_ + 1) for j in range(J_ + 1)]
    n = len(idx)
    k3 = R ** 3 / 4                                    # matrices() = (R^3/4) x the ii() convention
    x = [psi.get((i, 2 * j), F(0)) for (i, j) in idx]
    if Fw is None:
        Fw = sc(pmul(XI, psi), -4 / R)                 # V psi~ w
    b = [k3 * ii(pmul({(i, 2 * j): F(1)}, Fw), a) for (i, j) in idx]
    Sx = [sum(S[r][c] * x[c] for c in range(n)) for r in range(n)]
    xSx = sum(x[r] * Sx[r] for r in range(n))
    xb = sum(x[r] * b[r] for r in range(n))
    b = [b[r] - Sx[r] * xb / xSx for r in range(n)]
    kap = 1 / xSx
    try:
        Md_exact = [{c: H[r][c] - e * S[r][c] + kap * Sx[r] * Sx[c] for c in range(r, n)} for r in range(n)]
        g = _arb_linear_solve(Md_exact, b)
    except ImportError:
        Md = [{c: C3L._g(H[r][c] - e * S[r][c] + kap * Sx[r] * Sx[c]) for c in range(r, n)} for r in range(n)]
        L, D = C3L.ldl(Md, [dict() for _ in range(n)], n, F(0))
        g = C3L.ldl_solve(L, D, n, [C3L._g(t) for t in b])
    g = [F(round(t * 2 ** 80), 2 ** 80) for t in g]
    gS = sum(g[r] * Sx[r] for r in range(n))
    g = [g[r] - x[r] * gS / xSx for r in range(n)]
    return {(i, 2 * j): g[k] for k, (i, j) in enumerate(idx)}


def _arb_to_I(x):
    """Convert a certified FLINT Arb ball [mid +/- rad] into an exact dyadic rational interval LI.I(lo, hi)."""
    m_mid, e_mid = x.mid().man_exp()
    im, ie = int(m_mid), int(e_mid)
    mid_f = F(im) * (F(1 << ie) if ie >= 0 else F(1, 1 << (-ie)))
    r = x.rad()
    if r == 0:
        return C5.LI.I(mid_f, mid_f)
    m_rad, e_rad = r.man_exp()
    ir, ier = int(m_rad), int(e_rad)
    rad_f = F(ir) * (F(1 << ier) if ier >= 0 else F(1, 1 << (-ier)))
    return C5.LI.I(mid_f - rad_f, mid_f + rad_f)


def _arb_logint(A, b, tol=F(1, 10 ** 30)):
    """Certified rational enclosure of int_1^inf e^{-b(x-1)} A(x) ln((x+1)/(x-1))/x dx using the
    same [0,d], [d,U], [U,inf) Taylor-model + Cauchy-remainder proof as certified_logint.logint,
    evaluated in 450-bit FLINT Arb ball arithmetic and returned as exact dyadic rational LI.I."""
    import flint
    b = F(b)
    A = [F(x) for x in A]
    old_prec = flint.ctx.prec
    flint.ctx.prec = 450
    try:
        K = C5.LI.K
        HU = C5.LI.HU
        b_a = flint.arb(b.numerator) / flint.arb(b.denominator)
        inv_b_a = 1 / b_a
        A_arb = [flint.arb(x.numerator) / flint.arb(x.denominator) for x in A]
        A_abs = [abs(x) for x in A_arb]
        A_poly = flint.arb_poly(A_arb)
        tol_a = flint.arb(tol.numerator) / flint.arb(tol.denominator)
        exp_t_coeffs = [flint.arb(1)]
        for k in range(1, K + 1):
            exp_t_coeffs.append(exp_t_coeffs[-1] * (-b_a) / k)
        exp_t_poly = flint.arb_poly(exp_t_coeffs)

        def g_series(c_a):
            u1 = 1 + c_a
            A_sh = A_poly(flint.arb_poly([u1, flint.arb(1)]))
            if A_sh.degree() > K:
                A_sh = flint.arb_poly([A_sh[k] for k in range(K + 1)])
            inv_u1 = 1 / u1
            inv_coeffs = [inv_u1]
            for k in range(1, K + 1):
                inv_coeffs.append(inv_coeffs[-1] * (-inv_u1))
            p1 = A_sh * flint.arb_poly(inv_coeffs)
            if p1.degree() > K:
                p1 = flint.arb_poly([p1[k] for k in range(K + 1)])
            p2 = p1 * exp_t_poly
            ec = (-b_a * c_a).exp()
            return flint.arb_poly([p2[k] * ec for k in range(K + 1)])

        def g_bound(c_a, r_a):
            u1_hi = 1 + c_a + r_a
            a_sum = flint.arb(0)
            p = flint.arb(1)
            for ak in A_abs:
                if ak:
                    a_sum += ak * p
                p *= u1_hi
            return (-b_a * (c_a - r_a)).exp() * a_sum / (1 + c_a - r_a)

        def tail_upper(U_a):
            if not A_abs:
                return flint.arb(0)
            u1 = 1 + U_a
            Ik = inv_b_a
            u1_pow = flint.arb(1)
            tot_t = A_abs[0] * Ik if A_abs[0] else flint.arb(0)
            for k in range(1, len(A_abs)):
                u1_pow *= u1
                Ik = (u1_pow + k * Ik) * inv_b_a
                if A_abs[k]:
                    tot_t += A_abs[k] * Ik
            return (-b_a * U_a).exp() * tot_t * 2 / U_a

        # Near zero [0, 1/8], r = 1/2
        d_f = F(1, 8)
        d_a = flint.arb(1) / 8
        gs0 = g_series(flint.arb(0))
        ln2 = flint.arb(2).log()
        l2_coeffs = [ln2]
        p2 = flint.arb(1)
        for k in range(1, K + 1):
            p2 /= 2
            l2_coeffs.append((flint.arb(1) if (k & 1) else flint.arb(-1)) * p2 / k)
        prod0 = gs0 * flint.arb_poly(l2_coeffs)
        part1 = flint.arb(0)
        dp = d_a
        for m in range(K + 1):
            part1 += prod0[m] * dp / (m + 1)
            dp *= d_a
        lnd = -3 * ln2
        part2 = flint.arb(0)
        dp = d_a
        for m in range(K + 1):
            part2 += gs0[m] * dp * (flint.arb(1) / ((m + 1) ** 2) - lnd / (m + 1))
            dp *= d_a
        M0 = g_bound(flint.arb(0), flint.arb(1) / 2)
        q0 = flint.arb(1) / 4
        rem0 = M0 * (q0 ** (K + 1)) / (1 - q0) * d_a * (flint.arb(11) / 2)
        tot = part1 + part2 + flint.arb(0, rem0.abs_upper())

        # Cells [d, U] with r = 4h <= 1/4
        rem_fac = (flint.arb(1) / 4) ** (K + 1) / (flint.arb(3) / 4)
        pi_a = flint.arb.pi()
        x = d_f
        while True:
            h_f = x / 4 if x < 1 else HU
            c_f = x + h_f
            c_a = flint.arb(c_f.numerator) / flint.arb(c_f.denominator)
            h_a = flint.arb(h_f.numerator) / flint.arb(h_f.denominator)
            r_a = 4 * h_a
            gs = g_series(c_a)
            c2_a = 2 + c_a
            inv_c2 = 1 / c2_a
            inv_c = 1 / c_a
            L_coeffs = [(c2_a / c_a).log()]
            p_c2 = inv_c2
            p_c = inv_c
            for k in range(1, K + 1):
                sgn = flint.arb(1) if (k & 1) else flint.arb(-1)
                L_coeffs.append(sgn * (p_c2 - p_c) / k)
                p_c2 *= inv_c2
                p_c *= inv_c
            f_poly = gs * flint.arb_poly(L_coeffs)
            cell_val = flint.arb(0)
            hp = h_a
            h2 = h_a * h_a
            for m in range(0, K + 1, 2):
                cell_val += f_poly[m] * hp / (m + 1)
                hp *= h2
            cell_val *= 2
            M_L = ((2 + c_a + r_a) / (c_a - r_a)).log() + pi_a
            rem = g_bound(c_a, r_a) * M_L * rem_fac * (2 * h_a)
            tot += cell_val + flint.arb(0, rem.abs_upper())
            x = x + 2 * h_f
            x_a = flint.arb(x.numerator) / flint.arb(x.denominator)
            tb = tail_upper(x_a)
            if tb < tol_a:
                tot += flint.arb(0, tb.abs_upper())
                return _arb_to_I(tot)
    finally:
        flint.ctx.prec = old_prec


def _inv_w(args):
    P, a = args
    try:
        import flint  # noqa: F401
    except ImportError:
        return C5.inv_w(P, a)
    A, B = {}, {}
    for (p, r), v in P.items():
        if not v:
            continue
        k = r // 2
        A[p + 2 * k] = A.get(p + 2 * k, 0) + v
        for m in range(k):
            B[p + 2 * (k - 1 - m)] = B.get(p + 2 * (k - 1 - m), 0) - v * F(2, 2 * m + 1)
    Avec = [A.get(i, F(0)) for i in range(max(A) + 1)]
    poly_part = sum(v * xi_moment(p, a) for p, v in B.items())
    iv = _arb_logint(Avec, 2 * a)
    return C5.LI.I(iv.lo + poly_part, iv.hi + poly_part)


def _gap(args):
    return C5.gap_certificate(*args)[0]


def certify(R, beta, I_=13, J_=6, pool=None, internals=False):
    """The six expensive enclosures (five log integrals and the gap certificate) run on `pool` if given."""
    R, beta = F(R), F(beta)
    a = AD.exponent(R)
    pts = {json.loads(l)["R"]: json.loads(l) for l in (HERE / "c2-points.jsonl").read_text().splitlines() if l.strip()}
    row = pts[f"{R.numerator}/{R.denominator}"]
    E_lo = F(row["U_lo"]) - 1 / R
    psi = _fast_trial(R, a, I_, J_, E_lo - F(1, 10 ** 6))
    PW = pmul(pmul(psi, psi), W)
    nrm = ii(PW, a)
    Hpsi = h_apply(R, a, psi)
    eta = ii(pmul(psi, Hpsi), a) / nrm
    e = F(round(eta * 2 ** 100), 2 ** 100)
    Npsi = padd(Hpsi, sc(pmul(W, psi), -e))
    r2 = sc({(2, 0): F(1), (0, 2): F(1), (0, 0): F(-1)}, R * R / 4)    # |r|^2
    g = response(R, a, psi, e, I_, J_)
    Vpsi_w = sc(pmul(XI, psi), -4 / R)
    Ng = padd(h_apply(R, a, g), sc(pmul(W, g), -e), sc(Vpsi_w, -1))
    gam = ii(pmul(psi, Ng), a) / nrm
    Ng = padd(Ng, sc(pmul(W, psi), -gam))
    PD = d_op(a, psi)
    PT = theta_op(a, psi)
    jobs = [(pmul(Npsi, Npsi), a), (pmul(pmul(Npsi, Npsi), r2), a), (pmul(Ng, Ng), a),
            (pmul(PD, PD), a), (pmul(pmul(PT, PT), S2), a)]
    if pool is None:
        ints = [_inv_w(j) for j in jobs]
        beta_eff = _gap((R, beta))
    else:
        gap_job = pool.map_async(_gap, [(R, beta)])
        ints = pool.map(_inv_w, jobs)
        beta_eff = gap_job.get()[0]
    r2var, Wres_I, Ng_I, DD, TT = ints
    var_hi = r2var.hi / nrm
    assert beta_eff is not None
    t = beta_eff - eta
    assert t > 0
    Wb = var_hi / (t * t)
    eps = var_hi / t
    sd = sqrt_up(Wb)
    c_lo = 1 - Wb
    ge = sqrt_up(4 * (eps + 4 * Wb))                                    # |grad d|
    de_ = abs(e - eta) + eps                                            # |e - lambda0|

    def nrm_up(x):                                                      # sqrt of an upper bound / nrm
        return sqrt_up(x / nrm)

    # weighted closeness
    Wres = Wres_I.hi                                                    # | |r| (H-e) psi~ |^2 * nrm
    Wpsi = ii(pmul(pmul(pmul(psi, psi), W), r2), a)                    # | |r| psi~ |^2 * nrm
    Wpsi_up = nrm_up(Wpsi)
    Wrho = nrm_up(Wres) + de_ * Wpsi_up
    s = Wrho + 3 * ge
    Qz = s / t
    gradQz = sqrt_up(4 * (s * s / t + 4 * Qz * Qz))
    Wpsi_exact = (Wpsi_up + Qz) / (c_lo - sd)
    comp = Wpsi_exact * sd
    rgrad_d = gradQz + 4 * comp + sd                                    # |grad psi| <= 4 (T <= 8)
    Dd = rgrad_d + F(3, 2) * sd
    # response
    rho_g = nrm_up(Ng_I.hi)
    gg = ii(pmul(pmul(g, g), W), a)
    g_up = nrm_up(gg)
    resp_err = (rho_g + de_ * g_up + abs(gam) * sd) / t
    E_tot = Dd + 4 * ge / t + resp_err + sd * g_up / c_lo
    # the trial u~ = D psi~ + g~
    cross = 2 * ii(pmul(PD, g), a)
    u2 = C5.LI.I((DD.lo + cross + gg) / nrm, (DD.hi + cross + gg) / nrm)
    u_lo, u_hi = u2.lo, u2.hi
    # sqrt bounds on rationals: lower via sqrt_up of the reciprocal
    un_hi = sqrt_up(u_hi)
    un_lo = 1 / sqrt_up(1 / u_lo)
    dR_lo = max(F(0), un_lo - E_tot) ** 2 / R ** 2
    dR_hi = ((un_hi + E_tot) / c_lo) ** 2 / R ** 2
    # d_theta: |d_theta psi| in (|d_theta psi~| -+ |d_theta d|)/c
    th_hi = sqrt_up(TT.hi / nrm)
    th_lo = 1 / sqrt_up(nrm / TT.lo)
    L2_lo = max(F(0), th_lo - rgrad_d) ** 2
    L2_hi = ((th_hi + rgrad_d) / c_lo) ** 2
    ad_lo = (dR_lo + L2_lo / R ** 2) / (2 * MU)
    ad_hi = (dR_hi + L2_hi / R ** 2) / (2 * MU)
    row = {"R": str(R), "excited_weight_upper": q(Wb, 4), "grad_d_upper": q(ge, 4),
            "r_grad_d_upper": q(rgrad_d, 4), "response_residual": q(rho_g, 4), "response_error": q(resp_err, 4),
            "total_error": q(E_tot, 4),
            "dR_psi_sq": [q(dR_lo, 12), q(dR_hi, 12)], "dtheta_psi_sq": [q(L2_lo, 12), q(L2_hi, 12)],
            "adiabatic_derivative_terms_Eh": [q(ad_lo, 12), q(ad_hi, 12), q(ad_hi - ad_lo, 3)]}
    if not internals:
        return row
    ctx = dict(R=R, a=a, psi=psi, g=g, e=e, eta=eta, nrm=nrm, t=t, Wb=Wb, eps=eps, sd=sd, c_lo=c_lo, de_=de_,
               PD=PD, PT=PT, u2=u2, E_tot=E_tot, rgrad_d=rgrad_d, TT=TT, I_=I_, J_=J_)
    return row, ctx


if __name__ == "__main__":
    import os
    from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-9f1c / qou-3f7a)
    t0 = time.time()
    if len(sys.argv) > 1:
        workers = min(4, os.cpu_count() or 1)
        if workers <= 1:
            print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=None), indent=1, default=_mpf_strict_json_default), time.time() - t0)
        else:
            from multiprocessing import Pool
            with Pool(workers) as pool:
                print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=pool), indent=1, default=_mpf_strict_json_default), time.time() - t0)
        sys.exit(0)
    workers = min(len(C5.POINTS), os.cpu_count() or 1)
    if workers <= 1:
        rows = [certify(R, b, pool=None) for R, b in C5.POINTS]
    else:
        from multiprocessing import Pool
        with Pool(workers) as pool:
            rows = pool.starmap(certify, C5.POINTS)
    out = {"computation": "h2plus-certified-c5-dboc", "issue": 14736, "arithmetic": "exact rationals",
           "mu": "M/2 (CAL-2)",
           "cited": ["Hardy inequality 1/r^2 <= 4|grad|^2", "hydrogen ground energy", "Temple inequality"],
           "points": rows, "durationMs": int(1000 * (time.time() - t0))}
    (HERE / "h2plus-certified-c5-dboc.witness.json").write_text(
        json.dumps(
            q0_stamped(
                out,
                "independent",
                reason="reads no value of q0: exact rational H2+ C5.3a DBOC derivative intervals in atomic units",
            ),
            indent=2,default=_mpf_strict_json_default
        )
        + "\n"
    )
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
