"""Writes OneFactorExchange.lean from head.lean and body.lean. Run fourth; head.lean is the module header."""
import sympy as sp, pickle
q=sp.symbols('q')
cases=pickle.load(open('cases.pkl','rb'))
body=open('body.lean').read()
ops=pickle.load(open('ops.pkl','rb'))
hn={'bAAS':'a','bASA':'b','bSAA':'c','bSSS':'d'}
blk={'p1':'hp1','p2':'hp2','p3':'hp3','p4':'hp4'}
calls=[]
for (nm,cx,cy),(x,y,i,j,m1,m2,A,Bq,R2,c,fl) in cases.items():
    k=dict(fl).get(q-1,0)
    extra=" (h1 := h1)" if k else ""
    calls.append(f"exact ({nm}_{cx}_{cy} (hq := hq) (h2 := h2) (h3 := h3){extra} (h := {blk[nm]}) (hx := {hn[str(x)]}) (hy := {hn[str(y)]})).elim")
def braid(nm,vs):
    return f"comp (comp ({nm}One q {vs}) ({nm}Two q {vs})) ({nm}One q {vs}) = comp (comp ({nm}Two q {vs}) ({nm}One q {vs})) ({nm}Two q {vs})"
V={'b1':'bAAS','b2':'bASA','b3':'bSAA','b4':'bSSS','p1':'bAAS bASA','p2':'bAAS bSAA','p3':'bASA bSAA','p4':'bSAA bSSS'}
hyps="\n".join(f"    (h{n} : {braid(n,V[n])})" for n in ['b1','b2','b3','b4','p1','p2','p3','p4'])
alts="\n".join("    | "+c for c in calls)
final=f'''
theorem tri {{q v : R}} [IsDomain R] (h2 : q ^ 2 + 1 ≠ 0)
    (h : (v - 1) * (v + q ^ 2) * (q ^ 2 * v + 1) * (q ^ 2 + 1) ^ 7 = 0) :
    v - 1 = 0 ∨ v + q ^ 2 = 0 ∨ q ^ 2 * v + 1 = 0 := by
  rcases mul_eq_zero.1 h with h | h
  · rcases mul_eq_zero.1 h with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  · exact absurd h (pow_ne_zero _ h2)

/-- **Only the scalar.** Three labels, colour and isospin of ratio `q²` and spin of ratio `q⁻²`. An exchange that acts by
`1` on every sector antisymmetric as a whole, and by any numbers `bSSS, bAAS, bASA, bSAA` on the four symmetric
sectors, satisfies the braid relation on these eight blocks only if all four numbers are `1`, so only if it is the
identity. The hypotheses hold for every real `q > 0` with `q ≠ 1`. -/
theorem only_scalar [IsDomain R] {{q bSSS bAAS bASA bSAA : R}} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
{hyps} :
    bSSS = 1 ∧ bAAS = 1 ∧ bASA = 1 ∧ bSAA = 1 := by
  rcases tri h2 (b1_values hb1) with a | a | a <;>
  rcases tri h2 (b2_values hb2) with b | b | b <;>
  rcases tri h2 (b3_values hb3) with c | c | c <;>
  rcases tri h2 (b4_values hb4) with d | d | d
  all_goals first
    | exact ⟨by linear_combination d, by linear_combination a, by linear_combination b, by linear_combination c⟩
{alts}
'''
head=open('head.lean.txt').read()
open('OneFactorExchange.lean','w').write(head+body+final+"\nend QOU.Nuclear.OneFactorExchange\n")
