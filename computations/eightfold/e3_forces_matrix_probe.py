# PREREGISTERED (before evaluation). Exact sympy, no floats, no measured values.
# E3 route: forces-catalogue interaction matrix (PR 13815 prereg 3): on channel (mu,nu->lam) the pair monodromy is the
# scalar q^{2(c(lam)-c(mu)-c(nu))}, c = content sum. Colour N=3 quantum dims dim_q(a,b)=[a+1][b+1][a+b+2]/[2].
# Pairs (Pieri, fixed): (1)x(1)=(2)+(1,1); (1)x(2)=(3)+(2,1); (1)x(1,1)=(2,1)+(1,1,1); (2)x(2)=(4)+(3,1)+(2,2).
# Quantities per pair: X1=sum_l dim_q(l)*q^{2dc_l}/(dim_q(mu)dim_q(nu)) (normalised monodromy trace),
#   X2=X1*dim_q(mu)dim_q(nu)/dim_q(mu), X3=sum_l q^{2dc_l}, and for each channel the scalar s_l.
# Forms: x, x/y, x-y, x*y over the quantity list. Target 2[3][4]-1 is NOT in the span (no integer-offset forms).
# Success: any form == target exactly. Else scope-(a) negative.
from sympy import symbols, cancel, Rational
import itertools
q=symbols('q',positive=True)
qn=lambda n:(q**n-q**-n)/(q-q**-1)
def dimq(l):
    l=list(l)+[0]*(3-len(l)); a,b=l[0]-l[1],l[1]-l[2]
    return cancel(qn(a+1)*qn(b+1)*qn(a+b+2)/qn(2))
def cont(l): return sum(j-i for i,r in enumerate(l) for j in range(r))
pairs={'1x1':((1,),(1,),[(2,),(1,1)]),'1x2':((1,),(2,),[(3,),(2,1)]),'1x11':((1,),(1,1),[(2,1),(1,1,1)]),'2x2':((2,),(2,),[(4,),(3,1),(2,2)])}
Q={}
for k,(mu,nu,ch) in pairs.items():
    sc=[q**(2*(cont(l)-cont(mu)-cont(nu))) for l in ch]
    tr=sum(dimq(l)*s for l,s in zip(ch,sc))
    Q[k+':X1']=cancel(tr/(dimq(mu)*dimq(nu))); Q[k+':X2']=cancel(tr/dimq(mu)); Q[k+':X3']=sum(sc)
    for l,s in zip(ch,sc): Q[k+':s'+''.join(map(str,l))]=s
T=cancel(2*qn(3)*qn(4)-1)
forms={}
for a,x in Q.items():
    forms[a]=x
for (a,x),(b,y) in itertools.permutations(Q.items(),2):
    forms[a+'/'+b]=x/y; forms[a+'-'+b]=x-y; forms[a+'*'+b]=x*y
hits=[n for n,f in forms.items() if cancel(f-T)==0]
print("quantities:",len(Q),"forms:",len(forms)); print("exact hits:",hits)
print("q=1-only:",[n for n,f in forms.items() if cancel(f).subs(q,1)==23][:10])
