"""First common tick of two strands bound to a line: turns round the line, and the clock. Exact."""
from fractions import Fraction as F
from math import gcd
lad = lambda a: [a-1-2*i for i in range(a)]
even = lambda X: all(F(x).denominator == 1 for x in X) and sorted(X) == list(range(int(min(X)), int(max(X))+1, 2))
def first(*ex):
    m = 1
    while any((m*x).denominator != 1 for x in ex): m += 1
    return m
if __name__ == "__main__":
    for d in range(2, 9):
        for e in range(2, 9):
            if gcd(d, e) > 1: continue
            N = d+e; turn = lambda m, n: F(2*n*m, d*e*N)
            P = F(d*e*N, 2); assert P.denominator == 1 and first(turn(1, e), turn(1, -d)) == P
            good = [m for m in range(1, 3*int(P)) if turn(m, e).denominator == turn(m, -d).denominator == 1 and even([x+turn(m, e) for x in lad(d)]+[x+turn(m, -d) for x in lad(e)])]
            assert good == [P]
            cd, ce = d-F(1, N), e-F(1, N)                        # exponent of the twist of a charged strand
            assert first(cd, ce) == N
            X = lambda k: [x+k*N*cd for x in lad(d)]+[x+k*N*ce for x in lad(e)]
            assert [k for k in range(1, 4) if even(X(k))] == ([1] if abs(e-d) == 1 else [])
            line = F((d*e)**2, d*e*N)*N                           # the singlet of charge d e after N ticks
            assert even([x+e for x in lad(d)]+[x-d for x in lad(e)]+[d*e]) == ({d, e} == {2, 3})
            if abs(e-d) == 1: assert even(X(1)+[line]) == ({d, e} == {2, 3})
    print("all coprime degrees 2..8: first tick of the turns P = d e (d+e)/2, of the clock d+e; ladders as stated")
    c2 = {1: F(0), 2: F(3, 2), 3: F(8, 3), "adj2": F(4), "adj3": F(6)}
    SM = {"u d doublet": (2, 3, 1), "u singlet": (1, 3, 4), "d singlet": (1, 3, -2), "lepton doublet": (2, 1, -3), "e singlet": (1, 1, -6), "nu singlet": (1, 1, 0),
          "Higgs": (2, 1, 3), "W": ("adj2", 1, 0), "gluon": (1, "adj3", 0), "line field": (1, 1, 0), "nucleon": (2, 1, 3)}
    print("state: twist exponent, first tick of the clock, first tick of the turn round L^m")
    for k, (a, b, n) in SM.items():
        t = c2[a]+c2[b]+F(n*n, 30); print(f"  {k:15s} {str(t):6s} {first(t):3d} {first(F(n, 15)):3d}")
    V, W = [x+9 for x in lad(2)], [x+14 for x in lad(3)]
    five = sorted(V+W); six = sorted(five+[6]); print("five ticks:", five, "with the singlet of charge 6:", six)
    print("differences, five to five:", sorted({y-x for x in five for y in five}))
    print("differences, five to six:", sorted({y-x for x in five for y in six}), " = q^-1 [10]; the other way round q [10]")
    kinds = {(x-y, a-b) for X, a in ((V, 3), (W, -2)) for x in X for Y, b in ((V, 3), (W, -2)) for y in Y}
    print("different pairs (step, line charge):", len(kinds), "; without the charge:", len({k for k, _ in kinds}))
    print("ten ticks:", sorted([x+18 for x in lad(2)]+[x+28 for x in lad(3)]))
    k = {"u d doublet": 2, "u singlet": -3, "d singlet": 1, "lepton doublet": -1, "e singlet": -2, "nu singlet": 0, "Higgs": 1, "W": 0, "gluon": 0, "line field": 0, "nucleon": 6}
    for n, (a, b, c) in SM.items(): assert (c2[a]+c2[b]+F(c*c, 30)+F(k[n]**2, 5)).denominator == 1, n
    print("twist = whole number - k^2/5 on all states")
    Q = [F(1), F(0), F(-1, 3)]; print("differences of electric charge among the letters:", len({x-y for x in Q for y in Q}))
    for c in (-3, 3, -6, -2, 4):
        k = first(F(3*c, 15), F(-2*c, 15)); n = c*k; X = [x+F(3*n, 15) for x in lad(2)]+[x-F(2*n, 15) for x in lad(3)]
        print(f"  body of charge {c}: first at turn {k}, charge {n}, even ladder {even(X)}, outcomes {len({x-y for x in X for y in X})}")
    tab = {}
    for r in range(-30, 31):
        for o in (1, -1):
            X = [o+3*r, -o]+[x-r for x in lad(3)]; assert not (even(X) and len(set(X)) == 5)
            tab[r, o] = len({x-y for x in X for y in X})
    print("light, t = 3 r: no even ladder for |r| <= 30; cases with exactly nine outcomes:", [k for k, v in tab.items() if v == 9])
    th = lambda X: {x+y for x in X for y in X}
    print("thermal step, one strand of five letters:", len(th(lad(5))), "exponents; V and W without the line:", sorted(th(lad(2)) | th(lad(3))))
    # clock of the unbroken line and colour: letters of V have twist q^(a Q^2), W has q^(8/3 + a/9); m ticks, a any real number
    sol = []
    for o in (1, -1):                                     # exponents o + m a (charge 1), -o (charge 0); W: c + 2, c, c - 2
        for p1, p2 in ((4, 6), (6, 4), (-4, -6), (-6, -4), (4, -4), (-4, 4)):   # places of charge 0 and charge 1, seen from c
            c = -o-p1; ma = c+p2-o; m = (c-F(ma, 9))/F(8, 3)
            if m != 0 and m.denominator == 1: sol.append((o, c, ma, m))
    print("clock of light and colour: ticks with one even ladder, any strength:", sol)
    at5 = {"u singlet": [16+x for x in lad(3)], "d singlet": [14+x for x in lad(3)], "lepton doublet": [9+x for x in lad(2)], "u d doublet": [21+x+y for x in lad(2) for y in lad(3)], "e singlet": [6]}
    print("places after five ticks with the trace weight:", {n: sorted(set(v)) for n, v in at5.items()})
