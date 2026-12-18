import json, mpmath, sys
mpmath.mp.dps=60
Vol=2*mpmath.clsin(2,mpmath.pi/3)  # Vol(4_1)=2 Cl2(pi/3)
print("Vol",Vol)
for f in sys.argv[1:]:
    d=json.load(open(f))['data']; Ns=sorted(int(k) for k in d)
    A={N:-mpmath.mpf(d[str(N)]['L']) for N in Ns}   # A = log|T_N| (Fox num/den convention)
    print("==",f)
    print(" N   T_N exact(first)   A_N - Vol(N^2-1)/4pi     Q_N=(pi/2)D2 - Vol     D3")
    for N in Ns:
        R=A[N]-Vol*(N*N-1)/(4*mpmath.pi)
        Q=D3=''
        if N-2 in A and N+2 in A:
            Q=mpmath.nstr((mpmath.pi/2)*(A[N-2]-2*A[N]+A[N+2])-Vol,6)
        if N+4 in A and N-2 in A:
            D3=mpmath.nstr(A[N+4]-3*A[N+2]+3*A[N]-A[N-2],6)
        ex=d[str(N)]['a'][:20]+' + '+d[str(N)]['b'][:20]+'w' if N<=10 else ''
        print(f"{N:3d} {ex:45s} {mpmath.nstr(R,25):32s} {Q:14s} {D3}")
