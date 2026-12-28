import sympy as sp, cmath, itertools
q=sp.exp(sp.I*sp.pi/6)
def M(q):
    p=1/q; return ((q,1),(0,-p)),((-p,0),(1,q))
def mul(a,b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def order(qv,lim=3000):
    a,b=M(qv); key=lambda m:tuple((round(z.real,6)+0.0,round(z.imag,6)+0.0) for r in m for z in map(complex,r))
    # normalise det -1 -> multiply by i
    a=tuple(tuple(1j*x for x in r) for r in a); b=tuple(tuple(1j*x for x in r) for r in b)
    S={key(a):a}; fr=[a]
    while fr and len(S)<lim:
        n=[]
        for m in fr:
            for g in (a,b):
                x=mul(m,g)
                if key(x) not in S: S[key(x)]=x;n.append(x)
        fr=n
    return len(S)
VALUES = [('q=1', 1+0j)] + [('exp(i pi/%d)' % m, cmath.exp(1j*cmath.pi/m)) for m in range(4, 31)]
for name,v in VALUES:
    h = v-1/v; n = order(v, 400)
    if n < 400: print(name, 's^2', round(-(h*h).real, 6), 'photon letter trace', round(-(1+h*h).real, 6), 'group size', n)
