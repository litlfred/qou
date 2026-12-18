import sympy as sp
q=sp.symbols('q',positive=True); h=q-1/q
def reps():
    s0=sp.Matrix([[q,1],[0,-1/q]]); s1=sp.Matrix([[-1/q,0],[1,q]])
    assert sp.simplify(s0*s1*s0-s1*s0*s1)==sp.zeros(2)
    yield '2dim',s0,s1
    yield '1dim(q)',sp.Matrix([[q]]),sp.Matrix([[q]])
    yield '1dim(-1/q)',sp.Matrix([[-1/q]]),sp.Matrix([[-1/q]])
def verdict(M):
    M=M.applyfunc(sp.simplify)
    n=M.shape[0]
    if M==sp.zeros(n): return '0'
    c=sp.simplify(M[0,0])
    if M==c*sp.eye(n): return 'scalar '+str(sp.factor(c))
    return 'NOT scalar '+str(M.tolist())
for name,s0,s1 in reps():
    i0,i1=s0.inv(),s1.inv()
    models={'A same(s0,s0)':((s0,i0),(s0,i0)),'A cross(s0,s1)':((s0,i0),(s1,i1)),
      'B same(v,v)':((s0*i1,i0*s1),)*2,'B cross(v,w)':((s0*i1,i0*s1),(s1*i0,i1*s0))}
    print('==',name)
    for mn,((V1,B1),(V2,B2)) in models.items():
        for lab,c,f in (('odd',-1,lambda a,b:a-b),('even',1,lambda a,b:a+b)):
            X=f(V1,B1); Y=f(V2,B2)
            r12=c*X*Y; r21=c*Y*X
            print(f'{mn:16s} {lab:4s} V1V2: {verdict(r12)} | V2V1: {verdict(r21)} | orders equal: {sp.simplify(r12-r21)==sp.zeros(r12.shape[0])}')
print('-h^2 =',sp.factor(-h**2),'  4+h^2 =',sp.factor(4+h**2))
