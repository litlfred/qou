import sympy as sp
b=sp.symbols('b')
def low(f):
    num,den=sp.fraction(sp.cancel(sp.together(f)))
    P=sp.Poly(num,b);Q=sp.Poly(den,b)
    tp=P.terms()[-1]; tq=Q.terms()[-1]
    return tp[0][0]-tq[0][0], sp.Rational(tp[1],tq[1])
for n in [5,6]:
    N=n+1; al=be=ga=de=b**(-N)
    print('depth',n)
    for y in range(n):
        A=(1-al*b**(y+1))*(1-al*be*b**(y+1))*(1-be*de*b**(y+1))*(1-ga*b**(y+1))/((1-al*be*b**(2*y+1))*(1-al*be*b**(2*y+2)))
        C=b*(1-b**y)*(1-be*b**y)*(ga-al*be*b**y)*(de-al*b**y)/((1-al*be*b**(2*y))*(1-al*be*b**(2*y+1))) if y>0 else 0
        print('  y',y,'A',low(A),'C',low(C) if y>0 else None, 'A+C', low(A+C))
    for x in range(n+1):
        print('  x',x,'mu',low(-(1-b**(-x))*(1-ga*de*b**(x+1))))
