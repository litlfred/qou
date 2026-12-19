"""Cross-check of the charge-d hop pairs of the A5 representations 4 and 5 in W (x) W.

Preregistered in PREREGISTRATION.md, addendum 3. Exact argument: in the C5 Fourier basis the 4
(Bring's cubic) is s1 + s2 and the 5 is the orthogonal vector 2 s1 - s2 of Sym^2 W. This script
projects s1 = f_{3d} (x) f_{3d} onto the 4- and 5-isotypic parts with the A5 character projectors,
in mpmath at 40 digits, and prints the coefficients on (s1, f_{4d} (x) f_{2d}, f_{2d} (x) f_{4d}).
Expected: 4 -> (1, 1, 1)/3, 5 -> (2, -1, -1)/3. No witness is written; no float64 is used.
"""
import itertools, mpmath as mp
mp.mp.dps=40
def sign(p):
    s=1;p=list(p)
    for i in range(5):
        for j in range(i+1,5):
            if p[i]>p[j]: s=-s
    return s
A5=[p for p in itertools.permutations(range(5)) if sign(p)==1]
def fix(p): return sum(1 for i in range(5) if p[i]==i)
def order(p):
    q=list(range(5));k=0
    while True:
        q=[p[x] for x in q];k+=1
        if q==list(range(5)): return k
chi={'4':lambda p:fix(p)-1,'5':lambda p:{1:5,2:1,3:-1,5:0}[order(p)]}
w=mp.exp(2j*mp.pi/5)
def f(q): return [w**(q*k)/mp.sqrt(5) for k in range(5)]
def tens(a,b): return [a[i]*b[j] for i in range(5) for j in range(5)]
def act(p,t):  # g.(e_i⊗e_j)=e_p(i)⊗e_p(j)
    out=[0]*25
    for i in range(5):
        for j in range(5): out[p[i]*5+p[j]]+=t[i*5+j]
    return out
def proj(R,t):
    d=int(R); out=[0]*25
    for p in A5:
        c=chi[R](p); g=act(p,t)
        out=[o+c*x for o,x in zip(out,g)]
    return [d*o/60 for o in out]
def ip(a,b): return sum(mp.conj(x)*y for x,y in zip(a,b))
for d in [1,2]:
    s1=tens(f(3*d),f(3*d)); t2=tens(f(4*d),f(2*d)); t3=tens(f(2*d),f(4*d))
    for R in ['4','5']:
        v=proj(R,s1)
        print(d,R,[mp.nstr(ip(b,v),12) for b in (s1,t2,t3)])
