import sympy as sp
t=sp.symbols('t')  # t=h^2
a,b,c=1,0,0
for k in range(0,13):
    f=sp.factor(a-1)
    rr=[r for r in sp.Poly(sp.expand(a-1),t).nroots(n=8)] if sp.expand(a-1)!=0 and sp.Poly(sp.expand(a-1),t).degree()>0 else []
    print(k,sp.expand(a),'| a-1 =',f,'| pos real roots:',[r for r in rr if abs(sp.im(r))<1e-9 and sp.re(r)>0])
    a,b,c=c,sp.expand(a+t*c),sp.expand(b-t*c)
