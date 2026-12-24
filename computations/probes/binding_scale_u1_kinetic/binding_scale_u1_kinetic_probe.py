#!/usr/bin/env python3
"""Binding scale under U-1 and the kinetic-term route (qou-h1e0 / qou-brng).

Re-derives, independently and in mpmath, the self-contained numbers of the
outside session "Binding scale under U-1 (M4, 2026-12-05)":

  K1  production pair-weight factor over U-1: q^5 (q+1)^2 / ((q-1)^2 (q^4+1))
  K2  reading-3 readout ceiling per nucleon (PR 11711) and its He4 -> Pb208 growth
  K3  Weyl (hard-wall) kinetic surface coefficient a_s,kin = eps_F (k_F r0)^2 / 2
  K4  extended Thomas-Fermi planar kinetic surface coefficient at the corpus
      2.31 fm (10-90 %) surface, xi = 1/9 (Kirzhnits) and xi = 1 (Weizsacker)
  K5  thickness below which the ETF kinetic surface term turns positive

Comparison values only. Nothing is fitted, wired or chosen by a miss. Inputs:
q0 (proton pin), m_pi (CAL-3 proxy), m_p, hbar*c. AME is not read.
"""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "tools/qou-substrate/python"))
from qou_substrate import constants as C  # noqa: E402

set_compute_dps(50)
q = mp.mpf(repr(C.Q))
HBARC = mp.mpf("197.3269804")
M_PI = mp.mpf("139.57039")
M_P = mp.mpf(C.M_P_MEV_STR)
M_N_AVG = M_P  # nucleon mass used in hbar^2/2m (comparison)


def qint(n: int) -> mp.mpf:
    return (q**n - q**-n) / (q - 1 / q)


def k1_pair_weight_factor() -> mp.mpf:
    return q**5 * (q + 1) ** 2 / ((q - 1) ** 2 * (q**4 + 1))


def k2_ceiling(A: int, tau3: mp.mpf) -> mp.mpf:
    c = mp.log(tau3 * qint(2) ** 3, 2)
    return (A * c - mp.log(qint(3 * A + 1), 2)) / A


def eps_F() -> mp.mpf:
    return (mp.mpf(2) / 9) * (9 * mp.pi**4 / 2) ** (mp.mpf(1) / 3) * M_PI**2 / M_P


def fermi_numbers():
    eF = eps_F()
    kF = mp.sqrt(2 * M_N_AVG * eF) / HBARC  # fm^-1
    r0 = (9 * mp.pi / 8) ** (mp.mpf(1) / 3) / kF  # fm, g = 4
    rho0 = 2 * kF**3 / (3 * mp.pi**2)
    return eF, kF, r0, rho0


def k3_weyl() -> mp.mpf:
    eF, kF, r0, _ = fermi_numbers()
    return eF * (kF * r0) ** 2 / 2


def etf_sigma(a: mp.mpf, xi: mp.mpf):
    """Planar kinetic surface tension (MeV/fm^2) for a Fermi profile of diffuseness a."""
    eF, kF, _, rho0 = fermi_numbers()
    Ctf = (mp.mpf(3) / 5) * eF / rho0 ** (mp.mpf(2) / 3)
    hb2_8m = eF / (4 * kF**2)

    def rho(z):
        return rho0 / (1 + mp.e ** (z / a))

    def drho(z):
        e = mp.e ** (z / a)
        return -rho0 * e / (a * (1 + e) ** 2)

    # Exact Fermi-profile integrals (x = z/a, t = 1/(1+e^x), dx = -dt/(t(1-t))):
    #   tf   = (3/5) eF rho0 a * Int [(1+e^x)^(-5/3) - (1+e^x)^(-1)] dx
    #        = (3/5) eF rho0 a * Int_0^1 (t^(2/3) - 1)/(1 - t) dt = -(3/5) eF rho0 a H_{2/3}
    #   grad = hb2_8m * rho0 / a * Int e^(2x)/(1+e^x)^3 dx = hb2_8m * rho0 / a * B(2, 1) = hb2_8m rho0 / (2 a)
    # (H_s is the harmonic number psi(s+1) + gamma.) These are the integrals over the whole
    # line; the former mp.quad cut them at +-40a, so they differ by O(e^-40).
    tf = -(mp.mpf(3) / 5) * eF * rho0 * a * mp.harmonic(mp.mpf(2) / 3)
    grad = hb2_8m * rho0 / (2 * a)
    return tf, grad, tf + xi * grad


def main() -> int:
    ok = True
    f1 = k1_pair_weight_factor()
    print(f"K1 pair weight / U-1 = {mp.nstr(f1, 8)}  (log quotes ~246)")
    ok &= abs(f1 - 246) < 1

    # tau3(V^3) at q0: recover from PR 11711's A=4 ceiling 7.970 bits would be circular;
    # use the value quoted in that audit (0.99856...) only to show the ratio.
    tau3 = mp.mpf("0.99856")
    per = {A: k2_ceiling(A, tau3) for A in (4, 16, 40, 208)}
    for A, v in per.items():
        print(f"K2 ceiling/nucleon A={A:3d}: {mp.nstr(v, 5)} bits")
    ratio = per[208] / per[4]
    print(f"K2 He4->Pb208 ceiling growth: x{mp.nstr(ratio, 4)}  (log: <= 1.28)")
    ok &= abs(per[4] - mp.mpf("1.993")) < 0.01 and ratio < mp.mpf("1.30")

    eF, kF, r0, rho0 = fermi_numbers()
    print(f"eps_F = {mp.nstr(eF, 6)} MeV, k_F = {mp.nstr(kF, 5)} fm^-1, r0 = {mp.nstr(r0, 5)} fm, k_F r0 = {mp.nstr(kF*r0, 5)}")
    w = k3_weyl()
    print(f"K3 Weyl hard-wall a_s,kin = {mp.nstr(w, 5)} MeV  (log 40.7)")
    ok &= abs(w - mp.mpf("40.7")) < mp.mpf("0.2")

    a = mp.mpf("2.31") / (2 * mp.log(9))  # 10-90 % thickness t = 4 ln 3 a
    tf, grad, _ = etf_sigma(a, 0)
    S = 4 * mp.pi * r0**2
    print(f"K4 a = {mp.nstr(a, 4)} fm; TF part {mp.nstr(tf, 5)} MeV/fm^2, gradient part {mp.nstr(grad, 5)} MeV/fm^2")
    for xi, lab in ((mp.mpf(1) / 9, "1/9"), (mp.mpf(1), "1")):
        s = (tf + xi * grad) * S
        print(f"K4 xi={lab}: a_s,kin = {mp.nstr(s, 5)} MeV")
        ok &= s < 0

    for xi, lab in ((mp.mpf(1) / 9, "1/9"), (mp.mpf(1), "1")):
        # tf scales as a, grad as 1/a: zero at a* = sqrt(xi*grad*a / (-tf/a))
        astar = mp.sqrt(xi * grad * a / (-tf / a))
        print(f"K5 xi={lab}: positive only below t = {mp.nstr(2*mp.log(9)*astar, 4)} fm")

    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
