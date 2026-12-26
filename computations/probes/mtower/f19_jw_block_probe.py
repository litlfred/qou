"""PREREGISTERED 2026-12-03, written before running. Question (target-free):
do the canonical NON-monomial idempotents of TL_n, at the convention-D Markov
trace (the Jones point, tau(P-) = 1/[2]^2), carry a POSITIVE connected term
beyond monomial face counting?

Setup.  TL_n at generic q has blocks indexed by the number j of through-strands
(j = n, n-2, ...). Block j has dimension d_j (ballot number) and Markov weight
[j+1]/[2]^n per state (repo: tau(P_k) = [k+1]/[2]^k; normalisation checked:
sum_j d_j [j+1] = [2]^n). The central idempotent z_j has
    tau(z_j) = d_j [j+1] / [2]^n.
A state in block j carries (n-j)/2 cups, i.e. (n-j)/2 face projectors.
Monomial baseline (Jones multiplicativity, proved exactly at n=3 in
face_glue_probe): E_mono = (n-j)/2 * 2 ln[2] = (n-j) ln[2].
Connected excess of z_j:  Delta(z_j) = -ln tau(z_j) - E_mono = ln([2]^j / ([j+1] d_j)).

Expectations, recorded before running:
 E1  Delta(z_0) = -ln d_0 = -ln Catalan(n/2) < 0 for n >= 4: the fully glued
     (cup-saturated) block is SUB-additive; the pairing multiplicity costs energy.
 E2  Delta(z_n) = ln([2]^n/[n+1]) > 0, but z_n = JW_n has ZERO cups: it is the
     un-glued projector, so its excess is not a gluing term.
 E3  So no central idempotent gives a positive connected GLUING term; the
     escape from the cap of 6 is closed for central idempotents, scope (a).
     Non-central, non-monomial elements stay untested.
Sign caveat: E = -ln tau is energy in the cal1 log chart up to the unit
m_e/(-ln tau_e) > 0; whether it is binding or mass is not settled here.
No empirical input is used.
"""
import sympy as sp, mpmath as mp, sys
import pathlib; sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2]))
from _li_2_q_util import load_q_50dps
q = sp.symbols('q', positive=True)
def qi(n): return sp.simplify((q**n - q**-n)/(q - 1/q))
def ballot(n, j): return sp.binomial(n, (n-j)//2) - (sp.binomial(n, (n-j)//2 - 1) if (n-j)//2 >= 1 else 0)
with mp.workdps(max(50, mp.mp.dps)):
    Q, _, _ = load_q_50dps()
    ev = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(Q), 50)), 50)))
    L2 = mp.log(ev(qi(2)))
    tau_e = Q**3 * (1 - 2*ev(q**2/(q**2+1)**2))
    unit = mp.mpf('0.51099895069') / (-mp.log(tau_e))   # CAL-1 only
    print(f"ln[2] = {mp.nstr(L2,15)}  cal1 unit = {mp.nstr(unit,12)} MeV/nat")
    for n in range(2, 11):
        js = [j for j in range(n % 2, n+1, 2)]
        norm = sp.simplify(sum(ballot(n, j)*qi(j+1) for j in js) - qi(2)**n)
        row = []
        for j in js:
            d = ballot(n, j)
            delta = mp.log(ev(qi(2))**j / (ev(qi(j+1)) * d))
            row.append(f"j={j}:d={d},cups={(n-j)//2},Delta={mp.nstr(delta,6)}({mp.nstr(delta*unit,4)}MeV)")
        print(f"n={n} norm-check={norm} | " + " ; ".join(row))
