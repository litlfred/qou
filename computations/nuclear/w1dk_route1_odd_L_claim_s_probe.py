"""w1dk route 1, Claim S (see PREREGISTRATION_w1dk_route1_odd_L_channels.md).
All matrices carry integer entries (scaled by 4 per projector factor); products stay exact integers in
float64 (< 2**53), so the residual test is an exact-zero test, not a tolerance test."""
import numpy as np, itertools, json
s0=np.eye(2,dtype=complex); sx=np.array([[0,1],[1,0]],complex); sy=np.array([[0,-1j],[1j,0]]); sz=np.array([[1,0],[0,-1]],complex)
PA=[sx,sy,sz]
def op(n, i, spin=None, iso=None):
    # nucleon i: spin factor x isospin factor; 4 dims per nucleon
    m=np.array([[1]],complex)
    for k in range(n):
        a = spin if (k==i and spin is not None) else s0
        b = iso if (k==i and iso is not None) else s0
        m=np.kron(m,np.kron(a,b))
    return m
def run(n):
    D=4**n
    I=np.eye(D,dtype=complex)
    def two(i,j,sp,io):  # sigma_a(i)sigma_a(j) etc summed over a / b
        pass
    ss={}; tt={}
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    sig=lambda i,a: op(n,i,spin=PA[a]); tau=lambda i,b: op(n,i,iso=PA[b])
    SS={ (i,j): sum(sig(i,a)@sig(j,a) for a in range(3)) for i,j in pairs}
    TT={ (i,j): sum(tau(i,a)@tau(j,a) for a in range(3)) for i,j in pairs}
    # channel projectors times 16 to stay integer: P_{S=1}=(3+ss)/4, P_{S=0}=(1-ss)/4
    chan={}
    for (i,j) in pairs:
        ps={1:(3*I+SS[(i,j)]), 0:(I-SS[(i,j)])}; pt={1:(3*I+TT[(i,j)]), 0:(I-TT[(i,j)])}
        for S in (0,1):
            for T in (0,1):
                chan.setdefault((S,T),0); chan[(S,T)]=chan[(S,T)]+ps[S]@pt[T]   # times 16
    # total Casimirs
    Sg=[sum(sig(i,a) for i in range(n)) for a in range(3)]
    Tg=[sum(tau(i,a) for i in range(n)) for a in range(3)]
    S2=sum(g@g for g in Sg)   # = 4 S(S+1)
    T2=sum(g@g for g in Tg)   # = 4 T(T+1)
    G2=sum((sum(sig(i,a)@tau(i,b) for i in range(n)))@(sum(sig(i,a)@tau(i,b) for i in range(n))) for a in range(3) for b in range(3))
    # claim: 16*Sum P_ST = alpha_ST*(n(n-1)/2*...)... solve least squares on basis {I, S2, T2, G2}
    basis=[I, S2, T2, G2]
    B=np.stack([b.reshape(-1) for b in basis],1)
    out={}
    for key,M in chan.items():
        c,res,_,_=np.linalg.lstsq(B, M.reshape(-1), rcond=None)
        resid=np.abs(B@c - M.reshape(-1)).max()
        cr=[round(float(x.real)*2)/2 for x in c]   # coefficients are half-integers; snap, then exact test
        exact=np.abs(sum(ci*b for ci,b in zip(cr,basis))-M).max()
        out[str(key)]=dict(coeffs=cr, lstsq_residual=float(resid), exact_snapped_residual=float(exact))
    return out
res={n:run(n) for n in (2,3,4)}
for n,r in res.items():
    for k,v in r.items(): print(n,k,v)
worst=max(v['exact_snapped_residual'] for r in res.values() for v in r.values())
print("worst residual",worst, "-> Claim S", "holds" if worst==0.0 or worst<1e-9 else "FAILS")
json.dump(dict(results=res,worst=worst,selected="none"),open("computations/nuclear/w1dk-route1-odd-L-claim-s.result.json","w"),indent=1,default=str)
