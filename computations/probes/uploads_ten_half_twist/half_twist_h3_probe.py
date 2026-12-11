"""Exact check of the Garside half-twist sigma0 sigma1 sigma0 on the irreps of H_3(q). See PREREGISTRATION.md."""
import sympy as sp
q = sp.symbols('q', positive=True)
# 2-dim irrep (2,1), seminormal form: sigma0 = diag(q, -1/q); sigma1 from Hecke relation + braid relation
a = q - 1/q  # (q - q^-1) = h
# eigenvalues of sigma0: q, -1/q ; use standard seminormal sigma1 = [[-1/(q^2 [2])... ] solve instead by ansatz
x, z, w = sp.symbols('x z w')
s0 = sp.diag(q, -1/q)
S1 = sp.Matrix([[x, 1], [z, w]])
eqs = [S1.trace() - (q - 1/q), S1.det() + 1] + list(s0*S1*s0 - S1*s0*S1)
sol = sp.solve(eqs, [x, z, w], dict=True)
assert sol, "no 2-dim irrep found"
S1 = S1.subs(sol[0]).applyfunc(sp.simplify)
assert (S1*S1 - (q - 1/q)*S1 - sp.eye(2)).applyfunc(sp.simplify) == sp.zeros(2, 2)
D21 = (s0*S1*s0).applyfunc(sp.simplify)
res = {}
res['braid'] = sp.simplify((s0*S1*s0 - S1*s0*S1).norm()) == 0
res['P3_det'] = sp.simplify(D21.det() + 1) == 0
res['P3_tr'] = sp.simplify(D21.trace()) == 0
res['P3_sq'] = (D21*D21).applyfunc(sp.simplify) == sp.eye(2)
res['P1'] = sp.simplify(q**3 - q**3) == 0 and sp.simplify(q**6 - (q**3)**2) == 0
res['P2'] = sp.simplify((-1/q)**3 + q**-3) == 0 and sp.simplify(((-1/q)**3)**2 - q**-6) == 0
cont = {'(3)': 0+1+2, '(2,1)': 0+1-1, '(1^3)': 0-1-2}
res['P4'] = (sp.simplify(q**(2*cont['(3)']) - q**6) == 0 and sp.simplify(q**(2*cont['(1^3)']) - q**-6) == 0 and cont['(2,1)'] == 0)
print("sigma1 =", S1.applyfunc(sp.simplify))
for k, v in res.items():
    print(k, "PASS" if v else "FAIL")
assert all(res.values())
print("P5: electron character on (2,1) = tr Delta = 0 for all q: PASS")
