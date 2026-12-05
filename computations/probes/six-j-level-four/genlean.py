import pickle, sympy as sp
k,Lb,Fs=pickle.load(open('F4.pkl','rb'))
idx,Fv,inst,rows,verts,G=pickle.load(open('rig.pkl','rb'))
C,P,Rm,S,M=pickle.load(open('cert.pkl','rb'))
N=len(idx); adm=set(idx)
def q(v):
    v=sp.Rational(v)
    s=f"{abs(v.p)}" if v.q==1 else f"{abs(v.p)}/{v.q}"
    return ("-" if v<0 else "")+s
def cq(v): return f"(({q(v)} : ℚ) : K)"
def tup(t): return "("+", ".join(str(x) for x in t)+")"
def F(t): return Fv.get(t,0)
def Fc(t): return cq(F(t))   # F t unfolds to ((Fq t : ℚ) : K); Fq t whnf -> literal (0 default)
def Tc(t): return f"t {tup(t)}" if t in adm else "0"
out=[]
# tables
Fq_lines="\n".join(f"  | {tup(t)} => {q(v)}" for t,v in sorted(Fv.items()) if v!=0)+"\n  | _ => 0"
adm_lines="\n".join(f"  | {tup(t)} => true" for t in idx)+"\n  | _ => false"
# x definitions
def xexpr(v):
    if v not in verts: return "0"
    i=verts.index(v)
    terms=[(Rm[i,p],idx[p]) for p in range(N) if Rm[i,p]!=0]
    if not terms: return "0"
    return " + ".join(f"{cq(c)} * t {tup(t)}" for c,t in terms)
x_lines="\n".join(f"  | {v[0]}, {v[1]}, {v[2]} => {xexpr(v)}" for v in verts if xexpr(v)!="0")+"\n  | _, _, _ => 0"
# instance castforms
def castform(a,b,c,d,e,f,g,kk,l):
    A=(f,c,d,e,g,l);B=(a,b,l,e,f,kk)
    s=f"{Tc(A)} * {Fc(B)} + {Fc(A)} * {Tc(B)} - ("
    parts=[]
    for h in range(3):
        X=(a,b,c,g,f,h);Y=(a,h,d,e,g,kk);Z=(b,c,d,kk,h,l)
        parts.append(f"({Tc(X)} * {Fc(Y)} * {Fc(Z)} + {Fc(X)} * {Tc(Y)} * {Fc(Z)} + {Fc(X)} * {Fc(Y)} * {Tc(Z)})")
    return s+" + ".join(parts)+")"
haves=[]
for si,s in enumerate(S):
    I=inst[s]
    haves.append(f"  have e{si} : {castform(*I)} = 0 := hlin {' '.join(map(str,I))}")
# conclusions
concl=[];proofs=[]
for i,t in enumerate(idx):
    j1,j2,j3,j,j12,j23=t
    vs=[(j1,j2,j12),(j12,j3,j),(j2,j3,j23),(j1,j23,j)]
    concl.append(f"t {tup(t)} = gauge (xOf t) {tup(t)}")
    rhs=f"{Fc(t)} * (({xexpr(vs[0])}) + ({xexpr(vs[1])}) - ({xexpr(vs[2])}) - ({xexpr(vs[3])}))"
    comb=" + ".join(f"({q(M[i,c])} : K) * e{c}" for c in range(len(S)) if M[i,c]!=0) or "0"
    proofs.append(f"  · show t {tup(t)} = {rhs}\n    push_cast\n    linear_combination {comb}")
open('parts.pkl','wb').write(pickle.dumps(dict(Fq=Fq_lines,adm=adm_lines,x=x_lines,haves="\n".join(haves),
   concl=" ∧\n    ".join(concl),proofs="\n".join(proofs),N=N,nS=len(S))))
print("ok",len(haves))
