#!/usr/bin/env python3
"""Lift certificates for the length spectral sequence of H_3(q), H_4(q) (bean qou-533j).

Exact (sympy over Q(h)); no floats. For each degree-1 class of E_1 = HH(gr H_n) (nil-Coxeter):
  * the gr-derivation space and gr-inner derivations of that weight (integer linear algebra);
  * a functional phi vanishing on gr-inner and nonzero on the class;
  * a polynomial certificate c(h) * phi = sum lambda_k * (Leibniz equation)_k, verified.
Default: print the report. `--emit-lean HEADER GENERIC` regenerates
QOU/BraidsAndKnots/LengthSpectralSequenceH3H4Obstruction.lean.
"""
import sympy as sp, itertools, pickle, sys
h=sp.symbols('h')
def setup(n):
    G=n-1
    def rs(p,s): q=list(p); q[s],q[s+1]=q[s+1],q[s]; return tuple(q)
    def ls(p,s): return tuple(s+1 if x==s else s if x==s+1 else x for x in p)
    def ln(p): return sum(1 for i in range(n) for j in range(i+1,n) if p[i]>p[j])
    e=tuple(range(n)); word={e:()}
    frontier=[e]
    while frontier:
        nf=[]
        for p in sorted(frontier,key=lambda p:word[p]):
            for s in range(G):
                q=rs(p,s)
                if ln(q)==ln(p)+1:
                    wq=word[p]+(s,)
                    if q not in word or wq<word[q]: word[q]=wq
                    if q not in nf: nf.append(q)
        frontier=nf
    perms=sorted(word,key=lambda p:(len(word[p]),word[p]))
    idx={p:i for i,p in enumerate(perms)}
    N=len(perms)
    RS=[[idx[rs(p,s)] for p in perms] for s in range(G)]
    UR=[[ln(rs(p,s))>ln(p) for p in perms] for s in range(G)]
    LS=[[idx[ls(p,s)] for p in perms] for s in range(G)]
    UL=[[ln(ls(p,s))>ln(p) for p in perms] for s in range(G)]
    LEN=[ln(p) for p in perms]
    return dict(n=n,G=G,N=N,perms=perms,word=[word[p] for p in perms],RS=RS,UR=UR,LS=LS,UL=UL,LEN=LEN)
def rmul(S,s,x): return [x[S['RS'][s][j]] + (0 if S['UR'][s][j] else h*x[j]) for j in range(S['N'])]
def lmul(S,s,x): return [x[S['LS'][s][j]] + (0 if S['UL'][s][j] else h*x[j]) for j in range(S['N'])]
def rel_vectors(S,X):
    G=S['G'];N=S['N'];out=[]
    for s in range(G):
        v=[a+b-h*c for a,b,c in zip(rmul(S,s,X[s]),lmul(S,s,X[s]),X[s])]
        out.append(('quad',(s,),v))
    for s in range(G-1):
        t=s+1
        L1=[sum(z) for z in zip(rmul(S,s,rmul(S,t,X[s])),rmul(S,s,lmul(S,s,X[t])),lmul(S,s,lmul(S,t,X[s])))]
        L2=[sum(z) for z in zip(rmul(S,t,rmul(S,s,X[t])),rmul(S,t,lmul(S,t,X[s])),lmul(S,t,lmul(S,s,X[t])))]
        out.append(('braid',(s,t),[a-b for a,b in zip(L1,L2)]))
    for s in range(G):
        for t in range(s+2,G):
            v1=[a+b for a,b in zip(rmul(S,t,X[s]),lmul(S,s,X[t]))]
            v2=[a+b for a,b in zip(rmul(S,s,X[t]),lmul(S,t,X[s]))]
            out.append(('far',(s,t),[a-b for a,b in zip(v1,v2)]))
    return out
from sympy.polys.matrices import DomainMatrix
from sympy import QQ
def cert(S,maxlen,phi):
    G,N=S['G'],S['N']
    Xs=[[sp.Symbol(f'x_{s}_{i}') for i in range(N)] for s in range(G)]
    X=[[ (0 if (maxlen is not None and S['LEN'][i]>maxlen) else Xs[s][i]) for i in range(N)] for s in range(G)]
    unk=[v for r in X for v in r if v!=0]
    rows=[];labs=[]
    for (k,st,v) in rel_vectors(S,X):
        for j,e in enumerate(v):
            e=sp.expand(e)
            if e==0: continue
            rows.append([e.coeff(u) for u in unk]); labs.append((k,st,j,e))
    K=QQ.frac_field(h)
    At=DomainMatrix([[K.from_sympy(rows[r][c]) for r in range(len(rows))] for c in range(len(unk))],(len(unk),len(rows)),K)
    ph=sp.expand(phi(X))
    b=DomainMatrix([[K.from_sympy(ph.coeff(u))] for u in unk],(len(unk),1),K)
    R,piv=At.hstack(b).rref(); m=len(rows)
    assert m not in piv
    Rl=R.to_Matrix(); lam=[0]*m
    for r,pc in enumerate(piv): lam[pc]=sp.sympify(Rl[r,m])
    den=sp.factor(sp.lcm([sp.fraction(sp.together(l))[1] for l in lam]))
    lam=[sp.factor(sp.cancel(l*den)) for l in lam]
    assert sp.expand(sum(l*lab[3] for l,lab in zip(lam,labs))-den*ph)==0
    return den,[(lab,l) for lab,l in zip(labs,lam) if l!=0]
def lp(e):
    s=str(sp.expand(e)) if not isinstance(e,str) else e
    s=str(e).replace('**','^')
    return s
def vec(lst,f=str): return '![' + ', '.join(f(v) for v in lst) + ']'
def tables(S,tag):
    G=S['G']
    out=[]
    wd=lambda w: 'T∅' if not w else '·'.join(f'T{s}' for s in w)
    out.append(f"/-- Reduced words indexing the standard basis of `H_{S['n']}`: " + ', '.join(f"`{i}` ↦ `{wd(w)}`" for i,w in enumerate(S['word']))+". -/")
    out.append(f"def len{tag} : Fin {S['N']} → ℕ := {vec(S['LEN'])}")
    out.append(f"/-- `rs{tag} s i` indexes `w_i · s`. -/")
    out.append(f"def rs{tag} : Fin {G} → Fin {S['N']} → Fin {S['N']} := ![" + ', '.join(vec(r) for r in S['RS'])+"]")
    out.append(f"/-- `ls{tag} s i` indexes `s · w_i`. -/")
    out.append(f"def ls{tag} : Fin {G} → Fin {S['N']} → Fin {S['N']} := ![" + ', '.join(vec(r) for r in S['LS'])+"]")
    out.append(f"/-- `ur{tag} s i` : `ℓ(w_i s) > ℓ(w_i)`. -/")
    out.append(f"def ur{tag} : Fin {G} → Fin {S['N']} → Bool := ![" + ', '.join(vec(r,lambda b:'true' if b else 'false') for r in S['UR'])+"]")
    out.append(f"/-- `ul{tag} s i` : `ℓ(s w_i) > ℓ(w_i)`. -/")
    out.append(f"def ul{tag} : Fin {G} → Fin {S['N']} → Bool := ![" + ', '.join(vec(r,lambda b:'true' if b else 'false') for r in S['UL'])+"]")
    gen=[S['word'].index((s,)) for s in range(G)]
    out.append(f"/-- Index of the generator `T_s`. -/")
    out.append(f"def gen{tag} : Fin {G} → Fin {S['N']} := {vec(gen)}")
    return '\n'.join(out), gen
def L(e): return str(sp.factor(e)).replace('**','^')
def thm(S,tag,name,doc,maxlen,phi_lean,phi,extra_hyps):
    den,terms=cert(S,maxlen,phi)
    G,N=S['G'],S['N']
    lines=[f"/-- {doc} -/", f"theorem {name} (B : StdBasis R A {N} {G} h rs{tag} ls{tag} ur{tag} ul{tag})"]
    used_h=set(st for (lab,_) in terms for st in [lab[1]] if lab[0] in ('braid','far'))
    lines+=[hl for hl in extra_hyps if any((f"hbr{a}{b}" in hl or f"hfar{a}{b}" in hl) for (a,b) in used_h)]
    lines+=["    {D : A →ₗ[R] A} (hD : IsDer D) {x : Fin "+str(G)+" → Fin "+str(N)+" → R}",
            "    (hx : ∀ s, D (B.T s) = ∑ i, x s i • B.b i)"]
    need_z = maxlen is not None and any(S['LEN'][i]>maxlen for i in range(N))
    if need_z:
        lines.append(f"    (hz : ∀ s i, {maxlen} < len{tag} i → x s i = 0)")
    lines.append(f"    : ({L(den)}) * ({phi_lean}) = 0 := by")
    lines.append(f"  have hσR : ∀ s, Function.Involutive (rs{tag} s) := by unfold Function.Involutive; decide")
    lines.append(f"  have hσL : ∀ s, Function.Involutive (ls{tag} s) := by unfold Function.Involutive; decide")
    names=[]; used=set()
    for (lab,lam) in terms:
        k,st,j,_=lab
        nm=f"{k}_{'_'.join(map(str,st))}_{j}"
        if nm in used: continue
        used.add(nm)
        if k=='quad': lines.append(f"  have {nm} := quad_coords B hσR hσL hD hx {st[0]} {j}")
        if k=='braid': lines.append(f"  have {nm} := braid_coords B hσR hσL hD hx {st[0]} {st[1]} hbr{st[0]}{st[1]} {j}")
        if k=='far': lines.append(f"  have {nm} := far_coords B hσR hσL hD hx {st[0]} {st[1]} hfar{st[0]}{st[1]} {j}")
        names.append((nm,lam))
    zs=[]
    if need_z:
        for s in range(G):
            for i in range(N):
                if S['LEN'][i]>maxlen:
                    zs.append(f"z{s}_{i}")
                    lines.append(f"  have z{s}_{i} := hz {s} {i} (by decide)")
    simpset=f"mulCoord, rs{tag}, ls{tag}, ur{tag}, ul{tag}"+(", "+", ".join(zs) if zs else "")
    lines.append(f"  simp only [{simpset}, Fin.isValue, Matrix.cons_val, Bool.false_eq_true, ↓reduceIte, mul_zero, add_zero, zero_add, sub_zero] at {' '.join(n for n,_ in names)}")
    lc=' + '.join(f"({L(l)}) * {n}" for n,l in names)
    lines.append(f"  linear_combination {lc}")
    return '\n'.join(lines)
def phis(w):
    top=[i for i in range(N) if LEN[i]==1+w]
    coords=[(s,i) for s in range(G) for i in top]
    Y={c:sp.Symbol(f'y{c[0]}_{c[1]}') for c in coords}
    def mR(e,s): return {S['RS'][s][i]:c for i,c in e.items() if S['UR'][s][i]}
    def mL(e,s): return {S['LS'][s][i]:c for i,c in e.items() if S['UL'][s][i]}
    def add(*es):
        o={}
        for e in es:
            for k,c in e.items(): o[k]=o.get(k,0)+c
        return o
    neg=lambda e:{k:-c for k,c in e.items()}
    el=lambda s:{i:Y[(s,i)] for i in top}
    eqs=[add(mR(el(s),s),mL(el(s),s)) for s in range(G)]
    eqs+=[add(mR(mR(el(s),s+1),s),mR(mL(el(s+1),s),s),mL(mL(el(s),s+1),s),neg(mR(mR(el(s+1),s),s+1)),neg(mR(mL(el(s),s+1),s+1)),neg(mL(mL(el(s+1),s),s+1))) for s in range(G-1)]
    eqs+=[add(mR(el(a),b),mL(el(b),a),neg(mR(el(b),a)),neg(mL(el(a),b))) for a in range(G) for b in range(a+2,G)]
    ys=[Y[c] for c in coords]
    rows=[[sp.expand(v).coeff(y) for y in ys] for e in eqs for v in e.values() if sp.expand(v)!=0]
    Dsp=sp.Matrix(rows).nullspace() if rows else [sp.eye(len(ys))[:,k] for k in range(len(ys))]
    inner=[]
    for j in range(N):
        if LEN[j]!=w: continue
        # ad(T_j)(T_s) = T_j T_s - T_s T_j in nilCoxeter
        vec=[]
        for (s,i) in coords:
            a=1 if (S['UR'][s][j] and S['RS'][s][j]==i) else 0
            b=1 if (S['UL'][s][j] and S['LS'][s][j]==i) else 0
            vec.append(a-b)
        inner.append(sp.Matrix(vec))
    In=sp.Matrix.hstack(*inner)
    ann=In.T.nullspace(); Dm=sp.Matrix.hstack(*Dsp)
    chosen=[]
    for f in ann:
        cand=chosen+[f]
        if (sp.Matrix.hstack(*cand).T*Dm).rank()==len(cand): chosen=cand

    return [[(coords[k],f[k]) for k in range(len(coords)) if f[k]!=0] for f in chosen]

docs = {
 'len': lambda n,s: f"**Weight-0 (length) class, `n = {n}`, generator `T_{s}`.** A derivation `D` of `H_{n}` whose values on the generators stay in length `≤ 1` (the form of any lift of a weight-0 class of `E₁^{{*,1}}`) satisfies `(h² + 4) · c = 0`, where `c` is the `T_{s}`-coefficient of `D T_{s}`. The length derivation has `c = 1`, so over `ℚ(q)` it has no lift: `d₂ ≠ 0`.",
}
def build(n):
    global S, N, G, LEN
    S=setup(n); N,G,LEN=S['N'],S['G'],S['LEN']
    tab,gen=tables(S,str(n))
    if n==3:
        hyps=["    (hbr01 : B.T 0 * B.T 1 * B.T 0 = B.T 1 * B.T 0 * B.T 1)"]
    else:
        hyps=["    (hbr01 : B.T 0 * B.T 1 * B.T 0 = B.T 1 * B.T 0 * B.T 1)",
              "    (hbr12 : B.T 1 * B.T 2 * B.T 1 = B.T 2 * B.T 1 * B.T 2)",
              "    (hfar02 : B.T 0 * B.T 2 = B.T 2 * B.T 0)"]
    out=[f"/-! ## `n = {n}` -/", "", f"section H{n}", "", "variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h : R}", "", tab, ""]
    for s in range(G):
        g=gen[s]
        out.append(thm(S,str(n),f"h{n}_length_obstruction_{s}",docs['len'](n,s),1,f"x {s} {g}",lambda X,s=s,g=g:X[s][g],hyps)); out.append("")
    ws = [2] if n==3 else [4,5]
    for w in ws:
        fs=phis(w)
        for k,f in enumerate(fs):
            pl=' + '.join((f"{c} * " if c!=1 else "")+f"x {s} {i}" for (s,i),c in f)
            wds=', '.join(f"`D T_{s}` at `{'·'.join('T'+str(a) for a in S['word'][i])}`" for (s,i),c in f)
            doc=(f"**Weight −{w} class{'' if len(fs)==1 else ' '+str(k)}, `n = {n}`.** Let `φ(D)` be the sum of the coefficients ({wds}). "
                 f"`φ` vanishes on every inner derivation of the nil-Coxeter algebra `gr H_{n}` in weight −{w} and is nonzero on {'the' if len(fs)==1 else 'this'} class of "
                 f"`E₁^{{−{w},1}}`. Every derivation of `H_{n}` "+("" if 1+w>=max(LEN) else f"raising length by at most {w} on generators ")+
                 f"has `c(h) · φ(D) = 0`, so over `ℚ(q)` the class has no lift and is killed by a differential.")
            ml = None if 1+w>=max(LEN) else 1+w
            out.append(thm(S,str(n),f"h{n}_weight{w}_obstruction" + ("" if len(fs)==1 else f"_{k}"),doc,ml,pl,lambda X,f=f: sum(c*X[s][i] for (s,i),c in f),hyps)); out.append("")
    out.append(f"end H{n}"); out.append("")
    return '\n'.join(out)
def report():
    """Exact checks behind the Lean file: E1 degree-1 classes, functionals, certificate factors."""
    global S, N, G, LEN
    for n, ws in ((3, [0, 2]), (4, [0, 4, 5])):
        S = setup(n); N, G, LEN = S['N'], S['G'], S['LEN']
        for w in ws:
            if w == 0:
                gen = [S['word'].index((s,)) for s in range(G)]
                for s in range(G):
                    den, _ = cert(S, 1, lambda X, s=s: X[s][gen[s]])
                    print(f"n={n} weight 0 generator {s}: certificate factor {den}")
                continue
            for k, f in enumerate(phis(w)):
                ml = None if 1 + w >= max(LEN) else 1 + w
                den, terms = cert(S, ml, lambda X, f=f: sum(c * X[s][i] for (s, i), c in f))
                print(f"n={n} weight -{w} class {k}: functional {f}; certificate factor {den} ({len(terms)} terms, verified)")

if __name__ == "__main__":
    if len(sys.argv) == 4 and sys.argv[1] == "--emit-lean":
        HEADER = open(sys.argv[2]).read(); GENERIC = open(sys.argv[3]).read()
        body = build(3) + "\n" + build(4)
        print(HEADER + GENERIC + "\n" + body + "\nend QOU.BraidKnot.LengthSpectralSequence.H3H4\n")
    else:
        report()
