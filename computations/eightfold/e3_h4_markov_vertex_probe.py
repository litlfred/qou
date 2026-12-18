# PREREGISTERED (before evaluation). Exact sympy, no floats, no measured values.
# E3 with the FULL H_4(q) Markov trace, sigma_i eigenvalues q,-1/q. Irreps: (4): sigma->q; (3,1)= Burau4(t=q^-2, sigma=q*B) minus (4);
# (2,2): 2-dim, s1=diag(q,-1/q), s2 solved from trace/det/braid, s3=s1 (the Klein-four element (12)(34) is trivial in (2,2)); braid with s2 CHECKED.
# Markov trace tr=y4*chi4+y31*chi31+y22*chi22 (y_(211)=y_(1111)=0, convention D). Unknowns y solved from tr(1)=1 and the
# Markov property tr(x*s3)=zD*tr(x) on x in H_3 words; consistency (overdetermination) is CHECKED.
# Vertices G: the 174 words of probe e3_allstrand_vertex_probe.py (len 1-3, containing sigma2) -- fixed there before this run.
# rho=tr(s0^4 G)/tr(s0^2 G) times framing q^{2k}, k in -1,0,1. Target 2[3][4]-1 outside the span. Success: exact equality.
from sympy import symbols, Matrix, cancel, eye, solve, simplify, diag
import itertools
q=symbols('q',positive=True); t=q**-2; qi=1/q
def bur(i):
    M=eye(4); M[i,i]=1-t; M[i,i+1]=t; M[i+1,i]=1; M[i+1,i+1]=0
    return (q*M).applyfunc(cancel)
B=[bur(i) for i in range(3)]; Bi=[b.inv().applyfunc(cancel) for b in B]
a,b,c,d=symbols('a b c d')
s1=diag(q,-qi); s2=Matrix([[a,1],[c,d]]); 
eqs=[a+d-(q-qi), a*d-c+1]+list((s1*s2*s1-s2*s1*s2).applyfunc(cancel))
sol=solve(eqs,[a,c,d],dict=True); print("s2 solutions:",len(sol))
S2=Matrix(s2.subs(sol[0])).applyfunc(cancel); S3=s1  # (12)(34) acts trivially in (2,2): s3 = s1 (checked below: braid with s2, commute with s1)
chk=(S2*S3*S2-S3*S2*S3).applyfunc(cancel); print("braid s2,s3 zero:",chk==Matrix.zeros(2,2),"s1s3 comm:",(s1*S3-S3*s1)==Matrix.zeros(2,2))
S22=[s1,S2,S3]; S22i=[m.inv().applyfunc(cancel) for m in S22]
def chars(word):  # word = list of (index, sign)
    M4=eye(4); M2=eye(2); w=0
    for i,sg in word:
        M4=(M4*(B[i] if sg>0 else Bi[i])).applyfunc(cancel); M2=(M2*(S22[i] if sg>0 else S22i[i])).applyfunc(cancel); w+=sg
    c4=q**w; return c4, cancel(M4.trace()-c4), cancel(M2.trace())
y4,y31,y22=symbols('y4 y31 y22'); zD=q**3/(q**2+1)
def trf(word,ys): c4,c31,c22=chars(word); return ys[0]*c4+ys[1]*c31+ys[2]*c22
eq=[y4+3*y31+2*y22-1]
for x in ([],[(0,1)],[(1,1)],[(0,1),(1,1)],[(1,1),(0,1)],[(0,1),(0,1)]):
    eq.append(trf(x+[(2,1)],(y4,y31,y22))-zD*trf(x,(y4,y31,y22)))
ys=solve(eq[:4],[y4,y31,y22],dict=True)[0]; ys={k:cancel(v) for k,v in ys.items()}
res=[cancel(e.subs(ys)) for e in eq]; print("Markov overdetermination residues:",res)
Y=(ys[y4],ys[y31],ys[y22]); print("y:",Y)
T=cancel(2*(q**3-q**-3)/(q-1/q)*(q**4-q**-4)/(q-1/q)-1)
tr=lambda w:cancel(trf(w,Y))
rung=lambda n:[(0,1)]*n
words=set()
for L in (1,2,3):
    for w in itertools.product(range(6),repeat=L):
        ww=[(x%3,1 if x<3 else -1) for x in w]
        if any(i==2 for i,_ in ww): words.add(tuple(ww))
hits=[];n=0
for w in sorted(words):
    den=tr(rung(2)+list(w))
    if den==0: continue
    r=cancel(tr(rung(4)+list(w))/den)
    for k in (-1,0,1):
        n+=1
        if cancel(r*q**(2*k)-T)==0: hits.append((w,k))
print("words:",len(words),"forms:",n,"exact hits:",hits)
