"""Slice-3 upload review probe. Run: python3 -I probe.py. Pure integers and Fractions."""
from fractions import Fraction
NB = [(a, b, 0) for a in (1, -1) for b in (1, -1)] + [(a, 0, b) for a in (1, -1) for b in (1, -1)] + [(0, a, b) for a in (1, -1) for b in (1, -1)]
def add(p, d): return (p[0]+d[0], p[1]+d[1], p[2]+d[2])
# P1
seen = {(0,0,0)}; fr = [(0,0,0)]; S = []
for n in range(1, 7):
    new = set()
    for p in fr:
        for d in NB:
            q = add(p, d)
            if q not in seen: new.add(q)
    seen |= new; fr = list(new); S.append(len(new))
assert S == [10*n*n+2 for n in range(1, 7)], S
ball = 1; 
for n, s in enumerate(S, 1):
    ball += s
    assert ball == (2*n+1)*(5*n*n+5*n+3)//3
print("P1 pass", S)
# P2: compact cluster = sites nearest the tetrahedral hole at (1,0,0) in integer FCC coordinates (even coordinate sum)
sites = [(x,y,z) for x in range(-8,9) for y in range(-8,9) for z in range(-8,9) if (x+y+z) % 2 == 0]
sites.sort(key=lambda p: ((p[0]-1)**2 + p[1]**2 + p[2]**2, p))
def edges(cl):
    s = set(cl); return sum(1 for p in cl for d in NB if add(p, d) in s) // 2
for A in (2, 3, 4, 8, 16, 28, 40, 56, 80):
    cl = sites[:A]; E = edges(cl); r = Fraction(A-1, E) if E else None
    print(A, "E", E, "Foster mean R", float(r))
    if A == 2: assert r == 1
    if A >= 28: assert r < Fraction(35, 100), r
print("P2 pass")
