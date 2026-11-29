"""Completed Hecke rewriting system on words in s_0..s_{n-2} (deg-lex, s_0<s_1<...):
 quadratic  s_i s_i -> h s_i + q0
 far comm   s_i s_j -> s_j s_i            (i > j+1)
 Bokut-Shiao s_i s_{i-1}...s_j s_i -> s_{i-1} s_i s_{i-1}...s_j   (0<=j<i)
Leftmost reduction, exact integer coefficients."""
import itertools
class GS:
    def __init__(self,n,h,q0):
        self.n=n; m=n-1; R=[]
        for i in range(m): R.append(((i,i),{(i,):h,():q0}))
        for i in range(m):
            for j in range(i-1):
                R.append(((i,j),{(j,i):1}))
        for i in range(1,m):
            for j in range(i):
                desc=tuple(range(i,j-1,-1))
                R.append((desc+(i,),{(i-1,)+desc:1}))
        self.rules=R
    def step(self,w):
        for p in range(len(w)):
            for lhs,rhs in self.rules:
                if w[p:p+len(lhs)]==lhs: return p,lhs,rhs
        return None
    def reduce(self,f):
        f=dict(f); out={}
        while f:
            w=max(f,key=lambda u:(len(u),u)); c=f.pop(w)
            if c==0: continue
            s=self.step(w)
            if s is None: out[w]=out.get(w,0)+c; continue
            p,lhs,rhs=s
            for u,d in rhs.items():
                v=w[:p]+u+w[p+len(lhs):]; f[v]=f.get(v,0)+c*d
        return {w:c for w,c in out.items() if c}
    def critical_pairs(self):
        R=self.rules; out=[]
        for (l1,r1),(l2,r2) in itertools.product(R,R):
            for k in range(1,min(len(l1),len(l2))):      # overlap: suffix of l1 = prefix of l2
                if l1[-k:]==l2[:k]:
                    amb=l1+l2[k:]
                    a={u+l2[k:]:c for u,c in r1.items()}
                    b={l1[:-k]+u:c for u,c in r2.items()}
                    out.append((amb,a,b))
            if len(l2)<len(l1):                           # inclusion
                for p in range(len(l1)-len(l2)+1):
                    if l1[p:p+len(l2)]==l2:
                        a=dict(r1); b={l1[:p]+u+l1[p+len(l2):]:c for u,c in r2.items()}
                        out.append((l1,a,b))
        return out
def perm_of_word(w,n):
    p=list(range(n))
    for i in w: p[i],p[i+1]=p[i+1],p[i]
    return tuple(p)
