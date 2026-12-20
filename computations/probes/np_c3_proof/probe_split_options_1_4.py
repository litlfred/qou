"""n-p split, options 1 + 4 (PREREGISTRATION-split-options-1-4.md, commit af5919ddb).
Exact sympy in Q(q); values at the proton pin are exact rationals, evaluated once at the end.
CODATA only in the comparison column."""
import itertools, json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q; two = q + 1/q
br = lambda n: sp.simplify((q**n - q**-n)/(q - 1/q))
R = sp.zeros(4, 4); ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h
s0 = sp.kronecker_product(R, sp.eye(2)); s1 = sp.kronecker_product(sp.eye(2), R)
V3 = sp.simplify((s0*s1.inv())**3)
st = list(itertools.product([0, 1], repeat=3))
Kw = [sp.Mul(*[(q if a else 1/q) for a in s]) for s in st]
Tr = [sp.simplify(sum(Kw[i]*V3[i, i] for i, s in enumerate(st) if sum(s) == k)) for k in range(4)]
bar = lambda e: sp.simplify(e.subs(q, 1/q))
zero = lambda e: sp.simplify(e) == 0
t = 3 - h**4*br(3)
trM = sum(Tr)/two**3
out = {"Tr_k": [str(sp.factor(x)) for x in Tr]}
out["R1_Tr_(3-k)=bar(Tr_k)"] = all(zero(Tr[3-k] - bar(Tr[k])) for k in range(4))
out["R2_trM_bar_even"] = zero(bar(trM) - trM)
out["R2_trM_equals_pair_traces"] = zero(trM - sum(Tr[k] + bar(Tr[k]) for k in range(2))/two**3)
oD, oN = sp.simplify(Tr[3] - Tr[0]), sp.simplify(Tr[2] - Tr[1])
out["R3_oDelta_equals_h[3]"] = zero(oD - h*br(3))
out["R3_oN_equals_ht"] = zero(oN - h*t)
out["R4_oN_over_h_equals_t"] = zero(oN/h - t)
out["R4_t_bar_even"] = zero(bar(t) - t)
# R7 (post-hoc, not preregistered): the production functional in master_atlas_jacobian_80dps._qbeta_base_mev_at
# and derived_masses.eps_flavour_v3_per_state, ([2]^3/3)*eps_flavour with
# eps_flavour = (q^2-1) poly / (q^4 (q^2+1)^3), is exactly the option 1+4 split -(q - 1/q) t/3.
poly = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
prod_eps = (q**2 + 1)**3/(3*q**3)*(q**2 - 1)*poly/(q**4*(q**2 + 1)**3)
out["R7_production_eps_equals_minus_ht/3"] = zero(prod_eps + h*t/3)
out["R6_nucleon_sectors_are_t_times_roots"] = zero(Tr[1] - t/q) and zero(Tr[2] - q*t)
q0 = sp.Rational("1.1099785827513808075916690956107688798744991218736"); me = sp.Rational("0.51099895069")
CMP = sp.Rational("1.29333205")
T = 1/(1 - (1 - 1/q)**2)
cells = {"R4 option 1+4: [2] q^2 (t/3) T": two*q**2*(t/3)*T,
         "R5 four-sector odd: [2] q^2 X4 T": two*q**2*((br(3) + t)/two**3)*T}
out["R5_X4_classical"] = str(sp.limit((br(3) + t)/two**3, q, 1))
res = {}
for name, c in cells.items():
    v = c.subs(q, q0)*me
    res[name] = {"classical_value": str(sp.limit(c, q, 1)), "np_MeV_at_q0": str(sp.N(v, 10)),
                 "vs_CODATA_%_(comparison)": str(sp.N(100*(v/CMP - 1), 6))}
out["cells"] = res
pathlib.Path(__file__).with_name("result_split_options_1_4.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
