#!/usr/bin/env python3
"""N26 sign check: Milnor's mu(123) of closed pure 3-braids versus milnorZ/4.

Exact integers only (free-group words and Magnus coefficients); no floats, no measured values.
Not preregistered: this is a convention check, not a probe of a number. It reads Milnor's 1957
definition (X_1 X_2 coefficient of the Magnus expansion of the longitude of component 3) off the
Wirtinger presentation of the closed braid, and compares it with the state machine `milnorZ` of
QOU.PreTranscription.T2BorromeanHeisenbergMilnor (ported below) on every zero-linking pure word
of length <= 10. Lean twin of the cube cases: T2BorromeanHeisenbergInjective.wirtingerMu_eq_milnorBar.
Derivation of the crossing rule. Let the generator x_a be the loop that dips under arc a from
its right to its left. This loop links a once positively (right-hand rule), so it is a positive
meridian. Slide a small meridian circle of the under strand past the crossing. Its tether from
the base point sweeps under the over arc a: it crosses from right to left at a positive crossing
and from left to right at a negative one. So x_out = a^(-e) x_in a^e. The pushed-off longitude
passes under a in the same direction, so it records a^e. Checks: linking(sigma0^2) = +1, and
mu(123) = mu(231) = mu(312) = -mu(213) on every word tested.
Issue #16018; audit docs/audits/2026-12-19-n26-heisenberg-kernel-and-milnor-sign.md.
"""
# Milnor mu(123) of closed pure 3-braids from the Wirtinger presentation.
# Conventions (derived in the audit): strands oriented downward (word read left to right =
# top to bottom); sigma_i (sgn +1) is a positive crossing whose over strand moves from slot i+1
# to slot i. At a crossing of sign e with over-arc label a: x_out = a^(-e) x_in a^(e); the
# longitude of the under strand picks up a^(e). Positive meridians (right-hand rule).
from itertools import product
L = {'s0': (0, 1), 's0Inv': (0, -1), 's1': (1, 1), 's1Inv': (1, -1)}
def inv(w): return [(g, -e) for (g, e) in reversed(w)]
def mu(word):
    lab = {p: [(p, 1)] for p in range(3)}      # label (free-group word) of the arc at slot p
    strand = {p: p for p in range(3)}           # strand (component) at slot p
    lon = {c: [] for c in range(3)}
    for letter in word:
        i, e = L[letter]
        # positive: over strand moves i+1 -> i, under moves i -> i+1; negative: opposite
        over_slot, under_slot = (i + 1, i) if e == 1 else (i, i + 1)
        a = lab[over_slot]
        u = strand[under_slot]
        lon[u] += a if e == 1 else inv(a)
        new_under = (inv(a) if e == 1 else a) + lab[under_slot] + (a if e == 1 else inv(a))
        # swap slots
        lab[over_slot], lab[under_slot] = new_under, lab[over_slot]
        strand[over_slot], strand[under_slot] = strand[under_slot], strand[over_slot]
        # after the swap the under strand sits in over_slot, the over strand in under_slot
    assert all(strand[p] == p for p in range(3)), "not pure"
    def coef1(w, i): return sum(e for g, e in w if g == i)
    def coef2(w, i, k):
        s = 0; acc = 0
        for g, e in w:
            if g == k: s += acc * e
            if g == i: acc += e
        if i == k: raise
        return s
    lk = {(i, j): coef1(lon[j], i) for i in range(3) for j in range(3) if i != j}
    m = {'mu(123)': coef2(lon[2], 0, 1), 'mu(231)': coef2(lon[0], 1, 2),
         'mu(312)': coef2(lon[1], 2, 0), 'mu(213)': coef2(lon[2], 1, 0)}
    return lk, m

from itertools import product
# port of BState.step from T2BorromeanHeisenbergMilnor.lean
swap={('012',0):'102',('102',0):'012',('021',0):'201',('201',0):'021',('120',0):'210',('210',0):'120',
('012',1):'021',('021',1):'012',('102',1):'120',('120',1):'102',('201',1):'210',('210',1):'201'}
pair={('012',0):'01',('102',0):'01',('021',0):'02',('201',0):'02',('120',0):'12',('210',0):'12',
('012',1):'12',('021',1):'12',('102',1):'02',('120',1):'02',('201',1):'01',('210',1):'01'}
beta={('012',1):1,('021',0):-1,('021',1):-1,('102',1):-1}
X={'01':1,'02':-1,'12':0}; Y={'01':0,'02':1,'12':-1}
L={'s0':(0,1),'s0Inv':(0,-1),'s1':(1,1),'s1Inv':(1,-1)}
def run(w):
    p,c,z='012',{'01':0,'02':0,'12':0},0
    for a in w:
        g,e=L[a]; q=pair[(p,g)]
        z+= (c['01']-c['02'])*(e*Y[q]) + beta.get((p,g),0)
        c[q]+=e; p=swap[(p,g)]
    return p,c,z
def main():
    tested = nonzero = mismatches = 0
    for ln in range(0, 11, 2):
        for w in product(L, repeat=ln):
            p, c, z = run(w)
            if p != '012' or any(c.values()):
                continue
            lk, m = mu(list(w))
            tested += 1
            assert all(v == 0 for v in lk.values())
            assert m['mu(123)'] == m['mu(231)'] == m['mu(312)'] == -m['mu(213)']
            if 4 * m['mu(123)'] != z:
                mismatches += 1
            if z:
                nonzero += 1
    assert mu(['s0', 's0'])[0][(0, 1)] == 1, "linking calibration"
    print('zero-linking pure words of length <= 10:', tested, 'with mu != 0:', nonzero,
          'mismatches with milnorZ/4:', mismatches)
    return 0 if mismatches == 0 else 1


if __name__ == '__main__':
    raise SystemExit(main())
