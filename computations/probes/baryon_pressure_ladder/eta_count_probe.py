"""Round-3 probe, preregistered in PREREG-round3-eta.md. Exact rational arithmetic on brackets of q."""
from fractions import Fraction as Fr
import itertools
import mpmath as mp
mp.mp.dps = 40
out = []
def pr(*a):
    s = ' '.join(str(v) for v in a); print(s); out.append(s)

def mul(A, B):
    return ((A[0][0]*B[0][0]+A[0][1]*B[1][0], A[0][0]*B[0][1]+A[0][1]*B[1][1]),
            (A[1][0]*B[0][0]+A[1][1]*B[1][0], A[1][0]*B[0][1]+A[1][1]*B[1][1]))
def inv2(A):
    d = A[0][0]*A[1][1]-A[0][1]*A[1][0]
    return ((A[1][1]/d, -A[0][1]/d), (-A[1][0]/d, A[0][0]/d))
I = ((Fr(1), Fr(0)), (Fr(0), Fr(1)))
P_ID = (0, 1, 2)
def pcomp(p, r): return tuple(p[r[i]] for i in range(3))
s0p, s1p = (1, 0, 2), (0, 2, 1)
Vp = pcomp(s0p, s1p)

def letters(qv):
    T0 = ((qv, Fr(1)), (Fr(0), -1/qv)); T1 = ((-1/qv, Fr(0)), (Fr(1), qv))
    V = mul(T0, inv2(T1))
    return [(T0, s0p), (T1, s1p), (V, Vp)]

def bracket(x, eps=Fr(1, 10**14)):
    f = Fr(str(mp.nstr(x, 30)))
    return f - eps, f + eps

qN = mp.sqrt((mp.sqrt(3)-1 + 4)) / 2 + mp.sqrt(mp.sqrt(3)-1)/2
phi = (1+mp.sqrt(5))/2
qs = {"1.05": mp.mpf('1.05'), "q0(proton)": mp.mpf('1.1099785827513808075916690956'),
      "1.3": mp.mpf('1.3'), "q_N": qN, "phi": phi}
# sanity: trace V = -1 - h^2
for name, qv in qs.items():
    lo, hi = bracket(qv)
    L = letters(lo)
    tV = L[2][0][0][0] + L[2][0][1][1]
    pr(f"check {name}: tr V = {mp.nstr(mp.mpf(tV.numerator)/tV.denominator,12)}, -1-h^2 = {mp.nstr(-1-(mp.mpf(lo.numerator)/lo.denominator-mp.mpf(lo.denominator)/lo.numerator)**2,12)}")

LMAX = 10
for name, qv in qs.items():
    lo, hi = bracket(qv)
    Llo, Lhi = letters(lo), letters(hi)
    layer = [(I, I, P_ID)]
    for l in range(1, LMAX+1):
        new = []
        for (Mlo, Mhi, p) in layer:
            for (a, b) in zip(Llo, Lhi):
                new.append((mul(Mlo, a[0]), mul(Mhi, b[0]), pcomp(p, a[1])))
        layer = new
        pure = feas = undec = 0
        for (Mlo, Mhi, p) in layer:
            if p != P_ID: continue
            pure += 1
            tl = Mlo[0][0]+Mlo[1][1]; th = Mhi[0][0]+Mhi[1][1]
            if (tl >= 0) != (th >= 0): undec += 1
            elif tl >= 0: feas += 1
        F = Fr(feas, 3**l)
        rate = mp.nstr(-mp.log(mp.mpf(F.numerator)/F.denominator)/l, 4) if feas else "inf"
        pr(f"S1 {name} l={l}: words={3**l} pure={pure} feasible_pure={feas} undecided={undec} F={mp.nstr(mp.mpf(F.numerator)/F.denominator,5)} rate={rate}")
        if l == 9 and name != "q0(proton)": break

# S2: V^k only, closed form N_B/K
for name, qv in qs.items():
    x = (qv-1/qv)**2
    c = 2-3*x**2-x**3
    if abs(c) < 2:
        d3 = mp.acos(c/2)
        K = 300
        cnt = sum(1 for m in range(1, K//3+1) if mp.cos(m*d3) >= 0)
        pr(f"S2 {name}: fraction of V^k (k<= {K}) that are confined baryon multiples = {cnt}/{K} = {mp.nstr(mp.mpf(cnt)/K,5)}")
    else:
        pr(f"S2 {name}: W=V^3 not elliptic (|c|>=2), c={mp.nstr(c,8)}")

# S3: look-elsewhere
q0 = qs["q0(proton)"]; h = q0-1/q0; x = h*h; Pq = q0+1/q0-2
consts = {"h^2": x, "P": Pq, "hbar_q": 1-1/q0, "dCP": (q0**2-1)/(q0**2+1), "1/3": mp.mpf(1)/3, "1/2": mp.mpf(1)/2,
          "1/phi": 1/phi, "1/phi^2": 1/phi**2, "1/q0": 1/q0, "1/e": mp.e**-1, "1/[3]_q": 1/(q0**2+1+q0**-2), "1/(1+h^2)": 1/(1+x)}
target = mp.mpf('6.1e-10')
hits = []
for k, a in consts.items():
    for n in range(1, 81):
        r = a**n/target
        if mp.mpf(1)/2 <= r <= 2: hits.append(f"{k}^{n}={mp.nstr(a**n,3)}")
pr(f"S3 hits within factor 2 of 6.1e-10 among 12 constants x n<=80: {len(hits)}: {', '.join(hits)}")
open(__file__.replace('.py', '.out.txt'), 'w').write('\n'.join(out)+'\n')
