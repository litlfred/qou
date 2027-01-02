"""Check of the three expectations in rem:gram-weighted-qvalue, exact fractions, q = 1.1085.
Run: python3 docs/audits/2027-01-02-sixth-move-garside-gram-check.py (a few minutes)."""
from fractions import Fraction as F
from itertools import product
q=F(11085,10000); h=q-1/q; z=q**3/(q*q+1)
def mul_s(x,i):  # right mult by sigma_i, dict perm->coef
    r={}
    for w,c in x.items():
        v=list(w); v[i],v[i+1]=v[i+1],v[i]; v=tuple(v)
        r[v]=r.get(v,0)+c
        if w[i]>w[i+1]: r[w]=r.get(w,0)+h*c
    return r
def word(w):
    w=list(w); out=[]
    ch=True
    while ch:
        ch=False
        for i in range(len(w)-1):
            if w[i]>w[i+1]: w[i],w[i+1]=w[i+1],w[i]; out.append(i); ch=True
    return out[::-1]
memo={}
def trT(w):  # markov trace of T_w with tr(a s_{n-1} b)=z tr(ab), tr(1)=1
    if w in memo: return memo[w]
    n=len(w)
    if n==1: return F(1)
    if w[-1]==n-1: r=trT(w[:-1])
    else:
        # reduced form w = u * s_{n-2}...s_k ; one occurrence of s_{n-2}
        k=w.index(n-1); u=tuple(x for x in w if x!=n-1)
        x={u:F(1)}
        for i in range(n-3,k-1,-1): x=mul_s(x,i)
        r=z*sum(c*trT(v) for v,c in x.items())
    memo[w]=r; return r
def mul(x,y):
    r={}
    for w,c in y.items():
        t=x
        for i in word(w): t=mul_s(t,i)
        for v,d in t.items(): r[v]=r.get(v,0)+c*d
    return r
def tr(x): return sum(c*trT(w) for w,c in x.items())
D={('p','p'):F(0),('n','n'):-h,('p','n'):-h/2,('n','p'):-h/2}
def G(t):
    n=len(t); x={tuple(range(n)):F(1)}
    for l in range(n-1):
        for j in range(l,-1,-1):
            y=mul_s(x,j); d=D[t[j],t[l+1]]
            for w,c in x.items(): y[w]=y.get(w,0)+d*c
            x=y
    return x
n1=lambda x:sum(abs(c) for c in x.values())
# sanity: trace property, sigma trace
assert trT((1,0))==z
a=G('pnp');b=G('nnp'); assert tr(mul(a,b))==tr(mul(b,a))

def order_dependence():
    """N * sum w_k Delta_k (in electron masses) for two neutrons and one proton."""
    for s in ('pnn', 'npn', 'nnp'):
        t = tuple(s); P = G(t); W = []; D_ = []
        for k in range(3):
            if t[k] == 'n':
                d = G(t[:k] + ('p',) + t[k+1:])
                x = {v: P.get(v, 0) - d.get(v, 0) for v in set(P) | set(d)}
                W.append(abs(float(tr(mul(x, x)))) ** .5); D_.append(float(n1(P) - n1(d)))
        print(s, len(W) * sum(a * b for a, b in zip(W, D_)) / sum(W))
order_dependence()
tot = sum(1 for A in range(2, 6) for t in product('pn', repeat=A) for k in range(A) if t[k] == 'n')
neg = sum(1 for A in range(2, 6) for t in product('pn', repeat=A) for k in range(A) if t[k] == 'n'
          and n1(G(t)) <= n1(G(t[:k] + ('p',) + t[k+1:])))
print('conversions', tot, 'with Delta <= 0:', neg)
def mul_inv(x, i):
    """Right product with sigma_i in the basis T_{w^-1}^{-1}: sigma = s + h, s^2 = 1 - h s."""
    r = {}
    for w, c in x.items():
        v = list(w); v[i], v[i+1] = v[i+1], v[i]; v = tuple(v)
        r[v] = r.get(v, 0) + c
        if w[i] > w[i+1]:
            r[w] = r.get(w, 0) - h * c
        r[w] = r.get(w, 0) + h * c
    return r
def length_inv(t):
    x = {tuple(range(len(t))): F(1)}
    for l in range(len(t) - 1):
        for j in range(l, -1, -1):
            y = mul_inv(x, j)
            for w, c in x.items():
                y[w] = y.get(w, 0) + D[t[j], t[l+1]] * c
            x = y
    return n1(x)
swap = {'p': 'n', 'n': 'p'}
rows = [t for A in range(2, 6) for t in product('pn', repeat=A)]
assert all(length_inv(t) == n1(G(tuple(swap[c] for c in t))) for t in rows)
print('inverse basis, Delta < 0:', sum(length_inv(t) < length_inv(t[:k] + ('p',) + t[k+1:])
      for t in rows for k in range(len(t)) if t[k] == 'n'), 'of', tot)
def sig(M):
    M=[r[:] for r in M]; n=len(M); p=m=0; idx=list(range(n))
    while idx:
        k=next((i for i in idx if M[i][i]!=0),None)
        if k is None:
            pr=next(((i,j) for i in idx for j in idx if M[i][j]!=0),None)
            if pr is None: break
            i,j=pr
            for c in range(n): M[i][c]+=M[j][c]
            for r in range(n): M[r][i]+=M[r][j]
            k=i
        d=M[k][k]
        if d>0:p+=1
        else:m+=1
        for i in idx:
            if i!=k:
                f=M[i][k]/d
                for c in range(n): M[i][c]-=f*M[k][c]
        idx=[i for i in idx if i!=k]
    return p,m,n-p-m
from collections import Counter
for A in range(2,6):
    C=Counter(); nonb=[]
    for t in product('pn',repeat=A):
        if 'n' not in t: continue
        P=G(t); ds=[(k,G(t[:k]+('p',)+t[k+1:])) for k in range(A) if t[k]=='n']
        b=[P]+[d for _,d in ds]
        C[sig([[tr(mul(x,y)) for y in b] for x in b])]+=1
        w=[]
        for k,d in ds:
            f={v:P.get(v,0)-d.get(v,0) for v in set(P)|set(d)}; w.append((abs(tr(mul(f,f))),k))
        bn=lambda k:k in(0,A-1) or t[k-1]=='p' or t[k+1]=='p'
        inn=[x for x in w if not bn(x[1])]; out=[x for x in w if bn(x[1])]
        if inn and out and max(inn)[0]>min(out)[0]: nonb.append((''.join(t),max(inn)[1],min(out)[1],max(inn)[0]>max(out)[0]))
    print(A,'signature(+,-,0) of Gram on span(parent,daughters):',dict(C)); print('  interior>=some boundary:',nonb)
