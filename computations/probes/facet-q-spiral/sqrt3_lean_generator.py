"""Generator of folio/quantum-observable-universe/lean/MathlibExt/Electrical/FacetSqrt3Flip.lean (issue #11170, bean qou-fvb0).
Exact sympy: writes each of the 18 sqrt3-flip weights with q = p^2, n = sqrt(p^4+p^2+1), m = sqrt((p^2+1)(p^4+1)),
checks it is r^-1 times a monomial, and emits the Lean ideal-membership certificate (division by the Groebner basis
{n^2 - (p^4+p^2+1), m^2 - (p^2+1)(p^4+1)}, leading terms coprime). The Lean file it writes is then checked by lean."""
import pathlib
import itertools, sympy as sp
p,n,m=sp.symbols('p n m',positive=True)
q=p**2
cond={(1,2):1,(0,3):1,(1,3):q,(0,2):q,(0,1):1/q,(2,3):1/q}
C=lambda i,j:cond[tuple(sorted((i,j)))]
faces=[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]
def cot_sin(f,v):
    o=[u for u in f if u!=v]; c=C(*o)
    t=c*p/n
    s={q:n/m, 1/q:n*p/m, 1:n/(q+1)}[c]
    return t,s
def contrib(f,g,v,w):  # cot of angle at H_g in triangle (v,H_f,H_g)
    tvf,svf=cot_sin(f,v); twf,swf=cot_sin(f,w); tvg,svg=cot_sin(g,v); twg,swg=cot_sin(g,w)
    return (twf*twg-1)/(twf+twg) + tvg*svg/(tvf*svf*swf*swg*(twf+twg))
Wd={}; P={}
for f,g in itertools.combinations(faces,2):
    sh=[v for v in f if v in g]
    if len(sh)!=2: continue
    v,w=sh
    twf=cot_sin(f,w)[0]; twg=cot_sin(g,w)[0]; tvf=cot_sin(f,v)[0]; tvg=cot_sin(g,v)[0]
    P[(f,g)]=((1-twf*twg)/(twf+twg)+(1-tvf*tvg)/(tvf+tvg))/2
    for a,b in [(v,w),(w,v)]:
        Wd.setdefault((a,f),[]).append((f,g,a,b))
        Wd.setdefault((a,g),[]).append((g,f,a,b))
rel=[n**2-(p**4+p**2+1), m**2-(p**2+1)*(p**4+1)]
def red(e):
    e=sp.together(e); N,D=sp.fraction(e); N=sp.expand(N)
    qs,rem=sp.reduced(N,rel,n,m,p,order='lex'); return N,D,qs,sp.expand(rem)
for k,lst in Wd.items():
    W=sum(contrib(*x) for x in lst)/2
    val=sp.simplify(sp.radsimp(W.subs(n,sp.sqrt(p**4+p**2+1)).subs(m,sp.sqrt((p**2+1)*(p**4+1)))*sp.sqrt(p**4+p**2+1)/p))
    print('leg',k,len(lst),sp.factor(val))
for k,e in P.items():
    print('P',k,sp.factor(sp.simplify((e*n/p).subs(n,sp.sqrt(p**4+p**2+1)))))

def L(e): 
    s=str(e).replace('**','^'); return s
def args(f,g,v,w):
    tvf,svf=cot_sin(f,v); twf,swf=cot_sin(f,w); tvg,svg=cot_sin(g,v); twg,swg=cot_sin(g,w)
    return [tvf,svf,twf,swf,tvg,svg,twg,swg]
out=[]
for k,lst in Wd.items():
    W=sum(contrib(*x) for x in lst)/2
    val=sp.factor(sp.simplify(sp.radsimp(W.subs(n,sp.sqrt(p**4+p**2+1)).subs(m,sp.sqrt((p**2+1)*(p**4+1)))*sp.sqrt(p**4+p**2+1)/p)))
    rhs=val*p/n
    N,D,qs,rem=red(W-rhs)
    assert rem==0,(k,rem)
    lhs=" + ".join("legCot "+" ".join("("+L(a)+")" for a in args(*x)) for x in lst)
    out.append(dict(k=k,lhs=f"({lhs}) / 2",rhs=L(rhs),N=L(N),D=L(sp.factor(D)),q0=L(qs[0]),q1=L(qs[1]),Nlen=len(str(N))))
for o in out: print(o['k'],o['Nlen'],o['D'][:200])
d=[{**o,'k':str(o['k'])} for o in out]

L=lambda e:str(e).replace('**','^')
hyps="(p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)\n    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1))"
nm=lambda k: k.replace('(','').replace(')','').replace(', ','_').replace(',','_')
s=[]
s.append('''import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q

Refine each facet of the chiral q-tetrahedron (side conductances `c₁₂ = c₀₃ = 1`, `c₁₃ = c₀₂ = q`,
`c₀₁ = c₂₃ = q⁻¹`) at its orthocentre `H_f` (the Kennelly q-barycentre) and flip the six old edges. The new
mesh has six centre–centre edges `H_f H_g` and twelve vertex–centre legs `v H_f`.

Every facet is the acute triangle whose angle opposite a side of conductance `c` has `cot = c / r`,
`r² = q + 1 + q⁻¹`, scaled to circumdiameter `1`. Write `q = p²`, `n = √(p⁴ + p² + 1)`,
`m = √((p² + 1)(p⁴ + 1))`; then `1 / r = p / n` and the three sines are `n / m`, `n p / m`, `n / (p² + 1)`.

**Input taken as classical, not formalised here.** In a triangle with circumdiameter `1`, `|v H| = cos V`, and the
segment `v H` makes the angle `π/2 − W` with the side `v w`. Unfolding the two facets on the hinge `v w`, the
triangle `(v, H_f, H_g)` therefore has apex angle `π − W_f − W_g` at `v`, whose cotangent is `apexCot`, and the
cotangent of its angle at `H_g` is `legCot`, written through cotangents `t` and sines `s` of the facet angles
(`cos = t · s`, valid because the facets are acute). A cotangent weight is half the sum of the two cotangents
opposite an edge.

**Statements.** Each of the eighteen weights equals `r⁻¹` times a positive monomial: the centre–centre edge
replacing an old edge of conductance `c` has weight `c / r`, and each leg has weight `1/r`, `q²/r` or `q⁻²/r`
(written with `p`). Hence every weight is positive for every `q > 0` (`all_weights_pos`): the flipped mesh is
intrinsically Delaunay (Bobenko–Springborn 2007, Prop. 17). Computation and 60-digit cross-check:
`computations/probes/facet-q-spiral/sqrt3_exact_weights.py`. Issue #11170, bean `qou-fvb0`.
-/

namespace MathlibExt.Electrical.FacetSqrt3Flip

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Cotangent of the angle at `v` of the flip triangle `(v, H_f, H_g)`: the apex angle is `π − W_f − W_g`. -/
def apexCot (twf twg : K) : K := (1 - twf * twg) / (twf + twg)

/-- Cotangent of the angle at `H_g` of the flip triangle `(v, H_f, H_g)`, from the facet cotangents `t` and sines
`s` of the angles at `v` and `w` in the facets `f` and `g`. -/
def legCot (tvf svf twf swf tvg svg twg swg : K) : K :=
  (twf * twg - 1) / (twf + twg) + tvg * svg / (tvf * svf * swf * swg * (twf + twg))
''')
def proof(N,D,q0,q1,lhs,rhs):
    return f'''  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : {N} = 0 := by
    linear_combination ({q0}) * hn2 + ({q1}) * hm2
  have e : {lhs} - {rhs} = ({N}) / ({D}) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e
'''
for o in d:
    s.append(f"/-- Leg weight of `v H_f`, (v, f) = {o['k']}. -/\ntheorem leg_{nm(o['k'])} {hyps} :\n    {o['lhs']} = {o['rhs']} := by\n"+proof(o['N'],o['D'],o['q0'],o['q1'],o['lhs'],o['rhs']))
cnames=[]
for (f,g),e in P.items():
    sh=[v for v in f if v in g]; v,w=sh
    twf=cot_sin(f,w)[0]; twg=cot_sin(g,w)[0]; tvf=cot_sin(f,v)[0]; tvg=cot_sin(g,v)[0]
    lhs=f"(apexCot ({L(twf)}) ({L(twg)}) + apexCot ({L(tvf)}) ({L(tvg)})) / 2"
    val=sp.factor(sp.simplify((e*n/p).subs(n,sp.sqrt(p**4+p**2+1))))
    rhs=val*p/n
    N,D,qs,rem=red(e-rhs); assert rem==0
    nmk=f"centre_{''.join(map(str,f))}_{''.join(map(str,g))}"
    s.append(f"/-- Centre–centre weight of `H_f H_g`, (f, g) = ({f}, {g}); it replaces the old edge {tuple(sorted(set(f)^set(g)))}. -/\ntheorem {nmk} {hyps} :\n    {lhs} = {L(rhs)} := by\n"+proof(L(N),L(sp.factor(D)),L(qs[0]),L(qs[1]),lhs,L(rhs)).replace("unfold legCot","unfold apexCot"))
s.append('''/-- Every weight of the flipped mesh is `r⁻¹` times a positive monomial, so all eighteen are positive for every
`q = p² > 0`: the five values that occur are `p / n`, `p³ / n`, `1 / (p n)`, `p⁵ / n` and `1 / (p³ n)`. -/
theorem all_weights_pos (p n : K) (hp : 0 < p) (hn : 0 < n) :
    0 < p / n ∧ 0 < p ^ 3 / n ∧ 0 < 1 / (n * p) ∧ 0 < p ^ 5 / n ∧ 0 < 1 / (n * p ^ 3) := by
  exact ⟨div_pos hp hn, div_pos (pow_pos hp 3) hn, one_div_pos.mpr (mul_pos hn hp),
    div_pos (pow_pos hp 5) hn, one_div_pos.mpr (mul_pos hn (pow_pos hp 3))⟩

end MathlibExt.Electrical.FacetSqrt3Flip
''')
open(pathlib.Path(__file__).resolve().parents[3]/'folio/quantum-observable-universe/lean/MathlibExt/Electrical/FacetSqrt3Flip.lean','w').write("\n".join(s))
