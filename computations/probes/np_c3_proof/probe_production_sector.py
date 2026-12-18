"""Sector-resolved production identity, Q1-Q4 (PREREGISTRATION-production-sector.md, commit 2dd5e94c7).
Exact sympy for the algebra. Every value at the proton pin is one closed form in q0 (an exact
rational) and Vol(4_1) = 2 Cl2(pi/3) = 2 Im Li2(e^{i pi/3}), evaluated once at the end with sympy.
No working-precision setting, no float arithmetic. CODATA only in the comparison column."""
import itertools, json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q
two = q + 1/q
R = sp.zeros(4, 4); ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h
s0 = sp.kronecker_product(R, sp.eye(2)); s1 = sp.kronecker_product(sp.eye(2), R)
V3 = sp.simplify((s0*s1.inv())**3)
st = list(itertools.product([0, 1], repeat=3))
Kw = [sp.Mul(*[(q if a else 1/q) for a in s]) for s in st]
Tr = [sp.simplify(sum(Kw[i]*V3[i, i] for i, s in enumerate(st) if sum(s) == k)) for k in range(4)]
dims = [1, 3, 3, 1]
mhat = [sp.simplify(Tr[k]/dims[k]) for k in range(4)]
whole = sp.simplify(sum(Tr)/two**3)
br = lambda n: (q**n - q**-n)/(q - 1/q)
fac3 = sp.simplify(br(1)*br(2)*br(3))

q0 = sp.Rational("1.1099785827513808075916690956107688798744991218736")   # proton pin, exact rational
witness_trM = sp.Rational("0.9985621638367872659512131")
me = sp.Rational("0.51099895069")             # MeV, comparison only
codata_dnp = sp.Rational("1.29333205")       # MeV, comparison only
vol = 2*sp.im(sp.polylog(2, sp.exp(sp.I*sp.pi/3)))   # Vol(4_1) = 2 Cl2(pi/3), closed form
hb = 1 - 1/q0
at = lambda e: e.subs(q, q0)                  # exact substitution: an element of Q
show = lambda e, n: str(sp.N(e, n))           # the single evaluation, at the end

out = {}
# Q1
trM_q0 = at(whole)
out["Q1_share_trace_at_q0"] = show(trM_q0, 25)
out["Q1_matches_witness"] = bool(abs(sp.Abs(trM_q0) - witness_trM) < sp.Rational(1, 10**24))
# Q2
F = lambda x: x*at(fac3)/q0**3
m_s = lambda x: 2*((vol/hb**2)*F(sp.Abs(x)) - 6)
mu, md = at(mhat[1]), at(mhat[2])
d_q2 = (m_s(md) - m_s(mu))*me
out["Q2_per_state_uud_udd_at_q0"] = [show(mu, 20), show(md, 20)]
out["Q2_split_MeV"] = show(d_q2, 12)
out["Q2_split_over_codata_(comparison)"] = show(d_q2/codata_dnp, 8)
# Q3 scale ratio per unit eps (both in units of m_e)
T = 1/(1 - hb**2)
mrw = at(two*h/q**2)
c3_unit = at(two**2)/mrw*T
had_unit = 2*(vol/hb**2)*at(fac3)/q0**3
out["Q3_hadronic_unit"] = show(had_unit, 15)
out["Q3_C3_unit"] = show(c3_unit, 15)
out["Q3_ratio"] = show(had_unit/c3_unit, 15)
out["Q3_ratio_symbolic"] = "2 Vol(4_1) [3]! q^-3 / (hbar^2 * [2]^2 T / m_rw) = 2 Vol [3]! h (1-hbar^2) / (q^5 [2] hbar^2)"
# Q4 weighted mean
out["Q4_trM_is_dim_weighted_sum"] = bool(sp.simplify(whole - sum(dims[k]*mhat[k] for k in range(4))/two**3) == 0)
out["Q4_classical_weights_sum"] = "8/[2]^3 -> 1 at q = 1"
pathlib.Path(__file__).with_name("result_production_sector.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
