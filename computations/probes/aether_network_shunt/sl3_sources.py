import sympy as sp
q=sp.symbols('q',positive=True)
def qi(n): return (q**n-q**-n)/(q-1/q)
def d(a,b): return sp.simplify(qi(a+1)*qi(b+1)*qi(a+b+2)/qi(2))
dX=d(1,0); m2=sp.simplify(dX-3)
print('dX-[3]=',sp.simplify(dX-qi(3)),' m2-(q-1/q)^2=',sp.simplify(m2-(q-1/q)**2))
for a in range(4):
  for b in range(4):
    nb=[(a+1,b)]+([(a-1,b+1)] if a>0 else [])+([(a,b-1)] if b>0 else [])
    fus=sp.simplify(sum(d(*x) for x in nb)-dX*d(a,b))
    src=sp.simplify(sum(d(a,b)-d(*x) for x in nb)+m2*d(a,b))
    print((a,b),'deg',len(nb),'fusion ok',fus==0,'source/d =',sp.factor(sp.simplify(src/d(a,b))))
