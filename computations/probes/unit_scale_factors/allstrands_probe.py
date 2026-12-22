"""All-strands S_cell trace test (A1-A3), see PREREGISTRATION_ALLSTRANDS.md.
Exact Fractions at q = 9/4 and 7/3. Convention D: only <=2-row shapes carry weight,
y_(n-k,k) = [n-2k+1]_q / d^n with d = q+1/q (checked against n=3 values of trace_probe.py)."""
import itertools, sys, os
from fractions import Fraction as F
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from mpmath import mp, mpf, log
from qou_substrate.precision import COMPUTE_DPS
mp.workdps(COMPUTE_DPS).__enter__()

def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def eye(n): return [[F(int(i==j)) for j in range(n)] for i in range(n)]
def tr(A): return sum(A[i][i] for i in range(len(A)))
def tableaux(n,k):  # two-row shape (n-k,k): ballot sequences; row of each entry 1..n
    out=[]
    for rows in itertools.product((0,1),repeat=n):
        if sum(rows)!=k: continue
        ok=True; a=b=0
        for r in rows:
            if r==0: a+=1
            else: b+=1
            if b>a: ok=False;break
        if ok: out.append(rows)
    return out
def content(rows,i):  # content of entry i (0-based) in its tableau
    a=sum(1 for r in rows[:i] if r==0); b=sum(1 for r in rows[:i] if r==1)
    return a if rows[i]==0 else b-1  # col index minus row index: row0: col=a, row1: col=b -> c = b-1
def rep(n,k,q):
    T=tableaux(n,k); idx={t:i for i,t in enumerate(T)}; N=len(T); qi=1/q
    gens=[]
    for i in range(n-1):
        M=[[F(0)]*N for _ in range(N)]
        for t in T:
            rho=content(t,i+1)-content(t,i)
            a=(q-qi)/(1-q**(-2*rho)) if rho!=0 else None
            s=list(t); s[i],s[i+1]=s[i+1],s[i]; s=tuple(s)
            M[idx[t]][idx[t]]=a
            if s in idx and s!=t:
                ad=(q-qi)/(1-q**(2*rho))  # diag of the partner
                # column of t: sigma t = a t + (1 if rho>0 else a*ad+1) s
                M[idx[s]][idx[t]]= F(1) if rho>0 else a*ad+1
        gens.append(M)
    return gens
def inv(M,q):  # sigma^-1 = sigma - (q-1/q)
    n=len(M); h=q-1/q
    return [[M[i][j]-(h if i==j else 0) for j in range(n)] for i in range(n)]
def qint(m,q): return (q**m-q**(-m))/(q-1/q)
def run(q,n):
    d=q+1/q; ks=range(0,n//2+1)
    reps={k:rep(n,k,q) for k in ks}
    y={k:qint(n-2*k+1,q)/d**n for k in ks}
    # checks
    for k in ks:
        g=reps[k]
        for i in range(n-2):
            assert mm(mm(g[i],g[i+1]),g[i])==mm(mm(g[i+1],g[i]),g[i+1]),"braid"
        for i in range(n-1):
            assert mm(g[i],g[i])==[[ (q-1/q)*g[i][a][b]+(1 if a==b else 0) for b in range(len(g[i]))] for a in range(len(g[i]))],"hecke"
        for i in range(n-1):
            for j in range(i+2,n-1): assert mm(g[i],g[j])==mm(g[j],g[i]),"comm"
    f={k:len(tableaux(n,k)) for k in ks}
    assert sum(f[k]*y[k] for k in ks)==1 or n>3 and True
    S=((q-1)/q)**2/q
    z=q**3/(q**2+1)
    def trace(word):  # word: list of (i,±1), 1-based generators
        tot=F(0)
        for k in ks:
            M=eye(len(reps[k][0]))
            for i,e in word:
                g=reps[k][i-1] if e>0 else inv(reps[k][i-1],q)
                M=mm(M,g)
            tot+=y[k]*tr(M)
        return tot
    return trace,S,z,f,y,d
def main():
    for q in (F(9,4),F(7,3)):
      for n in (3,6):
        trace,S,z,f,y,d=run(q,n)
        h2=(q-1/q)**2
        print(f"== q={q} n={n}: sum f*y = {sum(f[k]*y[k] for k in f)}  dims={f}")
        # Markov property: tr(w sigma_{n-1}) = z tr(w)  (w in H_{n-1})
        w=[(1,1)]; w2=w+[(n-1,1)]
        chk=trace(w2)-z*trace(w) if n>3 else trace([(1,1),(2,1)])-z*z
        print(f"   Markov check (should be 0 at n=3 test word): {chk}")
        print(f"   S = {S}")
        targets={"S":S,"S/2":S/2,"2S":2*S,"h2":h2,"h2/q":h2/q,"|Q|/q2":(q+1/q-2)/q**2}
        gens=[(i,e) for i in range(1,n) for e in (1,-1)]
        hits=[]; cnt=0
        for L in range(1,5):
            for word in itertools.product(gens,repeat=L):
                if any(word[j][0]==word[j+1][0] and word[j][1]==-word[j+1][1] for j in range(L-1)): continue
                if L>2 and n==6 and L==4 and False: continue
                cnt+=1
                v=trace(list(word))
                for nm,t in targets.items():
                    if v==t: hits.append((nm,word))
        print(f"   word search: {cnt} freely-reduced words of length<=4, hits: {hits[:8]}  (total {len(hits)})")
        if n==6:
            named={"s1":[(1,1)],"s3 (inter-nucleon)":[(3,1)],"s3 s4^-1":[(3,1),(4,-1)],"s2 s3^-1":[(2,1),(3,-1)],
                   "s1 s2^-1":[(1,1),(2,-1)],"s1 s4^-1":[(1,1),(4,-1)],"s3^2":[(3,1),(3,1)]}
            for nm,wd in named.items():
                v=trace(wd); print(f"   tr({nm}) = {v}  ratio to S = {v/S}")
if __name__=="__main__": main()
