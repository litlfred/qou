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
import h2plus_adiabatic_probe as AD  # noqa: E402  (exponent(R) only)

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
    Md = [{c: C3L._g(H[r][c] - e * S[r][c] + kap * Sx[r] * Sx[c]) for c in range(r, n)} for r in range(n)]
    L, D = C3L.ldl(Md, [dict() for _ in range(n)], n, F(0))
    g = C3L.ldl_solve(L, D, n, [C3L._g(t) for t in b])
    g = [F(round(t * 2 ** 80), 2 ** 80) for t in g]
    gS = sum(g[r] * Sx[r] for r in range(n))
    g = [g[r] - x[r] * gS / xSx for r in range(n)]
    return {(i, 2 * j): g[k] for k, (i, j) in enumerate(idx)}


def _inv_w(args):
    return C5.inv_w(*args)


def _gap(args):
    return C5.gap_certificate(*args)[0]


def certify(R, beta, I_=13, J_=6, pool=None, internals=False):
    """The six expensive enclosures (five log integrals and the gap certificate) run on `pool` if given."""
    R, beta = F(R), F(beta)
    a = AD.exponent(R)
    pts = {json.loads(l)["R"]: json.loads(l) for l in (HERE / "c2-points.jsonl").read_text().splitlines() if l.strip()}
    row = pts[f"{R.numerator}/{R.denominator}"]
    E_lo = F(row["U_lo"]) - 1 / R
    psi = C5.trial(R, a, I_, J_, E_lo - F(1, 10 ** 6))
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
    t0 = time.time()
    from multiprocessing import Pool
    with Pool(4) as pool:
        if len(sys.argv) > 1:
            print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=pool), indent=1), time.time() - t0)
            sys.exit(0)
        rows = [certify(R, b, pool=pool) for R, b in C5.POINTS]
    if True:
        out = {"computation": "h2plus-certified-c5-dboc", "issue": 14736, "arithmetic": "exact rationals",
               "mu": "M/2 (CAL-2)",
               "cited": ["Hardy inequality 1/r^2 <= 4|grad|^2", "hydrogen ground energy", "Temple inequality"],
               "points": rows, "durationMs": int(1000 * (time.time() - t0))}
        (HERE / "h2plus-certified-c5-dboc.witness.json").write_text(json.dumps(out, indent=2) + "\n")
        print(json.dumps(out, indent=1))
