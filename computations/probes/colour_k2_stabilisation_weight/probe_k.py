from probe import *
import sys, json, time
def qi_(n,q): return qint(n,q)
def sym_apply(irr,M,p,k,q):
    """left-multiply M by S_k (k strands starting at strand p): S_{j+1}=S_j*(q^-j + q^-(j-1) g_{p+j-1}.. ) built so that g S = q S; verified in test."""
    qi=1/q
    for j in range(1,k):
        # factor F_j = sum_{r=0..j} qi^{j-r} g_{p+j-1} g_{p+j-2} ... (r factors)  (r=0: qi^j)
        terms=[]
        acc=[row[:] for row in M]
        out=[[acc[a][c]*qi**j for c in range(len(M[0]))] for a in range(len(M))]
        cur=M
        for r in range(1,j+1):
            cur=irr.apply(p+j-r,cur)   # applies g_{p+j-r}: g_{p+j-1}, then g_{p+j-2},...
            out=[[out[a][c]+cur[a][c]*qi**(j-r) for c in range(len(M[0]))] for a in range(len(M))]
        M=out
    return M
def cable_word_k(i,k,sign):
    p=(i-1)*k+1; w=[]
    for a in range(k-1,-1,-1):
        for s in range(k): w.append(p+a+s)
    return [-g for g in reversed(w)] if sign<0 else w
def cabled_trace_k(beta,ncab,k,q,u):
    N=k*ncab; ys=weights(N,q,u); tot=F(0)
    c=F(1)
    for j in range(2,k+1): c*=qint(j,q)
    for lam,y in ys.items():
        irr=Irrep(lam,q); M=irr.ident()
        for a in range(ncab):
            M=sym_apply(irr,M,a*k+1,k,q); M=[[x/c for x in r] for r in M]
        for g in reversed(beta):
            M=word_apply(irr,cable_word_k(abs(g),k,1 if g>0 else -1),M)
        tot+=y*trace(M)
    return tot
def trP(k,q,u):
    # tr(P) = [N]-weights: use 1-cable trace with beta=[]
    return cabled_trace_k([],1,k,q,u)
def pred(k,q,u):
    Nn=lambda c:(u*q**c-1/(u*q**c))/(q-1/q)
    dim=F(1)
    for j in range(k): dim*=Nn(j)
    for j in range(1,k+1): dim/=qint(j,q)
    th=u**k*q**(k*(k-1))
    return th/dim,(1/th)/dim
if __name__=="__main__":
    k=int(sys.argv[1]); res=[]
    # sanity: absorption
    q=F(2); irr=Irrep((2,1),q); 
    for (q,u,lab) in ((F(2),F(4),"N=2"),(F(2),F(5,3),"generic u")):
        t=trP(k,q,u); p=pred(k,q,u); print(lab,"tr P",t,flush=True)
        for beta in ([],[1],[-1]):
            n=max([abs(g) for g in beta]+[0])+1
            for sgn in (1,-1):
                t0=time.time()
                tb=cabled_trace_k(beta,n,k,q,u); ts=cabled_trace_k(beta+[sgn*n],n+1,k,q,u)
                ratio=(ts/t**(n+1))/(tb/t**n)
                ok=ratio==(p[0] if sgn>0 else p[1])
                print(lab,beta,sgn,ratio,"pred",p[0] if sgn>0 else p[1],ok,round(time.time()-t0,1),flush=True)
                res.append([lab,str(beta),sgn,str(ratio),str(p[0] if sgn>0 else p[1]),ok])
    json.dump(res,open(f"result_k{k}.json","w"),indent=1)
    print("ALL MATCH:",all(r[-1] for r in res))
