from fractions import Fraction as F
import itertools
c3=lambda b1,b2: 2*(b1*b1+b1*b2+b2*b2)+6*(b1+b2)
irr=[(b1,b2) for b1 in range(5) for b2 in range(5) if 0<b1+b2<=4]
v={x:c3(*x) for x in irr}
r=[(x,y) for x in irr for y in irr if F(v[x],v[y])==12]
print('C1 ratio 12:',r,'of',len(irr)**2)
d=[(x,y) for x in irr for y in irr if v[x]!=v[y]]
quadruples=[(a,b,c,e) for (a,b) in d for (c,e) in d if F(v[a]-v[b],v[c]-v[e])==12]
print('C1 diff-ratio 12:',len(quadruples),'of',len(d)**2)
tot=[(a,x) for a in range(4) for x in irr if a+x[0]+x[1]<=3]
tv={t:F(3*a*(a+2),2)+v[x] for t in tot for a,x in [t]}
r3=[(s,t) for s in tot for t in tot if tv[t]!=0 and tv[s]/tv[t]==12]
print('C3 combined ratio 12:',len(r3),'of',len(tot)**2,r3[:4])
print('C2: twist ratio q^(C(X)-C(Y)) is a monomial; [3][4] is not (3 terms+)')
