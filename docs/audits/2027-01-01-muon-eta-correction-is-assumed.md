# The eta correction does not close the muon gap

**Update, 1 January 2027, 20:09Z.** The factor is [not a separate choice](2027-01-01-muon-eta-factor-is-not-a-choice.md), and the owner took its row off the scorecard.

1 January 2027. Scope: whether the correction that made the scorecard show the muon gap as closed is derived. It covers PR 21759, PR 21768 and the audit of 2026-12-31. Nothing here changes the Lean or q₀.

## The test, written before it was run

The correction counts as derived only if all four hold. Its distance from the measured mass decides nothing.

1. It equals the exact function it is said to come from, or a stated rule removes the difference for every q.
2. The same factor is treated the same way wherever it occurs, or a premise of the paper says why not.
3. It fits the proved derivation of 1/ħ² (PR 19809).
4. Its form was not chosen by its size.

**Result.** The correction that `ACCURACY.md` used for its muon headline from 31 December 2026 fails all four conditions for being derived. It is an added assumption. The gap of 211.2 ppb (9.5 standard deviations) in the plain law is still open.

The plain law is m_μ/m_e = V/ħ², with V = Vol(4₁), ħ = 1 − p, p = 1/q. The corrected law divides it by 1 + E, with E = √(2ħ/(π√3)) · η(p). At the proton pin E = 210.793 ppb.

| Condition | Outcome |
|---|---|
| 1. It equals the function it is said to come from | Fails. The source is η(p) times the figure-eight q-series. That product changes sign again and again as q varies: divided by E it is +0.917 at q = 1.08, −0.733 at 1.09, −0.935 at 1.095, +0.793 at 1.105, −1.025 at 1.13. The cosine that does this was dropped, with no rule that removes it. At the pin the cosine happens to be 0.984, so there the loss hardly shows. |
| 2. The same factor is treated the same way everywhere | Fails. V/ħ² is also in the proton law. Only the muon's copy is divided by 1 + E. I found no stated reason in the audits I read. Dividing both moves the pin by −10.1 ppb, leaves 184.2 ppb of the muon gap, and moves 1/α by −69.1 ppb. |
| 3. It fits the proved derivation of 1/ħ² | Fails. That derivation (PR 19809) adds masses over words, with weight p per letter, so the mass is V m_e times a whole-number power series in p. E behaves like 0.606 · p^(1/24) as p → 0, so the corrected mass is not a power series in p at all. |
| 4. The form was not chosen by its size | Fails. The Dec 25 audit keeps the envelope √(4/√3) · exp(−π²/(6 ln q)) because it is the "only surviving scale" near 211 ppb (it gives 216.3). PR 21759 on Dec 30 then multiplies by √(ħ/ln q), which gives 210.8, and lists it beside other variants with their distances from the measurement. |

**What the Lean proves.** `screened_muonLeptonRelation_of_eta_dressing` takes the corrected law as its hypothesis, for an arbitrary E. So it is correct, but it does not derive the correction. `MuonKoszulEtaDressingPremise` has no instance. The audit of Dec 31 says this too, in its point 3, while its table says "CLOSED".

**What this does not show.** It does not show that every correction of this kind is impossible. It would be derived if someone found a mass rule that gives η(p) and the figure-eight series together, explains the lost cosine, and says what happens to the proton. Such a rule must give up the additive mass.

**Precision note.** The script below uses a short version of the 1/α formula that gives 137.035999127, against 137.0359991737 in the repository. Only its shift is used here. The repository's own figure (+79.47 ppb for a shift of the proton offset) gives the same slope, so the −69 ppb stands.

## Literature

- K. Hikami, "Generalized volume conjecture and the A-polynomials: the Neumann–Zagier potential function as a classical limit of the partition function", J. Geom. Phys. 57 (2007) 1895–1940, doi:10.1016/j.geomphys.2007.03.008, arXiv:math/0604094.
- S. Garoufalidis, D. Zagier, "Knots, perturbative series and quantum modularity", SIGMA 20 (2024) 055, arXiv:2111.06645. They study the two q-series of the figure-eight knot and their asymptotics, where both conjugate saddles contribute and give the oscillation.
- J. E. Andersen, R. Kashaev, "A TQFT from quantum Teichmüller theory", Comm. Math. Phys. 330 (2014) 887–934, arXiv:1109.6295.

Cited for the objects only. None of them gives a mass rule.

## Recompute

```python
from mpmath import mp,mpf,pi,sqrt,log,exp,cos,findroot,clsin,qp,nsum,inf,fprod,diff
mp.dps=40
V=2*clsin(2,pi/3); MP=mpf('1836.152673426'); 
h=lambda q:1-1/q
def qn(n,q): return (q**n-q**-n)/(q-1/q)
def eta(p): return p**(mpf(1)/24)*qp(p,p,2000)
def E(q): return sqrt(2*h(q)/(pi*sqrt(3)))*eta(1/q)
def G0(p):
    s=mpf(0);t=mpf(1);n=0
    while abs(t)>mpf(10)**-45 or n<20:
        s+=t;n+=1;t=-t*p**n/(1-p**n)**2
        if n>4000: break
    return s
FB=lambda q:(-q**16+2*q**14+5*q**10+5*q**6+2*q**2-1)/(q**12+q**10)
C=mpf('206.76828270'); ppb=lambda x:mp.nstr(x*1e9,8)
law=lambda q:2*V*FB(q)/h(q)**2-12
q0=findroot(lambda q:law(q)-MP,mpf('1.10998'))
H=lambda q:(q+1/q)/(8*pi)
def alinv(q):
    a=mpf(1)/137
    for _ in range(60): a=1/(q*qn(9,q)*qn(10,q)+2/(3*pi)+a*H(q)*(1-(q-1/q)**2*a))
    return 1/a
print("q0",mp.nstr(q0,14),"bare gap ppb",ppb(V/h(q0)**2/C-1),"E ppb",ppb(E(q0)), "1/alpha",mp.nstr(alinv(q0),13))
print("\nTest 1: exact product eta*G0 against the envelope E, as q varies")
for q in [mpf('1.08'),mpf('1.09'),mpf('1.095'),mpf('1.1'),mpf('1.105'),q0,mpf('1.115'),mpf('1.13'),mpf('1.2'),mpf('1.5'),mpf(2)]:
    ex=eta(1/q)*G0(1/q); print(mp.nstr(q,8),"exact/envelope",mp.nstr(ex/E(q),7)," cos(V/ln q - pi/4)",mp.nstr(cos(V/log(q)-pi/4),7))
print("\nTest 2: dress the V/hbar^2 factor in BOTH laws")
law2=lambda q:2*V*FB(q)/h(q)**2/(1+E(q))-12
q1=findroot(lambda q:law2(q)-MP,q0)
print("shift of q0, ppb",ppb(q1/q0-1)," muon gap left, ppb",ppb(V/h(q1)**2/(1+E(q1))/C-1)," 1/alpha shift, ppb",ppb(alinv(q1)/alinv(q0)-1))
print("\nTest 3: behaviour as p -> 0")
for k in (2,4,8,16,24):
    p=mpf(10)**-k; q=1/p; print("p=1e-%d"%k,"E=",mp.nstr(E(q),8)," E/p^(1/24)=",mp.nstr(E(q)/p**(mpf(1)/24),8)," mass/(V)=",mp.nstr(1/h(q)**2/(1+E(q)),10)," additive",mp.nstr(1/h(q)**2,10))
print("sqrt(2/(pi sqrt3)) =",mp.nstr(sqrt(2/(pi*sqrt(3))),8))
```
