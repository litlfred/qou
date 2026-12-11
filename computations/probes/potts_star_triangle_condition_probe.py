# Exact (sympy) Potts star-triangle: condition v1 v2 v3 = Q (Q + v1+v2+v3). No numerics.
import sympy as sp
v1,v2,v3,Q,R,a,b,c=sp.symbols('v1 v2 v3 Q R a b c')
# star values: Z(pattern)=sum_s prod(1+v_i d(s,s_i))
D=sp.Symbol('D')
def star(p):  # p: tuple of spins labels, Q colours
    # count centre choices: s equal to group members
    tot=0; labs=set(p)
    cnt={l:[i for i in range(3) if p[i]==l] for l in labs}
    for l,idx in cnt.items():
        t=1
        for i in idx: t*= (1+[v1,v2,v3][i])
        tot+=t
    tot+= (Q-len(labs))*1
    return sp.expand(tot)
pats={'all_diff':(0,1,2),'12':(0,0,1),'13':(0,1,0),'23':(1,0,0),'eq':(0,0,0)}
def tri(p):
    r=R
    if p[0]==p[1]: r*=(1+a)
    if p[1]==p[2]: r*=(1+b)  # edge 23
    if p[0]==p[2]: r*=(1+c)
    return r
eqs=[sp.Eq(star(p),tri(p)) for p in pats.values()]
sol=sp.solve(eqs[:4],[R,a,b,c],dict=True)[0]
con=sp.factor(sp.simplify(eqs[4].lhs-eqs[4].rhs).subs(sol))
print(sol); print(con)
