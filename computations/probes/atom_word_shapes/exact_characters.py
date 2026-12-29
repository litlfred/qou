"""Exact characters of the atom word on every shape of 3A (bean qou-abd7).

The arithmetic is in rational numbers, with no float and no measured value. A character is a rational
function of q, so a value that is not zero at one rational q shows that it is not the zero function.
The letters are those of `atom_braid_word_3A` on main: P = sigma, I = sigma - h, A = sigma - h/2, and
W = sigma - h (1/2 - delta/4) with delta = (q - 1)^2 (1 - q^-4) / 3."""
import functools
from fractions import Fraction as F

def parts(n,m=None):
    m=m or n
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@functools.lru_cache(None)
def mn(beta,mu):
    if not mu: return 1
    r=mu[0]; s=0; b=set(beta)
    for x in beta:
        if x>=r and x-r not in b:
            s+=(-1)**sum(1 for y in beta if x-r<y<x)*mn(tuple(sorted((b-{x})|{x-r})),mu[1:])
    return s
def beta(l,n): 
    l=list(l)+[0]*(n-len(l)); return tuple(sorted(l[i]+n-1-i for i in range(n)))
def chi1(l,mu): return mn(beta(l,sum(l)),mu)
P, I, A, W = 'PIAW'
def nuc(kind,o):
    s='0P 1I 0P 1I 0P 1I '+('0P 0A 1A 0P 0P' if kind=='p' else '0A 0A 1I 0P 0P')
    return [(int(t[0])+o,t[1]) for t in s.split()]
def word(Z,N):
    k='p'*Z+'n'*N; w=[]
    for i,c in enumerate(k):
        if i: w.append((3*i-1,{'pp':P,'pn':W,'nn':I}[k[i-1]+c]))
        w+=nuc(c,3*i)
    return w
def syt(l):
    n=sum(l)
    if n==0: return [()]
    out=[]
    for i in range(len(l)):
        if l[i]>(l[i+1] if i+1<len(l) else 0):
            m=list(l); m[i]-=1
            while m and m[-1]==0: m.pop()
            for t in syt(tuple(m)): out.append(t+((i,l[i]-1),))
    return out
def chi_at(l,w,q):
    """The character of the shape l on the word w at the rational number q, in the seminormal form."""
    h=q-1/q; T=syt(l); ix={t:i for i,t in enumerate(T)}; d=len(T)
    dW=-h*(F(1,2)-(q-1)**2*(1-q**-4)/12)
    off={P:0,I:-h,A:-h/2,W:dW}
    # row vectors times matrices
    gens={}
    for g in {g for g,_ in w}:
        rows=[]
        for t in T:
            a,b=t[g],t[g+1]; r=(b[1]-b[0])-(a[1]-a[0])   # content difference
            diag=h/(1-q**(-2*r))
            u=t[:g]+(b,a)+t[g+2:]
            j=ix.get(u)
            rows.append((diag,j))
        gens[g]=rows
    tr=0
    for i in range(d):
        v={i:F(1)}
        for g,k in w:
            nv={}
            for r,c in v.items():
                dg,j=gens[g][r]
                x=c*(dg+off[k])
                if x: nv[r]=nv.get(r,0)+x
                if j is not None:
                    nv[j]=nv.get(j,0)+c*(dg+1/q)
            v=nv
        tr+=v.get(i,0)
    return tr
def check(n,q):
    for l in parts(n):
        s=chi_at(l,[(0,P),(0,P)],q)-(q-1/q)*chi_at(l,[(0,P)],q)-len(syt(l)); assert s==0,(l,s)
        for g in range(n-2):
            a=chi_at(l,[(g,P),(g+1,P),(g,P),(g+1,P)],q); b=chi_at(l,[(g+1,P),(g,P),(g+1,P),(g+1,P)],q) ; assert a==b


if __name__ == "__main__":
    import sys
    check(4, F(2))
    for Z, N in ((1, 1), (1, 2), (2, 1), (2, 2)):
        a, n = Z + N, 3 * (Z + N)
        ls = list(parts(n))
        cross = sum(chi1(l, (3,) * (a - 1) + (2, 1)) != 0 for l in ls)
        ident = sum(chi1(l, (2,) * a + (1,) * a) != 0 for l in ls)
        print(f"Z={Z} N={N}: bound {n - Z + 1}, shapes {len(ls)}, at q=1 {cross}, bond identity {ident}")
        if a > 3:
            continue
        for q in (F(2), F(1109978, 10**6)):
            v = {l: chi_at(l, word(Z, N), q) for l in ls}
            m = min(v, key=lambda l: abs(v[l]))
            print(f"  q={q}: not zero {sum(x != 0 for x in v.values())}, smallest {float(v[m]):.4f} at {m}")
            if any(x == 0 for x in v.values()):
                sys.exit(1)
