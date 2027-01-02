#!/usr/bin/env python3
"""C5.3b of the certified H2+ chain (issue 14736): proved intervals for the second-order nonadiabatic
mass corrections of the EXACT electronic ground state at rational R,
  1/(2 mu_par)  = 1/(2mu) - W_par / mu^2,          W_par  = <d_R psi | (H - lambda0)^-1 Q | d_R psi>   (Sigma_g)
  1/(2 mu_perp) = 1/(2mu) - W_perp / (mu^2 R^2),   W_perp = <L_x psi | (H - lambda0)^-1 | L_x psi>    (Pi_g)

Exact rational arithmetic. Both are resolvent forms <f, R f> with R >= 0 and |R| <= 1/gap. For any
trial y in the right space,
  2<y, f> - <y, (H - lambda0) y>  <=  <f, R f>  <=  same + |f - (H - lambda0) y|^2 / gap,
the gap between the two being exactly <r, R r> for the residual r. The trial response y is chosen by a
grid-rounded Galerkin solve; every quantity in the bound is an exact moment or a C5.1 log integral.

W_par: f = d_R psi = -u/R, u = D psi + (H - lambda0)^-1 Q V psi (C5.3a); the trial u~ = D psi~ + g~
  carries the C5.3a error |c u - u~| <= E_tot; Q-space gap beta - eta (C5.1).
W_perp: L_x psi = -i sin(phi) d_theta psi, so W_perp = (1/2) <F, (H_1 - lambda0)^-1 F> with F = d_theta psi
  in the m = 1 sector, H_1 the m = 1 operator. On m = 1 functions H >= -1/2: H = (T/2 - 1/r_A) + (T/2 - 1/r_B),
  and each bracket is a hydrogen operator with mass 1/2 about an axis point, whose m = 1 states have
  n >= 2, so it is >= -1/4. Gap: -1/2 - lambda0. The m = 1 trial basis is s xi^i eta^(2j+1) e^{-a xi},
  s = sqrt((xi^2-1)(1-eta^2)); on s G e^{i phi}, (xi^2-1)/(1-eta^2) centrifugal terms cancel:
  Lap(s G) = (4/(R^2 w)) s [(xi^2-1) G'' + 4 xi G' + (1-eta^2) G_eta,eta - 4 eta G_eta].
  The exact F = (F~ - d_theta d)/c with |d_theta d| <= | |r| grad d | (C5.3a).
Cited facts: Hardy's inequality, the hydrogen spectrum, Temple's inequality.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c5_residual as C5  # noqa: E402
import certify_c3_lower as C3L  # noqa: E402
import certify_c5_dboc as DB  # noqa: E402
from certify_c5_expect import sqrt_up, q, MU  # noqa: E402

ii, h_apply, pmul, padd, sc, dx, de, W, XI, S2 = DB.ii, DB.h_apply, DB.pmul, DB.padd, DB.sc, DB.dx, DB.de, DB.W, DB.XI, DB.S2


def h1_apply(R, a, P):
    """H_1 (s e^{-a xi} P) = s e^{-a xi} h1_apply(P) / w on m = 1."""
    D1 = padd(dx(P), sc(P, -a))
    D2 = padd(dx(D1), sc(D1, -a))
    lap = padd(pmul({(2, 0): F(1), (0, 0): F(-1)}, D2), sc(pmul(XI, D1), 4),
               pmul({(0, 0): F(1), (0, 2): F(-1)}, de(de(P))), sc(pmul({(0, 1): F(1)}, de(P)), -4))
    return padd(sc(lap, -2 / R ** 2), sc(pmul(XI, P), -4 / R))


def pi_response(R, a, e, PT, I1, J1):
    """Galerkin y for (H_1 - e) y = F~ in the m = 1 basis (grid-rounded solve; it only chooses y)."""
    idx = [(i, 2 * j + 1) for i in range(I1 + 1) for j in range(J1 + 1)]
    n = len(idx)
    mono = [{k: F(1)} for k in idx]
    S2_Hm = [pmul(S2, padd(h1_apply(R, a, m), sc(pmul(W, m), -e))) for m in mono]
    S2_PT = pmul(S2, PT)
    max_p = max(
        max((p for Q in S2_Hm for (p, _) in Q), default=0),
        max((p for (p, _) in S2_PT), default=0),
    ) + I1
    max_q = max(
        max((q for Q in S2_Hm for (_, q) in Q), default=0),
        max((q for (_, q) in S2_PT), default=0),
    ) + (2 * J1 + 1)
    xi_m = [DB.xi_moment(p, a) for p in range(max_p + 1)]
    eta_m = [DB.eta_moment(q) for q in range(max_q + 1)]
    S2_Hm_items = [[(p, q, v) for (p, q), v in Q.items() if v] for Q in S2_Hm]
    S2_PT_items = [(p, q, v) for (p, q), v in S2_PT.items() if v]
    try:
        A_exact = [
            {
                c: sum(v * xi_m[p + ir] * eta_m[q + jr] for p, q, v in S2_Hm_items[c])
                for c in range(r, n)
            }
            for r, (ir, jr) in enumerate(idx)
        ]
        b_exact = [
            sum(v * xi_m[p + ir] * eta_m[q + jr] for p, q, v in S2_PT_items)
            for (ir, jr) in idx
        ]
        y = DB._arb_linear_solve(A_exact, b_exact)
    except ImportError:
        A = [
            {
                c: C3L._g(sum(v * xi_m[p + ir] * eta_m[q + jr] for p, q, v in S2_Hm_items[c]))
                for c in range(r, n)
            }
            for r, (ir, jr) in enumerate(idx)
        ]
        b = [
            C3L._g(sum(v * xi_m[p + ir] * eta_m[q + jr] for p, q, v in S2_PT_items))
            for (ir, jr) in idx
        ]
        L, D = C3L.ldl(A, [dict() for _ in range(n)], n, F(0))
        y = C3L.ldl_solve(L, D, n, b)
    return {k: F(round(v * 2 ** 80), 2 ** 80) for k, v in zip(idx, y)}


def two_sided(fy, yHy, yy, rho, eta, eps, e, de_, gap, cross=F(0)):
    """Bounds on <f, R f> from a trial y: fy = <y,f>, yHy = <y,(H-e)y>, yy = |y|^2, rho = |f - (H-e) y - ...|."""
    lo = 2 * fy - yHy - (e - eta + eps) * yy - 2 * cross
    hi = 2 * fy - yHy - (e - eta) * yy + 2 * cross + (rho + de_ * sqrt_up(yy)) ** 2 / gap
    return lo, hi


def certify(R, beta, I_=13, J_=6, I1=13, J1=6, pool=None):
    row, X = DB.certify(R, beta, I_, J_, pool=pool, internals=True)
    R, a, psi, g, e, eta, nrm = X["R"], X["a"], X["psi"], X["g"], X["e"], X["eta"], X["nrm"]
    t, sd, c_lo, de_, eps, E_tot = X["t"], X["sd"], X["c_lo"], X["de_"], X["eps"], X["E_tot"]
    # ---- W_par: f~ = u~ = D psi~ + g~ = e^{-a xi} Fu / w
    Fu = padd(X["PD"], pmul(W, g))
    z = DB.response(R, a, psi, e, I_, J_, Fw=Fu)
    Hz = padd(h_apply(R, a, z), sc(pmul(W, z), -e))
    Nz = padd(Fu, sc(Hz, -1))
    gam = ii(pmul(psi, Nz), a) / nrm
    Nz = padd(Nz, sc(pmul(W, psi), -gam))
    # ---- W_perp
    y = pi_response(R, a, e, X["PT"], I1, J1)
    Hy = padd(h1_apply(R, a, y), sc(pmul(W, y), -e))
    Ny = padd(X["PT"], sc(Hy, -1))
    jobs = [(pmul(Nz, Nz), a), (pmul(S2, pmul(Ny, Ny)), a)]
    ints = [DB._inv_w(j) for j in jobs] if pool is None else pool.map(DB._inv_w, jobs)
    rho_z = sqrt_up(ints[0].hi / nrm) + abs(gam) * sd
    rho_y = sqrt_up(ints[1].hi / nrm)
    zz = ii(pmul(pmul(z, z), W), a) / nrm
    zu = ii(pmul(z, Fu), a) / nrm
    zHz = ii(pmul(z, Hz), a) / nrm
    uu_hi = X["u2"].hi
    su = sqrt_up(uu_hi)
    cross = (sd * sqrt_up(zz) / c_lo) * (sd * su / c_lo)              # |<z~,psi>| |<psi,u~>|
    lo, hi = two_sided(zu, zHz, zz, rho_z, eta, eps, e, de_, t, cross)
    lo = lo - (2 * su * E_tot + E_tot ** 2) / t
    hi = (hi + (2 * su * E_tot + E_tot ** 2) / t) / (c_lo * c_lo)
    Wpar = (lo / R ** 2, hi / R ** 2)
    t1 = -F(1, 2) - eta
    assert t1 > 0
    yy = ii(pmul(S2, pmul(pmul(y, y), W)), a) / nrm
    yf = ii(pmul(S2, pmul(y, X["PT"])), a) / nrm
    yHy = ii(pmul(S2, pmul(y, Hy)), a) / nrm
    lo1, hi1 = two_sided(yf, yHy, yy, rho_y, eta, eps, e, de_, t1)
    sf = sqrt_up(X["TT"].hi / nrm)
    ef = X["rgrad_d"]
    lo1 = lo1 - (2 * sf * ef + ef * ef) / t1
    hi1 = (hi1 + (2 * sf * ef + ef * ef) / t1) / (c_lo * c_lo)
    Wperp = (lo1 / 2, hi1 / 2)
    return {"R": str(R), "W_par": [q(Wpar[0], 12), q(Wpar[1], 12), q(Wpar[1] - Wpar[0], 3)],
            "W_perp_over_R2": [q(Wperp[0] / R ** 2, 12), q(Wperp[1] / R ** 2, 12), q((Wperp[1] - Wperp[0]) / R ** 2, 3)],
            "response_residuals": [q(rho_z, 4), q(rho_y, 4)], "pi_gap": q(t1, 6),
            "delta_inv_2mu_par": [q(-Wpar[1] / MU ** 2, 12), q(-Wpar[0] / MU ** 2, 12)],
            "delta_inv_2mu_perp": [q(-Wperp[1] / (MU ** 2 * R ** 2), 12), q(-Wperp[0] / (MU ** 2 * R ** 2), 12)]}


if __name__ == "__main__":
    import os
    from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-9f1c / qou-3f7a)
    t0 = time.time()
    if len(sys.argv) > 1:
        workers = min(4, os.cpu_count() or 1)
        if workers <= 1:
            print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=None), indent=1), time.time() - t0)
        else:
            from multiprocessing import Pool
            with Pool(workers) as pool:
                print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=pool), indent=1), time.time() - t0)
        sys.exit(0)
    workers = min(len(C5.POINTS), os.cpu_count() or 1)
    if workers <= 1:
        rows = [certify(R, b, pool=None) for R, b in C5.POINTS]
    else:
        from multiprocessing import Pool
        with Pool(workers) as pool:
            rows = pool.starmap(certify, C5.POINTS)
    out = {"computation": "h2plus-certified-c5-nonadiabatic", "issue": 14736, "arithmetic": "exact rationals",
           "mu": "M/2 (CAL-2)", "cited": ["Hardy inequality", "hydrogen spectrum (m = 1 states have n >= 2)", "Temple inequality"],
           "points": rows, "durationMs": int(1000 * (time.time() - t0))}
    (HERE / "h2plus-certified-c5-nonadiabatic.witness.json").write_text(
        json.dumps(
            _WB.stamp_staleness_metadata(q0_stamped(
                out,
                "independent",
                reason="reads no value of q0: exact rational H2+ C5.3b nonadiabatic mass-correction intervals in atomic units",
            ), script_path=__file__, engine=None, q0_anchor=False),
            indent=2,
        )
        + "\n"
    )
    print(json.dumps(out, indent=1))
