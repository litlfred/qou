"""Four-strand Hecke blocks (Hoefsmit seminormal form), annular labels and spin split.
sigma eigenvalues q, -1/q. Convention D (rank two): only blocks with <= 2 rows carry weight,
y_lambda = [dim_q V_spin]/[2]^4 with (4)->[5], (3,1)->[3], (2,2)->[1].
No measured values."""
import sympy as sp, itertools
q=sp.symbols('q'); h=q-1/q
def qi(n): return sp.cancel((q**n-q**-n)/(q-1/q))
def tableaux(shape):
    n=sum(shape); res=[]
    def rec(T,k):
        if k>n: res.append([r[:] for r in T]); return
        for r in range(len(shape)):
            if len(T[r])<shape[r] and (r==0 or len(T[r-1])>len(T[r])):
                T[r].append(k); rec(T,k+1); T[r].pop()
    rec([[] for _ in shape],1); return res
def content(T,k):
    for r,row in enumerate(T):
        if k in row: return row.index(k)-r
def pos(T,k):
    for r,row in enumerate(T):
        if k in row: return (r,row.index(k))
def swap(T,i):
    return [[ (i+1 if x==i else i if x==i+1 else x) for x in row] for row in T]
def rep(shape):
    Ts=tableaux(shape); idx={str(T):j for j,T in enumerate(Ts)}; n=sum(shape); d=len(Ts)
    gens=[]
    for i in range(1,n):
        M=sp.zeros(d,d)
        for j,T in enumerate(Ts):
            (r1,c1),(r2,c2)=pos(T,i),pos(T,i+1)
            if r1==r2: M[j,j]=q; continue
            if c1==c2: M[j,j]=-1/q; continue
            rho=content(T,i+1)-content(T,i)
            M[j,j]=q**rho*h/(q**rho-q**-rho)
            k=idx[str(swap(T,i))]
            dT=M[j,j]; dT2=q**(-rho)*h/(q**(-rho)-q**rho)
            if j<k: M[j,k]=1
            else: M[j,k]=sp.cancel(dT*dT2+1)
        gens.append(M)
    return gens
shapes=[(4,),(3,1),(2,2),(2,1,1),(1,1,1,1)]
R={s:rep(s) for s in shapes}
for s,g in R.items():
    I=sp.eye(g[0].shape[0])
    for a in g: assert sp.simplify((a-q*I)*(a+I/q))==sp.zeros(*a.shape)
    for a,b in [(0,1),(1,2)]: assert sp.simplify(g[a]*g[b]*g[a]-g[b]*g[a]*g[b])==sp.zeros(*g[0].shape)
    assert sp.simplify(g[0]*g[2]-g[2]*g[0])==sp.zeros(*g[0].shape)
def img(g,w):
    M=sp.eye(g[0].shape[0])
    for x in w: M=M*(g[abs(x)-1] if x>0 else g[abs(x)-1].inv())
    return M
def chi(w): return [sp.simplify(img(R[s],w).trace()) for s in shapes]
A1,A2,A3,A4=sp.symbols('A1 A2 A3 A4')
basis=[[],[1],[1,3],[1,2],[1,2,3]]; mons=[A1**4,A1**2*A2,A2**2,A1*A3,A4]
T=sp.Matrix([chi(b) for b in basis]).T
def label(w): c=T.LUsolve(sp.Matrix(chi(w))); return sp.expand(sp.simplify(sum(ci*m for ci,m in zip(c,mons))).subs(q,(sp.Symbol('h')+sp.sqrt(sp.Symbol('h')**2+4))/2))
def spin(w):
    wr=sum(1 if x>0 else -1 for x in w); c=chi(w)
    return [sp.factor(q**(-2*wr)*qi(5)*c[0]), sp.factor(q**(-2*wr)*qi(3)*c[1]), sp.factor(q**(-2*wr)*qi(1)*c[2])]
words={'electron stabilised s1s2s1s3':[1,2,1,3],'electron neg-stab s1s2s1s3^-1':[1,2,1,-3],
 'meson twice-stab s1^2 s2 s3':[1,1,2,3],'T(2,8) stab s1^8 s2 s3':[1]*8+[2,3],'4-strand 4_1? (s1 s2^-1 s3)^2':[1,-2,3]*2}
if __name__=='__main__':
    print('det T:',sp.factor(T.det()))
    for k,w in words.items():
        sp_=spin(w); print(k,'\n   spin 2,1,0:',sp_,'\n   mass:',sp.factor(sum(sp_)),'\n   label:',sp.simplify(label(w)))
