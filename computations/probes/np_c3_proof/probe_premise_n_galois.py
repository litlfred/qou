"""Premise N tower factor through the Galois pairing, N1-N3 (PREREGISTRATION-premise-n-galois.md, commit d528c04f6).
Exact sympy in Q(q); values at the proton pin are exact rationals evaluated once; CODATA comparison only."""
import json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q; two = q + 1/q
bar = lambda e: sp.simplify(e.subs(q, 1/q))
zero = lambda e: sp.simplify(e) == 0
hb = 1 - 1/q
T = 1/(1 - hb**2)
out = {"T_factored": str(sp.factor(T))}
out["N1_exponents_a_with_q^a_T_bar_even"] = [a for a in range(-6, 7) if zero(bar(q**a*T) - q**a*T)]
out["N1_holds_(no_such_a)"] = out["N1_exponents_a_with_q^a_T_bar_even"] == []
out["N2_hbar^2=q^-1([2]-2)"] = zero(hb**2 - (two - 2)/q)
out["N2_[2]-2_bar_even"] = zero(bar(two - 2) - (two - 2))
r = sp.symbols("r", positive=True)
out["N2_[2]-2=(r-1/r)^2_at_q=r^2"] = zero((two - 2).subs(q, r**2) - (r - 1/r)**2)
Tsym = 1/(3 - two)
out["N3_Tsym=sum([2]-2)^k_closed_form"] = str(sp.factor(Tsym))
out["N3_Tsym_classical"] = str(sp.limit(Tsym, q, 1))
out["N3_Tsym_bar_even"] = zero(bar(Tsym) - Tsym)
t = 3 - h**4*(q**2 + 1 + q**-2)
q0 = sp.Rational("1.1099785827513808075916690956107688798744991218736"); me = sp.Rational("0.51099895069")
CMP = sp.Rational("1.29333205")
for name, F in [("cell_with_T_(production)", T), ("cell_with_Tsym_(exploratory, not adopted)", Tsym)]:
    v = (two*q**2*(t/3)*F).subs(q, q0)*me
    out[name] = {"np_MeV_at_q0": str(sp.N(v, 10)), "vs_CODATA_%_(comparison)": str(sp.N(100*(v/CMP - 1), 6))}
pathlib.Path(__file__).with_name("result_premise_n_galois.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
