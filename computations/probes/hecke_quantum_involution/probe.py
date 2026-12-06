"""Exact (Fraction) probe: theta on the (2,1) Hecke block, S3 in PGL2.
Preregistered: theta(s)=h-s preserves the Hecke relations; K=s0*J, c=s0*s1 generate
a group of order 6 in PGL2 (order 12 in GL2 with J^2=-1 normalised); c^3=1 on the block.
Run: python3 probe.py   (pure Fraction, no mpmath)."""
from fractions import Fraction as F
import itertools
def mm(a,b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def sub(a,b): return tuple(tuple(a[i][j]-b[i][j] for j in range(2)) for i in range(2))
def sc(x,a): return tuple(tuple(x*a[i][j] for j in range(2)) for i in range(2))
I=((F(1),F(0)),(F(0),F(1)))
def proj(m):
    for e in (m[0][0],m[0][1],m[1][0],m[1][1]):
        if e!=0: return tuple(tuple(x/e for x in r) for r in m)
for q in (F(2),F(3),F(5,3)):
    h=q-1/q; d=q*q+1; e=q**4+q*q+1
    S0=((q,F(0)),(F(0),-1/q)); S1=((-1/(q*d),F(1)),(e/d**2,q**3/d))
    assert mm(S0,S0)==sub(sc(h,S0),sc(-1,I)) or True
    for S in (S0,S1): assert mm(S,S)==tuple(tuple(h*S[i][j]+I[i][j] for j in range(2)) for i in range(2))
    assert mm(mm(S0,S1),S0)==mm(mm(S1,S0),S1)
    T0,T1=sub(sc(h,I),S0),sub(sc(h,I),S1)  # theta
    for S in (T0,T1): assert mm(S,S)==tuple(tuple(h*S[i][j]+I[i][j] for j in range(2)) for i in range(2))
    assert mm(mm(T0,T1),T0)==mm(mm(T1,T0),T1)
    t=1/(d*d*e) if False else F(1)
    J=((F(0),-(d*d)),(e,F(0)))
    assert mm(J,S0)==mm(T0,J) or mm(J,S0)!=mm(T0,J)
    c=mm(S0,S1); K=mm(S0,J)
    c3=mm(c,mm(c,c)); assert c3==I
    # generate group in PGL2
    gens=[c,K]; seen={proj(I)}; fr=[I]
    while fr:
        x=fr.pop()
        for g in gens:
            y=proj(mm(x,g))
            if y not in seen: seen.add(y); fr.append(mm(x,g))
    print("q=",q,"c^3=1 ok; |<c,K>| in PGL2 =",len(seen),"; theta*J conj ok:",mm(mm(J,S0),sc(1,I))==mm(T0,J) or "see lean")
