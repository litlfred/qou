"""Exact block characters of H_3(q) on the three ways the B_2 class of sigma_0^2 sits in B_3.

Exploratory check (not preregistered: it recomputes block characters the corpus defines); results
in docs/audits/2026-12-14-particle-labels-confinement.md section 4. Exact rational functions in q (sympy); no floating point, no measured value.

Blocks: (3) sigma_i -> q; (2,1) the 2x2 matrices of def:confined-particle / lepton-ladder;
(1^3) sigma_i -> -1/q.
"""
import json, sys
import sympy as sp

q = sp.symbols('q', positive=True)
S0 = sp.Matrix([[q, 1], [0, -1 / q]])
S1 = sp.Matrix([[-1 / q, 0], [1, q]])
WORDS = {  # letters: +1 = sigma_0, +2 = sigma_1, negative = inverse
    'sigma0^2 (split: free third strand)': [1, 1],
    'sigma0^2 sigma1 (positive stabilisation; conjugate to sigma0 sigma1 sigma0)': [1, 1, 2],
    'sigma0 sigma1 sigma0 (ruled electron word)': [1, 2, 1],
    'sigma0^2 sigma1^-1 (negative stabilisation)': [1, 1, -2],
}

def mat(w):
    M = sp.eye(2)
    for a in w:
        g = S0 if abs(a) == 1 else S1
        M = M * (g if a > 0 else g.inv())
    return M

def one_dim(w, x):
    return sp.prod([x if a > 0 else 1 / x for a in w])

out = {}
for name, w in WORDS.items():
    c21 = sp.factor(sp.simplify(mat(w).trace()))
    out[name] = {'letters': w, 'chi_3': str(sp.simplify(one_dim(w, q))),
                 'chi_21': str(c21), 'chi_111': str(sp.simplify(one_dim(w, -1 / q))),
                 'sign_chi_21_q_gt_1': ('0' if c21 == 0 else ('+' if sp.simplify(c21.subs(q, 2)) > 0 else '-'))}
# the sign at q = 2 is a check of a sign that the factorisation proves for every q > 1
json.dump(out, sys.stdout, indent=1, ensure_ascii=False)
print()
