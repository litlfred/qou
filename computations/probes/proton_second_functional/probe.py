#!/usr/bin/env python3
"""Vacuum forced by each double-pole mechanism, scored at the muon pin (PREREGISTRATION.md).

Scope (a). No fit, no selection: each arm's constant is fixed by its mechanism.
"""
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

set_compute_dps(60)
S = mp.mpf
VOL = 2 * mp.clsin(2, mp.pi / 3)
MU_E, MP_E = S('206.7682827'), S(_codata_value("proton-electron mass ratio"))
q_mu = 1 / (1 - mp.sqrt(VOL / MU_E))


def qn(n, q):
    return (q**n - q**-n) / (q - 1 / q)


def F(q):  # |tr_M(beta_Bor)| [3]_q! / q^3, closed form of BorromeanMarkovTrace.lean
    h = q - 1 / q
    t = (4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4)
    return abs(t) * qn(2, q) * qn(3, q) / q**3


def ratio(q, c):
    return 2 * VOL * F(q) / (1 - 1 / q)**2 - c


ppb = lambda x: x * S('1e9')
print('q_mu =', mp.nstr(q_mu, 30), '  F_Bor(q_mu) =', mp.nstr(F(q_mu), 20), '  F_Bor(1) = 6')
print('c_need (exact m_p at q_mu) =', mp.nstr(ratio(q_mu, 0) - MP_E, 15))
arms = [
    ('c = 12 (selected, reference)', S(12), S(12)),
    ('V_E electron vacuum 2F(q)', 2 * F(q_mu), S(12)),
    ('V_J empty-word vacuum 2 Vol F(q)', 2 * VOL * F(q_mu), 12 * VOL),
    ('V_K derivative: vacuum invisible', S(0), S(0)),
]
for name, c, c1 in arms:
    err = ppb(ratio(q_mu, c) / MP_E - 1)
    verdict = 'ref' if name.startswith('c = 12') else ('PASS' if abs(err) <= S('243.87') else 'fail')
    print(f'{name:36s} c = {mp.nstr(c, 14):>18s}  c(q=1) = {mp.nstr(c1, 10):>14s}'
          f'  m_p err = {mp.nstr(err, 10):>16s} ppb  {verdict}')
print('V_P paired: constant v1 v2 / m_e, no v_i fixed by the ruled tower: not scored')
