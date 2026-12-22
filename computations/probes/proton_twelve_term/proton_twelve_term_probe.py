#!/usr/bin/env python3
"""Proton side of the 11.614 ppb pin split: is there a DERIVED q-deformation of the 6 m_e?

Scope (a) orientation only. mpmath 50 dps, no float64, no fit. Nothing is selected; the ratio
table is for scale and every row is reported whether it is near the target or not.
Identity (canonical_mass.py): m_p/m_e = 2 (mu F_Bor - c/2), mu = Vol(4_1)/hbar_q^2, c = 12.
F_Bor = |tr V^3| [3]_q! / q^3, |tr_M| per Lean BorromeanMarkovTrace closed form (as m_p_substrate_identity_50dps.py).
CODATA 2022 m_p/m_e = 1836.152673426, m_mu/m_e = 206.7682827.
"""
import mpmath as mp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
with mp.workdps(50):
    S = mp.mpf
    VOL = 2 * mp.clsin(2, mp.pi / 3)
    MU_E, MP_E = S('206.7682827'), S(_codata_value("proton-electron mass ratio"))
    q_mu = 1 / (1 - mp.sqrt(VOL / MU_E))
    q_p = S('1.1099785827513808075916690956107688798744991218736')
    qi = lambda n, q: (q**n - q**-n) / (q - 1 / q)
    qfact3 = lambda q: qi(2, q) * qi(3, q)
    def trM(q):  # |tr_M(beta_Bor)| closed form, BorromeanMarkovTrace.lean (h = q - 1/q)
        h = q - 1 / q
        return abs((4 + h**2 - 3*h**4 - h**6) / (h**2 + 4))
    def F(q): return trM(q) * qfact3(q) / q**3
    def mp_over_me(q, c): return 2 * (VOL / (1 - 1/q)**2 * F(q)) - c
    ppb = lambda x: x * S('1e9')
    rt = mp_over_me(q_p, 12)
    print('round trip at proton pin: m_p/m_e =', mp.nstr(rt, 20), ' rel vs CODATA (ppb):', mp.nstr(ppb(rt / MP_E - 1), 6))
    at_mu = mp_over_me(q_mu, 12)
    print('at muon pin, c=12: rel err (ppb):', mp.nstr(ppb(at_mu / MP_E - 1), 6))
    c_need = 2 * (VOL / (1 - 1/q_mu)**2 * F(q_mu)) - MP_E
    d = 12 - c_need
    print('c needed at muon pin:', mp.nstr(c_need, 14), ' delta = 12 - c =', mp.nstr(d, 8), 'm_e;  on the 6: relative', mp.nstr(d / 12, 6))
    h = q_mu - 1 / q_mu; hb = 1 - 1 / q_mu; a = S(1) / S('137.035999177')
    print('\norientation ratios of delta (scale only, nothing selected):')
    for name, v in [('h=q-1/q', h), ('hbar_q', hb), ('(q-1)', q_mu - 1), ('alpha', a), ('1/Vol', 1/VOL)]:
        for k in (1, 2, 3, 4):
            print(f'  delta / {name}^{k} = {mp.nstr(d / v**k, 6)}')
    print('\nq-deformations of the integer 6 = |S_3| (alt readings of the same slot), value of the slot and resulting m_p error at the MUON pin:')
    q = q_mu
    for name, v in [('6 (production)', S(6)), ('[3]_q!', qfact3(q)), ('[3]_q', qi(3, q)), ('P_3(q^2)=prod(1+q^2..)', (1+q**2)*(1+q**2+q**4)),
                    ('q^-3 [3]_q!', qfact3(q) / q**3), ('[3]_{q^2}!', qi(2, q**2)*qi(3, q**2))]:
        err = ppb((2 * (VOL / (1 - 1/q)**2 * F(q)) - 2 * v) / MP_E - 1)
        print(f'  slot {name:24s} = {mp.nstr(v, 12):>16s}   m_p err {mp.nstr(err, 8)} ppb   (slot - 6)/6 = {mp.nstr((v - 6)/6, 4)}')
    print('\nrequired relative change of the slot 6:', mp.nstr(d / 12, 6), ' ; h^2 =', mp.nstr(h**2, 6), ' hbar^4 =', mp.nstr(hb**4, 6))
