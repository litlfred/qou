"""Ported 2026-12-15 from the 2026-11-29 scratch run (bean qou-ygwv); see PREREGISTRATION.md.
Exact rational reading-3 LP dual for the three-particle chain via the 27-word reduction.
No float: q0 is the exact rational value of the 50-digit decimal pin; all arithmetic in Q (python-flint)."""
import sys, time, json
from pathlib import Path
from itertools import product
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
for p in ("tools/pyhecke/python","tools/qou-substrate/python","computations/substrate","computations/hecke","computations","computations/probes"):
    sys.path.insert(0,str(ROOT/p))
from flint import fmpq, fmpq_mat
from q_parameter import Q_50_DIGIT_STR
from qou_substrate.witness import atomic_write_json
from hecke_characters import standard_young_tableaux
from y_lambda_su_n import partitions_of, contents, hooks
def dec2q(s):
    s=s.strip(); neg=s.startswith('-'); s=s.lstrip('-')
    if 'e' in s.lower(): raise SystemExit('exp form')
    a,_,b=s.partition('.'); v=fmpq(int(a+b),10**len(b)); return -v if neg else v
q=dec2q(Q_50_DIGIT_STR); h=q-1/q; x=h*h
print("q0 =",Q_50_DIGIT_STR)
def seminormal_exact(shape):
    syts,cells,contents=standard_young_tableaux(shape); d=len(syts); n=sum(shape)
    keys={tuple(sorted(T.items())):i for i,T in enumerate(syts)}
    sig=[]
    for k in range(1,n):
        M=fmpq_mat(d,d); done=[False]*d
        for i in range(d):
            if done[i]: continue
            rho=contents[syts[i][k+1]]-contents[syts[i][k]]
            a=h/(1-q**(-2*rho)); ap=h/(1-q**(2*rho))
            Ti=dict(syts[i]); Ti[k]=syts[i][k+1]; Ti[k+1]=syts[i][k]
            j=keys.get(tuple(sorted(Ti.items())))
            if j is None or j==i:
                M[i,i]=a; done[i]=True
            else:
                M[i,i]=a; M[j,j]=ap; M[i,j]=1; M[j,i]=a*ap+1; done[i]=done[j]=True
        sig.append(M)
    return sig,d
def qint(m):  # exact [m]_q = (q^m - q^-m)/(q - 1/q) in Q
    return (q**m - q**(-m))/(q - 1/q) if m else fmpq(0)
def schur_su2(lam):  # exact hook-content s_lam(1,q) at N=2 (zero for > 2 rows)
    num=fmpq(1); den=fmpq(1)
    for c in contents(lam): num*=qint(2+c)
    for hk in hooks(lam): den*=qint(hk)
    return num/den
blocks=[lam for lam in map(tuple,partitions_of(9)) if schur_su2(lam)>0]
print("H9 blocks y>0:",blocks)
REP={lam:seminormal_exact(lam) for lam in blocks}
# sanity: quadratic relation and braid relation on one block
s,d=REP[(6,3)]; I=fmpq_mat(d,d); 
for i in range(d): I[i,i]=1
assert s[0]*s[0]==h*s[0]+I, "quadratic"
assert s[0]*s[1]*s[0]==s[1]*s[0]*s[1], "braid"
print("exact rep: quadratic + braid relations hold")
def Vw(g): return [(g,0),(g+1,1)]          # sigma_g sigma_{g+1}^{-1}; 1 = inverse
def bondw(i): return Vw(3*i+2)+Vw(3*i+1)
def rho(word,lam):
    sig,d=REP[lam]; M=fmpq_mat(d,d)
    for i in range(d): M[i,i]=1
    for g,inv in word:
        G=sig[g]
        if inv:
            G=G-h*fmpq_mat([[fmpq(int(i==j)) for j in range(d)] for i in range(d)])
        M=M*G
    return M
def tr(M): return sum((M[i,i] for i in range(M.nrows())), fmpq(0))
t0=time.time()
KS=range(1,7); MS=range(1,4)
Pw={abc:Vw(0)*abc[0]+Vw(3)*abc[1]+Vw(6)*abc[2] for abc in product(range(3),repeat=3)}
Bw={m:bondw(0)*m[0]+bondw(1)*m[1] for m in product(MS,repeat=2)}
basis_tr={}
for lam in blocks:
    rP={k:rho(w,lam) for k,w in Pw.items()}; rB={k:rho(w,lam) for k,w in Bw.items()}
    for kp in rP:
        for kb in rB: basis_tr[(lam,)+kp+kb]=tr(rP[kp]*rB[kb])
print("exact basis traces",len(basis_tr),round(time.time()-t0),"s",flush=True)
def coeffs(k):
    A,B,C=fmpq(1),fmpq(0),fmpq(0)
    for _ in range(k): A,B,C=C,A+x*C,B-x*C
    return (A,B,C)
CO={k:coeffs(k) for k in range(0,7)}
def cheb2(k):  # chi_(2,1)(V^k) = A*2 + B*tr V + C*tr V^2
    A,B,C=CO[k]; return 2*A + B*(-(1+x)) + C*((1+x)**2-2)
names=[f"group{lam}" for lam in blocks]+[f"alone{i}(2,1)" for i in range(3)]
states=[(k0,k1,k2,m0,m1) for k0,k1,k2 in product(KS,repeat=3) for m0,m1 in product(MS,repeat=2)]
chi={};cost={}
for s in states:
    k=s[:3]; m=s[3:]; a=[CO[ki] for ki in k]
    row=[sum((a[0][i]*a[1][j]*a[2][l]*basis_tr[(lam,i,j,l)+m] for i in range(3) for j in range(3) for l in range(3)),fmpq(0)) for lam in blocks]
    row+=[cheb2(ki) for ki in k]
    chi[s]=row; cost[s]=fmpq(2*sum(k)+4*sum(m))
print("states",len(states),"characters exact",round(time.time()-t0),"s",flush=True)
import pickle; pickle.dump({"blocks":blocks,"chi":{s:[str(v) for v in chi[s]] for s in states},"basis_tr":{k:str(v) for k,v in basis_tr.items()}},open(HERE/"chi_exact.pkl","wb"))
# sample characters on three states, for cross-checks
atomic_write_json(HERE/'chi_sample.json',{str(s):[str(v) for v in chi[s]] for s in [(3,3,3,2,1),(3,3,3,1,2),(1,1,1,1,1)]},ensure_ascii=True)
# ---- exact simplex on: min sum p c  s.t.  sum p chi_i - r_i = 0,  sum p = 1, p,r >= 0
nc=len(names); R=nc+1
cols=[]; cvec=[]
for s in states: cols.append(chi[s]+[fmpq(1)]); cvec.append(cost[s])
for i in range(nc):
    e=[fmpq(0)]*R; e[i]=fmpq(-1); cols.append(e); cvec.append(fmpq(0))
conf=[j for j,s in enumerate(states) if all(v>0 for v in chi[s])]
s0=min(conf,key=lambda j:cvec[j]); print("start state",states[s0],"cost",cvec[s0])
basis=[s0]+[len(states)+i for i in range(nc)]
it=0
while True:
    it+=1
    Bm=fmpq_mat([[cols[j][r] for j in basis] for r in range(R)])
    cB=fmpq_mat([[cvec[j] for j in basis]])
    y=cB*Bm.inv()   # duals, 1xR
    yv=[y[0,r] for r in range(R)]
    enter=None
    for j in range(len(cols)):
        if j in basis: continue
        rc=cvec[j]-sum((yv[r]*cols[j][r] for r in range(R)),fmpq(0))
        if rc<0: enter=j; break   # Bland
    if enter is None: break
    col=Bm.inv()*fmpq_mat([[cols[enter][r]] for r in range(R)])
    xb=Bm.inv()*fmpq_mat([[fmpq(0)] for _ in range(nc)]+[[fmpq(1)]])
    best=None
    for r in range(R):
        if col[r,0]>0:
            t=xb[r,0]/col[r,0]
            if best is None or t<best[0] or (t==best[0] and basis[r]<basis[best[1]]): best=(t,r)
    if best is None: raise SystemExit("unbounded")
    basis[best[1]]=enter
xb=Bm.inv()*fmpq_mat([[fmpq(0)] for _ in range(nc)]+[[fmpq(1)]])
gstar=yv[-1]; mu=[yv[i] for i in range(nc)]  # dual of row i (slack column -e_i gives mu_i >= 0)
# dual feasibility certificate: g + sum mu_i chi_i(s) <= c_s for all s, mu>=0
def lhs(s): return gstar+sum((mu[i]*chi[s][i] for i in range(nc)),fmpq(0))
ok=all(lhs(s)<=cost[s] for s in states) and all(m_>=0 for m_ in mu)
pv=sum((xb[r,0]*cvec[basis[r]] for r in range(R)),fmpq(0))
print("simplex iterations",it,"dual feasible (exact):",ok,"primal value - g* =",pv-gstar)
def n(v, digits=20):  # exact rational -> truncated decimal string, integer arithmetic only
    p,qq=int(v.p),int(v.q); sgn='-' if p<0 else ''; p=abs(p)
    ip,rem=divmod(p,qq); return sgn+str(ip)+'.'+str(rem*10**digits//qq).zfill(digits)
print("g* =",n(gstar))
for i in range(nc):
    if mu[i]!=0: print("  mu*",names[i],"=",n(mu[i]))
print("primal support:",[(states[basis[r]] if basis[r]<len(states) else names[basis[r]-len(states)]+"-slack", n(xb[r,0])) for r in range(R) if xb[r,0]!=0])
ilp=min(cost[s] for s in states if all(v>=0 for v in chi[s])); print("ILP (reading 3) =",ilp,"states", [s for s in states if all(v>=0 for v in chi[s]) and cost[s]==ilp])
print("g* exact = %s / %s  (digits %d / %d)"%(str(gstar.p)[:30]+"...",str(gstar.q)[:30]+"...",len(str(gstar.p)),len(str(gstar.q))))
atomic_write_json(HERE/'lp_exact.json',{"basis":[basis[r] for r in range(R)],"g":str(gstar),"mu":[str(m_) for m_ in mu]},ensure_ascii=True)
print("total",round(time.time()-t0),"s")

ref=json.load(open(HERE/'reference_lp_exact_2026-11-29.json'))
P1=ok and pv-gstar==0
P2=str(gstar)==ref["g"]
ilp_states=sorted(s for s in states if all(v>=0 for v in chi[s]) and cost[s]==ilp)
P3=ilp==30 and ilp_states==[(3,3,3,1,2),(3,3,3,2,1)]
print("PASS RULE 1 (dual feasible, zero gap):",P1)
print("PASS RULE 2 (g* identical to 2026-11-29 rational):",P2, "| mu identical:",[str(m_) for m_ in mu]==ref["mu"], "| basis identical:",[basis[r] for r in range(R)]==ref["basis"])
print("PASS RULE 3 (ILP = 30 at (3,3,3;1,2),(3,3,3;2,1)):",P3)
print("VERDICT:","PASS" if (P1 and P2 and P3) else "FAIL")
