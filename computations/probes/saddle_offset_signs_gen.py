#!/usr/bin/env python3
"""Generate the Lean sign certificates of the 5_2 offset at the two cut ends (bean qou-sdx1).

Exact rational arithmetic only (fractions.Fraction; no float). For q_lo = 893108e-7 and
q_hi = 893109e-7 it computes the first nineteen summands of the twelve E-values and the six
summands of the twelve towers that enter the offset, rounds each to the 1e-40 grid, and writes
`QOU/MassTheory/FiveTwoOffset/Signs.lean`, whose norm_num proofs re-check every number.
Nothing here is trusted: a wrong centre makes the Lean file fail to compile.

    python3 computations/probes/saddle_offset_signs_gen.py [out.lean]

Preregistration: docs/audits/2026-12-07-sdx1-offset-enclosure-prereg.md.
"""
from fractions import Fraction as Fr
from math import comb
import sys
G=10**40
def rnd(x): return Fr(round(x*G),G)
def poch(q,n):
    p=Fr(1)
    for i in range(n): p*=1-q**(i+1)
    return p
def eterm(l,n,s,q): return Fr(s+1)**(l-1)*q**((s+1)*(n+1))/(1-q**(s+1))
def pk(k,b,e1,e2,c):
    if k==0: return Fr(1)
    if k==1: return b-3*e1
    return (b-3*e1)**2-3*e2-c
def run(q):
    eC={(l,n):rnd(sum(eterm(l,n,s,q) for s in range(19))) for l in (1,2) for n in range(6)}
    E=lambda l,n: eC[(l,n)]
    cp=Fr(1,6)-4*E(2,0); cm=Fr(1,12)-2*E(2,0)
    def tP(k,j,n): return q**(n*(n+j))/poch(q,n)**3*pk(k,2*n+j,E(1,n),E(2,n),cp)
    def tM(k,j,n): return (-1)**n*q**(comb(n,2)+j*n)/poch(q,n)**3*pk(k,Fr(n)+j-Fr(1,2),E(1,n),E(2,n),cm)
    hp={(k,j):rnd(sum(tP(k,j,n) for n in range(6))) for k in range(3) for j in (1,2)}
    hm={(k,j):rnd(sum(tM(k,j,n) for n in range(6))) for k in range(3) for j in (1,2)}
    a=lambda k,j:hp[(k,j)]; b=lambda k,j:hm[(k,j)]
    o=(b(2,1)*(a(0,1)+a(0,2))+2*b(1,1)*(a(1,1)+a(1,2))+b(0,1)*(a(2,1)+a(2,2)))/2 \
      -(3*(a(2,1)*b(0,2)+2*a(1,1)*b(1,2)+a(0,1)*b(2,2))-(a(2,2)*b(0,2)+2*a(1,2)*b(1,2)+a(0,2)*b(2,2)))/2
    M=max(abs(v) for v in list(hp.values())+list(hm.values()))
    return eC,hp,hm,o,M

def lit(x):
    assert x.denominator in (1,G) or G% x.denominator==0
    N=x*G; assert N.denominator==1; N=N.numerator
    return f"({N} / 10 ^ 40 : F)" if N>=0 else f"(-{-N} / 10 ^ 40 : F)"
def emit(tag,qn,sign):
    q=Fr(qn,10**7)
    eC,hp,hm,o,M=run(q)
    Q=f"({qn} / 10 ^ 7 : F)"
    out=[]
    out.append(f"/-- Centres of the `E`-values at `q = {qn}·10⁻⁷`. -/\ndef e{tag} : ℕ → ℕ → F")
    for (l,n),v in eC.items(): out.append(f"  | {l}, {n} => {lit(v)}")
    out.append("  | _, _ => 0\n")
    for nm,d in (("P",hp),("M",hm)):
        out.append(f"/-- Centres of the six-summand `H{'⁺' if nm=='P' else '⁻'}` sums at `q = {qn}·10⁻⁷`. -/\ndef h{nm}{tag} : ℕ → ℕ → F")
        for (k,j),v in d.items(): out.append(f"  | {k}, {j} => {lit(v)}")
        out.append("  | _, _ => 0\n")
    for (l,n) in eC:
        out.append(f"""theorem e{tag}_{l}_{n} :
    Ball (∑ s ∈ Finset.range 19, eTerm {l} {n} s {Q}) (e{tag} {l} {n}) (1 / 10 ^ 40) := by
  simp only [Ball, e{tag}, eTerm, Finset.sum_range_succ, Finset.sum_range_zero]
  rw [abs_le]; constructor <;> norm_num
""")
    for nm,d in (("P",hp),("M",hm)):
        extra = "expP" if nm=="P" else "expM, Nat.choose"
        cs = "cPlus" if nm=="P" else "cMinus"
        for (k,j) in d:
            ee = "" if k==0 else f"e{tag}, "
            cc = f"{cs}, " if k==2 else ""
            out.append(f"""theorem h{nm}{tag}_{k}_{j} :
    Ball (∑ n ∈ Finset.range 6, term{nm} e{tag} {Q} {k} {j} n) (h{nm}{tag} {k} {j}) (1 / 10 ^ 40) := by
  simp only [Ball, h{nm}{tag}, term{nm}, {ee}pk, {extra}, {cc}poch, Finset.sum_range_succ,
    Finset.sum_range_zero, Finset.prod_range_succ, Finset.prod_range_zero]
  rw [abs_le]; constructor <;> norm_num
""")
    return "\n".join(out), o, M

def assemble(tag,qn,positive):
    Q=f"({qn} / 10 ^ 7 : F)"
    body,o,M=emit(tag,qn,positive)
    D="25 / 18 * (1 / 5) ^ 20"
    d=f"({D} + 1 / 10 ^ 40)"
    eps=f"(1 / 10 ^ 12 + (500 * {d} + 1 / 10 ^ 40))"
    def ex(pfx,l): return ", ".join(f"{pfx}_{l}_{n}" for n in range(6))
    kj=", ".join(f"h{{nm}}{tag}_{k}_{j}" for k in range(3) for j in (1,2))
    s=body+f"""
theorem eNear{tag} {{E : ℕ → ℕ → F}} (hE : EBounds E)
    (hEb : ∀ l n, 1 ≤ l → l ≤ 2 → n < 6 →
      Ball (E l n) (∑ s ∈ Finset.range 19, eTerm l n s {Q}) ({D})) :
    ENear E e{tag} {d} where
  d1 n hn := by
    have g : Ball (∑ s ∈ Finset.range 19, eTerm 1 n s {Q}) (e{tag} 1 n) (1 / 10 ^ 40) := by
      interval_cases n
      exacts [{ex('e'+tag,1)}]
    exact ball_trans (hEb 1 n le_rfl (by norm_num) hn) g
  d2 n hn := by
    have g : Ball (∑ s ∈ Finset.range 19, eTerm 2 n s {Q}) (e{tag} 2 n) (1 / 10 ^ 40) := by
      interval_cases n
      exacts [{ex('e'+tag,2)}]
    exact ball_trans (hEb 2 n (by norm_num) le_rfl hn) g
  b1 n _ := hE.e1 n
  c1 n hn := by
    interval_cases n <;> simp only [e{tag}] <;> rw [abs_le] <;> constructor <;> norm_num
"""
    for nm in ("P","M"):
        s+=f"""
theorem h{nm}{tag}_ball : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 →
    Ball (∑ n ∈ Finset.range 6, term{nm} e{tag} {Q} k j n) (h{nm}{tag} k j) (1 / 10 ^ 40) := by
  intro k j hk h1 h2
  interval_cases k <;> interval_cases j
  exacts [{kj.format(nm=nm)}]

theorem h{nm}{tag}_le : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |h{nm}{tag} k j| ≤ (3 : F) := by
  intro k j hk h1 h2
  interval_cases k <;> interval_cases j <;> simp only [h{nm}{tag}] <;> rw [abs_le] <;>
    constructor <;> norm_num
"""
    nm2 = "offset_pos_lo" if positive else "offset_neg_hi"
    concl = "0 < offsetFormula hp hm" if positive else "offsetFormula hp hm < 0"
    hc = (f"12 * (2 * 3 * {eps} + {eps} * {eps}) < offsetFormula (F := F) hP{tag} hM{tag}" if positive
          else f"offsetFormula (F := F) hP{tag} hM{tag} + 12 * (2 * 3 * {eps} + {eps} * {eps}) < 0")
    s+=f"""
/-- **The offset {'is positive' if positive else 'is negative'} at `q = {qn}·10⁻⁷`**, for any `E`-values and tower values
within the stated distances of their partial sums. -/
theorem {nm2} {{E : ℕ → ℕ → F}} (hE : EBounds E)
    (hEb : ∀ l n, 1 ≤ l → l ≤ 2 → n < 6 →
      Ball (E l n) (∑ s ∈ Finset.range 19, eTerm l n s {Q}) ({D}))
    {{hp hm : ℕ → ℕ → F}}
    (hpb : ∀ k j, k ≤ 2 → j ≤ 2 →
      Ball (hp k j) (∑ n ∈ Finset.range 6, termP E {Q} k j n) (1 / 10 ^ 12))
    (hmb : ∀ k j, k ≤ 2 → j ≤ 2 →
      Ball (hm k j) (∑ n ∈ Finset.range 6, termM E {Q} k j n) (1 / 10 ^ 12)) :
    {concl} := by
  have hN := eNear{tag} hE hEb
  have h0 : (0 : F) ≤ {Q} := by norm_num
  have h1 : {Q} ≤ 1 / 10 := by norm_num
  have hpa : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |hp k j - hP{tag} k j| ≤ {eps} :=
    fun k j hk h1' h2 => ball_trans (hpb k j hk h2)
      (ball_trans (sumP_lip hN h0 h1 hk h2) (hP{tag}_ball k j hk h1' h2))
  have hma : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |hm k j - hM{tag} k j| ≤ {eps} :=
    fun k j hk h1' h2 => ball_trans (hmb k j hk h2)
      (ball_trans (sumM_lip hN h0 h1 hk h2) (hM{tag}_ball k j hk h1' h2))
  have hL := abs_le.mp (offset_lip hP{tag}_le hM{tag}_le hpa hma)
  have hc : {hc} := by
    simp only [offsetFormula, hP{tag}, hM{tag}]; norm_num
  linarith [hL.1, hL.2]
"""
    return s
HEADER='''import QOU.MassTheory.FiveTwoOffset.Perturb

/-!
# The sign of the 5₂ offset at the two ends of its cut (bean qou-sdx1)

Generated by `computations/probes/saddle_offset_signs_gen.py`; do not edit by hand.

At `q_lo = 893108·10⁻⁷` the offset `o = c⁺ − c⁻` is positive (`offset_pos_lo`), and at
`q_hi = 893109·10⁻⁷` it is negative (`offset_neg_hi`), for every choice of `E`-values within
`(25/18)(1/5)²⁰` of their first nineteen summands and tower values within `10⁻¹²` of their
first six summands. Those are exactly the tails that the archimedean step
`FiveTwoOffset.ESum.eSum_facts` and `FiveTwoOffset.Tower.tower_facts` prove, so the
Transcendental file needs only to feed them in.

The proof is exact rational arithmetic (`norm_num`), over any ordered field: centres on the
`10⁻⁴⁰` grid for the twelve `E`-values and the twelve tower sums that enter `o`, the perturbation
bounds of `FiveTwoOffset.Perturb`, and the offset at the centres. Margins: `o(q_lo) ≈ +2.05·10⁻⁷`,
`o(q_hi) ≈ −1.09·10⁻⁶`, against a perturbation bound below `6·10⁻¹⁰`.
-/

namespace QOU.Mass.FiveTwoOffset

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

'''
OUT = "folio/quantum-observable-universe/lean/QOU/MassTheory/FiveTwoOffset/Signs.lean"
if __name__=="__main__":
    path = sys.argv[1] if len(sys.argv)>1 else OUT
    s=HEADER+assemble("Lo",893108,True)+"\n"+assemble("Hi",893109,False)+"\nend QOU.Mass.FiveTwoOffset\n"
    open(path,'w').write(s)
