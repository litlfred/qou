"""Round 2, P1: Park Thm 5.1 constants for 4_1 vs exact torsion data (prereg round2-park-prereg.md)."""
import json, os, mpmath as mp
mp.mp.dps = 80
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attackA')
Vol = 2*mp.clsin(2, mp.pi/3)
tau = 2*mp.sqrt(3)*1j
qn = mp.exp(mp.pi*1j*tau)              # nome for jtheta: q = e^{i pi tau}
th00 = mp.jtheta(3, 0, qn); th01 = mp.jtheta(4, 0, qn); th10 = mp.jtheta(2, 0, qn)
eta = mp.exp(2j*mp.pi*tau/24)*mp.qp(mp.exp(2j*mp.pi*tau))
cp = Vol/(6*mp.pi) + mp.log(abs(th10/eta))
cm = Vol/(6*mp.pi) + mp.log(abs(th00/eta))
print("Vol/(6pi) =", mp.nstr(Vol/(6*mp.pi), 30))
print("pred c+ =", mp.nstr(cp, 40)); print("pred c- =", mp.nstr(cm, 40))
for lift, cpred in (('tp', cp), ('tm', cm)):
    d = json.load(open(os.path.join(D, lift+'.json')))['data']
    A = {int(k): -mp.mpf(v['L']) for k, v in d.items()}
    for N in (40, 50, 56, 58, 60):
        cd = A[N] - Vol*(N*N-1)/(4*mp.pi)
        print(f" {lift} N={N}: data A_N-poly = {mp.nstr(cd,25)}  minus pred = {mp.nstr(cd-cpred,6)}")
# Weber invariants: f^24, f2^24 at tau, algebraic identification
f2_24 = abs(th10/eta)**12; f_24 = abs(th00/eta)**12; f1_24 = abs(th01/eta)**12
print("f(2sqrt-3)^24 =", mp.nstr(f_24, 40)); print("f2(2sqrt-3)^24 =", mp.nstr(f2_24, 40)); print("f1^24 =", mp.nstr(f1_24,40))
for name, x in (('f^24', f_24), ('f2^24', f2_24), ('f1^24', f1_24), ('f^6', f_24**(mp.mpf(1)/4)), ('f2^6', f2_24**(mp.mpf(1)/4)),('f^2', f_24**(mp.mpf(1)/12)),('f2^2', f2_24**(mp.mpf(1)/12))):
    print(name, "minpoly:", mp.findpoly(x, 4, maxcoeff=10**8))
j = (f_24-16)**3/f_24
print("j from f:", mp.nstr(j, 30), " j(2sqrt-3) direct (kleinj*1728):", mp.nstr(1728*mp.kleinj(tau).real, 30))
print("j minpoly:", mp.findpoly(j, 2, maxcoeff=10**12))
