"""T4 (PREREGISTERED in docs/audits/2026-12-05-uploads-review-part1.md): Plancherel weights of the
Hecke algebra of type B2 = I2(4) with Lusztig weights L(s1)=1, L(s2)=r, normalisation
(T_s - v_s)(T_s + v_s^-1) = 0, v_s = x^L(s). Exact, sympy rationals."""
import sympy as sp
x=sp.symbols('x',positive=True)
def run(r):
    v1,v2=x,x**r
    a,b=sp.symbols('a b')
    T1=sp.Matrix([[v1,a],[0,-1/v1]]); T2=sp.Matrix([[-1/v2,0],[b,v2]])
    # braid relation fixes a*b
    eq=sp.simplify(T1*T2*T1*T2-T2*T1*T2*T1)
    sol=sp.solve(sp.simplify(eq[0,0]),a*b) if False else None
    ab=sp.symbols('ab')
    e=sp.simplify(eq.subs(a,ab/b))
    sol=sp.solve([sp.numer(sp.together(i)) for i in e if i!=0],ab,dict=True)
    ab_val=sp.simplify(sol[0][ab]) if sol else None
    T1=T1.subs(a,ab_val/b); 
    words={'e':[], '1':[1],'2':[2],'12':[1,2],'21':[2,1],'121':[1,2,1],'212':[2,1,2],'1212':[1,2,1,2]}
    def rep(Ts,w):
        M=sp.eye(Ts[0].shape[0])
        for i in w: M=M*Ts[i-1]
        return M
    chars={'++':([sp.Matrix([[v1]]),sp.Matrix([[v2]])]),
           '+-':([sp.Matrix([[v1]]),sp.Matrix([[-1/v2]])]),
           '-+':([sp.Matrix([[-1/v1]]),sp.Matrix([[v2]])]),
           '--':([sp.Matrix([[-1/v1]]),sp.Matrix([[-1/v2]])]),
           '2d':([T1.subs(b,1),T2.subs(b,1)])}
    u=sp.symbols('u0:5')
    names=list(chars)
    eqs=[]
    for wn,w in words.items():
        s=sum(u[i]*rep(chars[n],w).trace() for i,n in enumerate(names))
        eqs.append(s-(1 if wn=='e' else 0))
    sol=sp.solve(eqs,u,dict=True)[0]
    return {n:sp.factor(sp.simplify(sol[u[i]])) for i,n in enumerate(names)}
for r in (1,3):
    print('r =',r)
    w=run(r)
    for n,v in w.items(): print('  ',n,v)
    print('   mixed channels equal as functions of x:',sp.simplify(w['+-']-w['-+'])==0)
