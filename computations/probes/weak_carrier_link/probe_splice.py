from fractions import Fraction as F
from itertools import combinations_with_replacement as cwr
# name: (T3, Q, colour(0 none,3 fund,-3 anti), chirality L/R)
P={}
def add(n,T3,Q,col,ch): P[n]=(F(T3),F(Q),col,ch)
add('nu_L',F(1,2),0,0,'L'); add('e_L',F(-1,2),-1,0,'L'); add('e_R',0,-1,0,'R')
add('u_L',F(1,2),F(2,3),3,'L'); add('d_L',F(-1,2),F(-1,3),3,'L')
add('u_R',0,F(2,3),3,'R'); add('d_R',0,F(-1,3),3,'R')
add('ebar_R',F(1,2),1,0,'R'); add('ubar_R',F(-1,2),F(-2,3),-3,'R')
def C2(r): return {'1':F(0),'3':F(4,3),'3b':F(4,3),'6':F(10,3),'8':F(3)}[r]
def colour(a,b):
    if a==0 or b==0: return None
    if a==3 and b==3: return {'6':C2('6')-F(8,3),'3b':C2('3b')-F(8,3)}
    if a==-3 and b==-3: return {'6':C2('6')-F(8,3),'3':C2('3b')-F(8,3)}
    return {'1':C2('1')-F(8,3),'8':C2('8')-F(8,3)}
print('pair | EM Q1Q2 | weak exchange | colour exponents (units ln q, Casimir diff)')
for x,y in cwr(sorted(P),2):
    a,b=P[x],P[y]
    em=a[1]*b[1]
    weak = a[3]=='L' and b[3]=='L' and a[0]!=b[0] and abs(a[0])==F(1,2) and abs(b[0])==F(1,2) and (a[1]-b[1] in (1,-1) or a[1]+b[1] in (1,-1,F(1,3),F(-1,3)) or True)
    # same doublet check by hand below
    doub={'nu_L':'l','e_L':'l','u_L':'q','d_L':'q'}
    weak = x in doub and y in doub and doub[x]==doub[y] and x!=y
    col=colour(a[2],b[2])
    print(f'{x},{y} | {em} | {"h" if weak else "-"} | {col if col else "-"}')
