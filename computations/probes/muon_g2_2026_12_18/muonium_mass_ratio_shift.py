"""Exact arithmetic for audit 2026-12-18-muon-g2-six-step.md §4.1–4.2.

Comparison targets only (CODATA 2022 m_mu/m_e, LAMPF 1999 nu_Mu, E989+E821 a_mu); no fit,
nothing here enters a proof. qou's relative excess in m_mu/m_e is 2.112e-7 (muon relation
m_mu/m_e = Vol(4_1)/hbar_q^2 at the proton pin q0).
"""
from fractions import Fraction as F

r = F("206.7682827")            # CODATA 2022 m_mu/m_e
d = F("2.112e-7")               # qou relative excess in m_mu/m_e
nu = F(4463302765)              # LAMPF 1999 muonium ground-state HFS, Hz
a_mu = F("116592071.5e-11")     # E989 + E821 world average

k = -1 + F(3) / (r + 1)         # d ln nu_F / d ln r, nu_F ∝ r^-1 (1 + 1/r)^-3
print("dln nu/dln r      =", k, "~", float(k))
print("nu_Mu shift (Hz)  =", float(nu * k * d))
print("nu_Mu shift (ppb) =", float(k * d * 10**9))
print("a_mu shift via Eq.10 (1e-11) =", float(a_mu * d * 10**11))
print("Delta a_mu with qou ratio (1e-11) = 38 +", float(a_mu * d * 10**11))
