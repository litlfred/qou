import sympy as sp, sys
q=sp.symbols('q')
def qp(a,b,m):
    r=sp.Integer(1)
    for k in range(m): r*=(1-a*b**k)
    return r
def R(n,y,x):
    b=q**2; al=b**(-n-1)
    return sp.cancel(sum(qp(b**(-y),b,m)*qp(al*al*b**(y+1),b,m)*qp(b**(-x),b,m)*qp(al*al*b**(x+1),b,m)/(qp(al*b,b,m)*qp(al*al*b,b,m)*qp(al*b,b,m)*qp(b,b,m))*b**m for m in range(min(x,y)+1)))
def lead(f):
    num,den=sp.fraction(sp.cancel(f)); P=sp.Poly(num,q); Qd=sp.Poly(den,q)
    def low(P):
        t=P.terms()[-1]; return t[0][0],t[1]
    (a,ca),(b_,cb)=low(P),low(Qd)
    return a-b_, sp.Rational(ca,cb)
if __name__=="__main__":
 for n in map(int,sys.argv[1:]):
     print('n=',n)
     for y in range(n+1):
         print(' ',[ (lambda v:f"{v[0]}:{v[1]}")(lead(R(n,y,x))) for x in range(n+1)])
