import sympy as sp
from itertools import permutations
q,h=sp.symbols('q h',positive=True)
d=q-1/q
def mul_s(w,s):  # w tuple perm (one-line), right mult by s_i swaps positions i,i+1
    l=list(w); l[s],l[s+1]=l[s+1],l[s]; return tuple(l)
def length(w): return sum(1 for i in range(len(w)) for j in range(i+1,len(w)) if w[i]>w[j])
def rmul(x,s,inv=False):
    out={}
    def add(k,v): out[k]=sp.expand(out.get(k,0)+v)
    for w,c in x.items():
        ws=mul_s(w,s)
        if length(ws)>length(w): add(ws,c)
        else: add(w,d*c); add(ws,c)
    if inv:  # T^-1 = T - d
        for w,c in x.items(): add(w,-d*c)
    return out
z=q**3/(q**2+1)
I=(0,1,2)
trT={I:1,(1,0,2):z,(0,2,1):z,(1,2,0):z**2,(2,0,1):z**2,(2,1,0):z*(d*z+1)}
def tr(word):
    x={I:sp.Integer(1)}
    for g in word:
        x=rmul(x,abs(g)-1,inv=g<0)
    return sp.simplify(sum(c*trT[w] for w,c in x.items()))
qf3=(q**2-q**-2)/(q-1/q)*(q**3-q**-3)/(q-1/q)
for name,word in [("(s1 s2^-1)^3",[1,-2]*3),("(s1^-1 s2)^3",[-1,2]*3),("(s1 s2)^3 (positive)",[1,2]*3)]:
    t=sp.factor(tr(word)); F=sp.simplify(sp.Abs(t)*qf3/q**3) 
    Fh=sp.series(sp.simplify((t*qf3/q**3).subs(q,(h+sp.sqrt(h**2+4))/2)),h,0,4)
    print(name,"tr=",t," F(h)=",Fh, " F(1.11)=",sp.N((t*qf3/q**3).subs(q,1.11)))
