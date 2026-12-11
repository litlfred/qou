# R26: continuous separation via covalent ratio q0^(2t); see preregistration-R26-continuous-separation.md
import itertools, mpmath as mp
mp.mp.dps = 30
q0 = mp.mpf('1.10997858275'); qi = 1/q0; HA = q0 - qi; z = q0**3/(q0**2+1)
HAd = q0**5 - qi**5
labels = [('p',1),('e',1),('p',2),('e',2)]
def coeff(si, sj, t):
    same = si[1] == sj[1]; a, b = si[0], sj[0]
    if same: return (1, -(HAd-HA)) if a != b else None
    if a == b: return (1, 0)
    return (1, -(q0**t - q0**(-t)))
def phi(order, t):
    P = 0
    for g in range(3):
        A, B = mp.mpf(0), mp.mpf(1); si = labels[order[g]]
        for j in range(g+1, 4):
            cd = coeff(si, labels[order[j]], t)
            if cd is None: continue
            c, d = cd; A, B = A*(c*HA+d) + B*c, A*c + B*d
        V = z*A + B
        if V == 0: return mp.inf
        P += mp.log(abs(V))
    return P
def E(t): return min(phi(o, t) for o in itertools.permutations(range(4)))
# isolated H as production: single dressed crossing, a=0,b=1 -> A = c, B = d ; V = z*c + d
EH = mp.log(abs(z*1 + (-(HAd-HA))))
print('2 Phi1(H) =', mp.nstr(2*EH, 10), '; E(t=1) =', mp.nstr(E(1), 10))
for t in [0, 0.25, 0.5, 0.75, 1, 1.5, 2, 3, 5, 8, 12, 20]:
    print('t=%5.2f E=%s  E-2Phi1(H)=%s' % (t, mp.nstr(E(mp.mpf(t)), 10), mp.nstr(E(mp.mpf(t)) - 2*EH, 8)))
