import json
d={tuple(c['case']):c for c in json.load(open('/tmp/ijqk/lean_certs2.json'))}
nm={'eq':'Eq','A':'A','B':'B'}
L={'col0':{'eq':'s21 = s11','A':'q ^ 2 * s11 + s21 = 0','B':'q ^ 2 * s21 + s11 = 0'},
   'col1':{'eq':'s22 = s12','A':'q ^ 2 * s12 + s22 = 0','B':'q ^ 2 * s22 + s12 = 0'},
   'row':{'eq':'s12 = s11','A':'p ^ 2 * s11 + s12 = 0','B':'p ^ 2 * s12 + s11 = 0'}}
HYP={'p':'hp','q':'hq','(p^2-1)':'hp1','(q^2-1)':'hq1','(p^2+1)':'hp2','(q^2+1)':'hq2','(p^4+p^2+1)':'hp3','(q^4+q^2+1)':'hq3'}
SIMP="simp only [kmul, Fintype.sum_prod_type, Fin.sum_univ_two, diag4, conj4, conjV, conjV', sval] at"
import re
def isvar(e): return re.fullmatch(r's[12][12]',e) is not None
def eqn(var,expr): return f"{expr} = {var}" if isvar(expr) else f"{var} = {expr}"
def sgn(var,expr): return ""
def name(c): return 'case_'+'_'.join(nm[t] for t in c)
def prodterm(x): return x['prod'].replace('^',' ^ ')
def case_thm(c):
    x=d[c]
    out=[]
    big = True
    if big: out+=["set_option maxHeartbeats 0 in","set_option maxRecDepth 20000 in"]
    out.append(f"theorem {name(c)} {{q p s11 s12 s21 s22 : R}} (h4 : BraidFour q p s11 s12 s21 s22)")
    out.append(f"    (hc0 : {L['col0'][c[0]]}) (hc1 : {L['col1'][c[1]]}) (hr : {L['row'][c[2]]}) :")
    out.append(f"    ({x['const']} : R) * ({prodterm(x)}) * {x['base']} ^ 3 = 0 := by")
    for var,expr,h in x['steps']:
        out.append(f"  obtain rfl : {eqn(var,expr)} := by first | linear_combination {h} | linear_combination (-1 : R) * {h}")
    if x['rowsub']:
        var,expr=x['rowsub']; out.append(f"  obtain rfl : {eqn(var,expr)} := by first | linear_combination hr | linear_combination (-1 : R) * hr")
    for n,(ix,_) in enumerate(x['entries']):
        out.append(f"  have e{n} := h4 {ix}")
        out.append(f"  {SIMP} e{n}")
        out.append(f"  norm_num at e{n}")
    terms=[f"({m}) * e{n}" for n,(_,m) in enumerate(x['entries'])]
    if not x['rowsub']: terms.append(f"({x['rowcof']}) * hr")
    out.append("  linear_combination " + " + ".join(terms))
    return "\n".join(out)
def nonzero(x):
    fs=[f for f in x['prod'].split(' * ') if f!='1']
    t=None
    for f in fs:
        a,e=f.rsplit('^',1); h=f"pow_ne_zero {e} {HYP[a]}"
        t=h if t is None else f"mul_ne_zero ({t}) ({h})"
    return t
body=[]
cases=[]
for c0 in ['eq','A','B']:
  for c1 in ['eq','A','B']:
    for c2 in ['eq','A','B']:
      cases.append((c0,c1,c2))
for c in sorted(d): body.append(case_thm(c)+"\n")
main=["/-- **Product form.** On the blocks of `V^{⊗3} ⊗ W^{⊗3}`, an invertible crossing that is",
"diagonal in the eigenbasis of the first generators and satisfies the braid relation is a product",
"crossing: `s₁₁ s₂₂ = s₁₂ s₂₁`. Genericity: `p, q`, `q² - 1`, `p² - 1`, `q² + 1`, `p² + 1`,",
"`q⁴ + q² + 1`, `p⁴ + p² + 1` are nonzero. -/",
"theorem product_form [IsDomain R] {q p s11 s12 s21 s22 : R}",
"    (hq : q ≠ 0) (hp : p ≠ 0) (hq1 : q ^ 2 - 1 ≠ 0) (hp1 : p ^ 2 - 1 ≠ 0)",
"    (hq2 : q ^ 2 + 1 ≠ 0) (hp2 : p ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0)",
"    (hp3 : p ^ 4 + p ^ 2 + 1 ≠ 0)",
"    (h11 : s11 ≠ 0) (h12 : s12 ≠ 0) (h21 : s21 ≠ 0) (h22 : s22 ≠ 0)",
"    (hc0 : BraidTwo q s11 s21) (hc1 : BraidTwo q s12 s22) (hr : BraidTwo p s11 s12)",
"    (h4 : BraidFour q p s11 s12 s21 s22) : s11 * s22 = s12 * s21 := by",
"  rcases braidTwo_cases hc0 with a0 | a0 | a0 <;> rcases braidTwo_cases hc1 with a1 | a1 | a1 <;>",
"    rcases braidTwo_cases hr with a2 | a2 | a2"]
HB={'s11':'h11','s12':'h12','s21':'h21','s22':'h22'}
for c in cases:
    if c[0]==c[1]:
        if c[0]=='eq': main.append("  · linear_combination s11 * a1 - s12 * a0")
        elif c[0]=='A': main.append("  · linear_combination s11 * a1 - s12 * a0")
        else: main.append("  · linear_combination s22 * a0 - s21 * a1")
    else:
        x=d[c]
        nz=nonzero(x)
        cst_ne = "neg_ne_zero.2 one_ne_zero" if x['const']=='-1' else "one_ne_zero"
        main.append(f"  · exact absurd ({name(c)} h4 a0 a1 a2) (mul_ne_zero (mul_ne_zero {cst_ne} ({nz})) (pow_ne_zero 3 {HB[x['base']]}))")
print("\n".join(body)+"\n"+"\n".join(main))
