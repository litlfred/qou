"""H_3(q) in the T_w basis, T_s^2 = h T_s + 1 (h = q - 1/q), exact over Q(q).
Basis words (Groebner-Shirshov normal forms): g=(), s0=(0,), s1=(1,), Lp=(0,1), Lm=(1,0), e=(0,1,0)."""
import sympy as sp, itertools
q=sp.symbols('q'); h=q-1/q
NAMES={():'γ',(0,):'σ₀',(1,):'σ₁',(0,1):'L₊',(1,0):'L₋',(0,1,0):'e⁻'}
def perm(w):
    p=[0,1,2]
    for i in w: p[i],p[i+1]=p[i+1],p[i]
    return tuple(p)
NF={perm(w):w for w in NAMES}
def length(w): return len(w)
def right_mul_gen(v,i):
    """v: dict word->coef; multiply on the right by T_{s_i}."""
    out={}
    for w,c in v.items():
        ws=NF[perm(w+(i,))]
        if len(ws)>len(w): out[ws]=out.get(ws,0)+c
        else:  # T_w T_s = h T_w + T_{ws}
            out[w]=out.get(w,0)+h*c; out[ws]=out.get(ws,0)+c
    return {k:sp.simplify(c) for k,c in out.items() if sp.simplify(c)!=0}
def mul_word(v,word):
    for i in word: v=right_mul_gen(v,i)
    return v
def product(x,y): return mul_word({x:1},y)
def show(v): return " + ".join(f"({sp.factor(c.subs(q,q))})·{NAMES[w]}" for w,c in sorted(v.items(),key=lambda t:len(t[0])))
if __name__=="__main__":
    hh=sp.symbols('h')
    for x,y in [((0,),(1,)),((0,),(0,)),((0,),(1,0)),((0,1,0),(0,1,0)),((0,1),(1,0))]:
        v=product(x,y); print(NAMES[x],"·",NAMES[y],"=", " + ".join(f"[{sp.factor(sp.simplify(c))}] {NAMES[w]}" for w,c in sorted(v.items(),key=lambda t:len(t[0]))))
    print("h^3+h =",sp.factor(h**3+h), " h^2=",sp.factor(h**2))
    # braid relation check
    print(product((0,1),(0,))==product((1,0),(1,)))
