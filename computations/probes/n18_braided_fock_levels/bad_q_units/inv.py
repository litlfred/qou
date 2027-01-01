import sympy as sp
b=sp.symbols('b')
ok=True
for n in [3,4,5,6]:
    N=n+1; al=be=ga=de=b**(-N)
    for y in range(n):
        A=(1-al*b**(y+1))*(1-al*be*b**(y+1))*(1-be*de*b**(y+1))*(1-ga*b**(y+1))/((1-al*be*b**(2*y+1))*(1-al*be*b**(2*y+2)))
        C=b*(1-b**y)*(1-be*b**y)*(ga-al*be*b**y)*(de-al*b**y)/((1-al*be*b**(2*y))*(1-al*be*b**(2*y+1))) if y>0 else sp.Integer(0)
        for f in [C/A]+[(A+C-(1-b**(-x))*(1-ga*de*b**(x+1)))/A for x in range(n+1)]:
            if sp.cancel(f-f.subs(b,1/b))!=0: ok=False
print('invariant' if ok else 'NOT invariant')
