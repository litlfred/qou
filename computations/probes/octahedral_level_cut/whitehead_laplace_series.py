import sympy as sp
h,t,u,e=sp.symbols('h t u e',positive=True)   # e = sqrt(h)
X=sp.symbols('X')
f=sp.log(2*sp.sin(X))
ORD=9  # taylor order in delta
def Ltay(x0,delta):
    # L(x0+delta)-L(x0)
    return sum(sp.diff(f,X,n-1).subs(X,x0)*delta**n/sp.factorial(n) for n in range(1,ORD+1))
def ftay(k,x0,delta,order=ORD):
    d=sp.diff(f,X,k)
    return sum(sp.diff(d,X,n).subs(X,x0)*delta**n/sp.factorial(n) for n in range(0,order))
x0=sp.pi/4; x1=3*sp.pi/4
# F(x,h) - L(x)/h - 1/2 log(pi/h) = 1/2 f + h/12 f' - h^3/720 f''' + h^5/30240 f^(5)
def Frest(xc,delta):
    return sp.Rational(1,2)*ftay(0,xc,delta)+h/12*ftay(1,xc,delta)-h**3/720*ftay(3,xc,delta)+h**5/30240*ftay(5,xc,delta,4)
# A - (2/h)[L(x1)-L(x0)] + 1/2 log(pi/h), with x = x0+t
d1=t-h/2
A=(2/h)*(Ltay(x1,d1)-Ltay(x0,t)) + 2*Frest(x1,d1)-2*Frest(x0,t)
A=sp.expand(A.subs(t,e*u).subs(h,e**2))
A=sp.series(A,e,0,8).removeO()
A=sp.expand(sp.simplify(A))
c2=sp.simplify(-A.coeff(u,2).subs(e,0)); print('gauss coeff',c2)
A0=A.coeff(u,0).subs(e,0); print('const',sp.nsimplify(sp.simplify(A0)))
rest=sp.expand(A + c2*u**2 - A0)
# exp(rest) series in e
ser=sp.series(sp.exp(rest),e,0,8).removeO()
ser=sp.expand(ser)
# integrate against exp(-c2 u^2): moments
poly=sp.Poly(ser,u)
tot=0
for (k,),coef in poly.terms():
    if k%2: continue
    mom=sp.gamma(sp.Rational(k+1,2))/c2**sp.Rational(k+1,2)
    tot+=coef*mom
tot=sp.expand(tot)
# P = (1/h) * e * exp(2G/h + A0 - 1/2 log(pi/h)) * tot   (dx = e du)
logP_rest=sp.series(sp.log(tot),e,0,8).removeO()
full=sp.simplify(sp.expand(-sp.log(e)+A0+sp.log(sp.pi)/2*0)+logP_rest)
print(sp.expand(sp.simplify(logP_rest)))
