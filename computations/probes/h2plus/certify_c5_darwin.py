#!/usr/bin/env python3
"""C5.3c of the certified H2+ chain (issue 14736): a proved interval for the Darwin term of the EXACT
electronic ground state at rational R, E_D = (pi alpha^2 / 2) (psi(A)^2 + psi(B)^2).

A point value is not bounded by the energy form, so it is first rewritten as a global expectation.
For an eigenfunction (H - lambda0) psi = 0, nucleus K, r = r_K, and r^-2 r^ = -grad(1/r):
  4 pi psi(K)^2 = -int d_r(psi^2) / r^2 = int grad(1/r) . grad(psi^2) = -int (1/r) Lap(psi^2)
                = int (1/r) [ 4 (lambda0 - V) psi^2 - 2 |grad psi|^2 ]
(boundary terms vanish because psi and grad psi are bounded at K). Summing over both nuclei with
U = 1/r_A + 1/r_B = -V:
  Q(psi) := 4 pi (psi(A)^2 + psi(B)^2) = 4 lambda0 <U> + 4 |U psi|^2 - 2 <grad psi, U grad psi>,
and E_D = (alpha^2 / 8) Q(psi). In prolate spheroidal coordinates U = 4 xi / (R w), so all three
integrals of the trial are exact moments or C5.1 log integrals. (Hydrogen check: Q = 4.)

From trial to exact, psi~ = c psi + d as in C5.2: Q(psi) c^2 = Q(psi~) - 2 Q(psi~, d) + Q(d), with
  <d, (1/r) d> <= 2 |d| |grad d|,  |U d| <= 4 |grad d|,  | |grad f| / r | <= 2 |Lap f|  (Hardy),
  |Lap f| = 2 |T f|,  |T d| <= |(H - lambda0) psi~| + |V d| + |lambda0| |d|,  |T psi~| <= |(H - e) psi~| + |e| + |U psi~|.
Cited facts: Hardy's inequality, the hydrogen ground energy, Temple's inequality (as in C5.2).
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
from certify_c5_expect import sqrt_up, q, ALPHA  # noqa: E402
from certify_c5_dboc import ii, h_apply, _inv_w, _gap, pmul, padd, sc, dx, de, W, XI  # noqa: E402
import certified_exponent as AD  # noqa: E402  (exponent(R) only)


def certify(R, beta, I_=13, J_=6, pool=None):
    R, beta = F(R), F(beta)
    a = AD.exponent(R)
    pts = {json.loads(l)["R"]: json.loads(l) for l in (HERE / "c2-points.jsonl").read_text().splitlines() if l.strip()}
    row = pts[f"{R.numerator}/{R.denominator}"]
    E_lo, E_hi = F(row["U_lo"]) - 1 / R, F(row["U_hi"]) - 1 / R
    psi = C5.trial(R, a, I_, J_, E_lo - F(1, 10 ** 6))
    P2 = pmul(psi, psi)
    nrm = ii(pmul(P2, W), a)
    Hpsi = h_apply(R, a, psi)
    eta = ii(pmul(psi, Hpsi), a) / nrm
    e = F(round(eta * 2 ** 100), 2 ** 100)
    Npsi = padd(Hpsi, sc(pmul(W, psi), -e))
    D1 = padd(dx(psi), sc(psi, -a))
    Pe = de(psi)
    grad_poly = padd(pmul({(2, 0): F(1), (0, 0): F(-1)}, pmul(D1, D1)), pmul({(0, 0): F(1), (0, 2): F(-1)}, pmul(Pe, Pe)))
    jobs = [(pmul(Npsi, Npsi), a), (pmul({(2, 0): F(1)}, P2), a), (pmul(XI, grad_poly), a)]
    if pool is None:
        ints = [_inv_w(j) for j in jobs]
        beta_eff = _gap((R, beta))
    else:
        gap_job = pool.map_async(_gap, [(R, beta)])
        ints = pool.map(_inv_w, jobs)
        beta_eff = gap_job.get()[0]
    r2var, U2_I, G_I = ints
    assert beta_eff is not None
    var_hi = r2var.hi / nrm
    t = beta_eff - eta
    assert t > 0
    Wb = var_hi / (t * t)
    eps = var_hi / t
    sd = sqrt_up(Wb)
    ge = sqrt_up(4 * (eps + 4 * Wb))
    sv = sqrt_up(var_hi)
    lam = (max(E_lo, eta - eps), min(E_hi, eta))
    de_ = abs(e - eta) + eps
    A1 = 4 / R * ii(pmul(XI, P2), a) / nrm                               # <U>
    A2 = (16 / R ** 2 * U2_I.lo / nrm, 16 / R ** 2 * U2_I.hi / nrm)     # |U psi~|^2
    A3 = (16 / R ** 3 * G_I.lo / nrm, 16 / R ** 3 * G_I.hi / nrm)       # <grad psi~, U grad psi~>
    Qt = (4 * lam[0] * A1 + 4 * A2[0] - 2 * A3[1], 4 * lam[1] * A1 + 4 * A2[1] - 2 * A3[0])
    Upsi = sqrt_up(A2[1])
    L0 = max(abs(lam[0]), abs(lam[1]))
    Tpsi = sv + abs(e) + Upsi
    Td = sv + de_ + 4 * ge + L0 * sd
    cross = 4 * L0 * Upsi * sd + 4 * Upsi * 4 * ge + 2 * 8 * Tpsi * ge
    second_order = 4 * L0 * 4 * sd * ge + 4 * 16 * ge * ge + 2 * ge * 8 * Td
    err = 2 * cross + second_order
    c2_lo = 1 - Wb
    Q_lo = (Qt[0] - err)
    Q_hi = (Qt[1] + err) / c2_lo
    pi_lo, pi_hi = F(314159265358979, 10 ** 14), F(314159265358980, 10 ** 14)   # pi to 14 places
    rho_lo, rho_hi = Q_lo / (8 * pi_hi), Q_hi / (8 * pi_lo)              # psi(K)^2, each nucleus
    ED = (ALPHA ** 2 / 8 * Q_lo, ALPHA ** 2 / 8 * Q_hi)
    return {"R": str(R), "Q_trial": [q(Qt[0], 14), q(Qt[1], 14)], "error_radius": q(err, 4),
            "psi_at_nucleus_sq": [q(rho_lo, 12), q(rho_hi, 12)],
            "darwin_Eh": [q(ED[0], 12), q(ED[1], 12), q(ED[1] - ED[0], 3)]}


if __name__ == "__main__":
    import os
    from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
    t0 = time.time()
    workers = min(4, os.cpu_count() or 1)
    if workers <= 1:
        if len(sys.argv) > 1:
            print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=None), indent=1), time.time() - t0)
            sys.exit(0)
        rows = [certify(R, b, pool=None) for R, b in C5.POINTS]
    else:
        from multiprocessing import Pool
        with Pool(workers) as pool:
            if len(sys.argv) > 1:
                print(json.dumps(certify(sys.argv[1], sys.argv[2], pool=pool), indent=1), time.time() - t0)
                sys.exit(0)
            rows = [certify(R, b, pool=pool) for R, b in C5.POINTS]
    out = {"computation": "h2plus-certified-c5-darwin", "issue": 14736, "arithmetic": "exact rationals",
           "alpha": "CODATA 2022 (measured input, labelled; prefactor only)",
           "cited": ["Hardy inequality 1/r^2 <= 4|grad|^2", "hydrogen ground energy", "Temple inequality"],
           "points": rows, "durationMs": int(1000 * (time.time() - t0))}
    (HERE / "h2plus-certified-c5-darwin.witness.json").write_text(
        json.dumps(
            q0_stamped(
                out,
                "independent",
                reason="reads no value of q0: exact rational H2+ C5.3c Darwin term interval in atomic units",
            ),
            indent=2,
        )
        + "\n"
    )
    print(json.dumps(out, indent=1))
