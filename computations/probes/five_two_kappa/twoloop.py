"""Two-loop Wick formula for kappa_1 at the saddle, as in QOU/Core/FiveTwoFormalGaussian.lean (twoLoop); checks it equals Ohtsuki kappa_1 mod the cubic and prints the Lean certificate polynomials."""
import sympy as sp
y=sp.symbols('y')
x=1-1/y
L0=lambda z:z/(1-z); Lm1=lambda z:z/(1-z)**2; Lm2=lambda z:z*(1+z)/(1-z)**3
h00=L0(x); h11=2*L0(y); h01=-1
det=h00*h11-h01**2
C00=-h11/det; C11=-h00/det; C01=h01/det
A3,A4=Lm1(x),Lm2(x); B3,B4=2*Lm1(y),2*Lm2(y)
a1,a2=L0(x)/2,Lm1(x)/2; b1,b2=L0(y),Lm1(y)
c1=( (A4*3*C00**2+B4*3*C11**2)/24 + (a2*C00+b2*C11)/2 + (a1**2*C00+2*a1*b1*C01+b1**2*C11)/2
    + (a1*A3*3*C00**2 + a1*B3*3*C01*C11 + b1*A3*3*C00*C01 + b1*B3*3*C11**2)/6
    + (A3**2*15*C00**3 + 2*A3*B3*(9*C00*C11*C01+6*C01**3) + B3**2*15*C11**3)/72
    + (L0(x)+2*L0(y))/12 )
k1=c1+sp.Rational(9,8)
cub=y**3-3*y**2+2*y-1
target=sp.Rational(14893,12696)-sp.Rational(583,2116)*y+sp.Rational(275,2116)*y**2
num,den=sp.fraction(sp.together(k1-target))
num=sp.expand(num)
qq,rr=sp.div(num,cub,y)
print("remainder:",rr)
print("den:",sp.factor(den))
print("det simplified:",sp.factor(sp.together(det)), sp.rem(sp.numer(sp.together(det+(2*y+1))),cub))
oh=(sp.Rational(37,4)*y**2-sp.Rational(31,6)*y+sp.Rational(35,8))/(2*y+1)**3+1
print("Ohtsuki form 1 vs target rem:", sp.rem(sp.numer(sp.together(oh-target)),cub))
