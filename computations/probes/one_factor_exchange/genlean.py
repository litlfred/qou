"""Writes body.lean (definitions and lemmas). Run third."""
import sympy as sp, pickle
q=sp.symbols('q')
ops=pickle.load(open('ops.pkl','rb')); cases=pickle.load(open('cases.pkl','rb'))
L=lambda e: str(sp.expand(e)).replace('**','^')
def vars_of(nm):
    T1,T2,D=ops[nm]
    return sorted(set().union(*[x.free_symbols for x in list(T1)+list(T2)])-{q},key=str)
out=[]
for nm,(T1,T2,D) in ops.items():
    vs=vars_of(nm); n=T1.shape[0]; args="(q "+" ".join(str(v) for v in vs)+" : R)"
    for tag,M in (("One",T1),("Two",T2)):
        out.append(f"/-- Block `{nm}`, generator {tag.lower()}. -/\ndef {nm}{tag} {args} : Fin {n} → Fin {n} → R")
        for i in range(n):
            for j in range(n): out.append(f"  | {i}, {j} => {L(M[i,j])}")
        out.append("")
def braid(nm):
    vs=" ".join(str(v) for v in vars_of(nm))
    return f"comp (comp ({nm}One q {vs}) ({nm}Two q {vs})) ({nm}One q {vs}) = comp (comp ({nm}Two q {vs}) ({nm}One q {vs})) ({nm}Two q {vs})"
sumlem={2:"Fin.sum_univ_two",4:"Fin.sum_univ_four"}
# value lemmas
for nm in ['b1','b2','b3','b4']:
    T1,T2,D=ops[nm]; v=vars_of(nm)[0]
    nz=[(i,j) for i in range(2) for j in range(2) if D[i,j]!=0][0]
    c=sp.factor(D[nz]/((v-1)*(v+q**2)*(q**2*v+1)*(q**2+1)**7))
    out.append(f"""theorem {nm}_values {{q {v} : R}} (h : {braid(nm)}) :
    ({v} - 1) * ({v} + q ^ 2) * (q ^ 2 * {v} + 1) * (q ^ 2 + 1) ^ 7 = 0 := by
  have e := congrFun (congrFun h {nz[0]}) {nz[1]}
  simp only [comp, Fin.sum_univ_two, {nm}One, {nm}Two] at e
  linear_combination ({L(1/c)}) * e
""")
rel={'one':lambda v:f"{v} - 1 = 0",'up':lambda v:f"{v} + q ^ 2 = 0",'dn':lambda v:f"q ^ 2 * {v} + 1 = 0"}
for (nm,cx,cy),(x,y,i,j,m1,m2,A,Bq,R2,c,fl) in cases.items():
    d=dict(fl); a=d.get(q,0); b=d.get(q**2+1,0); k=d.get(q-1,0)
    assert d.get(q**2-q+1,0)==1 and d.get(q**2+q+1,0)==1 and d.get(q+1,0)==k
    prod=f"q ^ {a} * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ {b}" + (f" * (q ^ 2 - 1) ^ {k}" if k else "")
    assert sp.expand(c*q**a*(q**4+q**2+1)*(q**2+1)**b*(q**2-1)**k - R2)==0
    hyps="(hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)" + (" (h1 : q ^ 2 - 1 ≠ 0)" if k else "")
    nzp="mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)" + ("" if not k else "")
    if k: nzp=f"mul_ne_zero ({nzp}) (pow_ne_zero _ h1)"
    out.append(f"""theorem {nm}_{cx}_{cy} {{q {x} {y} : R}} [IsDomain R] {hyps}
    (h : {braid(nm)}) (hx : {rel[cx](x)}) (hy : {rel[cy](y)}) : False := by
  have e := congrFun (congrFun h {i}) {j}
  simp only [comp, Fin.sum_univ_four, {nm}One, {nm}Two] at e
  have r : ({L(c)} : R) * ({prod}) = 0 := by
    linear_combination (q ^ {m1+m2}) * e - (q ^ {m2} * ({L(A)})) * hx - ({L(Bq)}) * hy
  have hc : ({L(c)} : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc ({nzp}) r
""")
pickle.dump(out,open('lean_parts.pkl','wb'))
open('body.lean','w').write("\n".join(out))
print(len(out))
