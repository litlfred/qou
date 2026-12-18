"""COMPARISON probe: K_L -> mu e from the row-31 Pati-Salam vector leptoquark at M_4C = M_Z (q0^2-1)^-7.

Every measured number here is a comparison input (PDG 2024 / E871); nothing enters a proof.
Leading-order estimate: vector-like SU(4) current J = dbar gamma e + sbar gamma mu, L = -(g4^2/2M^2) J J^dag,
Fierz -> (sbar gamma5 d)(ebar gamma5 mu) with coefficient 1 (pseudoscalar, chirally enhanced) and
(sbar gamma gamma5 d)(ebar gamma gamma5 mu) with 1/2; g4 = g_s(M) (one-loop); the pseudoscalar
density's coefficient runs with the quark mass, C(2 GeV) = C(M) m(2 GeV)/m(M) (one-loop, flavour
thresholds at m_t, m_b). Natural generation assignment (d<->e, s<->mu, no lepton-quark mixing).
Sign of the axial term relative to the pseudoscalar term is not fixed here: both are reported.
"""
import sys
sys.path.insert(0, "tools/qou-substrate/python")
import mpmath as mp
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
M = lambda s: mp.mpf(s)
q = M(Q_50_DIGIT_STR)
MZ, aSMZ, mt, mb = M("91.1880"), M("0.1180"), M("172.57"), M("4.183")
mK, fK, mmu = M("0.497611"), M("0.1557"), M("0.1056583755")
ms, md = M("0.0935"), M("0.00470")  # MSbar at 2 GeV
tauKL, hbar = M("5.116e-8"), M("6.582119569e-25")
BRlim = M("4.7e-12")  # BNL E871, 90% CL

def ainv_run(ainv0, mu0, mu1, nf):
    b0 = 11 - M(2) * nf / 3
    return ainv0 + b0 / (2 * mp.pi) * mp.log(mu1 / mu0)

def alpha_s(mu):
    a = 1 / aSMZ
    if mu > mt:
        a = ainv_run(ainv_run(a, MZ, mt, 5), mt, mu, 6)
    elif mu > mb:
        a = ainv_run(a, MZ, mu, 5)
    else:
        a = ainv_run(ainv_run(a, MZ, mb, 5), mb, mu, 4)
    return 1 / a

def mass_ratio(mu_lo, mu_hi):
    """m(mu_lo)/m(mu_hi), one loop, gamma = alpha^(12/(33-2nf))."""
    r = M(1)
    segs = [(mu_lo, mb, 4), (mb, mt, 5), (mt, mu_hi, 6)]
    for lo, hi, nf in segs:
        lo, hi = max(lo, mu_lo), min(hi, mu_hi)
        if hi > lo:
            r *= (alpha_s(lo) / alpha_s(hi)) ** (M(12) / (33 - 2 * nf))
    return r

def br(Mlq):
    g4sq = 4 * mp.pi * alpha_s(Mlq)
    c0 = g4sq / (2 * Mlq ** 2)
    enh = mass_ratio(M(2), Mlq)
    P = c0 * enh * fK * mK ** 2 / (ms + md)
    A = c0 * M("0.5") * fK * mmu
    out = []
    for sgn in (1, -1):
        C = (P + sgn * A) / mp.sqrt(2)
        G = C ** 2 * (mK ** 2 - mmu ** 2) ** 2 / (8 * mp.pi * mK ** 3)
        out.append(2 * G * tauKL / hbar)  # mu+ e- plus mu- e+
    return out, alpha_s(Mlq), enh

M4C = MZ * (q ** 2 - 1) ** -7
(b1, b2), a, enh = br(M4C)
print(f"M_4C = {mp.nstr(M4C, 6)} GeV; alpha_s(M_4C) = {mp.nstr(a, 5)}; m(2GeV)/m(M_4C) = {mp.nstr(enh, 5)}")
print(f"BR(K_L -> mu e) at M_4C: {mp.nstr(b1, 4)} (axial +) / {mp.nstr(b2, 4)} (axial -);  E871 limit {BRlim}")
print(f"ratio to limit: {mp.nstr(b1/BRlim, 4)} / {mp.nstr(b2/BRlim, 4)}")
for sgn_idx in (0, 1):
    Mb = mp.findroot(lambda x: br(x)[0][sgn_idx] - BRlim, M4C)  # measured-inverse: M at which BR equals the measured E871 limit (comparison only)
    print(f"lower bound on M (axial {'+' if sgn_idx == 0 else '-'}): {mp.nstr(Mb, 5)} GeV")
for k in (6, 8):
    Mk = MZ * (q ** 2 - 1) ** -k
    print(f"k={k}: M = {mp.nstr(Mk, 5)} GeV, BR = {mp.nstr(br(Mk)[0][0], 4)}")
