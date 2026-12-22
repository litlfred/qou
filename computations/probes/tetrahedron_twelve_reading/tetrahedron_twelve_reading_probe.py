#!/usr/bin/env python3
"""Test of '12 = 3 tetrahedra x 4' in m_p/m_e = 2 (mu F_Bor) - 12. Scope (a), orientation only.
mpmath 50 dps, no float64. Preregistered in preregistration.md. CODATA 2022 enters only as the comparison."""
import mpmath as mp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
with mp.workdps(50):
    S = mp.mpf
    VOL41 = 2 * mp.clsin(2, mp.pi / 3)
    V_IDEAL_TET = VOL41 / 2
    MU_E, MP_E = S('206.7682827'), S(_codata_value("proton-electron mass ratio"))
    q_mu = 1 / (1 - mp.sqrt(VOL41 / MU_E))
    qi = lambda n, q: (q**n - q**-n) / (q - 1 / q)
    def F(q):
        h = q - 1 / q
        return abs((4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)) * qi(2, q) * qi(3, q) / q**3
    c_need = 2 * (VOL41 / (1 - 1/q_mu)**2 * F(q_mu)) - MP_E
    s = 12 - c_need
    print('muon pin q =', mp.nstr(q_mu, 20), ' c_need =', mp.nstr(c_need, 15), ' s = 12 - c_need =', mp.nstr(s, 10), ' s/12 =', mp.nstr(s/12, 6))

    print('\n== Part 1: integer readings and which have a corpus structure behind them ==')
    # regular ideal octahedron volume = 8 Lobachevsky(pi/4) = 3.66386...; 8 Lambda(pi/4) = 4*Cl2(pi/2)= 4G
    V_oct = 4 * mp.catalan
    BOR = 2 * V_oct
    print('V_ideal_tet =', mp.nstr(V_IDEAL_TET, 15), ' Vol(4_1)/V_tet =', mp.nstr(VOL41 / V_IDEAL_TET, 8), '(Lean-proved: 2)')
    print('V_oct (ideal regular) =', mp.nstr(V_oct, 15), ' Vol(Borromean)=2 V_oct =', mp.nstr(BOR, 15))
    print('Borromean / V_tet =', mp.nstr(BOR / V_IDEAL_TET, 10), ' (integer? no)   Borromean / Vol(4_1) =', mp.nstr(BOR / VOL41, 10))
    print('V_oct / V_tet =', mp.nstr(V_oct / V_IDEAL_TET, 10))
    rows = [('3 tetrahedra x 4 vertices', 3*4, 'asserted: no corpus object with 3 tetrahedra'),
            ('6 edges x 2 tetrahedra (4_1)', 6*2, '2 tets = Lean (FigureEightVolumeSqueeze); 6 edges/tet is textbook'),
            ('2 (outer) x 3 strands x 2 tets of 4_1', 2*3*2, 'strands 3 and 4_1 = 2 tets corpus; product is a reading'),
            ('4 up-tets x 3 edges (FCC site)', 4*3, 'Lean FccUpTetrahedraCounting: 4 up-tets per site; 12 edges per site'),
            ('FCC coordination 12', 12, 'Lean/textbook; different object (lattice site, not nucleon strand)'),
            ('2 |S_3| = 2 F_Bor(1)', 12, '2026-11-21 audit: reading')]
    for n, v, src in rows: print(f'  {n:42s} = {v:3d}   source: {src}')
    print('  every row is q-independent and all equal 12: the count does not discriminate among them')

    print('\n== Part 2: q-dependent tetrahedron pieces at the muon pin vs s ==')
    def theta(l): c = mp.cosh(l); return mp.acos(c / (1 + 2*c))
    def Vtet(l):
        # Exact closed form (Murakami-Yano / Ushijima) for the regular tetrahedron, all six dihedral
        # angles theta, t = e^{i theta}: V = Im(U(z-) - U(z+))/2 with
        # U(z) = (Li2(z) + 3 Li2(t^4 z) - 4 Li2(-t^3 z))/2 and z+- the roots of the quadratic
        # c3 z^2 + c2 z + c1 = 0 left after the critical-point equation (1+t^3 z)^4 = (1-z)(1-t^4 z)^3
        # loses its z=0 root and its z^4 term (t^12 = (t^4)^3).
        # Checked against Schlafli quadrature (dV = -3 l dtheta): agrees to >= 48 digits at l = 0.05..1,
        # reaches 3 Lambda(pi/3) as l -> infinity, and ~ l^3 -> 0 as l -> 0.
        t = mp.expjpi(theta(l) / mp.pi); a = t**3; b = t**4
        c1 = 4*a + 3*b + 1; c2 = 6*a**2 - 3*b**2 - 3*b; c3 = 4*a**3 + b**3 + 3*b**2
        d = mp.sqrt(c2**2 - 4*c1*c3)
        zp, zm = (-c2 + d) / (2*c3), (-c2 - d) / (2*c3)
        U = lambda z: (mp.polylog(2, z) + 3*mp.polylog(2, b*z) - 4*mp.polylog(2, -a*z)) / 2
        return mp.im(U(zm) - U(zp)) / 2
    print('validation: V_T(edge 30) =', mp.nstr(Vtet(S(30)), 12), ' ideal =', mp.nstr(V_IDEAL_TET, 12))
    q = q_mu; l = 2 * mp.log(q); h = q - 1/q; hb = 1 - 1/q
    th = theta(l); thE = mp.acos(S(1)/3)
    tO = mp.acos(-1 / (q**2 + 1 + q**-2))
    delta = 2*mp.pi - 2*th - 2*tO
    X = {'V_T(q) volume of q-tetrahedron': Vtet(l), 'delta FCC edge deficit': delta, 'theta_T(q) - arccos(1/3)': th - thE,
         'h^2': h**2, 'hbar_q^2': hb**2}
    print('edge l = 2 ln q =', mp.nstr(l, 12))
    hits = 0; best = None; n = 0
    for name, x in X.items():
        print(f'  {name:36s} = {mp.nstr(x, 10):>14s}   x/s = {mp.nstr(x/s, 6):>10s}   |x|/s in powers of h: ln|x/s|/ln h = {mp.nstr(mp.log(abs(x/s))/mp.log(h), 5)}')
        for m in (1, 3, 4, 6, 12):
            r = abs(m * x / s); n += 1
            d = abs(mp.log(r))
            if best is None or d < best[0]: best = (d, name, m, r)
            if d < S('0.01'): hits += 1; print('    HIT', name, m, mp.nstr(r, 8))
    print(f'\ntrials {n}, hits at |ln ratio| < 0.01: {hits} (null expectation about {mp.nstr(n*S("0.02")/S("13.8"), 3)})')
    print('closest trial (not a result):', best[1], 'x', best[2], 'ratio to s =', mp.nstr(best[3], 6))
    print('for scale, s/h^k:', ', '.join(f'k={k}: {mp.nstr(s/h**k, 5)}' for k in range(2, 9)))

    print('\n== Part 3: integer vs pin-dependent shortfall ==')
    q_p = S('1.1099785827513808075916690956107688798744991218736')
    c_p = 2 * (VOL41 / (1 - 1/q_p)**2 * F(q_p)) - MP_E
    print('c_need at proton pin =', mp.nstr(c_p, 15), ' (round trip, shift 12 - c =', mp.nstr(12 - c_p, 6), ')')
    print('c_need at muon pin   =', mp.nstr(c_need, 15), ' shift =', mp.nstr(s, 6))
    print('shortfall differs between pins by', mp.nstr((12 - c_p) - s, 6), 'm_e: a q-independent integer n cannot produce a pin-dependent shift; it fixes the pin-independent 12 only.')
