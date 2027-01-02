import sympy as sp, itertools
i,j,l,n=sp.symbols('i j l n')
def key(U,L): return (tuple(sorted(map(str,map(sp.expand,U)))),tuple(sorted(map(str,map(sp.expand,L)))))
start=( [-j, j-1-2*l, -i, i-1-2*l], [-l, n-1-3*l, -n] )
target=( [j-n, 2*l-n-j+1, i-n, 2*l-n-i+1], [l-n+1, 3*l-2*n+2, -n] )
tk=key(*target)
def moves(U,L):
    U=[sp.expand(u) for u in U]; L=[sp.expand(x) for x in L]
    for t_idx,tp in enumerate(U):
        if tp not in (-i,-j,i-n,j-n): continue
        N=-tp; rest=[u for k,u in enumerate(U) if k!=t_idx]
        for ai in range(3):
            a=rest[ai]; bc=[rest[k] for k in range(3) if k!=ai]
            for di in range(3):
                d=L[di]; ef=[L[k] for k in range(3) if k!=di]
                yield ('sears N=%s a=%s d=%s'%(N,a,d), [tp,a,d-bc[0],d-bc[1]], [d, a+1-N-ef[0], a+1-N-ef[1]])
        # reversal
        yield ('reverse N=%s'%N, [tp]+[1-N-x for x in L], [1-N-x for x in rest])
    yield ('invert base', [-u for u in U], [-x for x in L])
seen={key(*start):[]}; frontier=[(start,[])]
for depth in range(8):
    nf=[]
    for (U,L),path in frontier:
        for name,U2,L2 in moves(U,L):
            k=key(U2,L2)
            if k in seen: continue
            seen[k]=path+[name]; nf.append(((U2,L2),path+[name]))
            if k==tk: print('FOUND depth',depth+1,path+[name]); raise SystemExit
    frontier=nf; print('depth',depth+1,'states',len(seen),flush=True)
print('not found')
