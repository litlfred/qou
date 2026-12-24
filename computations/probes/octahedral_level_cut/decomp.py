import sympy as sp
h,t,u,e=sp.symbols('h t u e',positive=True)
X=sp.symbols('X')
f=sp.log(2*sp.sin(X))
ORD=7
def Ltay(x0,delta): return sum(sp.diff(f,X,n-1).subs(X,x0)*delta**n/sp.factorial(n) for n in range(1,ORD+1))
def ftay(k,x0,delta,order=ORD):
    d=sp.diff(f,X,k); return sum(sp.diff(d,X,n).subs(X,x0)*delta**n/sp.factorial(n) for n in range(0,order))
x0=sp.pi/4; x1=3*sp.pi/4
def run(withB, shift):
    def Frest(xc,delta):
        r=sp.Rational(1,2)*ftay(0,xc,delta)
        if withB: r+=h/12*ftay(1,xc,delta)-h**3/720*ftay(3,xc,delta)
        return r
    d1=t-shift*h/2
    A=(2/h)*(Ltay(x1,d1)-Ltay(x0,t))+2*Frest(x1,d1)-2*Frest(x0,t)
    A=sp.expand(sp.series(sp.expand(A.subs(t,e*u).subs(h,e**2)),e,0,4).removeO())
    c2=sp.simplify(-A.coeff(u,2).subs(e,0)); A0=sp.simplify(A.coeff(u,0).subs(e,0))
    rest=sp.expand(A+c2*u**2-A0)
    ser=sp.expand(sp.series(sp.exp(rest),e,0,4).removeO())
    tot=sum(coef*sp.gamma(sp.Rational(k+1,2))/c2**sp.Rational(k+1,2) for (k,),coef in sp.Poly(ser,u).terms() if k%2==0)
    lp=sp.expand(sp.series(sp.log(sp.expand(tot)),e,0,4).removeO())
    return sp.simplify(A0), sp.simplify(lp.coeff(e,2)), sp.simplify(A.coeff(u,0).coeff(e,2))
print('full', run(True,1))
print('no B terms', run(False,1))
print('B only at peak, no Wick: peak h-coeff shown 3rd')
