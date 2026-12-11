# Same sum at the UNITARY root q = e^{i pi / r} ([n] > 0 for 0<n<r): F-matrix unitary, terms bounded by 1.
# Probe (not a proof): Turaev-Viro state sum of the 4_1 complement from its two-tetrahedron
# ideal triangulation, both tetrahedra coloured {a a b; a b b} (the folded pair), at
# q = e^{2 pi i / r}, [n] = sin(2 pi n / r)/sin(2 pi / r)  (Chen-Yang / DKY convention).
# TV_r ~ sum_{a,b} |e_a| |e_b| {a a b; a b b}^2. Reports (2 pi / r) log |TV_r| vs Vol(4_1).
from mpmath import mp, mpf, sin, pi, log, sqrt, clsin, mpc, fabs
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sys
set_compute_dps(40)
VOL = 2*clsin(2, pi/3)
def run(r):
    qn = [mpf(0)] + [sin(pi*n/r)/sin(pi/r) for n in range(1, 3*r)]
    fact = [mpc(1)]
    for n in range(1, 3*r): fact.append(fact[-1]*qn[n])
    def F(n): return fact[n]
    def adm(a, b, c):  # doubled spins
        return (a+b+c) % 2 == 0 and abs(a-b) <= c <= a+b and a+b+c <= 2*(r-2)
    def delta(a, b, c):
        return mp.sqrt(F((a+b-c)//2)*F((a-b+c)//2)*F((-a+b+c)//2)/F((a+b+c)//2+1))
    def sixj(j1, j2, j3, j4, j5, j6):
        t = [(j1+j2+j3)//2, (j1+j5+j6)//2, (j4+j2+j6)//2, (j4+j5+j3)//2]
        s = [(j1+j2+j4+j5)//2, (j2+j3+j5+j6)//2, (j3+j1+j6+j4)//2]
        tot = mpc(0)
        for z in range(max(t), min(s)+1):
            den = F(z-t[0])*F(z-t[1])*F(z-t[2])*F(z-t[3])*F(s[0]-z)*F(s[1]-z)*F(s[2]-z)
            tot += (-1)**z * F(z+1) / den
        return delta(j1, j2, j3)*delta(j1, j5, j6)*delta(j4, j2, j6)*delta(j4, j5, j3)*tot
    TV = mpc(0); best = mpf(0)
    for a in range(0, r-1):
        for b in range(0, r-1):
            if not (adm(a, a, b) and adm(a, b, b)): continue
            w = (-1)**(a+b) * qn[a+1] * qn[b+1]
            term = w * sixj(a, a, b, a, b, b)**2
            TV += term
            best = max(best, fabs(term))
    return TV, best
print("r  (2pi/r)log|TV_r|  (2pi/r)log max|term|  |Im/Re|")
for r in [int(x) for x in sys.argv[1:]] or [11, 21, 41, 61, 81]:
    TV, best = run(r)
    print(r, mp.nstr(2*pi/r*log(abs(TV)), 8), mp.nstr(2*pi/r*log(best), 8), mp.nstr(abs(TV.imag)/abs(TV.real), 3))
print("Vol(4_1) =", mp.nstr(VOL, 10))
