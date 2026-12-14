"""Weak vertex over the quadratic extension, G0-G6 (PREREGISTRATION-quadratic-extension.md). sympy exact; values at q0 are exact rationals, evaluated once."""
import json, pathlib
import sympy as sp
q, u, l = sp.symbols("q u ell", positive=True)
br = lambda n, x: sp.simplify((x**n - x**-n)/(x - 1/x))
h = q - 1/q
t = 3 - h**4*br(3, q)
T = 1/(1 - (1 - 1/q)**2)
eps = h*t/3
m_rw = br(2, q)*h/q**2
m_cl = br(4, q)/q**3
bar = lambda e: e.subs(q, 1/q)
cells = {}
cells["G0 wired"] = sp.simplify(eps*br(2, q)**2/m_rw*T)
m_odd = sp.simplify((m_cl - bar(m_cl))/2)
cells["G2 Galois-odd electron unit"] = sp.simplify(eps*br(2, q)**2/(-m_odd)*T)
cells["G3 Galois-symmetrised cell"] = sp.simplify((cells["G0 wired"] + bar(cells["G0 wired"]))/2)
# G4: eps with K = u^{+-1}, u = sqrt(q): jump (u - 1/u)
cells["G4 half weights in eps"] = sp.simplify((sp.sqrt(q) - 1/sp.sqrt(q))*t/3*br(2, q)**2/m_rw*T)
# G5: every q in eps, m_rw, framing a replaced by u = sqrt(q); t and T kept (they belong to the nucleon trace / tower)
uq = sp.sqrt(q)
hu = uq - 1/uq
cells["G5 half weights everywhere"] = sp.simplify(hu*t/3*br(2, uq)**2/(br(2, uq)*hu/uq**2)*T)
# G6: framing variable a = q^-1 instead of q^-2
cells["G6 framing a = q^-1"] = sp.simplify(eps*br(2, q)**2/(br(2, q)*h/q)*T)
out = {}
out["G1_eps_over_h_in_k"] = sp.simplify(bar(eps/h) - eps/h) == 0
out["G1_mrw_over_h"] = str(sp.factor(m_rw/h))
out["G1_mrw_over_h_bar_invariant"] = sp.simplify(bar(m_rw/h) - m_rw/h) == 0
out["G1_different_f'(q)=h"] = sp.simplify(2*q - br(2, q) - h) == 0
out["G2_m_odd"] = str(sp.factor(m_odd))
out["G2_m_odd_equals_-[4][3]h/2"] = sp.simplify(m_odd + br(4, q)*br(3, q)*h/2) == 0
q0 = sp.Rational("1.1099785827513808075916690956107688798744991218736"); me = sp.Rational("0.51099895069")
CMP = sp.Rational("1.29333205")
res = {}
for name, c in cells.items():
    lc = sp.series(sp.log(c.subs(q, sp.exp(l))), l, 0, 3).removeO()
    c1 = sp.limit(c, q, 1)
    val = c.subs(q, q0)*me   # exact rational; evaluated once below
    res[name] = {"classical_value": str(c1),
                 "ell_coeff": str(sp.nsimplify(sp.simplify(lc.coeff(l, 1)))),
                 "ell2_coeff": str(sp.nsimplify(sp.simplify(lc.coeff(l, 2)))),
                 "np_MeV_at_q0": str(sp.N(val, 10)),
                 "vs_CODATA_%_(comparison)": str(sp.N(100*(val/CMP - 1), 6))}
out["cells"] = res
pathlib.Path(__file__).with_name("result_quadratic_extension.json").write_text(json.dumps(out, indent=2, default=str) + "\n")
print(json.dumps(out, indent=2, default=str))
