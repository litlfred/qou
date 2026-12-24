#!/usr/bin/env python3
"""Quantum-weighted fold variants (issue 12480, audit section 5). Scope (a). Preregistered in
docs/audits/2026-12-06-decay-tetrahedron-fold-twelve.md (committed before this ran).
mpmath only, closed forms, no root finding or quadrature. CODATA 2022 and the scored Q_pred enter as
labelled comparison inputs (strings)."""
import mpmath as mp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

S = mp.mpf
# ---- word combinatorics (the corpus word, recomputed) ----
def vertex(i): return [(i, True), (i + 1, False)]
def chain(l): return [c for i in l for c in vertex(i)]
word = chain([0, 0, 0, 3, 3, 4])
core, lepton = chain([0, 0, 0]), chain([3, 3, 4])
def components(word, n):
    perm = list(range(n))
    for (i, _) in word: perm[i], perm[i + 1] = perm[i + 1], perm[i]
    seen, c = set(), 0
    for s in range(n):
        if s not in seen:
            c += 1; t = s
            while t not in seen: seen.add(t); t = perm[t]
    return c
eps = [1 if sign else -1 for (_, sign) in word]
COUNTS = {'1 fold': 1, '6 (core V0^3 / lepton word)': 6, '12 (betaFinalFold)': 12}
print('word length', len(word), ' core', len(core), ' lepton', len(lepton), ' components of permutation', components(word, 9), '(Lean: 7)')
print('signed fold count sum eps =', sum(eps), ' alternating:', all(eps[t] == -eps[t + 1] for t in range(len(eps) - 1)))

with mp.workdps(50):
    VOL41 = 2 * mp.clsin(2, mp.pi / 3)
    MU_E, MP_E, ME = S('206.7682827'), S(_codata_value("proton-electron mass ratio")), S('0.51099895069')
    NP_MEV, Q_PRED, Q_EXP = S('1.29333251'), S('0.9483441793914035975298278'), S('0.78233355931')
    q_mu = 1 / (1 - mp.sqrt(VOL41 / MU_E))
    q_p = S('1.1099785827513808075916690956107688798744991218736')
    def Fb(q):
        h = q - 1 / q
        return abs((4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)) * (q**2 - q**-2) / (q - 1/q) * (q**3 - q**-3) / (q - 1/q) / q**3
    c_need = 2 * (VOL41 / (1 - 1/q_mu)**2 * Fb(q_mu)) - MP_E
    A = 12 - c_need
    B = (Q_PRED - Q_EXP) / ME
    Brel = (Q_PRED - Q_EXP) / Q_EXP
    C = NP_MEV / ME
    print('targets: A', mp.nstr(A, 8), ' B', mp.nstr(B, 8), ' B_rel', mp.nstr(Brel, 6), ' C', mp.nstr(C, 8))

    def theta(l): c = mp.cosh(l); return mp.acos(c / (1 + 2*c))
    def Vtet(l):  # Murakami-Yano / Ushijima closed form (as in tetrahedron_twelve_reading_probe)
        t = mp.expjpi(theta(l) / mp.pi); a = t**3; b = t**4
        c1 = 4*a + 3*b + 1; c2 = 6*a**2 - 3*b**2 - 3*b; c3 = 4*a**3 + b**3 + 3*b**2
        d = mp.sqrt(c2**2 - 4*c1*c3)
        zp, zm = (-c2 + d) / (2*c3), (-c2 - d) / (2*c3)
        U = lambda z: (mp.polylog(2, z) + 3*mp.polylog(2, b*z) - 4*mp.polylog(2, -a*z)) / 2
        return mp.im(U(zm) - U(zp)) / 2
    def pieces(q):
        l = 2 * mp.log(q); h = q - 1/q; hb = 1 - 1/q
        th = theta(l); tO = mp.acos(-1 / (q**2 + 1 + q**-2))
        b = mp.sqrt((h**2 + 3) / (h**2 + 4))
        return {'V_T': Vtet(l), 'delta': 2*mp.pi - 2*th - 2*tO, 'dtheta_T': th - mp.acos(S(1)/3),
                'dtheta_O': tO - mp.acos(-S(1)/3), 'h^2': h**2, 'hbar^2': hb**2, 'u': b * hb**2}
    pins = {'muon': q_mu, 'proton': q_p}
    TG = {'A': A, 'B': B, 'B_rel': Brel, 'C': C}
    def qi(n, q): return (q**n - q**-n) / (q - 1/q)
    def qfac(n, q):
        r = S(1)
        for k in range(1, n + 1): r *= qi(k, q)
        return r
    def variants(q):
        d = q + 1/q; z = q**3 / (q**2 + 1)
        v = {'classical 12': (S(12), S(12)),
             '[2]^12': (d**12, S(2)**12), '[2]^6': (d**6, S(2)**6),
             'zD^12': (z**12, S(1)/2**12), 'zD^6': (z**6, S(1)/2**6),
             '12 [2]': (12*d, S(24)), '12 zD': (12*z, S(6)),
             '[12]_q': (qi(12, q), S(12)), '[12]_q+[1]_q': (qi(12, q) + 1, S(13)),
             '[6]_q': (qi(6, q), S(6)), '2[6]_q': (2*qi(6, q), S(12)),
             '[12]_q!': (qfac(12, q), S(1)), '[6]_q!': (qfac(6, q), S(1))}
        return v   # name -> (M(q), M(1))
    def pieces(q):
        l = 2 * mp.log(q); h = q - 1/q; hb = 1 - 1/q
        th = theta(l); tO = mp.acos(-1 / (q**2 + 1 + q**-2))
        b = mp.sqrt((h**2 + 3) / (h**2 + 4))
        return {'V_T': Vtet(l), 'delta': 2*mp.pi - 2*th - 2*tO, 'dtheta_T': th - mp.acos(S(1)/3),
                'dtheta_O': tO - mp.acos(-S(1)/3), 'h^2': h**2, 'hbar^2': hb**2, 'u': b * hb**2}
    TOL = S('0.10')
    def trials(tgt, q):
        out = []
        P = pieces(q)
        for vn, (M, M1) in variants(q).items():
            for pn, x in P.items(): out.append((f'{vn} x {pn}', abs(M * x) / abs(tgt)))
            if vn != 'classical 12':
                out.append((f'{vn}: M(q)-M(1)', abs(M - M1) / abs(tgt)))
                out.append((f'{vn}: M(q)/M(1)-1', abs(M / M1 - 1) / abs(tgt)))
        return out
    for pn, q in pins.items():
        print(f'\n=== evaluated at the {pn} pin, q = {mp.nstr(q, 14)} ===')
        for k, (M, M1) in variants(q).items(): print(f'  {k:14s} M(q) = {mp.nstr(M, 10):>16s}   M(1) = {mp.nstr(M1, 6)}   M(q)-M(1) = {mp.nstr(M - M1, 6)}')
        print('target  trials  within2x  hits(10%)  decoy-mean   hits / nearest')
        for t in TG:
            tr = trials(TG[t], q)
            hits = [(n, r) for n, r in tr if abs(r - 1) < TOL]
            w2 = sum(1 for n, r in tr if S(1)/2 < r < 2)
            dec = [sum(1 for n, r in trials(TG[t] * S('1.37')**j, q) if abs(r - 1) < TOL) for j in list(range(-8, 0)) + list(range(1, 9))]
            near = sorted(tr, key=lambda z: abs(mp.log(z[1])))[:3]
            print(f'{t:6s} {len(tr):6d} {w2:8d} {len(hits):9d} {mp.nstr(S(sum(dec))/len(dec), 3):>10s}   hits: ' + ('; '.join(f'{n} ratio {mp.nstr(r, 4)}' for n, r in hits) or 'none'))
            print('        nearest:', '; '.join(f'{n} ratio {mp.nstr(r, 4)}' for n, r in near))
