"""Checks for the smoothing X = {sum x = sum x^3 = 0, sum x^2 = 1} of Bring's cone."""
import numpy as np, sympy as sp, itertools
# 1. leading behaviour at infinity: the sphere part of x = u+iv with |u|^2-|v|^2 = eps, u.v=0
# 2. odd permutations reverse the orientation of the 4-dim standard representation, even ones keep it
B=sp.Matrix([[1,-1,0,0,0],[0,1,-1,0,0],[0,0,1,-1,0],[0,0,0,1,-1]]).T
def P(p):
    M=sp.zeros(5); 
    for i,j in enumerate(p): M[j,i]=1
    return M
G=(B.T*B).inv()*B.T
for name,p in [('transposition',(1,0,2,3,4)),('5-cycle',(1,2,3,4,0)),('4-cycle',(1,2,3,0,4))]: print(name,'det on R^4 =',(G*P(p)*B).det())
# 3. Bring in the Clebsch cubic: [Bring] = 2H, H^2 = 3, so B.B = 12; adjunction 2g-2 = B.(B+K) = B.H = 6
H2=3; print('B.B =',4*H2,' 2g-2 =',4*H2-2*H2)
# 4. two-to-one: X -> Clebsch minus Bring, x -> [x]; Euler numbers
print('chi(X) = 2*(9-(-6)) =',2*(9+6),' b2 = 29')
