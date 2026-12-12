import sympy as sp, itertools
q=sp.symbols('q',positive=True); h=q-1/q
s0=sp.Matrix([[q,1],[0,-1/q]]); s1=sp.Matrix([[-1/q,0],[1,q]])
R={'2dim':(s0,s1),'1a':(sp.Matrix([[q]]),)*2,'1b':(sp.Matrix([[-1/q]]),)*2}
gens=[(0,1),(0,-1),(1,1),(1,-1)]
def ev(word,rep):
    a,b=R[rep]; n=a.shape[0]; M=sp.eye(n)
    for g,e in word:
        m=(a,b)[g]; M=M*(m if e==1 else m.inv())
    return M
def od(word,rep):
    M=ev(word,rep); return (M-M.inv()).applyfunc(sp.simplify)
def sign(word):
    for sg in (1,-1):
        if all((od(word,r)-sg*h*sp.eye(od(word,r).shape[0])).applyfunc(sp.simplify)==sp.zeros(od(word,r).shape[0]) for r in R): return sg
    return 0
hits=[]
for L in (1,2,3):
    for w in itertools.product(gens,repeat=L):
        s=sign(w)
        if s: hits.append((L,w,s))
print('words with u-u^-1 = +-h*I on all irreps:')
for L,w,s in hits: print(L,w,s)
v=((0,1),(1,-1)); w=((1,1),(0,-1))
for nm,(a,b) in {'J(v,v)':(v,v),'J(v,w)':(v,w)}.items():
    M=(-od(a,'2dim')*od(b,'2dim')).applyfunc(sp.simplify)
    print(nm,'2dim:',M.tolist(),' equals -h^2 I:',(M+h**2*sp.eye(2)).applyfunc(sp.simplify)==sp.zeros(2))
