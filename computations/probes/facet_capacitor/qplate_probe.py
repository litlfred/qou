"""q-deformed plate weights vs the contact share (preregistered in PREREGISTRATION_QPLATE.md).
Family F: ten expressions in q-numbers / Kennelly weights, each equal to 2/3 at q=1."""
from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf
mp.dps=50
def n(k,q): return (q**k-q**-k)/(q-1/q)
def fam(q):
    n2,n3=n(2,q),n(3,q)
    return {
     "[2]/[3]":n2/n3,
     "[4]/[6]":n(4,q)/n(6,q),
     "[2]^2/(2[3])":n2**2/(2*n3),
     "(1+q^2)/(1+q+q^2)":(1+q**2)/(1+q+q**2),
     "(q+q^2)/(1+q+q^2)":(q+q**2)/(1+q+q**2),
     "(1+q)/(1+q+q^2)*(3/2)":(1+q)/(1+q+q**2)*mpf(3)/2,
     "[2]/([2]+1)":n2/(n2+1),
     "2q/(1+q+q^2)*(1)":2*q/(1+q+q**2),
     "[2]_{q^2}/[3]_{q^2}":n(2,q**2)/n(3,q**2),
     "2/(1+[2])":2/(1+n2),
    }
q0=Q_MP; zD=q0**3/(q0**2+1)
f1=fam(1+mpf("1e-25")); f=fam(q0)
tgt={"z_D":zD,"1/2":mpf(1)/2}
N=0; hits=[]
for k in f:
    ok=abs(f1[k]-mpf(2)/3)<mpf("1e-12"); N+=ok
    print(f"{k:24s} q=1: {mp.nstr(f1[k],8):>10s}  q0: {mp.nstr(f[k],8):>10s} {'' if ok else '(rejected)'}")
    if ok:
        for tn,tv in tgt.items():
            if abs(f[k]/tv-1)<0.01: hits.append((k,tn))
print("z_D =",mp.nstr(zD,8),"; N passing =",N,"; hits within 1 %:",hits,"; chance expectation ~",mp.nstr(N*mpf("0.04"),3))
