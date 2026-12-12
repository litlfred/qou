# PREREGISTERED (before evaluation). Exact sympy, no floats, no measured values.
# E3 route: vertex not built from sigma0,sigma1 only. 4-strand Burau module (t=q^-2, sigma_i=q*Burau_i; = (4)+(3,1)),
# vertices G = all reduced-free words of length 1..3 in sigma0,sigma1,sigma2 and inverses that involve sigma2.
# Quantity: rho = tr(s0^4 G)/tr(s0^2 G), unweighted matrix trace (the (2,2) block of H_4 is NOT in this module,
# so no Markov trace is available here; stated limitation), times framing q^{k*2}, k in {-1,0,1}.
# Target 2[3][4]-1 outside the span. Success: exact equality in q. Else scope-(a) negative.
from sympy import symbols, Matrix, cancel, eye
import itertools
q=symbols('q',positive=True); t=q**-2
def bur(i):
    M=eye(4)
    M[i,i]=1-t; M[i,i+1]=t; M[i+1,i]=1; M[i+1,i+1]=0
    return (q*M).applyfunc(cancel)
S=[bur(0),bur(1),bur(2)]; Si=[s.inv().applyfunc(cancel) for s in S]
gens=[(S[i],i,1) for i in range(3)]+[(Si[i],i,-1) for i in range(3)]
T=cancel(2*(q**3-q**-3)/(q-1/q)*(q**4-q**-4)/(q-1/q)-1)
s04=(S[0]**4).applyfunc(cancel); s02=(S[0]**2).applyfunc(cancel)
words=set()
for L in (1,2,3):
    for w in itertools.product(range(6),repeat=L):
        if any(gens[a][1]==2 for a in w): words.add(w)
hits=[];n=0
for w in sorted(words):
    G=eye(4)
    for a in w: G=(G*gens[a][0]).applyfunc(cancel)
    den=cancel((s02*G).trace())
    if den==0: continue
    r=cancel((s04*G).trace()/den)
    for k in (-1,0,1):
        n+=1
        if cancel(r*q**(2*k)-T)==0: hits.append((w,k))
print("words:",len(words),"forms:",n,"exact hits:",hits)
