# two nucleon cores (s0 s1^-1)^3 on strands 0-2 and 3-5, joined by k inserted crossings s2^{+-1}. Exact rationals.
import itertools, sys, math, collections
from flint import fmpq, fmpq_mat
def tabs(shape):
    n=sum(shape); out=[]
    def rec(cur,seq):
        if len(seq)==n: out.append(tuple(seq)); return
        for r in range(len(shape)):
            if cur[r]<shape[r] and (r==0 or cur[r-1]>cur[r]):
                cur[r]+=1; rec(cur,seq+[r]); cur[r]-=1
    rec([0]*len(shape),[]); return out
def gens(shape,q):
    T=tabs(shape); ix={t:i for i,t in enumerate(T)}; n=sum(shape); G=[]
    def cont(t,k): return sum(1 for a in t[:k] if a==t[k])-t[k]
    for i in range(n-1):
        M=fmpq_mat(len(T),len(T))
        for t in T:
            a,b=cont(t,i),cont(t,i+1); d=b-a; j=ix[t]
            # eigen q (row), -1/q (column)
            x=(q-1/q)/(1-q**(-2*d)) 
            M[j,j]=x
            if abs(d)>1:
                s=list(t); s[i],s[i+1]=s[i+1],s[i]; s=tuple(s)
                M[ix[s],j]=q-x
        G.append(M)
    return G
def inv(M,q):
    n=M.nrows(); I=fmpq_mat(n,n,[1 if i==j else 0 for i in range(n) for j in range(n)]); return M-(q-1/q)*I
SH=[(6,),(5,1),(4,2),(3,3),(2,2,2)]
class Rep:
    def __init__(s,q):
        s.q=q; s.L={}
        for sh in SH:
            G=gens(sh,q); s.L[sh]={}
            for i,g in enumerate(G): s.L[sh][(i,1)]=g; s.L[sh][(i,-1)]=inv(g,q)
            for i in range(4): assert G[i]*G[i+1]*G[i]==G[i+1]*G[i]*G[i+1]
            for i in range(5):
                I=G[i]*inv(G[i],q); assert all(I[a,b]==(1 if a==b else 0) for a in range(I.nrows()) for b in range(I.nrows()))
        s.c={}
    def seg(s,sh,w):
        k=(sh,w)
        if k not in s.c:
            n=len(tabs(sh)) if not w else 0
            s.c[k]=fmpq_mat(n,n,[1 if i==j else 0 for i in range(n) for j in range(n)]) if not w else (s.L[sh][w[0]] if len(w)==1 else s.seg(sh,w[:-1])*s.L[sh][w[-1]])
        return s.c[k]
    def chars(s,parts):
        out=[]
        for sh in SH:
            M=s.seg(sh,parts[0])
            for p in parts[1:]: M=M*s.seg(sh,p)
            out.append(sum(M[i,i] for i in range(M.nrows())))
        return out
def br(n,q): return sum(q**(n-1-2*i) for i in range(n))
def trM(ch,q): return sum(br(a-b+1,q)*c for (a,b),c in zip([(6,0),(5,1),(4,2),(3,3)],ch))/br(2,q)**6
def perm(w):
    p=list(range(6))
    for i,_ in w: p[i],p[i+1]=p[i+1],p[i]
    return p
def ctype(p):
    seen=set(); r=[]
    for i in range(6):
        if i in seen: continue
        c=0;j=i
        while j not in seen: seen.add(j); j=p[j]; c+=1
        r.append(c)
    return tuple(sorted((x for x in r if x>1),reverse=True))
def home(w):  # does each insert join different nucleons, and the count of moved-between
    h=[0,0,0,1,1,1]; ok=True
    for i,e in w:
        if i==2 and h[2]==h[3]: ok=False
        h[i],h[i+1]=h[i+1],h[i]
    return ok
A=[(0,1),(1,-1)]*3; B=[(3,1),(4,-1)]*3
def words(k):
    if k==0: yield (tuple(A+B),); return
    for ra in range(2):
      for rb in range(2):
        AA=(A*2)[ra:ra+6]; BB=(B*2)[rb:rb+6]
        for ca in itertools.combinations_with_replacement(range(7),k-1):
          for cb in itertools.combinations_with_replacement(range(7),k-1):
            x=(0,)+ca+(6,); y=(0,)+cb+(6,)
            for s in itertools.product((1,-1),repeat=k):
              parts=[]
              for j in range(k): parts+=[((2,s[j]),),tuple(AA[x[j]:x[j+1]]),tuple(BB[y[j]:y[j+1]])]
              yield tuple(parts)
if __name__=="__main__":
    Q=[fmpq(101,100),fmpq(111,100)]; big=fmpq(10**9)
    R=[Rep(q) for q in Q]; RB=Rep(big)
    for k in range(0,3):
        tot=collections.Counter(); ex={}; deg=collections.defaultdict(collections.Counter); acts=collections.defaultdict(list)
        for parts in words(k):
            w=sum(parts,()); t=ctype(perm(w)); ok=home(w)
            s=sum(e for i,e in w); key=(t,s,'btw' if ok else 'mixed')
            cs=[r.chars(parts) for r in R]
            pas=tuple('pass' if all(c>=0 for c in ch) else 'fail' for ch in cs)
            iso=tuple('pass' if all(c>=0 for c in ch[:4]) else 'fail' for ch in cs)
            tot[key+(pas,iso)]+=1
            v=trM(RB.chars(parts),big); d=round((math.log10(abs(int(v.p)))-math.log10(int(v.q)))/9) if v!=0 else None
            deg[key+(pas[1],)][d]+=1
            a=float(int(trM(cs[1],Q[1]).p)/int(trM(cs[1],Q[1]).q)); acts[key+(pas[1],)].append(a)
            ex.setdefault(key+(pas,),(w,[[round(int(c.p)/int(c.q),3) for c in ch] for ch in cs]))
        print("== inserted",k)
        for a in sorted(tot,key=str): print(a,tot[a])
        for a in sorted(deg,key=str): print('  deg',a,dict(deg[a]),'action@1.11',round(min(acts[a]),4),round(max(acts[a]),4))
        if k<2:
            for a in ex: print('  ex',a,ex[a][1])
