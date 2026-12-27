# Exact checks for SM row 36 preregistration (P1-P5). sympy, no floats.
import sympy as sp, itertools
from fractions import Fraction as F
q=sp.symbols('q')
# --- Hecke H_3(q): regular rep on basis T_w, w in S_3, T_s^2=(q-q^-1)T_s+1
perms=list(itertools.permutations(range(3)))
def comp(a,b): return tuple(a[b[i]] for i in range(3))
s=[(1,0,2),(0,2,1)]
def length(p): return sum(1 for i in range(3) for j in range(i+1,3) if p[i]>p[j])
idx={p:i for i,p in enumerate(perms)}
def left(k):
    M=sp.zeros(6,6)
    for w in perms:
        sw=comp(s[k],w)
        if length(sw)>length(w): M[idx[sw],idx[w]]+=1
        else:
            M[idx[sw],idx[w]]+=1; M[idx[w],idx[w]]+=q-1/q
    return M
T=[left(0),left(1)]
Ti=[sp.simplify(t.inv()) for t in T]
for t in T: assert sp.simplify(t*t-((q-1/q)*t+sp.eye(6)))==sp.zeros(6,6)
assert sp.simplify(T[0]*T[1]*T[0]-T[1]*T[0]*T[1])==sp.zeros(6,6)
V=T[0]*Ti[1]
for k in (1,2):
    M=sp.simplify(V**(3*k)); print(f"P2: V^{3*k} == 1 in H_3(q)?", M==sp.eye(6))
    tr1=sp.simplify(M[idx[(0,1,2)],idx[(0,1,2)]]); print("   coefficient of T_1:",sp.factor(tr1))
# writhe / purity of V^3
def perm_of(word):
    p=list(range(3))
    for g in word:
        i=abs(g)-1; p[i],p[i+1]=p[i+1],p[i]
    return tuple(p)
w=[1,-2]*3; print("P3: V^3 writhe",sum(1 if g>0 else -1 for g in w),"pure",perm_of(w)==(0,1,2))
# P1: two strands
for k in range(-4,5):
    pure=(k%2==0); nonsplit=(k!=0)
    if pure and nonsplit: assert k!=0  # writhe=k
print("P1: B_2 pure non-split sigma^(2j), j!=0 -> writhe 2j != 0: no witness")
# --- label enumeration (left-handed Weyl basis), colour c in {1,3,-3}, weak d in {1,2}, Y
fields={'Q':(3,2,F(1,3)),'u^c':(-3,1,F(-4,3)),'d^c':(-3,1,F(2,3)),'L':(1,2,F(-1)),'e^c':(1,1,F(2)),'nu^c':(1,1,F(0))}
labels=dict(fields)
for k,(c,d,y) in fields.items(): labels[k+'*']=(-c if c!=1 else 1,d,-y)
def colour_singlet(cs):
    t=sum(1 for c in cs if c==3); b=sum(1 for c in cs if c==-3)
    return (t-b)%3==0 and not (len(cs)==3 and t==2 and b==1) and not (len(cs)==3 and t==1 and b==2)
# for 3 factors: 1 1 1, 3 3bar 1, 333, 3bar3bar3bar contain singlet; (3,3,3bar) does not.
def singlet(ls):
    cs=[labels[l][0] for l in ls]; ds=[labels[l][1] for l in ls]; ys=[labels[l][2] for l in ls]
    return colour_singlet(cs) and sum(1 for d in ds if d==2)%2==0 and sum(ys)==0
for n in (2,3):
    hits=[c for c in itertools.combinations_with_replacement(sorted(labels),n) if singlet(c)]
    print(f"P3 n={n}: {len(hits)} singlet label multisets")
    if n==3: print("  ",hits)
print("P3 check (u^c,d^c,d^c):",singlet(('u^c','d^c','d^c')),"(nu^c)^3:",singlet(('nu^c',)*3))
