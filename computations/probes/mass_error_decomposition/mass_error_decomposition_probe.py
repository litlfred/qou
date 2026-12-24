#!/usr/bin/env python3
"""Where the proton / muon / neutron mass errors on main come from. Diagnostic, nothing wired.

All arithmetic is mpmath (mp.workdps(50)); inputs are decimal strings. No float64, no fit.
Identities used (all already on main, see computations/canonical_mass.py):
  m_mu/m_e = Vol(4_1)/hbar_q^2,   hbar_q = 1 - 1/q
  m_p/m_e  = 2*(m_mu/m_e * F_Bor - 6),  F_Bor = |tr V^3| [3]_q! / q^3,
  tr V^3   = -(q^12-3q^10+3q^8-5q^6+3q^4-3q^2+1)/q^6   (Lean trace_borromeanV3A)
CODATA 2022: m_mu/m_e = 206.7682827(46), m_p/m_e = 1836.152673426(32).
"""
import mpmath as mp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
with mp.workdps(50):
    S = mp.mpf
    VOL = 2 * mp.clsin(2, mp.pi / 3)
    MU_E, MU_E_SIG = S('206.7682827'), S('0.0000046')
    MU_E_2018 = S('206.7682830')
    MP_E, MP_E_SIG = S(_codata_value("proton-electron mass ratio")), S('0.000000032')

    hq = lambda q: 1 - 1 / q
    mu = lambda q: VOL / hq(q) ** 2
    ppb = lambda x: x * S('1e9')
    # Proton pin read from the identity witness (q0Value, anchor "proton"); the identity's F_Bor is the
    # Markov trace at z_D, not reproduced here, so the proton-side amplification is the documented one
    # (docs/audits/2026-12-04-gg-gap-q0-pin.md row A5: m_p -243.9 ppb at the muon pin).
    q_p = S('1.1099785827513808075916690956107688798744991218736')
    q_m = 1 / (1 - mp.sqrt(VOL / MU_E))
    print('q_p', mp.nstr(q_p, 20), ' q_mu', mp.nstr(q_m, 20))
    print('q0 split (muon pin minus proton pin), ppb of q:', mp.nstr(ppb((q_m - q_p) / q_p), 8))
    Am = mp.diff(lambda x: mp.log(mu(mp.e**x)), mp.log(q_p))
    print('dln m_mu/dln q =', mp.nstr(Am, 8))
    print('m_mu error at proton pin (ppb):', mp.nstr(ppb(mu(q_p) / MU_E - 1), 8))
    print('  vs CODATA-2018 ratio       :', mp.nstr(ppb(mu(q_p) / MU_E_2018 - 1), 8))
    print('  muon error in sigma of the ratio:', mp.nstr(ppb(mu(q_p) / MU_E - 1) / ppb(MU_E_SIG / MU_E), 5))
    Ap = S('243.9') / ppb((q_m - q_p) / q_p)            # documented m_p shortfall / q0 split
    print('implied dln m_p/dln q (from documented -243.9 ppb) =', mp.nstr(Ap, 5))
    sq = (MP_E_SIG / MP_E) / Ap
    print('pin noise: sigma(q0) =', mp.nstr(ppb(sq), 4), 'ppb of q -> m_mu', mp.nstr(ppb(sq * abs(Am)), 4), 'ppb (100x target 0.2177)')
    shortfall_me = S('243.9') / S('1e9') * MP_E
    print('m_p shortfall at the muon pin =', mp.nstr(shortfall_me, 5), 'm_e =', mp.nstr(shortfall_me * S('0.51099895069') * 1000, 5), 'keV (the integer 12 would be', mp.nstr(12 - shortfall_me / 2 * 0 - shortfall_me, 10), ')')
    # neutron
    Q_pred, Q_exp, me = S('0.9483441793914035975298278'), S('0.78233355931'), S('0.51099895069')
    mn = S('939.56542194')
    print('m_n offset = Q_pred - Q_exp =', mp.nstr(Q_pred - Q_exp, 8), 'MeV =', mp.nstr((Q_pred - Q_exp) / mn * S('1e6'), 6), 'ppm of m_n')
    u = (S('0.00852'))
    print('sigma(Q_exp) ~ 3.8e-7 MeV ->', mp.nstr(S('3.8e-7') / mn * S('1e9'), 3), 'ppb of m_n (experimental floor)')
