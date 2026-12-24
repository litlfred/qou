#!/usr/bin/env python3
"""Strand-count candidates for the decay-fold reading (issue 12480, part 4). Scope (a), orientation only. Preregistered in
docs/audits/2026-12-06-decay-tetrahedron-fold-twelve.md section 4.3 (committed before this ran).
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
COUNTS = {'3 strands (nucleon)': 3, '6 (strands lepton / folds core, lepton, decay step)': 6, '9 (strands, decay system)': 9,
          '11 (nucleon block crossings)': 11, '12 (strands 4He / folds betaFinalFold)': 12, '17 (final word, 11-block + 6)': 17,
          '18 (stacked folds 6+12)': 18, '23 (2H crossings)': 23, '28 (stacked 11+17)': 28, '47 (4He crossings)': 47}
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
    PX = {'A': pieces(q_mu), 'B': pieces(q_p), 'B_rel': pieces(q_p), 'C': pieces(q_p)}
    TG = {'A': A, 'B': B, 'B_rel': Brel, 'C': C}
    for name, x in PX['A'].items(): print(f'  piece {name:9s} muon pin {mp.nstr(x, 8):>14s}   proton pin {mp.nstr(PX["B"][name], 8):>14s}')
    TOL = S('0.10')
    def trials(tgt, X):
        out = []
        for pn, x in X.items():
            for cn, n in COUNTS.items():
                out.append((pn, cn, abs(n * x) / abs(tgt)))
        return out
    print('\ntarget   within2x  hits(10%)  decoy-mean-hits   hits')
    for t in TG:
        tr = trials(TG[t], PX[t])
        hits = [(p, c, r) for p, c, r in tr if abs(r - 1) < TOL]
        w2 = sum(1 for p, c, r in tr if S(1)/2 < r < 2)
        dec = []
        for j in list(range(-8, 0)) + list(range(1, 9)):
            dt = TG[t] * S('1.37')**j
            dec.append(sum(1 for p, c, r in trials(dt, PX[t]) if abs(r - 1) < TOL))
        print(f'{t:7s} {w2:8d} {len(hits):9d} {mp.nstr(S(sum(dec))/len(dec), 3):>15s}   ' + '; '.join(f'{p} x {c} ratio {mp.nstr(r, 4)}' for p, c, r in hits))
        near = sorted(tr, key=lambda z: abs(mp.log(z[2])))[:2]
        print('        nearest:', '; '.join(f'{p} x {c} ratio {mp.nstr(r, 4)}' for p, c, r in near))
    print('largest n X on C (47 h^2):', mp.nstr(47 * PX['C']['h^2'], 6), ' vs C', mp.nstr(C, 6))
